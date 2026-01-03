
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <syslog.h>
#include <unistd.h>
#include <fcntl.h>

// ./writer tmp_dir/dir_tmp/filname.txt ZXbfdasa

int main(int argc, char *argv[])
{
    char *lpath;
    int fd, path_len, status=0, index=1;
    struct stat statbuf;

    openlog(NULL, 0, LOG_USER);

    /* Check that the correct number of args were given */
    if (argc != 3)
    {
        syslog(LOG_ERR, "Error: Invalid number of arguments: %d", argc);
        return 1;
    }

    path_len = strlen(argv[1]);
    lpath = (char *)malloc(path_len+1);

    /* Make sure user gave a file name */
    strcpy(lpath, argv[1]);
    if (lpath[path_len-1] == '/')
    {
        syslog(LOG_ERR, "Error: No file given %s", argv[1]);
        return 1;
    }

    /* Building path to file (if it does not already exist) */
    while (index < path_len)
    {
        if (lpath[index] == '/')
        {
            lpath[index] = 0x0;
            if (stat(lpath, &statbuf) != 0)
            {
                status = mkdir(lpath, 0755);
                if (status != 0)
                {
                    syslog(LOG_ERR, "Error: Failed to create directory %s", lpath);
                    return status;
                }
            }
            lpath[index] = '/';
        }

        index++;
    }

    fd = creat(argv[1], 0644);
    if (fd == -1)
    {
        syslog(LOG_ERR, "Error: File %s did not open", argv[1]);
        perror("open");
        return 1;
    }

    ssize_t fstat = write(fd, argv[2], strlen(argv[2]));
    if (fstat == -1)
    {
        printf("10\n");
        syslog(LOG_ERR, "Error: Could not write to %s", argv[1]);
        perror("write");
    }
    close(fd);

//    printf("Writing %s to %s\n", argv[2], argv[1]);
    syslog(LOG_DEBUG, "Writing %s to %s", argv[2], argv[1]);

    return status;
}
