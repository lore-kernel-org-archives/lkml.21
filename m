Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371769;
	b=YgvSMXs2fauLTpag9X8a3tx6ecbuVIlfNBahKANXGNSJUlQBwhgrP3AxUsK3HUscPAdX
	 ZQYfXeHTBnZg/z52XPd8u0N0jP65L5gsmzmfw+TJVD/kQkKjjcVn+Gq4R41L+O9XWrvvw
	 NMo2rEtHOLPCCdmPpjZvxA+i7Zcn5UeMj3EQDhCB6rbvcdLm99btPvOEhz4QXIwYbu9Mn
	 d95Zdm+GII1+HdNLpVs39m1qP8m3nyNOQpz3taENrMMtxOQQEhqxw4ZhY2Muff4M4HbNb
	 myyTgzPGQUUMG1n5xVzH0mwSIAmsv+1U4at128fehDB4cjARI2hIVrUp1PR8qZ8B5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371769;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6lV48USwchOpN5pz5zCOqhqpmiOOqsmz6pq9QMDAuQo=;
	b=VO7ewja5IL5YmjxkaEWDxsipufT+4WDfxjl/GaVY09ES6QekiStgJz88lWYI8GrQwFS1
	 uh+VvcGXgtlOl7wO64vl2AqluMSVMI0VvM60TqRZY9T3OvBdmA/GC5oSRRyFdtswL5IiA
	 pSots2Q6ONguGxhqA/bb8m3MZSLX3rv03SVALaa0KVRzMqvEnr9bETMetYcAwjxwbLTH2
	 PbT6s+TzdR2lYvKOWj3T+huOysorcbenbljRuU3UTaTF00ckR+h96Ec0uG4iFbH2OaFJM
	 hL03ChDL+pyRsfZbA4oXeCcaEefxFVzpipVfcavM2l68OVJAk50mALSG6McnSEpt8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=jh1XBDp2;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4D7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=jh1XBDp2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798371759;
	bh=oKaid0khjFawbNftU8VrALmR7hROx3AcjSBLQWM7j8k=;
	h=From:Date:Subject:To:Cc:From;
	b=jh1XBDp2Slj74w/oK7h/2hWCL3pIlQn4lslASweP8DVqs5D+VXEPFWrDES4QD+6EX
	 +0e/mWJgW4QkwIaBcuBKP/SgEYaF6h6QHIBm95WR4sOMbP8CRp7pvflnuva03yp8Bc
	 mqv39SpNrqvJRc+khdAyP9S4VYuV6jeD/KWBxJQc=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sun, 27 Dec 2026 12:42:33 +0100
Subject: [PATCH v2] tools/nolibc: rename SET_ERRNO() to
 __nolibc_set_errno()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261227-nolibc-set-errno-v2-1-5e3614870fd2@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0JmbU2LWoor72FY0DLYMaY1nYIaw
 t0F3Lt8yfvvT8CYCBnOxQQJR2KKYYFyV4DzbbihoG5hKGWppTkoEeKDrBOMWWBKIQrd9UdpWm1
 MX8Myeybs6b0lr82PebB3dHntrIYnzjF9ts9Rrd6f/KiEEielbdXWlcSqu7yQmNn5we8DZmjme
 f4CEfe7ZMcAAAA=
X-Change-ID: 20260831-nolibc-set-errno-6df408a688f9
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798371759; l=8246;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=oKaid0khjFawbNftU8VrALmR7hROx3AcjSBLQWM7j8k=;
 b=wzOFfQa0bQPqzQi1ZbZRkgu3bw8ZN7+O5KfpqUgNZeV82kZkH0gMZr5SBYYC5KQpbl8kaAErW
 J9xIndBV0dQAfpRgzuAZfS6dEFzbt3VAAf/ADfFSKssahhZjGuj8GXz
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The previous name infringes on the application's namespace.

Rename it to a nolibc-private name.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Changes in v2:
- Rebase on nolibc/for-next.
- Link to v1: https://patch.msgid.link/20260831-nolibc-set-errno-v1-1-516b7a970e7d@weissschuh.net
---
 tools/include/nolibc/dirent.h   |  8 ++++----
 tools/include/nolibc/errno.h    |  4 ++--
 tools/include/nolibc/stdio.h    | 12 ++++++------
 tools/include/nolibc/stdlib.h   |  8 ++++----
 tools/include/nolibc/sys.h      | 13 ++++++++-----
 tools/include/nolibc/sys/mman.h |  4 ++--
 tools/include/nolibc/sys/wait.h |  2 +-
 tools/include/nolibc/unistd.h   |  4 ++--
 8 files changed, 29 insertions(+), 26 deletions(-)

diff --git a/tools/include/nolibc/dirent.h b/tools/include/nolibc/dirent.h
index 76331ed65560..7b2423bb83d1 100644
--- a/tools/include/nolibc/dirent.h
+++ b/tools/include/nolibc/dirent.h
@@ -46,7 +46,7 @@ DIR *fdopendir(int fd)
 	int ret;
 
 	if (fd < 0) {
-		SET_ERRNO(EBADF);
+		__nolibc_set_errno(EBADF);
 		return NULL;
 	}
 
@@ -55,7 +55,7 @@ DIR *fdopendir(int fd)
 		return NULL;
 
 	if (!S_ISDIR(buf.st_mode)) {
-		SET_ERRNO(ENOTDIR);
+		__nolibc_set_errno(ENOTDIR);
 		return NULL;
 	}
 
@@ -80,7 +80,7 @@ int dirfd(DIR *dirp)
 	int fd = __nolibc_dirfd(dirp);
 
 	if (fd < 0) {
-		SET_ERRNO(EINVAL);
+		__nolibc_set_errno(EINVAL);
 		return -1;
 	}
 
@@ -93,7 +93,7 @@ int closedir(DIR *dirp)
 	int fd = __nolibc_dirfd(dirp);
 
 	if (fd < 0) {
-		SET_ERRNO(EBADF);
+		__nolibc_set_errno(EBADF);
 		return -1;
 	}
 	return close(fd);
diff --git a/tools/include/nolibc/errno.h b/tools/include/nolibc/errno.h
index a2325596d550..9c2fe7810073 100644
--- a/tools/include/nolibc/errno.h
+++ b/tools/include/nolibc/errno.h
@@ -13,12 +13,12 @@
 #include <linux/errno.h>
 
 #ifndef NOLIBC_IGNORE_ERRNO
-#define SET_ERRNO(v) do { errno = (v); } while (0)
+#define __nolibc_set_errno(v) do { errno = (v); } while (0)
 int errno __attribute__((weak));
 char *program_invocation_name __attribute__((weak)) = (char *)"";
 char *program_invocation_short_name __attribute__((weak)) = (char *)"";
 #else
-#define SET_ERRNO(v) do { } while (0)
+#define __nolibc_set_errno(v) do { } while (0)
 #define program_invocation_name ""
 #define program_invocation_short_name ""
 #endif
diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 00a95a267d90..e83518c77315 100644
--- a/tools/include/nolibc/stdio.h
+++ b/tools/include/nolibc/stdio.h
@@ -50,7 +50,7 @@ static __attribute__((unused))
 FILE *fdopen(int fd, const char *mode __attribute__((unused)))
 {
 	if (fd < 0) {
-		SET_ERRNO(EBADF);
+		__nolibc_set_errno(EBADF);
 		return NULL;
 	}
 	return (FILE*)(intptr_t)~fd;
@@ -72,7 +72,7 @@ FILE *fopen(const char *pathname, const char *mode)
 		flags = O_WRONLY | O_CREAT | O_APPEND;
 		break;
 	default:
-		SET_ERRNO(EINVAL); return NULL;
+		__nolibc_set_errno(EINVAL); return NULL;
 	}
 
 	if (mode[1] == '+')
@@ -92,7 +92,7 @@ int fileno(FILE *stream)
 	intptr_t i = (intptr_t)stream;
 
 	if (i >= 0) {
-		SET_ERRNO(EBADF);
+		__nolibc_set_errno(EBADF);
 		return -1;
 	}
 	return ~i;
@@ -106,7 +106,7 @@ int fflush(FILE *stream)
 
 	/* NULL is valid here. */
 	if (i > 0) {
-		SET_ERRNO(EBADF);
+		__nolibc_set_errno(EBADF);
 		return -1;
 	}
 
@@ -121,7 +121,7 @@ int fclose(FILE *stream)
 	intptr_t i = (intptr_t)stream;
 
 	if (i >= 0) {
-		SET_ERRNO(EBADF);
+		__nolibc_set_errno(EBADF);
 		return -1;
 	}
 
@@ -903,7 +903,7 @@ int vsscanf(const char *str, const char *format, va_list args)
 			} else if (*format == 'p') {
 				*va_arg(args, void **) = (void *)strtoul(str, &endptr, 16);
 			} else {
-				SET_ERRNO(EILSEQ);
+				__nolibc_set_errno(EILSEQ);
 				goto done;
 			}
 
diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdlib.h
index cccb8922bde7..63024d383667 100644
--- a/tools/include/nolibc/stdlib.h
+++ b/tools/include/nolibc/stdlib.h
@@ -136,7 +136,7 @@ void *malloc(size_t len)
 	struct nolibc_heap *heap;
 
 	if (__builtin_expect(__builtin_add_overflow(len, sizeof(*heap), &len), 0)) {
-		SET_ERRNO(ENOMEM);
+		__nolibc_set_errno(ENOMEM);
 		return NULL;
 	}
 
@@ -155,7 +155,7 @@ void *calloc(size_t nmemb, size_t size)
 	size_t x;
 
 	if (__builtin_expect(__builtin_mul_overflow(size, nmemb, &x), 0)) {
-		SET_ERRNO(ENOMEM);
+		__nolibc_set_errno(ENOMEM);
 		return NULL;
 	}
 
@@ -447,7 +447,7 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 	char c;
 
 	if (base < 0 || base > 36) {
-		SET_ERRNO(EINVAL);
+		__nolibc_set_errno(EINVAL);
 		goto out;
 	}
 
@@ -503,7 +503,7 @@ uintmax_t __strtox(const char *nptr, char **endptr, int base, intmax_t lower_lim
 
 out:
 	if (overflow) {
-		SET_ERRNO(ERANGE);
+		__nolibc_set_errno(ERANGE);
 		val = limit;
 	}
 	if (endptr)
diff --git a/tools/include/nolibc/sys.h b/tools/include/nolibc/sys.h
index b63fa6c618c5..4ae7905ab552 100644
--- a/tools/include/nolibc/sys.h
+++ b/tools/include/nolibc/sys.h
@@ -40,9 +40,12 @@
 #define __sysret(arg)							\
 ({									\
 	__typeof__(arg) __sysret_arg = (arg);				\
-	(__sysret_arg < 0)                              /* error ? */	\
-		? (({ SET_ERRNO(-__sysret_arg); }), -1) /* ret -1 with errno = -arg */ \
-		: __sysret_arg;                         /* return original value */ \
+	/* error ? */							\
+	(__sysret_arg < 0)						\
+		/* return -1 with errno = -arg */			\
+		? (({ __nolibc_set_errno(-__sysret_arg); }), -1)	\
+		/* return original value */				\
+		: __sysret_arg;						\
 })
 
 /* Syscall ENOSYS helper: Avoids unused-parameter warnings, provides compile
@@ -111,7 +114,7 @@ int brk(void *addr)
 	void *ret = _sys_brk(addr);
 
 	if (!ret) {
-		SET_ERRNO(ENOMEM);
+		__nolibc_set_errno(ENOMEM);
 		return -1;
 	}
 	return 0;
@@ -126,7 +129,7 @@ void *sbrk(intptr_t inc)
 	if (ret && _sys_brk(ret + inc) == ret + inc)
 		return ret + inc;
 
-	SET_ERRNO(ENOMEM);
+	__nolibc_set_errno(ENOMEM);
 	return (void *)-1;
 }
 
diff --git a/tools/include/nolibc/sys/mman.h b/tools/include/nolibc/sys/mman.h
index 72bc1d43d1d4..e5eb42825783 100644
--- a/tools/include/nolibc/sys/mman.h
+++ b/tools/include/nolibc/sys/mman.h
@@ -37,7 +37,7 @@ void *mmap(void *addr, size_t length, int prot, int flags, int fd, off_t offset)
 	void *ret = _sys_mmap(addr, length, prot, flags, fd, offset);
 
 	if ((unsigned long)ret >= -4095UL) {
-		SET_ERRNO(-(long)ret);
+		__nolibc_set_errno(-(long)ret);
 		ret = MAP_FAILED;
 	}
 	return ret;
@@ -56,7 +56,7 @@ void *mremap(void *old_address, size_t old_size, size_t new_size, int flags, voi
 	void *ret = _sys_mremap(old_address, old_size, new_size, flags, new_address);
 
 	if ((unsigned long)ret >= -4095UL) {
-		SET_ERRNO(-(long)ret);
+		__nolibc_set_errno(-(long)ret);
 		ret = MAP_FAILED;
 	}
 	return ret;
diff --git a/tools/include/nolibc/sys/wait.h b/tools/include/nolibc/sys/wait.h
index 7a1feb2b66fc..7fb4b3fca013 100644
--- a/tools/include/nolibc/sys/wait.h
+++ b/tools/include/nolibc/sys/wait.h
@@ -41,7 +41,7 @@ pid_t waitpid(pid_t pid, int *status, int options)
 	pid_t id;
 
 	if (pid == INT_MIN) {
-		SET_ERRNO(ESRCH);
+		__nolibc_set_errno(ESRCH);
 		return -1;
 	} else if (pid < -1) {
 		idtype = P_PGID;
diff --git a/tools/include/nolibc/unistd.h b/tools/include/nolibc/unistd.h
index 939d4e05a55d..d78c73a9e5ca 100644
--- a/tools/include/nolibc/unistd.h
+++ b/tools/include/nolibc/unistd.h
@@ -94,7 +94,7 @@ char *getcwd(char *buf, size_t size)
 
 	/* Unlike other libc's we don't handle passing NULL for buf */
 	if (!buf || !size) {
-		SET_ERRNO(EINVAL);
+		__nolibc_set_errno(EINVAL);
 		return NULL;
 	}
 
@@ -109,7 +109,7 @@ char *getcwd(char *buf, size_t size)
 	 * This matches what musl is doing.
 	 */
 	if (ret == 0 || buf[0] != '/') {
-		SET_ERRNO(ENOENT);
+		__nolibc_set_errno(ENOENT);
 		return NULL;
 	}
 

---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20260831-nolibc-set-errno-6df408a688f9

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

