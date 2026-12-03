# fgga (1.20.0)

* GitHub: <https://github.com/fspetale/fgga>
* Email: <mailto:spetale@cifasis-conicet.gov.ar>
* GitHub mirror: <https://github.com/cran/fgga>

Run `revdepcheck::revdep_details(, "fgga")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       
       
       
       RUNIT TEST PROTOCOL -- Thu Dec  3 10:57:22 2026 
       *********************************************** 
       Number of test functions: 11 
       Number of errors: 0 
       Number of failures: 1 
       
        
       1 Test Suite : 
       fgga RUnit Tests - 11 test functions, 0 errors, 1 failure
       FAILURE in test_svm: Error in checkEquals(mT[1, 6], 0.9999) : 
         Mean relative difference: 7719.352
       
       
       Test files with failing tests
       
          test_svm.R 
            test_svm 
       
       
       Error in BiocGenerics:::testPackage("fgga") : 
         unit tests failed for package fgga
       Execution halted
     ```

## In both

*   checking R code for possible problems ... NOTE
     ```
     Found the following assignments to the global environment:
     File ‘fgga/R/preCoreFG.R’:
       assign("bfc", BiocFileCache(), envir = .GlobalEnv)
     ```

