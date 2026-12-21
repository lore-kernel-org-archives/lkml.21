Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864922;
	b=uztV8pFyc6syFxNoU5Aeis+agvvbO+XeIfk1CpzBgj9iR2vE7jv2ztO3I7dizuyeH0tX
	 6A8t8m/7rsaTj2unFCeJQTPFtz04Wwkg8586NRrrICdmwdv8OsonsKAMUVxWYLG2JUyu8
	 LKQm7h2DScAVdkbGpiXguaxqVcV1+bsbe0UWARymceyTL8qVpN9qQZAAzgXpLaiHLJWny
	 5Rm+5m2G7Q/a1W7tDb5cJzr6G81k6MNgQT7hjHbw98KETn3PBsMM96IrRXAQ/aVWTexrt
	 RQjtHsa4xRehlxxvqbmZeurvbC1uIf41u92OQACJvjuFKAgcR6J2IqFfG/qHHH+Mj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
	b=tiLRT/AHLvkljXXrooY2+0bHMwkxQ+5wZB5Lhw2YfeWScPGWMUAhhRyCqKTImF6NuaOP
	 qXtI4cae/3svBpJkVJ6wPXMpdGNyIlgHGgFMg+C0PQaRDmE47tvn/Rnl/F9gjyjaOHNSo
	 gAGDTZK8Af+ymR1H5eEj1nBk5zo6nOQDpLiG9yXyOXoID/HzKqawdG5naLtgDKPb/azfH
	 TsBIfZoGnKwRZWdZ/J+2/BVERrNhQdWbvRk+3RvjXNvfLvRxB08I3DSX8Y13Ix5kEb6kR
	 6KBwACkB34HP96LivmmhFYQ0yAUyEE0xZZvUnEfWmR9W2c8uZytLp9JccObm/FIfYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtMZzEkD;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE88606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtMZzEkD
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so1385467a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864921; x=1798469721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=qtMZzEkDarL0aY+oyYoJFQNOX76sm9hAZxSCL0oReqq59ZUZp4wJorVlYgeb6LgBGk
         ZY0ny5y3n5JteCJcJUihcnbf7S+vuEpBEzgOoSIEdJO3pC3qrtcoOWnygNJUnOHjiDX3
         D7U8ksAIwGgYUSml6ZNfFw/xncEq25yhbNBCCzfovIQ6hsN3ZfYyB/oEH+LF6tr0ou3z
         OeBiTpQ3gq14yFtDNVRgroix0qx+LcQS/nGFJVfQMI07qa54ySoUEAy1ahCVteKOj/2N
         FK8okqi71QgZC5Wr9nj5L0rzAuFbPSzxpdZkwthsW3oM7rOWQzMbhJbR818sJqPfpBpW
         mGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864921; x=1798469721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=xoR35mHJzt2tOKHjeFPycqJzHc+R2sw0yVKd6Mzj7Hdr+UOtlv0mM2UemNu4ZFBMoL
         v4huhxMGwcbbAjhkjghmeU/evn8kBHzWAy73DOjKbAHvbTLqT9YXC7wIzwABZ8LgRxSI
         Erw5gXxewK8o4kJpPT2NzspAV+SQDKCuwyYNkEONqsvVNZeRPcSaQAZDvp2HTwJmKeKA
         BjCiZCFEdmpFBqA9VURu29RXIGtdI7A0lLjjNmxF6qfqKACIw7kbGwMFF47MM3iZFDTU
         Dwgly2X4f6IWpAQAgPuJhDrteg8Db8aXrpUxNULjtWbEdnFTmUPFLQUt9XBRc5+5mIDp
         AnlQ==
X-Forwarded-Encrypted: i=1; AL+hErEejYajLXdjhCc5mb6IMuIkHpg6AsRiVYro2FpzhJ7FPE6L9SdCVnhj8ng/plnlgruqADdm+u9X61ATAow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbkOfq4uqtvxyAESnvH3qgxb5MSGoQ6vB5qkJ6GCtrZldadgSG
	uJe7mM+rLVbqbVHnronrBHWhydrfylXg/CVV1GvSrDs+H6FWb4B1MU/+
X-Gm-Gg: AZFdTZefmvAbH+y0m82E+Z0s7kMw3QznyYKlsPDrT71/REbNZ8VsXFgVj3mIKVUgDyd
	TCbmLHtzAnMba+Hbj+K9SaO8R4aImWDizDVx+XRRSR+hx7p5govcxjY4lcArMtp4Ro2Ip8P4nHz
	6776F4TfcZBJ5OEEht/LOzXhmgteiijoiVcotJE6ryhtYdHyao4lFtIuRGzpGRG2qhLdSL7x+G/
	u3AMQwC3Q/kaDlb4cgs3yBHjuhGPRzoNXKdWmUIaTM+z0/apICsllktrMtfaoMQyLIvq06QbO0x
	CXce7j956dHI8Uxn9lenrezcB25nTL4DZc2FjRNKI8WiYcGm4mUBB+Ge9Z97ewOtYG43K64AfGL
	L68NFKhVbvXrv4ZrCzPQiCybT817Dv12yi7hyuK276RgFyFsZDfADN9RNfiJQ0qzCDa9kxjFjRT
	XA+M5Ti7eBSuaRp3e51H6o7UacRhbfHQSbVLHpNUd9P/JV1Blj7tDDSx3tBmKrLK759qB+hqAiV
	kHIx3r8RTjha3naE804mMQeI7bxDD659uvo21dvnHTFkywMAxQzHxFLy5m+elckBx6diOdOooap
	er5JzI6lCNnqolceWnSDMJUqS9zRaWiS/zvIjxECxSp+mtVHKytVxz3Wr7oHxIlPOdwbTt1996G
	GSaPWZqHqZjS9taMWaImecxNk/v79TChGvNVUw7jl7nG4Tc6bN05HAeNBci0q1UG9B9CM2EviQ3
	/6uHeRWnY6yDJI/s3DU29RHGwmgEAQmiImHqT3bBDOAxLdoirK2u4/lvci6rYlMzqHNGD/Z7VBw
	z0G6Hjal9LESXfDK08Nc+Kh
X-Received: by 2002:a05:6402:c710:10b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6ce6439d2d2mr2513984a12.39.1797864920590;
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm1972654a12.24.2026.12.21.06.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Mon, 21 Dec 2026 15:55:14 +0100
Message-ID: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When a user writes a file path to a configfs attribute (such as the
lun.0/file attribute of the USB mass storage gadget) and the path resolves
to the same configfs filesystem, lockdep reports a recursive acquisition of
the sb_writers lock on the same superblock. Because configfs attributes are
regular files, vfs_write() acquires sb_writers via file_start_write() for
the configfs superblock before invoking the store handler. The call chain
vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
on the same superblock. Because configfs and sysfs cannot be frozen, this
report is a lockdep violation rather than an actual hang.

Fix this in fsg_lun_open() by resolving the filename up front with
kern_path() and validating that the target inode is a regular file or block
device before opening it. The resolved path is then opened with
file_open_root() instead of filp_open() and released with path_put(). The
type check of the opened file is kept as before.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4251108e5109 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 	struct file			*filp = NULL;
 	int				rc = -EINVAL;
 	struct inode			*inode = NULL;
+	struct path			path;
 	loff_t				size;
 	loff_t				num_sectors;
 	loff_t				min_sectors;
 	unsigned int			blkbits;
 	unsigned int			blksize;
+	int				err;
+
+	err = kern_path(filename, LOOKUP_FOLLOW, &path);
+	if (err) {
+		LINFO(curlun, "unable to open backing file: %s\n", filename);
+		return err;
+	}
+
+	inode = d_backing_inode(path.dentry);
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
+		LINFO(curlun, "invalid file type: %s\n", filename);
+		path_put(&path);
+		return -EINVAL;
+	}
 
 	/* R/W if we can, R/O if we must */
 	ro = curlun->initially_ro;
 	if (!ro) {
-		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
 		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
 			ro = 1;
 	}
 	if (ro)
-		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
+	path_put(&path);
 	if (IS_ERR(filp)) {
 		LINFO(curlun, "unable to open backing file: %s\n", filename);
 		return PTR_ERR(filp);

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.53.0

