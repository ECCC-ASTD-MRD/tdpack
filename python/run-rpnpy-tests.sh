set -o pipefail

. r.load.dot rpn/code-tools/latest/env/inteloneapi-2025.1.0
export CMCCONST=/home/smco502/datafiles/constants
export ATM_MODEL_DFILES=/fs/ssm/eccc/mrd/rpn/MIG/GEM/d/gem-data/gem-data_4.2.0/gem-data_4.2.0_all/share/data/dfiles
. ssmuse-sh -d /home/phc001/site7/ssm/libs-with-rpnpy-split_1.0.0_all

have_failures=0
this_dir=$(cd -P $(dirname $0) && pwd)
# cd ${this_dir}/rpnpy/librmn
# for f in *.py ; do
for f in ${this_dir}/rpnpy/tdpack/*.py ; do
    printf "==== Doing ${f##*/} ====\n"
    if ! grep 'doctest\.testmod' ${f} &>/dev/null ; then
        printf "No Doctests for ${f##*/}\n"
        continue
    fi

    cmd=(python3 $f)
    if [[ -z ${VERBOSE} ]] ; then
        cmd+=("2>&1 |" tail -n 1)
    fi
    if eval "${cmd[@]}" ; then
        printf "\033[1;32mAll tests succeeded for ${f##*/}\e[0m\n"
    else
        printf "\033[1;31mSome tests failed for ${f##*/}\e[0m\n"
        have_failures=1
    fi
done

exit $have_failures
