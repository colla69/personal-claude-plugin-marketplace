import csv

def cmd_export(args):
    w = csv.writer(open(args.path, "w"))
