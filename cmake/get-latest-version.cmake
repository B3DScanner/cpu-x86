include(FetchContent)

set(VERSION_CMAKE_URL "https://github.com/B3DScanner/Version.cmake/archive/refs/tags/v1.0.1.zip")
set(VERSION_CMAKE_HASH 068FB11DF74D23742E5277D0222FE3F89FA9BD12A4CD178FD8972C5D34441808)

function(download_version_cmake url hash)
	FetchContent_Declare(
		${VERSION_PREFIX}Version
		URL ${url}
		URL_HASH SHA256=${hash}
	)

	FetchContent_MakeAvailable(${VERSION_PREFIX}Version)
endfunction(download_version_cmake)


download_version_cmake(
  ${VERSION_CMAKE_URL}
  ${VERSION_CMAKE_HASH}
)
