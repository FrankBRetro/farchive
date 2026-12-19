/* FABACKUP.REX - packs files and folders into a ZIP with FArchive, lists
   it, and checks it by extracting it into a test folder.
     RX FABACKUP C:\BACKUP.ZIP C:\LETTERS C:\NOTES.TXT ...              */
parse arg zip files
if zip = '' | files = '' then do; say 'RX FABACKUP archive file [file...]'; exit 5; end
options results
options failat 11
address 'FARCHIVE.1'
'CREATE' zip files
if rc > 0 then do
    'LASTRESULT'; say 'Packing failed:' result
    exit 10
end
parse var result done failed skipped .
say done 'files packed into' zip
'LIST' zip
members = result
say 'It holds:'
do while members ~= ''
    parse var members line '0a'x members
    say '  ' line
end
test = left(zip, lastpos('\', zip))'FATEST\'
call makedir test
'EXTRACT' zip test
if rc = 0 then do; parse var result done .; say 'Check: all' done 'files extracted into' test; end
else do; 'LASTRESULT'; say 'Check failed:' result; end
