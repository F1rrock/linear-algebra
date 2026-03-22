{-# LANGUAGE CPP #-}
{-# LANGUAGE NoRebindableSyntax #-}
#if __GLASGOW_HASKELL__ >= 810
{-# OPTIONS_GHC -Wno-prepositive-qualified-module #-}
#endif
{-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
{-# OPTIONS_GHC -w #-}
module Paths_linear_algebra (
    version,
    getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir,
    getDataFileName, getSysconfDir
  ) where


import qualified Control.Exception as Exception
import qualified Data.List as List
import Data.Version (Version(..))
import System.Environment (getEnv)
import Prelude


#if defined(VERSION_base)

#if MIN_VERSION_base(4,0,0)
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#else
catchIO :: IO a -> (Exception.Exception -> IO a) -> IO a
#endif

#else
catchIO :: IO a -> (Exception.IOException -> IO a) -> IO a
#endif
catchIO = Exception.catch

version :: Version
version = Version [0,1,0,0] []

getDataFileName :: FilePath -> IO FilePath
getDataFileName name = do
  dir <- getDataDir
  return (dir `joinFileName` name)

getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir, getSysconfDir :: IO FilePath




bindir, libdir, dynlibdir, datadir, libexecdir, sysconfdir :: FilePath
bindir     = "/Users/kurtamrtovemil/code/haskell/linear-algebra/.stack-work/install/aarch64-osx/6a7f66eec99ca7e5d14d212c9726fbf2eac7990a36034d5a1e795daf5062d124/9.10.3/bin"
libdir     = "/Users/kurtamrtovemil/code/haskell/linear-algebra/.stack-work/install/aarch64-osx/6a7f66eec99ca7e5d14d212c9726fbf2eac7990a36034d5a1e795daf5062d124/9.10.3/lib/aarch64-osx-ghc-9.10.3-fe9c/linear-algebra-0.1.0.0-5sIhU0bTCT9BJ9CQJ8BLCr-linear-algebra"
dynlibdir  = "/Users/kurtamrtovemil/code/haskell/linear-algebra/.stack-work/install/aarch64-osx/6a7f66eec99ca7e5d14d212c9726fbf2eac7990a36034d5a1e795daf5062d124/9.10.3/lib/aarch64-osx-ghc-9.10.3-fe9c"
datadir    = "/Users/kurtamrtovemil/code/haskell/linear-algebra/.stack-work/install/aarch64-osx/6a7f66eec99ca7e5d14d212c9726fbf2eac7990a36034d5a1e795daf5062d124/9.10.3/share/aarch64-osx-ghc-9.10.3-fe9c/linear-algebra-0.1.0.0"
libexecdir = "/Users/kurtamrtovemil/code/haskell/linear-algebra/.stack-work/install/aarch64-osx/6a7f66eec99ca7e5d14d212c9726fbf2eac7990a36034d5a1e795daf5062d124/9.10.3/libexec/aarch64-osx-ghc-9.10.3-fe9c/linear-algebra-0.1.0.0"
sysconfdir = "/Users/kurtamrtovemil/code/haskell/linear-algebra/.stack-work/install/aarch64-osx/6a7f66eec99ca7e5d14d212c9726fbf2eac7990a36034d5a1e795daf5062d124/9.10.3/etc"

getBinDir     = catchIO (getEnv "linear_algebra_bindir")     (\_ -> return bindir)
getLibDir     = catchIO (getEnv "linear_algebra_libdir")     (\_ -> return libdir)
getDynLibDir  = catchIO (getEnv "linear_algebra_dynlibdir")  (\_ -> return dynlibdir)
getDataDir    = catchIO (getEnv "linear_algebra_datadir")    (\_ -> return datadir)
getLibexecDir = catchIO (getEnv "linear_algebra_libexecdir") (\_ -> return libexecdir)
getSysconfDir = catchIO (getEnv "linear_algebra_sysconfdir") (\_ -> return sysconfdir)



joinFileName :: String -> String -> FilePath
joinFileName ""  fname = fname
joinFileName "." fname = fname
joinFileName dir ""    = dir
joinFileName dir fname
  | isPathSeparator (List.last dir) = dir ++ fname
  | otherwise                       = dir ++ pathSeparator : fname

pathSeparator :: Char
pathSeparator = '/'

isPathSeparator :: Char -> Bool
isPathSeparator c = c == '/'
