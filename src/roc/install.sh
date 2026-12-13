#!/usr/bin/env bash
# Written in [Amber](https://amber-lang.com/)
# version: 0.6.0-alpha
[ "$EUID" -ne 0 ] && { { command -v sudo >/dev/null 2>&1 && __sudo=sudo; } || { command -v doas >/dev/null 2>&1 && __sudo=doas; }; }
if [ -n "$ZSH_VERSION" ]; then
    EXEC_SHELL="zsh"
    IFS='.' read -A EXEC_SHELL_VERSION <<< "$ZSH_VERSION"
elif [ -n "$KSH_VERSION" ]; then
    EXEC_SHELL="ksh"
    __exec_shell_version="${.sh.version##*/}"
    IFS='.' read -a EXEC_SHELL_VERSION <<< "${__exec_shell_version%% *}"
else
    EXEC_SHELL="bash"
    EXEC_SHELL_VERSION=("${BASH_VERSINFO[0]}" "${BASH_VERSINFO[1]}" "${BASH_VERSINFO[2]}")
fi
# replace(source: Text, search: Text, replace: Text)
replace__0_v0() {
    local source_110="${1}"
    local search_111="${2}"
    local replace_112="${3}"
    # Here we use a command to avoid #646
    local result_113=""
    left_comp=("${EXEC_SHELL_VERSION[@]}")
    right_comp=(4 3)
    local comp
    comp="$(
        # Compare if left array >= right array
        len_comp="$( (( "${#left_comp[@]}" < "${#right_comp[@]}" )) && echo "${#left_comp[@]}"|| echo "${#right_comp[@]}")"
        for (( i=0; i<len_comp; i++ )); do
            left="${left_comp[i]?"Index out of bounds (at unknown)"}"
            right="${right_comp[i]?"Index out of bounds (at unknown)"}"
            if (( "${left}" > "${right}" )); then
                echo 1
                exit
            elif (( "${left}" < "${right}" )); then
                echo 0
                exit
            fi
        done
        (( "${#left_comp[@]}" == "${#right_comp[@]}" || "${#left_comp[@]}" > "${#right_comp[@]}" )) && echo 1 || echo 0
)"
    if [ "$(( $([ "_${EXEC_SHELL}" != "_ksh" ]; echo $?) || $(( $([ "_${EXEC_SHELL}" != "_bash" ]; echo $?) && comp )) ))" != 0 ]; then
        result_113="${source_110//"${search_111}"/"${replace_112}"}"
        __status=$?
    else
        result_113="${source_110//"${search_111}"/${replace_112}}"
        __status=$?
    fi
    ret_replace0_v0="${result_113}"
    return 0
}

__SED_VERSION_UNKNOWN_0=0
__SED_VERSION_GNU_1=1
__SED_VERSION_BUSYBOX_2=2
# sed_version()
sed_version__2_v0() {
    # We can't match against a word "GNU" because
    # alpine's busybox sed returns "This is not GNU sed version"
    re='Copyright.+Free Software Foundation'; [[ $(sed --version 2>/dev/null) =~ $re ]]
    __status=$?
    if [ "$(( __status == 0 ))" != 0 ]; then
        ret_sed_version2_v0="${__SED_VERSION_GNU_1}"
        return 0
    fi
    # On BSD single `sed` waits for stdin. We must use `sed --help` to avoid this.
    re='BusyBox'; [[ $(sed --help 2>&1) =~ $re ]]
    __status=$?
    if [ "$(( __status == 0 ))" != 0 ]; then
        ret_sed_version2_v0="${__SED_VERSION_BUSYBOX_2}"
        return 0
    fi
    ret_sed_version2_v0="${__SED_VERSION_UNKNOWN_0}"
    return 0
}

# match_regex(source: Text, search: Text, extended: Bool)
match_regex__19_v0() {
    local source_106="${1}"
    local search_107="${2}"
    local extended_108="${3}"
    sed_version__2_v0 
    local sed_version_109="${ret_sed_version2_v0}"
    replace__0_v0 "${search_107}" "/" "\\/"
    search_107="${ret_replace0_v0}"
    local output_114=""
    if [ "$(( $(( sed_version_109 == __SED_VERSION_GNU_1 )) || $(( sed_version_109 == __SED_VERSION_BUSYBOX_2 )) ))" != 0 ]; then
        # '\b' is supported but not in POSIX standards. Disable it
        replace__0_v0 "${search_107}" "\\b" "\\\\b"
        search_107="${ret_replace0_v0}"
    fi
    if [ "${extended_108}" != 0 ]; then
        # GNU sed versions 4.0 through 4.2 support extended regex syntax,
        # but only via the "-r" option
        if [ "$(( sed_version_109 == __SED_VERSION_GNU_1 ))" != 0 ]; then
            # '\b' is not in POSIX standards. Disable it
            replace__0_v0 "${search_107}" "\\b" "\\b"
            search_107="${ret_replace0_v0}"
            local command_1
            command_1="$(sed -r -ne "/${search_107}/p" <<<"${source_106}")"
            __status=$?
            output_114="${command_1}"
        else
            local command_2
            command_2="$(sed -E -ne "/${search_107}/p" <<<"${source_106}")"
            __status=$?
            output_114="${command_2}"
        fi
    else
        if [ "$(( $(( sed_version_109 == __SED_VERSION_GNU_1 )) || $(( sed_version_109 == __SED_VERSION_BUSYBOX_2 )) ))" != 0 ]; then
            # GNU Sed BRE handle \| as a metacharacter, but it is not POSIX standands. Disable it
            replace__0_v0 "${search_107}" "\\|" "|"
            search_107="${ret_replace0_v0}"
        fi
        local command_3
        command_3="$(sed -ne "/${search_107}/p" <<<"${source_106}")"
        __status=$?
        output_114="${command_3}"
    fi
    if [ "$([ "_${output_114}" == "_" ]; echo $?)" != 0 ]; then
        ret_match_regex19_v0=1
        return 0
    fi
    ret_match_regex19_v0=0
    return 0
}

# starts_with(text: Text, prefix: Text)
starts_with__22_v0() {
    local text_104="${1}"
    local prefix_105="${2}"
    [[ "${text_104}" == "${prefix_105}"* ]]
    __status=$?
    ret_starts_with22_v0="$(( __status == 0 ))"
    return 0
}

# ends_with(text: Text, suffix: Text)
ends_with__23_v0() {
    local text_337="${1}"
    local suffix_338="${2}"
    [[ "${text_337}" == *"${suffix_338}" ]]
    __status=$?
    ret_ends_with23_v0="$(( __status == 0 ))"
    return 0
}

# slice(text: Text, index: Int, length: Int)
slice__24_v0() {
    local text_215="${1}"
    local index_216="${2}"
    local length_217="${3}"
    local result_218=""
    if [ "$(( length_217 == 0 ))" != 0 ]; then
        local __length_4="${text_215}"
        length_217="$(( ${#__length_4} - index_216 ))"
    fi
    if [ "$(( length_217 <= 0 ))" != 0 ]; then
        ret_slice24_v0="${result_218}"
        return 0
    fi
    result_218="${text_215: ${index_216}: ${length_217}}"
    __status=$?
    ret_slice24_v0="${result_218}"
    return 0
}

# file_exists(path: Text)
file_exists__39_v0() {
    local path_344="${1}"
    [ -f "${path_344}" ]
    __status=$?
    ret_file_exists39_v0="$(( __status == 0 ))"
    return 0
}

# file_chmod(path: Text, mode: Text)
file_chmod__47_v0() {
    local path_342="${1}"
    local mode_343="${2}"
    file_exists__39_v0 "${path_342}"
    local ret_file_exists39_v0__153_8="${ret_file_exists39_v0}"
    if [ "${ret_file_exists39_v0__153_8}" != 0 ]; then
        chmod "${mode_343}" "${path_342}"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_file_chmod47_v0=''
            return "${__status}"
        fi
        ret_file_chmod47_v0=''
        return 0
    fi
    echo "The file ${path_342} doesn't exist"'!'""
    ret_file_chmod47_v0=''
    return 1
}

# env_var_test(name: Text)
env_var_test__117_v0() {
    local name_43="${1}"
    if [ "$([ "_${EXEC_SHELL}" != "_zsh" ]; echo $?)" != 0 ]; then
        [[ ! -z ${(P)name_43+z} ]]
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_test117_v0=0
            return 0
        fi
    elif [ "$([ "_${EXEC_SHELL}" != "_bash" ]; echo $?)" != 0 ]; then
        declare -p -- "${name_43}" > /dev/null 2> /dev/null
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_test117_v0=0
            return 0
        fi
    elif [ "$([ "_${EXEC_SHELL}" != "_ksh" ]; echo $?)" != 0 ]; then
        eval "[ \"\${$name_43+x}\" = x ]"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_test117_v0=0
            return 0
        fi
    fi
    ret_env_var_test117_v0=1
    return 0
}

# env_var_set(name: Text, val: Text)
env_var_set__119_v0() {
    local name_33="${1}"
    local val_34="${2}"
    export $name_33="$val_34" 2> /dev/null
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_env_var_set119_v0=''
        return "${__status}"
    fi
}

# env_var_get(name: Text)
env_var_get__120_v0() {
    local name_44="${1}"
    if [ "$([ "_${EXEC_SHELL}" != "_bash" ]; echo $?)" != 0 ]; then
        local command_5
        command_5="$(printf "%s
" "${!name_44}")"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_get120_v0=''
            return "${__status}"
        fi
        ret_env_var_get120_v0="${command_5}"
        return 0
    elif [ "$([ "_${EXEC_SHELL}" != "_zsh" ]; echo $?)" != 0 ]; then
        local command_6
        command_6="$(printf "%s
" "${(P)name_44}")"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_get120_v0=''
            return "${__status}"
        fi
        ret_env_var_get120_v0="${command_6}"
        return 0
    elif [ "$([ "_${EXEC_SHELL}" != "_ksh" ]; echo $?)" != 0 ]; then
        local command_7
        command_7="$(eval "echo \${$name_44}")"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_get120_v0=''
            return "${__status}"
        fi
        ret_env_var_get120_v0="${command_7}"
        return 0
    fi
}

# printf(format: Text, args: [Text])
printf__128_v0() {
    local format_31="${1}"
    local args_32=("${!2}")
    args_32=("${format_31}" "${args_32[@]}")
    __status=$?
    printf "${args_32[@]}"
    __status=$?
}

# echo_error(message: Text, exit_code: Int)
echo_error__138_v0() {
    local message_29="${1}"
    local exit_code_30="${2}"
    local array_8=("${message_29}")
    printf__128_v0 "\\x1b[1;3;97;41m%s\\x1b[0m
" array_8[@]
    if [ "$(( exit_code_30 > 0 ))" != 0 ]; then
        exit "${exit_code_30}"
    fi
}

# ensure_run_as_root()
ensure_run_as_root__159_v0() {
    local command_9
    command_9="$(id -u)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_ensure_run_as_root159_v0=''
        return "${__status}"
    fi
    local id_28="${command_9}"
    if [ "$([ "_${id_28}" == "_0" ]; echo $?)" != 0 ]; then
        echo_error__138_v0 "This script must be run as root" 1
        ret_ensure_run_as_root159_v0=''
        return 1
    fi
}

# clean_up()
clean_up__160_v0() {
    rm -rf /var/lib/apt/lists/*
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_clean_up160_v0=''
        return "${__status}"
    fi
}

# prepare()
prepare__161_v0() {
    ensure_run_as_root__159_v0 
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_prepare161_v0=''
        return "${__status}"
    fi
    clean_up__160_v0 
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_prepare161_v0=''
        return "${__status}"
    fi
    env_var_set__119_v0 "DEBIAN_FRONTEND" "noninteractive"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_prepare161_v0=''
        return "${__status}"
    fi
}

# get_architecture()
get_architecture__164_v0() {
    local command_10
    command_10="$(dpkg --print-architecture)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_get_architecture164_v0=''
        return "${__status}"
    fi
    local arch_49="${command_10}"
    if [ "$([ "_${arch_49}" != "_amd64" ]; echo $?)" != 0 ]; then
        ret_get_architecture164_v0="x86_64"
        return 0
    elif [ "$([ "_${arch_49}" != "_arm64" ]; echo $?)" != 0 ]; then
        ret_get_architecture164_v0="aarch64"
        return 0
    else
        echo_error__138_v0 "Unsupported architecture: ${arch_49}" 1
        ret_get_architecture164_v0=''
        return 1
    fi
}

# read_param(name: Text, default: Text)
read_param__169_v0() {
    local name_41="${1}"
    local default_42="${2}"
    # env_var_get succeeds with "" for an unset variable, so its failure cannot drive the fallback
    env_var_test__117_v0 "${name_41}"
    local ret_env_var_test117_v0__6_8="${ret_env_var_test117_v0}"
    if [ "${ret_env_var_test117_v0__6_8}" != 0 ]; then
        env_var_get__120_v0 "${name_41}"
        __status=$?
        ret_read_param169_v0="${ret_env_var_get120_v0}"
        return 0
    fi
    ret_read_param169_v0="${default_42}"
    return 0
}

# ensure_packages(packages: [Text])
ensure_packages__176_v0() {
    local packages_213=("${!1}")
    # Check if packages are already installed
    dpkg -s ${packages_213[@]} > /dev/null 2>&1
    __status=$?
    if [ "${__status}" != 0 ]; then
        # At least some packages are missing
        # We first check, if we need an update
        local command_11
        command_11="$(find /var/lib/apt/lists -mindepth 1 2> /dev/null | wc -l)"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_ensure_packages176_v0=''
            return "${__status}"
        fi
        if [ "$([ "_${command_11}" != "_0" ]; echo $?)" != 0 ]; then
            echo "Running apt-get update..."
            apt-get update -y
            __status=$?
            if [ "${__status}" != 0 ]; then
                ret_ensure_packages176_v0=''
                return "${__status}"
            fi
        fi
        apt-get -y install --no-install-recommends ${packages_213[@]}
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_ensure_packages176_v0=''
            return "${__status}"
        fi
    fi
}

# fetch_latest_version(repo_owner: Text, repo_name: Text)
fetch_latest_version__178_v0() {
    local repo_owner_219="${1}"
    local repo_name_220="${2}"
    local url_221="https://api.github.com/repos/${repo_owner_219}/${repo_name_220}/releases/latest"
    # Rate-limited and error responses are valid JSON without a tag_name: without -f, -e and
    # pipefail they would resolve to the version "null" and fail later in the download.
    local command_12
    command_12="$(set -o pipefail; curl -fsSL ${url_221} | jq -er .tag_name)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        echo_error__138_v0 "Could not resolve the latest release of ${repo_owner_219}/${repo_name_220} via the GitHub API (possibly rate limited). Specify a version instead." 1
        ret_fetch_latest_version178_v0=''
        return 1
    fi
    ret_fetch_latest_version178_v0="${command_12}"
    return 0
}

# normalize_version(version: Text)
normalize_version__179_v0() {
    local version_214="${1}"
    starts_with__22_v0 "${version_214}" "v"
    local ret_starts_with22_v0__16_8="${ret_starts_with22_v0}"
    if [ "${ret_starts_with22_v0__16_8}" != 0 ]; then
        slice__24_v0 "${version_214}" 1 0
        ret_normalize_version179_v0="${ret_slice24_v0}"
        return 0
    fi
    ret_normalize_version179_v0="${version_214}"
    return 0
}

# resolve_version(requested: Text, repo_owner: Text, repo_name: Text, extra_packages: [Text])
resolve_version__180_v0() {
    local requested_208="${1}"
    local repo_owner_209="${2}"
    local repo_name_210="${3}"
    local extra_packages_211=("${!4}")
    local array_13=("ca-certificates" "wget")
    local packages_212=("${array_13[@]}" "${extra_packages_211[@]}")
    if [ "$([ "_${requested_208}" == "_latest" ]; echo $?)" != 0 ]; then
        ensure_packages__176_v0 packages_212[@]
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_resolve_version180_v0=''
            return "${__status}"
        fi
        normalize_version__179_v0 "${requested_208}"
        ret_resolve_version180_v0="${ret_normalize_version179_v0}"
        return 0
    fi
    local array_15=("jq" "curl")
    local array_add_16=("${packages_212[@]}" "${array_15[@]}")
    ensure_packages__176_v0 array_add_16[@]
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_resolve_version180_v0=''
        return "${__status}"
    fi
    fetch_latest_version__178_v0 "${repo_owner_209}" "${repo_name_210}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_resolve_version180_v0=''
        return "${__status}"
    fi
    local latest_222="${ret_fetch_latest_version178_v0}"
    normalize_version__179_v0 "${latest_222}"
    ret_resolve_version180_v0="${ret_normalize_version179_v0}"
    return 0
}

# download_file(url: Text, local_filename: Text)
download_file__192_v0() {
    local url_330="${1}"
    local local_filename_331="${2}"
    echo "Downloading from ${url_330}..."
    wget -qO ${local_filename_331} ${url_330}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_download_file192_v0=''
        return "${__status}"
    fi
}

__INSTALL_DIR_3="/usr/local/bin"
# enter_temp_dir(binary_name: Text)
enter_temp_dir__198_v0() {
    local binary_name_327="${1}"
    local temp_dir_328="/tmp/${binary_name_327}-feature"
    echo "Preparing installation in ${temp_dir_328}..."
    mkdir -p ${temp_dir_328}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_enter_temp_dir198_v0=''
        return "${__status}"
    fi
    cd "${temp_dir_328}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_enter_temp_dir198_v0=''
        return "${__status}"
    fi
    ret_enter_temp_dir198_v0="${temp_dir_328}"
    return 0
}

# is_archive(filename: Text)
is_archive__199_v0() {
    local filename_336="${1}"
    ends_with__23_v0 "${filename_336}" ".tar.gz"
    local ret_ends_with23_v0__17_12="${ret_ends_with23_v0}"
    ends_with__23_v0 "${filename_336}" ".tar.xz"
    local ret_ends_with23_v0__17_46="${ret_ends_with23_v0}"
    ret_is_archive199_v0="$(( ret_ends_with23_v0__17_12 || ret_ends_with23_v0__17_46 ))"
    return 0
}

# extract_archive(filename: Text)
extract_archive__200_v0() {
    local filename_339="${1}"
    echo "Extracting ${filename_339}..."
    tar -xf ${filename_339}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_extract_archive200_v0=''
        return "${__status}"
    fi
}

# install_binary(file_name: Text, binary_name: Text)
install_binary__201_v0() {
    local file_name_340="${1}"
    local binary_name_341="${2}"
    echo "Installing ${file_name_340} as ${binary_name_341} to ${__INSTALL_DIR_3}..."
    file_chmod__47_v0 "${file_name_340}" "+x"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_binary201_v0=''
        return "${__status}"
    fi
    mv "${file_name_340}" "${__INSTALL_DIR_3}/${binary_name_341}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_binary201_v0=''
        return "${__status}"
    fi
}

# cleanup_temp_dir(temp_dir: Text)
cleanup_temp_dir__202_v0() {
    local temp_dir_345="${1}"
    cd "-"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_cleanup_temp_dir202_v0=''
        return "${__status}"
    fi
    rm -rf /var/lib/apt/lists/*
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_cleanup_temp_dir202_v0=''
        return "${__status}"
    fi
    rm -rf ${temp_dir_345}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_cleanup_temp_dir202_v0=''
        return "${__status}"
    fi
}

# unpack_and_install(filename: Text, binary_path: Text, binary_name: Text, temp_dir: Text)
unpack_and_install__203_v0() {
    local filename_332="${1}"
    local binary_path_333="${2}"
    local binary_name_334="${3}"
    local temp_dir_335="${4}"
    is_archive__199_v0 "${filename_332}"
    local ret_is_archive199_v0__38_8="${ret_is_archive199_v0}"
    if [ "${ret_is_archive199_v0__38_8}" != 0 ]; then
        extract_archive__200_v0 "${filename_332}"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_unpack_and_install203_v0=''
            return "${__status}"
        fi
    fi
    install_binary__201_v0 "${binary_path_333}" "${binary_name_334}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_unpack_and_install203_v0=''
        return "${__status}"
    fi
    cleanup_temp_dir__202_v0 "${temp_dir_335}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_unpack_and_install203_v0=''
        return "${__status}"
    fi
    echo "Done"'!'""
}

# install_release(url: Text, filename: Text, binary_path: Text, binary_name: Text)
install_release__204_v0() {
    local url_323="${1}"
    local filename_324="${2}"
    local binary_path_325="${3}"
    local binary_name_326="${4}"
    enter_temp_dir__198_v0 "${binary_name_326}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_release204_v0=''
        return "${__status}"
    fi
    local temp_dir_329="${ret_enter_temp_dir198_v0}"
    download_file__192_v0 "${url_323}" "${filename_324}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_release204_v0=''
        return "${__status}"
    fi
    unpack_and_install__203_v0 "${filename_324}" "${binary_path_325}" "${binary_name_326}" "${temp_dir_329}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_release204_v0=''
        return "${__status}"
    fi
}

__BINARY_NAME_4="roc"
__REPO_OWNER_5="roc-lang"
__STABLE_REPO_NAME_6="roc"
__NIGHTLY_REPO_NAME_7="nightlies"
# is_nightly(requested: Text)
is_nightly__210_v0() {
    local requested_103="${1}"
    starts_with__22_v0 "${requested_103}" "nightly-"
    local ret_starts_with22_v0__16_38="${ret_starts_with22_v0}"
    match_regex__19_v0 "${requested_103}" "^[0-9]+-[0-9]+-[0-9]+-" 1
    local ret_match_regex19_v0__16_76="${ret_match_regex19_v0}"
    ret_is_nightly210_v0="$(( $(( $([ "_${requested_103}" != "_nightly" ]; echo $?) || ret_starts_with22_v0__16_38 )) || ret_match_regex19_v0__16_76 ))"
    return 0
}

# strip_nightly_prefix(version: Text)
strip_nightly_prefix__211_v0() {
    local version_223="${1}"
    starts_with__22_v0 "${version_223}" "nightly-"
    local ret_starts_with22_v0__21_8="${ret_starts_with22_v0}"
    if [ "${ret_starts_with22_v0__21_8}" != 0 ]; then
        slice__24_v0 "${version_223}" 8 0
        ret_strip_nightly_prefix211_v0="${ret_slice24_v0}"
        return 0
    fi
    ret_strip_nightly_prefix211_v0="${version_223}"
    return 0
}

# resolve_nightly(requested: Text)
resolve_nightly__212_v0() {
    local requested_207="${1}"
    if [ "$([ "_${requested_207}" != "_nightly" ]; echo $?)" != 0 ]; then
        local array_17=()
        resolve_version__180_v0 "latest" "${__REPO_OWNER_5}" "${__NIGHTLY_REPO_NAME_7}" array_17[@]
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_resolve_nightly212_v0=''
            return "${__status}"
        fi
        local ret_resolve_version180_v0__29_37="${ret_resolve_version180_v0}"
        strip_nightly_prefix__211_v0 "${ret_resolve_version180_v0__29_37}"
        ret_resolve_nightly212_v0="${ret_strip_nightly_prefix211_v0}"
        return 0
    fi
    local array_18=()
    resolve_version__180_v0 "${requested_207}" "${__REPO_OWNER_5}" "${__NIGHTLY_REPO_NAME_7}" array_18[@]
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_resolve_nightly212_v0=''
        return "${__status}"
    fi
    local ret_resolve_version180_v0__31_33="${ret_resolve_version180_v0}"
    strip_nightly_prefix__211_v0 "${ret_resolve_version180_v0__31_33}"
    ret_resolve_nightly212_v0="${ret_strip_nightly_prefix211_v0}"
    return 0
}

# get_roc_architecture()
get_roc_architecture__213_v0() {
    get_architecture__164_v0 
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_get_roc_architecture213_v0=''
        return "${__status}"
    fi
    local arch_50="${ret_get_architecture164_v0}"
    if [ "$([ "_${arch_50}" != "_aarch64" ]; echo $?)" != 0 ]; then
        ret_get_roc_architecture213_v0="arm64"
        return 0
    fi
    ret_get_roc_architecture213_v0="${arch_50}"
    return 0
}

# install_roc(repo_name: Text, tag: Text, dir_name: Text)
install_roc__214_v0() {
    local repo_name_318="${1}"
    local tag_319="${2}"
    local dir_name_320="${3}"
    local filename_321="${dir_name_320}.tar.gz"
    local url_322="https://github.com/${__REPO_OWNER_5}/${repo_name_318}/releases/download/${tag_319}/${filename_321}"
    install_release__204_v0 "${url_322}" "${filename_321}" "${dir_name_320}/${__BINARY_NAME_4}" "${__BINARY_NAME_4}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_roc214_v0=''
        return "${__status}"
    fi
}

prepare__161_v0 
__status=$?
if [ "${__status}" != 0 ]; then
    exit "${__status}"
fi
read_param__169_v0 "VERSION" "latest"
requested_45="${ret_read_param169_v0}"
get_roc_architecture__213_v0 
__status=$?
if [ "${__status}" != 0 ]; then
    exit "${__status}"
fi
arch_51="${ret_get_roc_architecture213_v0}"
is_nightly__210_v0 "${requested_45}"
ret_is_nightly210_v0__54_8="${ret_is_nightly210_v0}"
if [ "${ret_is_nightly210_v0__54_8}" != 0 ]; then
    resolve_nightly__212_v0 "${requested_45}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        exit "${__status}"
    fi
    version_224="${ret_resolve_nightly212_v0}"
    install_roc__214_v0 "${__NIGHTLY_REPO_NAME_7}" "nightly-${version_224}" "roc_nightly-linux_${arch_51}-${version_224}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        exit "${__status}"
    fi
else
    array_20=()
    resolve_version__180_v0 "${requested_45}" "${__REPO_OWNER_5}" "${__STABLE_REPO_NAME_6}" array_20[@]
    __status=$?
    if [ "${__status}" != 0 ]; then
        exit "${__status}"
    fi
    version_346="${ret_resolve_version180_v0}"
    install_roc__214_v0 "${__STABLE_REPO_NAME_6}" "${version_346}" "roc-linux_${arch_51}-${version_346}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        exit "${__status}"
    fi
fi
