Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943482;
	b=ecudb2oYfLiGTbdq0mkswus3jXvGT0x7hkGoC3w49RwhIL0Yszxp1U8uqIYSzUkV0hoV
	 isj5bvz6NijDipcpJUcLEY033EWU5OTUBxBC62V396IbjT1UTPS1Y2Zpe6JXR80pE9mq6
	 GojWTY1SepGtvXkq1RRSFfqUnzzxtt6oJF2Orln3IzHfqo0WqvJgYYaumLERICzdVHQGR
	 /N3CSys+V+0xeMmOXWpup5ty0XFoAuyBWfuhZD+eF6pD7Iei0yI6KYbp8awSYHRPXAhqC
	 TfMjpDvElKC6+mIQCAm8/Pb9S6kx6OyzXiMEigUzBRVf4d6zMHMCObM2ebavK4E1plQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zdw01SlGl41W5vJDc18ePSFjPbGCSEMBn5iZcLFMH2c=;
	b=vlkRL4o8tI/3MHXm5D/GUPN5qsoAP8tXiiqrteYUmlGBLDHeQG2p26JJJA0W4DYUQGkg
	 lITceQGBrmd+T1EpXgBgOzBVRZ+KrXOrUEzDD16KFDy8r6CVfYhXb09/gWSfwCdDxUNKy
	 KjexdTlzAXex1/pgi3FZg9kYnTMn6nujaFv/6+t8l9wkhK5H5kbSU00J+GlfqZHNE2FV1
	 rGVhm11xFbprishkWeYj4aT62paJyf/7PJEAUhubRlLMOWHXUjP+gMzmH6hjaQ3kMKDtW
	 n8z5oI9d4lmupJ173f8TDqtdy/FS5hILqcjFH1MS5oXJl1bwvYhxRtjzYfzmG5n36dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J7Tnz4+Z;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F11F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F11F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J7Tnz4+Z
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b0d126f631so2919217b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796943481; x=1797548281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdw01SlGl41W5vJDc18ePSFjPbGCSEMBn5iZcLFMH2c=;
        b=J7Tnz4+Z1KfvWho1tHp4ymMFJZLABf3h4ka7TbmNDubO+XHhIPai0rUSaqxKzoPeyJ
         qldfQlpZojb+bxWr+8n6tb0YWwVnFZfndH3ktak9Q9315M6By/rZRK7ZE5Q/N39lqx5t
         k0Ls/8EQ12VmYf3v1L7mEWNOPNtQ30haf1uSkUSqbtRUY/BARiEtT2kn4X+P165RzBFG
         L9q/HwHH4LT6gS5HQc5ZACgA0sacVGQQsubU1qeA2SEYQwZUYPLt/JGUw3jLA60cXlQ8
         DlSJ8LXUnSUxy02s4AQkOn61PWzUqp6O/Md0JVg4T5hZH2Zb0U9jiOrriUxntyjCar9Z
         NVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943481; x=1797548281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdw01SlGl41W5vJDc18ePSFjPbGCSEMBn5iZcLFMH2c=;
        b=pUmqu8SNL0Tid+7PVRoc/aYShW9Xu9ZvOJcYNHfgY+YJgFVD+9g9KjEZUYqCzsXhoh
         SAyQXOJSC1M5mzGNxrrevvAnXor6AD9l9pU9cUkJFfRhY2xvTI6fCG+ngx4L/kk87IlG
         4vZC/KdanQy+3Q0gYnpoildUaeKbHO/AOpdHsnGzJTHzuEbP+Fzl/lpLULGam1Ik9gtH
         8w+L4zFX6Okeu35rc51TeCD3PW7WyEfjNQbA8z56ssol6GhnWKwzDvVkuYc6E0Z1G5JS
         6tyYNdTTBZKFJmThfGlNsxsLsODsWGC62J79Wbm0UKLuqW8i9ACvqBMoVdAzQUIs0yzp
         4WuQ==
X-Forwarded-Encrypted: i=1; AL+hErGeWxGtNd21edZ3NvdIgxWYSTykzPDsBgEwOTf/mdWL/+8CxEfSF8rOSfMQR6cm6R95CDKbhbkQmCqgakM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ct7aLFIBsdh7wUVXdPjKk8TEjWboxwQqNhzN9mZ+vUjjWTPpa
	KfKnALDvYl1XNcWyWKwjaY0uGNtNtZfeBHxgYkT0i3jZqG8i1BrNdxWBhCvIyWl31t0=
X-Gm-Gg: AZFdTZdITGj38Bnz6O3jxx+c1La/O+SiDuKPRDxzoYlWBLg8rGKUvhQ454NBouTcfZS
	pS/k1I4TYg52r4zXWh2ztGyvNxsRM8VkTAk/SY4mOhLsi4bej/zw1j3PUhb931lXMrAXko87ZPN
	vsZX9i1PO9JqFYjBvuPY0ai64Xg0QzPJqiImTyQrWeA2Ipp2AxBVIpNFabNUNbS5diKoB/4ZEGM
	I0awx60kX4cb49sGR6SO3Q4NMEsAueQn0KD5SGN3Ugg58KNWBHF96hY6hf9dFgzMTm37y+bzNkR
	SO2FSIWiFP8d5kGzmWcNrdJmzdA4Fjh3xP5YmWXkBYQ72PWseKR/cT5YVKuASO0hzGC8rTR4PMi
	ETObxW+8DpJHBY7rsfuQxmgSBvxRXBKBXXpnDTNK7UYaFjFCLmv+i8XRPeLmFhJiF+F2YWhOEgl
	6vk0TFxkuwVz0jrKGQLsVpSD0ihSnNMhJFh0+o+2UXiECaNEb7Ob5Z2dIE3D6k9SGU+3NqXry4H
	siaBzbhyUeuvSZ5Mai9cK9ubDqACNYqHpp6uuy5r7DJ0ZvfjSC7JQsHoiN0RFb9La/bxRPkh2NQ
	9vkC6wtJ4sJpIe+DrYLhap+a0vjbGpQ1s8kuC+uU8NdlrflXO3rlu6VW7isWtOIjloRkOydbIxT
	UJgxk0yFLLIpkn4xDo9ohNeNTKn9/sCjSQS9ZeWlqYhhVD1tH6qruqHT/7mV+OgHtjOD4i2ARcD
	XIcYK2rgfaUtVAhWHD
X-Received: by 2002:a05:690c:e3ca:b0:8b2:bb94:8cb2 with SMTP id 00721157ae682-8b75eac7ffbmr4120627b3.35.1796943480645;
        Thu, 10 Dec 2026 14:58:00 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm2465097b3.29.2026.12.10.14.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:57:59 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH] hfsplus: hold vh_mutex while deleting an unlinked file on last close
Date: Thu, 10 Dec 2026 14:57:54 -0800
Message-ID: <20261210225755.433842-1-slava@dubeyko.com>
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

When a regular file is unlinked while it is still open, hfsplus_unlink()
moves it to the hidden directory and sets S_DEAD. On the last close,
hfsplus_file_release() deletes its catalog record from the hidden
directory and calls hfsplus_delete_inode(), which decrements
sbi->file_count.

hfsplus_file_release() does this with only the inode lock held, while
every other update of file_count and of the hidden directory is made
under sbi->vh_mutex. The unlocked decrement races with the increments
and decrements done by create, link and unlink on other files, and
updates get lost. The hidden directory's entry count, which
hfsplus_delete_cat() decrements, can be lost the same way.

A test runs eight threads, each in its own directory, that create and
remove a file 20000 times. Half of the threads unlink the file while
it is open, the other half after closing it. No files are left at the
end, but after a clean unmount fsck.hfsplus reports:

  ** Checking volume information.
     Invalid volume file count
     (It should be 0 instead of 15)

It happened in all three runs, with 15, 16 and 7 instead of 0.

Take vh_mutex around the catalog delete and hfsplus_delete_inode(), as
hfsplus_unlink() does. The lock order, inode lock before vh_mutex, is
the same as in unlink, where the VFS holds the victim's inode lock.
With this change, five runs of the same test leave a clean volume, and
lockdep reports nothing.

Fixes: 7ac9fb9c2a50 ("hfsplus: add per-superblock lock for volume header updates")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfsplus/inode.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index 2274f782db70..a0d0167fb28d 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -282,7 +282,7 @@ static int hfsplus_file_open(struct inode *inode, struct file *file)
 
 static int hfsplus_file_release(struct inode *inode, struct file *file)
 {
-	struct super_block *sb = inode->i_sb;
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(inode->i_sb);
 
 	if (HFSPLUS_IS_RSRC(inode))
 		inode = HFSPLUS_I(inode)->rsrc_inode;
@@ -290,9 +290,15 @@ static int hfsplus_file_release(struct inode *inode, struct file *file)
 		inode_lock(inode);
 		hfsplus_file_truncate(inode);
 		if (inode->i_flags & S_DEAD) {
-			hfsplus_delete_cat(inode->i_ino,
-					   HFSPLUS_SB(sb)->hidden_dir, NULL);
+			/*
+			 * Deleting the catalog record changes the hidden
+			 * directory, and hfsplus_delete_inode() changes
+			 * file_count: both are protected by vh_mutex.
+			 */
+			mutex_lock(&sbi->vh_mutex);
+			hfsplus_delete_cat(inode->i_ino, sbi->hidden_dir, NULL);
 			hfsplus_delete_inode(inode);
+			mutex_unlock(&sbi->vh_mutex);
 		}
 		inode_unlock(inode);
 	}

base-commit: a3d51b7e9f42337f0a6e6df61e4961e0ebd5868d
-- 
2.53.0

