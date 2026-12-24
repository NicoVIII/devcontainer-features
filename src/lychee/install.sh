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
# starts_with(text: Text, prefix: Text)
starts_with__22_v0() {
    local text_93="${1}"
    local prefix_94="${2}"
    [[ "${text_93}" == "${prefix_94}"* ]]
    __status=$?
    ret_starts_with22_v0="$(( __status == 0 ))"
    return 0
}

# ends_with(text: Text, suffix: Text)
ends_with__23_v0() {
    local text_213="${1}"
    local suffix_214="${2}"
    [[ "${text_213}" == *"${suffix_214}" ]]
    __status=$?
    ret_ends_with23_v0="$(( __status == 0 ))"
    return 0
}

# slice(text: Text, index: Int, length: Int)
slice__24_v0() {
    local text_95="${1}"
    local index_96="${2}"
    local length_97="${3}"
    local result_98=""
    if [ "$(( length_97 == 0 ))" != 0 ]; then
        local __length_0="${text_95}"
        length_97="$(( ${#__length_0} - index_96 ))"
    fi
    if [ "$(( length_97 <= 0 ))" != 0 ]; then
        ret_slice24_v0="${result_98}"
        return 0
    fi
    result_98="${text_95: ${index_96}: ${length_97}}"
    __status=$?
    ret_slice24_v0="${result_98}"
    return 0
}

# file_exists(path: Text)
file_exists__39_v0() {
    local path_220="${1}"
    [ -f "${path_220}" ]
    __status=$?
    ret_file_exists39_v0="$(( __status == 0 ))"
    return 0
}

# file_chmod(path: Text, mode: Text)
file_chmod__47_v0() {
    local path_218="${1}"
    local mode_219="${2}"
    file_exists__39_v0 "${path_218}"
    local ret_file_exists39_v0__153_8="${ret_file_exists39_v0}"
    if [ "${ret_file_exists39_v0__153_8}" != 0 ]; then
        chmod "${mode_219}" "${path_218}"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_file_chmod47_v0=''
            return "${__status}"
        fi
        ret_file_chmod47_v0=''
        return 0
    fi
    echo "The file ${path_218} doesn't exist"'!'""
    ret_file_chmod47_v0=''
    return 1
}

# env_var_test(name: Text)
env_var_test__117_v0() {
    local name_42="${1}"
    if [ "$([ "_${EXEC_SHELL}" != "_zsh" ]; echo $?)" != 0 ]; then
        [[ ! -z ${(P)name_42+z} ]]
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_test117_v0=0
            return 0
        fi
    elif [ "$([ "_${EXEC_SHELL}" != "_bash" ]; echo $?)" != 0 ]; then
        declare -p -- "${name_42}" > /dev/null 2> /dev/null
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_test117_v0=0
            return 0
        fi
    elif [ "$([ "_${EXEC_SHELL}" != "_ksh" ]; echo $?)" != 0 ]; then
        eval "[ \"\${$name_42+x}\" = x ]"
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
    local name_32="${1}"
    local val_33="${2}"
    export $name_32="$val_33" 2> /dev/null
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_env_var_set119_v0=''
        return "${__status}"
    fi
}

# env_var_get(name: Text)
env_var_get__120_v0() {
    local name_43="${1}"
    if [ "$([ "_${EXEC_SHELL}" != "_bash" ]; echo $?)" != 0 ]; then
        local command_1
        command_1="$(printf "%s
" "${!name_43}")"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_get120_v0=''
            return "${__status}"
        fi
        ret_env_var_get120_v0="${command_1}"
        return 0
    elif [ "$([ "_${EXEC_SHELL}" != "_zsh" ]; echo $?)" != 0 ]; then
        local command_2
        command_2="$(printf "%s
" "${(P)name_43}")"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_get120_v0=''
            return "${__status}"
        fi
        ret_env_var_get120_v0="${command_2}"
        return 0
    elif [ "$([ "_${EXEC_SHELL}" != "_ksh" ]; echo $?)" != 0 ]; then
        local command_3
        command_3="$(eval "echo \${$name_43}")"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_env_var_get120_v0=''
            return "${__status}"
        fi
        ret_env_var_get120_v0="${command_3}"
        return 0
    fi
}

# printf(format: Text, args: [Text])
printf__128_v0() {
    local format_30="${1}"
    local args_31=("${!2}")
    args_31=("${format_30}" "${args_31[@]}")
    __status=$?
    printf "${args_31[@]}"
    __status=$?
}

# echo_error(message: Text, exit_code: Int)
echo_error__138_v0() {
    local message_28="${1}"
    local exit_code_29="${2}"
    local array_4=("${message_28}")
    printf__128_v0 "\\x1b[1;3;97;41m%s\\x1b[0m
" array_4[@]
    if [ "$(( exit_code_29 > 0 ))" != 0 ]; then
        exit "${exit_code_29}"
    fi
}

# ensure_run_as_root()
ensure_run_as_root__159_v0() {
    local command_5
    command_5="$(id -u)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_ensure_run_as_root159_v0=''
        return "${__status}"
    fi
    local id_27="${command_5}"
    if [ "$([ "_${id_27}" == "_0" ]; echo $?)" != 0 ]; then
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
    local command_6
    command_6="$(dpkg --print-architecture)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_get_architecture164_v0=''
        return "${__status}"
    fi
    local arch_107="${command_6}"
    if [ "$([ "_${arch_107}" != "_amd64" ]; echo $?)" != 0 ]; then
        ret_get_architecture164_v0="x86_64"
        return 0
    elif [ "$([ "_${arch_107}" != "_arm64" ]; echo $?)" != 0 ]; then
        ret_get_architecture164_v0="aarch64"
        return 0
    else
        echo_error__138_v0 "Unsupported architecture: ${arch_107}" 1
        ret_get_architecture164_v0=''
        return 1
    fi
}

# read_param(name: Text, default: Text)
read_param__169_v0() {
    local name_40="${1}"
    local default_41="${2}"
    # env_var_get succeeds with "" for an unset variable, so its failure cannot drive the fallback
    env_var_test__117_v0 "${name_40}"
    local ret_env_var_test117_v0__6_8="${ret_env_var_test117_v0}"
    if [ "${ret_env_var_test117_v0__6_8}" != 0 ]; then
        env_var_get__120_v0 "${name_40}"
        __status=$?
        ret_read_param169_v0="${ret_env_var_get120_v0}"
        return 0
    fi
    ret_read_param169_v0="${default_41}"
    return 0
}

# ensure_packages(packages: [Text])
ensure_packages__176_v0() {
    local packages_91=("${!1}")
    # Check if packages are already installed
    dpkg -s ${packages_91[@]} > /dev/null 2>&1
    __status=$?
    if [ "${__status}" != 0 ]; then
        # At least some packages are missing
        # We first check, if we need an update
        local command_7
        command_7="$(find /var/lib/apt/lists -mindepth 1 2> /dev/null | wc -l)"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_ensure_packages176_v0=''
            return "${__status}"
        fi
        if [ "$([ "_${command_7}" != "_0" ]; echo $?)" != 0 ]; then
            echo "Running apt-get update..."
            apt-get update -y
            __status=$?
            if [ "${__status}" != 0 ]; then
                ret_ensure_packages176_v0=''
                return "${__status}"
            fi
        fi
        apt-get -y install --no-install-recommends ${packages_91[@]}
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_ensure_packages176_v0=''
            return "${__status}"
        fi
    fi
}

# fetch_latest_version(repo_owner: Text, repo_name: Text)
fetch_latest_version__178_v0() {
    local repo_owner_99="${1}"
    local repo_name_100="${2}"
    local url_101="https://api.github.com/repos/${repo_owner_99}/${repo_name_100}/releases/latest"
    # Rate-limited and error responses are valid JSON without a tag_name: without -f, -e and
    # pipefail they would resolve to the version "null" and fail later in the download.
    local command_8
    command_8="$(set -o pipefail; curl -fsSL ${url_101} | jq -er .tag_name)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        echo_error__138_v0 "Could not resolve the latest release of ${repo_owner_99}/${repo_name_100} via the GitHub API (possibly rate limited). Specify a version instead." 1
        ret_fetch_latest_version178_v0=''
        return 1
    fi
    ret_fetch_latest_version178_v0="${command_8}"
    return 0
}

# normalize_version(version: Text)
normalize_version__179_v0() {
    local version_92="${1}"
    starts_with__22_v0 "${version_92}" "v"
    local ret_starts_with22_v0__16_8="${ret_starts_with22_v0}"
    if [ "${ret_starts_with22_v0__16_8}" != 0 ]; then
        slice__24_v0 "${version_92}" 1 0
        ret_normalize_version179_v0="${ret_slice24_v0}"
        return 0
    fi
    ret_normalize_version179_v0="${version_92}"
    return 0
}

# resolve_version(requested: Text, repo_owner: Text, repo_name: Text, extra_packages: [Text])
resolve_version__180_v0() {
    local requested_86="${1}"
    local repo_owner_87="${2}"
    local repo_name_88="${3}"
    local extra_packages_89=("${!4}")
    local array_9=("ca-certificates" "wget")
    local packages_90=("${array_9[@]}" "${extra_packages_89[@]}")
    if [ "$([ "_${requested_86}" == "_latest" ]; echo $?)" != 0 ]; then
        ensure_packages__176_v0 packages_90[@]
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_resolve_version180_v0=''
            return "${__status}"
        fi
        normalize_version__179_v0 "${requested_86}"
        ret_resolve_version180_v0="${ret_normalize_version179_v0}"
        return 0
    fi
    local array_11=("jq" "curl")
    local array_add_12=("${packages_90[@]}" "${array_11[@]}")
    ensure_packages__176_v0 array_add_12[@]
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_resolve_version180_v0=''
        return "${__status}"
    fi
    fetch_latest_version__178_v0 "${repo_owner_87}" "${repo_name_88}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_resolve_version180_v0=''
        return "${__status}"
    fi
    local latest_102="${ret_fetch_latest_version178_v0}"
    normalize_version__179_v0 "${latest_102}"
    ret_resolve_version180_v0="${ret_normalize_version179_v0}"
    return 0
}

# download_file(url: Text, local_filename: Text)
download_file__192_v0() {
    local url_200="${1}"
    local local_filename_201="${2}"
    echo "Downloading from ${url_200}..."
    wget -qO ${local_filename_201} ${url_200}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_download_file192_v0=''
        return "${__status}"
    fi
}

# verify_sha256_from_manifest(checksum_url: Text, artifact_name: Text)
verify_sha256_from_manifest__196_v0() {
    local checksum_url_202="${1}"
    local artifact_name_203="${2}"
    echo "Checking sha256sum..."
    local manifest_filename_204=".checksum-manifest"
    local entry_filename_205=".checksum-entry"
    download_file__192_v0 "${checksum_url_202}" "${manifest_filename_204}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
    # sha256sum marks binary-mode entries with a "*" before the name
    local command_13
    command_13="$(awk -v name="${artifact_name_203}" '$2 == name || $2 == "*" name' ${manifest_filename_204})"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
    local checksum_entries_206="${command_13}"
    local command_14
    command_14="$(printf "%s" "${checksum_entries_206}" | grep -c . || true)"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
    local match_count_207="${command_14}"
    if [ "$([ "_${match_count_207}" == "_1" ]; echo $?)" != 0 ]; then
        echo_error__138_v0 "Checksum manifest must contain exactly one entry for ${artifact_name_203}" 1
        ret_verify_sha256_from_manifest196_v0=''
        return 1
    fi
    printf "%s
" "${checksum_entries_206}" > ${entry_filename_205}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
    sha256sum -c ${entry_filename_205}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
    rm -f ${entry_filename_205}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
    rm -f ${manifest_filename_204}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_verify_sha256_from_manifest196_v0=''
        return "${__status}"
    fi
}

__INSTALL_DIR_3="/usr/local/bin"
# enter_temp_dir(binary_name: Text)
enter_temp_dir__198_v0() {
    local binary_name_197="${1}"
    local temp_dir_198="/tmp/${binary_name_197}-feature"
    echo "Preparing installation in ${temp_dir_198}..."
    mkdir -p ${temp_dir_198}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_enter_temp_dir198_v0=''
        return "${__status}"
    fi
    cd "${temp_dir_198}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_enter_temp_dir198_v0=''
        return "${__status}"
    fi
    ret_enter_temp_dir198_v0="${temp_dir_198}"
    return 0
}

# is_archive(filename: Text)
is_archive__199_v0() {
    local filename_212="${1}"
    ends_with__23_v0 "${filename_212}" ".tar.gz"
    local ret_ends_with23_v0__17_12="${ret_ends_with23_v0}"
    ends_with__23_v0 "${filename_212}" ".tar.xz"
    local ret_ends_with23_v0__17_46="${ret_ends_with23_v0}"
    ret_is_archive199_v0="$(( ret_ends_with23_v0__17_12 || ret_ends_with23_v0__17_46 ))"
    return 0
}

# extract_archive(filename: Text)
extract_archive__200_v0() {
    local filename_215="${1}"
    echo "Extracting ${filename_215}..."
    tar -xf ${filename_215}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_extract_archive200_v0=''
        return "${__status}"
    fi
}

# install_binary(file_name: Text, binary_name: Text)
install_binary__201_v0() {
    local file_name_216="${1}"
    local binary_name_217="${2}"
    echo "Installing ${file_name_216} as ${binary_name_217} to ${__INSTALL_DIR_3}..."
    file_chmod__47_v0 "${file_name_216}" "+x"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_binary201_v0=''
        return "${__status}"
    fi
    mv "${file_name_216}" "${__INSTALL_DIR_3}/${binary_name_217}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_binary201_v0=''
        return "${__status}"
    fi
}

# cleanup_temp_dir(temp_dir: Text)
cleanup_temp_dir__202_v0() {
    local temp_dir_221="${1}"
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
    rm -rf ${temp_dir_221}
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_cleanup_temp_dir202_v0=''
        return "${__status}"
    fi
}

# unpack_and_install(filename: Text, binary_path: Text, binary_name: Text, temp_dir: Text)
unpack_and_install__203_v0() {
    local filename_208="${1}"
    local binary_path_209="${2}"
    local binary_name_210="${3}"
    local temp_dir_211="${4}"
    is_archive__199_v0 "${filename_208}"
    local ret_is_archive199_v0__38_8="${ret_is_archive199_v0}"
    if [ "${ret_is_archive199_v0__38_8}" != 0 ]; then
        extract_archive__200_v0 "${filename_208}"
        __status=$?
        if [ "${__status}" != 0 ]; then
            ret_unpack_and_install203_v0=''
            return "${__status}"
        fi
    fi
    install_binary__201_v0 "${binary_path_209}" "${binary_name_210}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_unpack_and_install203_v0=''
        return "${__status}"
    fi
    cleanup_temp_dir__202_v0 "${temp_dir_211}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_unpack_and_install203_v0=''
        return "${__status}"
    fi
    echo "Done"'!'""
}

# install_verified_release(url: Text, filename: Text, checksum_url: Text, binary_path: Text, binary_name: Text)
install_verified_release__205_v0() {
    local url_192="${1}"
    local filename_193="${2}"
    local checksum_url_194="${3}"
    local binary_path_195="${4}"
    local binary_name_196="${5}"
    enter_temp_dir__198_v0 "${binary_name_196}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_verified_release205_v0=''
        return "${__status}"
    fi
    local temp_dir_199="${ret_enter_temp_dir198_v0}"
    download_file__192_v0 "${url_192}" "${filename_193}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_verified_release205_v0=''
        return "${__status}"
    fi
    verify_sha256_from_manifest__196_v0 "${checksum_url_194}" "${filename_193}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_verified_release205_v0=''
        return "${__status}"
    fi
    unpack_and_install__203_v0 "${filename_193}" "${binary_path_195}" "${binary_name_196}" "${temp_dir_199}"
    __status=$?
    if [ "${__status}" != 0 ]; then
        ret_install_verified_release205_v0=''
        return "${__status}"
    fi
}

__BINARY_NAME_4="lychee"
__REPO_OWNER_5="lycheeverse"
__REPO_NAME_6="lychee"
# strip_tag_prefix(version: Text)
strip_tag_prefix__209_v0() {
    local version_104="${1}"
    starts_with__22_v0 "${version_104}" "lychee-v"
    local ret_starts_with22_v0__14_8="${ret_starts_with22_v0}"
    if [ "${ret_starts_with22_v0__14_8}" != 0 ]; then
        slice__24_v0 "${version_104}" 8 0
        ret_strip_tag_prefix209_v0="${ret_slice24_v0}"
        return 0
    fi
    ret_strip_tag_prefix209_v0="${version_104}"
    return 0
}

prepare__161_v0 
__status=$?
if [ "${__status}" != 0 ]; then
    exit "${__status}"
fi
read_param__169_v0 "VERSION" "latest"
ret_read_param169_v0__22_54="${ret_read_param169_v0}"
array_16=()
resolve_version__180_v0 "${ret_read_param169_v0__22_54}" "${__REPO_OWNER_5}" "${__REPO_NAME_6}" array_16[@]
__status=$?
if [ "${__status}" != 0 ]; then
    exit "${__status}"
fi
ret_resolve_version180_v0__22_38="${ret_resolve_version180_v0}"
strip_tag_prefix__209_v0 "${ret_resolve_version180_v0__22_38}"
version_105="${ret_strip_tag_prefix209_v0}"
get_architecture__164_v0 
__status=$?
if [ "${__status}" != 0 ]; then
    exit "${__status}"
fi
arch_108="${ret_get_architecture164_v0}"
directory_109="${__BINARY_NAME_4}-${arch_108}-unknown-linux-musl"
filename_110="${directory_109}.tar.gz"
url_111="https://github.com/${__REPO_OWNER_5}/${__REPO_NAME_6}/releases/download/lychee-v${version_105}/${filename_110}"
install_verified_release__205_v0 "${url_111}" "${filename_110}" "${url_111}.sha256" "${directory_109}/${__BINARY_NAME_4}" "${__BINARY_NAME_4}"
__status=$?
if [ "${__status}" != 0 ]; then
    exit "${__status}"
fi
