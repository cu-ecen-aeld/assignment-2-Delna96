#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <syslog.h>

int main(int argc, char *argv[])
{
    if (argc != 3) {
        openlog("writer", LOG_PID, LOG_USER);
        syslog(LOG_ERR, "Invalid number of arguments");
        closelog();
        return 1;
    }

    const char *file_path = argv[1];
    const char *write_str = argv[2];

    openlog("writer", LOG_PID, LOG_USER);

    FILE *fp = fopen(file_path, "w");
    if (fp == NULL) {
        syslog(LOG_ERR, "Failed to open file %s: %s",
               file_path, strerror(errno));
        closelog();
        return 1;
    }

    if (fprintf(fp, "%s", write_str) < 0) {
        syslog(LOG_ERR, "Failed to write to file %s: %s",
               file_path, strerror(errno));
        fclose(fp);
        closelog();
        return 1;
    }

    syslog(LOG_DEBUG, "Writing %s to %s", write_str, file_path);

    fclose(fp);
    closelog();
    return 0;
}
