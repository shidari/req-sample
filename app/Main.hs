{-# LANGUAGE OverloadedStrings #-}

import Control.Monad.IO.Class
import Data.Aeson
import Network.HTTP.Req

main :: IO ()
main = runReq defaultHttpConfig $ do
  r <-
    req
      GET -- method
      (https "jsonplaceholder.typicode.com" /: "todos" /: "1") -- safe by construction URL
      NoReqBody -- request body
      jsonResponse -- specify how to interpret response
      mempty -- query params, headers, explicit port number, etc.
  liftIO $ print (responseBody r :: Value)
