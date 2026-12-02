# Replaces everything between the BEGIN KATAS and END KATAS markers in
# README.md with the contents of the file named by `tablefile`.
# Run by `make readme`, which writes the result back to README.md.
# Exits non-zero unless the file has exactly one BEGIN marker followed by
# exactly one END marker, so a broken README.md is never written back.
/<!-- BEGIN KATAS -->/ {
  begins++
  print; print "";
  while ((getline line < tablefile) > 0) print line;
  close(tablefile);
  skip = 1; next
}
/<!-- END KATAS -->/ { if (!skip) bad = 1; ends++; print ""; skip = 0 }
skip { next }
{ print }
END {
  if (begins != 1 || ends != 1 || bad) {
    print "splice-readme: README.md needs exactly one BEGIN KATAS marker followed by one END KATAS marker" > "/dev/stderr"
    exit 1
  }
}
