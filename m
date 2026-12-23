Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039833;
	b=Ojsuk/KoNr88ruocgqyXgEkmXUzqzHNFWBvpS028KyTrKczGs2jDNLbYBP8Os7BmR+rX
	 Q/zFUmTGrEsHPjXsB0PYpb5KcwAYwazMk9NcZBQH6KOx9WFXnGGmsK2DmsnEv6N/7mcMC
	 nO3QBHy3xZg9E/gWiWWxeVmXModFn2smTty+73jm1CXIpx2+Gn9HxCaRtRnzNUzhBLZCD
	 NClPYaI4O8Q6edYidwmJFn15+dYbxX4VmSQX2KWRA+j8F4ssIZCEN4jQ4Uof51KmFkwKG
	 ix18tUYBXCLgQxCfKdJX8xvJqGdghq/E3qj+zlJLXCAdeJOStZXoc134tnXFldq7R0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039833;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nXtKU0hUjwUUcs9+B8rlT4DUcEo1O0wgvMdS87pDjjg=;
	b=XlxXoHvaRYdMvNWL5hJxO/skXyNt3g31bionnAML64rll5OLeNbXlas/j+0F7c9p8TJ7
	 K2OQYUsVJsDLo9GkIw8shmDye329yWQIjgMU2PtQdw00kppZmHL1ZMOe8xJi5akG1gN7w
	 6a58BxX7KjXDjVpboj6UoiXTyHM07k6ZUjohH23a7zm+1rbR426QWO1kDeRn0/EakZKw3
	 uJBhd+LdPPhZEpi/Af9aYwG8Ysv7B2KIFwFyUSCbO3UlrvPOcqlOHJXFq47icMnNLN3G0
	 7+/6BEfYuxHryTn2U4Qa4eh+zHmTYROY/2Hsf8mE2/xC0OLk/lJnVjPG5eQmcKVxnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/0aNNzp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E706606A333;
	Wed, 23 Dec 2026 15:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/0aNNzp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859961F000D9;
	Wed, 23 Dec 2026 15:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039833;
	bh=nXtKU0hUjwUUcs9+B8rlT4DUcEo1O0wgvMdS87pDjjg=;
	h=From:To:Subject:Date;
	b=c/0aNNzpTS/c+qzHfNW2A76VpyDLaJEIfj0b1QEQOjYS8hnMFfXyfk01Gwd/6fcUt
	 0R7D3NoDvrWzEbeE2uPOi34ZBOdHtgu5AzXb9lBhp23tQSIXkm9D1FOawLuOcDSZ1M
	 6R/hkFt7V2JA/uEAiUVPTMBAUDvURVbanBUvZ4d1EaKD2qMHDXquxtvKW3mnhriWTr
	 S1+YwHSBPWM/wycjbNm2mx9rsOsX8E7oRS3FSR0gTSV7+PikcByimZRuEQ64xnYOV0
	 4lVYn+WeCAbJtEixvskZcCI8BwE4hNAau9/i62ckx/FgeZXtuG/V5w/otyUINnS5wk
	 voazFWCdoUzOA==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	pratyush@kernel.org,
	tatashin@kernel.org,
	liveupdate@lists.linux.dev
Subject: [PATCH] mm/memfd_luo: snapshot the file position only at freeze time
Date: Wed, 23 Dec 2026 10:30:29 -0500
Message-ID: <20261223153030.2289743-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
KCSAN confirmed races with concurrent lseek() in both
memfd_luo_preserve() and memfd_luo_freeze().

Drop the redundant snapshot in memfd_luo_preserve(), since
memfd_luo_freeze() always saves the position before handover.

Userspace can still access the memfd during freeze. Taking f_pos_lock
would not exclude all position updates, as sendfile(), splice() and
copy_file_range() can update f_pos without taking that lock. Waiting
for the lock could also stall kexec behind an ongoing I/O operation.

Use data_race(READ_ONCE()) to take a best-effort snapshot without
blocking or failing the update. Userspace must quiesce operations
that change the file position before freeze if it needs an exact
offset.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/memfd_luo.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..82932e610192 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -84,6 +84,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/bits.h>
+#include <linux/compiler.h>
 #include <linux/err.h>
 #include <linux/file.h>
 #include <linux/io.h>
@@ -387,7 +388,6 @@ static int memfd_luo_preserve(struct liveupdate_file_op_args *args)
 		goto err_free_ser;
 	}
 
-	ser->pos = args->file->f_pos;
 	inode_size = i_size_read(inode);
 
 	ser->size = inode_size;
@@ -423,11 +423,8 @@ static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
 
 	ser = phys_to_virt(args->serialized_data);
 
-	/*
-	 * The pos might have changed since prepare. Everything else stays the
-	 * same.
-	 */
-	ser->pos = args->file->f_pos;
+	/* Userspace must quiesce f_pos updates for an exact snapshot. */
+	ser->pos = data_race(READ_ONCE(args->file->f_pos));
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

