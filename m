Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547039;
	b=nop+IqNjroe6kYFrOuS5tFPx2bc+ZuwEWMuofq97kuakp9/8mJz6pSogyO8AmVaremBV
	 x6fxu35yXgs6srqqe/8x6ta9LYkoa6mZESEmV38BKgS3XEkoh3/JfGjaQQZz6GBFsDu5+
	 6LMsY0xdnqgrmqALTE/VvUzt/xVHcxltscZzncOSHWsfW12aVZ1UvKJc5wGRih8eS6OyT
	 tQ8B0KuH8rVtYvzM8njR3qLlUlQvanPaYUD0wwufAGrR6sKl7BV9cPVEjliUsGrpXbvEs
	 1/wVWMqIHoqltHC/wWAEEvkU8tM5uROwzA5/qrw/nD2+MEk+RQwk4Qs2CriiKjg5paQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iuWMRwbLUKPbXLz7Zn+4NmPNfBxGq2QIz0ODPThPPrw=;
	b=CWXKtV1QuTOcNk6aP8mdaLfc9+nEG3w+K/R8djfBlBcpn6J9EVAtmUCsiiXJqa7uZ7Ws
	 pnZKDPqbKv0KuWsUo+KDP3l9HyUHLA+1B2OPhJwR/TZ4rfTYa7f/w2wWJE3ukbazW9Xws
	 WwTO5oAY75L2sS+6keahyD54jNlZIPPT/B6M5ZqjiHtqTnxUesiQ2a33RAGHD5V8neV/5
	 sfZF3k+DvJ9aU4Yg2VWs9A2NWxnn0uiRkJAgJPcJi5RXhzKd641219yh/AYrnjfFWg9GH
	 3Kj2odjjmicOgLekNBo9WD/dpu/aO5XHoCZUndLvQdhZYRtd2aFK+Dek6NGSDmaNayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siBr98Pu;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362A2606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362A2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siBr98Pu
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f75588e101so5933425ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798547038; x=1799151838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuWMRwbLUKPbXLz7Zn+4NmPNfBxGq2QIz0ODPThPPrw=;
        b=siBr98PuKkA+Urd1lRSPSItiw5TmbGUQGz096s1iCKHeFbz2VfrW7gT0TExMFgUG69
         L58P+IOI1F+sV/TAVjKc5ABMQTiMfoWX5FGg9pbmxXOgQmlrY/ViGUi7B14rngchfDbS
         r5+mYS0UaTOvx+6eTgYVDn5nmtODTCDXCrMEdZdorLQSgQ17miEovbzYllKX2km2rmeA
         Xf8gmShKmFi1cxyZaS2+MYbKn/yjBrUfkF/GPMcDPGrOV4udD/YZaIfu6W7mbMKfFfkx
         PA3BvwwzM9izkvyd+/5IX00KWQMtHN9hYZ1h2AiysNBm4Shb6tzY2O0vVZB7fe3L2X+j
         M93A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547038; x=1799151838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iuWMRwbLUKPbXLz7Zn+4NmPNfBxGq2QIz0ODPThPPrw=;
        b=M/3JNrdE+HUBNB0RBCAqzYiXuGFRnSPVCwY2E4boIQS7eCzkGp5u1DH6ANOgv0PEp0
         Cebp2zqctdZ7f/uhoiJQryeLsaIu0XEg9pie7jw8VcYkWDXzejRUatv+VXsGGt8gsTUQ
         503EQQ8J9FDKrwSgdYSq5t3mYnzozS0+XiHuZJA26+X7mT3DjabGD82yqKda4kuyPzWv
         Zh6KfCPY+oMWeSK3bur68PPjer8gqxXocilbUn1+5leh8o6cR4cNQu1596XC0wJysf35
         IvcN2+x36yO6c7t5nY/MWyWV+foqXQV3j0cVOXWcyssB3TjQB8YDBhlgOM7MBJzYVhdE
         IDuA==
X-Forwarded-Encrypted: i=1; AL+hErFgUntK1xy7ACOBjrzP2/hLK/yGqVikLVAxHsq3JlR90zLdYxuo1mRZoF7nCHmzavH1ABGHslzsb+H1HIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/v8ADjxl8kj74n6xGrCrZ7Gkdqbl4R5wZngV9+D14t6ys+Wqy
	Zdf2S+JZh42wVwmSy661oDL9pEfroI91kkLEXgYesNkE6weM2pQGHvgd
X-Gm-Gg: AZFdTZe8wuv1fFlu6nyJkBaxdCyvfIVWJy/lHnyhnpxLt+rebDWhgHx1FZLwOv+bNQX
	kU8G0wvjDC3lRiuHFHM42LTTXV/JcTefyEzhjG0NDZE0nWzUCTgWIJK+XmZCY1xl2/M4GsSCfE2
	HiPbDzPwfwkrMTSy5GMNiWGi+ByccyH85vkZ6nmy7bMPXL/+Of+vzSJJXP8zUdnskRiJjJyBg+v
	RQWu9fa855dFiEs51hiE9GmMbVL8g4iBPqY86WcbVq1YzZNKnpzJIU/01TZwNmjn4sxAB1ov/RC
	8Y/DQ6QBJuCEaD/v0ufCdNJrISJDdUllinAce4X0/QQ+73kzBsSOqfXh/7YOzOi+ZuS8khRiGRI
	fdhFUtUa6UYZVhhrFL/0tu3MLM6Hup7Sq8Giptw2ODcODQMDgi0FL2QjKhcjzz2QRBwnPUVCWB8
	20SzIxiot4XWOHHlrQo/OX4eovjoRAgrmqedU/Wz3S9zVrjvwlrj6LRTLeI6q5Xqt2A2Mv2Yc91
	FhyJcbAsN+D2nmbVGMtyI01uwmX+iO9b62SAl/FMTzE63AdYN6uayJ5FF1qmqz06DoOLf3rsr8S
	4uXmTBqSTBIQYoXXOoI4nPlm0d7KIBpWu8CaZK0eo+5A7xnkZ4SFyQO8ROV2nYkVkdqdzL0=
X-Received: by 2002:a17:902:e5c4:b0:2f7:6c4b:e07e with SMTP id d9443c01a7336-2f771d4e23amr297645535ad.1.1798547038314;
        Tue, 29 Dec 2026 04:23:58 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm206009705ad.59.2026.12.29.04.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:23:57 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Tyler Hicks <code@tyhicks.com>
Cc: ecryptfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] ecryptfs: three truncate paths never notify the lower file, set-user-ID survives truncate(2)
Date: Tue, 29 Dec 2026 12:23:54 +0000
Message-ID: <20261229202353.1038675525-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

truncate(2) to the current size of an eCryptfs file leaves the
set-user-ID bit set and mtime/ctime unchanged, on both the eCryptfs file
and the underlying lower file. Growing truncates and shrinks that stay
inside one lower extent are affected in the same way in the code, but
for those two the internal ecryptfs_write() masks it (see below).

Commit e836ec1819b0 ("ecryptfs: keep the lower iattr contained in
truncate_upper") split ecryptfs_setattr() into an ATTR_SIZE branch that
delegates to __ecryptfs_truncate() and an else branch that notifies the
lower file. __ecryptfs_truncate() only calls notify_change() under its
set_size: label, but three paths return before it:

  - size unchanged:  if (ia->ia_size == i_size) return 0;
  - growing:         rc = ecryptfs_write(...); goto out;
  - same-extent shrink: if (lower_size_after >= lower_size_before)
                          goto out;

truncate(2) arrives via do_truncate() with ATTR_SIZE and -- for a caller
that may not keep the bits -- ATTR_KILL_SUID/ATTR_KILL_SGID|ATTR_FORCE
(setattr_should_drop_suidgid() returns nothing for CAP_FSETID, so a
root truncate never clears the suid bit on any filesystem; the visible
case is an unprivileged owner). On those three paths nothing of that
reaches the lower inode, and the fsstack_copy_attr_all() at the end of
ecryptfs_setattr() copies the untouched lower attributes back over the
upper inode. stat() on a mode 04755 file owned by uid 1000 after
truncate(path, st_size):

  mode 04755 -> 04755, mtime/ctime bit-for-bit unchanged   (buggy)
  mode 0755, mtime/ctime moved                             (expected)

The lower file keeps the stale attributes too, since it is never
notified. Note the timestamps: truncate(2) does not even put
ATTR_MTIME|ATTR_CTIME in the iattr (vfs_truncate() passes time_attrs=0
to do_truncate(), only ftruncate/O_TRUNC pass them); a plain filesystem
moves the times in its own ATTR_SIZE handling, which eCryptfs emulates
only by mirroring the lower inode.

Only the size-unchanged path is fully user-visible: the growing and
same-extent-shrink paths also skip the notify, but the ecryptfs_write()
calls they perform go through kernel_write() on the lower file, and the
lower filesystem's write path (file_remove_privs() +
file_update_time()) incidentally clears the bit and moves the
timestamps there.

Reproducer
==========

Mount eCryptfs over an ext4 directory, create a set-user-ID file owned
by an unprivileged user, truncate(2) it to its current size, then
stat() it. My reproducer sets up the passphrase auth tok with
add_key(2) (no ecryptfs-utils needed), runs the truncates as uid 1000
and prints upper/lower stat() before and after each of the three
operations plus plain-ext4 controls; happy to post it.

Suggested fix
=============

Make every exit of __ecryptfs_truncate() notify the lower file, and
none of them with a size. lower_ia is prepared once, right after
ecryptfs_iattr_to_lower(): ATTR_SIZE cleared, ATTR_MTIME|ATTR_CTIME
added (truncate(2) does not carry the time bits, and a plain filesystem
moves them in its own ATTR_SIZE handling, which eCryptfs emulates only
by mirroring the lower inode). The three exits that change nothing on
the lower file call notify_change() themselves -- the size-unchanged one
returns before ecryptfs_get_lower_file() and so must not run the out:
block's put -- and the path that really changes the lower size keeps
setting ATTR_SIZE under set_size: as before.

With this applied, the same-size truncate produces the same mode bits
and timestamps on the lower file as the plain-ext4 control, and the
upper file follows through fsstack_copy_attr_all(); growing and
same-extent truncates leave the data and the lower file's size intact
(the reproducer checks both).

One pitfall for whoever writes the real patch: do not route the two
other early exits through set_size:. With ATTR_SIZE cleared before, it
is set again there, with the upper file's size, which truncates the
lower file and cuts the eCryptfs header off. My first attempt did
exactly that and looked right in stat(); only a data check caught it.

Tested on c44104f3642d (v7.4-rc3-803). The three early exits are the same
on master ec4bfec84a86 (2026-12-29); the freeze-protection series merged
as d3e6ab68a5c3 only wraps the existing notify calls in
ecryptfs_notify_change() and does not touch them, so the diff below
needs that call on master. It also overlaps with the growing and
same-extent bodies that "ecryptfs: remove the remaining struct page
usage" (v3, 2026-11-16) rewrites.

I can send the reproducer and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: e836ec1819b0 ("ecryptfs: keep the lower iattr contained in truncate_upper")
---
 fs/ecryptfs/inode.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)



diff --git a/fs/ecryptfs/inode.c b/fs/ecryptfs/inode.c
index 48e5209..6a36019 100644
--- a/fs/ecryptfs/inode.c
+++ b/fs/ecryptfs/inode.c
@@ -744,8 +744,18 @@ static int __ecryptfs_truncate(struct dentry *dentry, const struct iattr *ia)
 
 	ecryptfs_iattr_to_lower(&lower_ia, ia);
 
+	/*
+	 * truncate(2) comes down with ATTR_SIZE only, while a plain
+	 * filesystem still drops set-user-ID and moves mtime/ctime for it.
+	 * eCryptfs mirrors the lower inode, so the lower file has to be told
+	 * about the times explicitly. The lower size is handled separately,
+	 * on the paths that change it.
+	 */
+	lower_ia.ia_valid &= ~ATTR_SIZE;
+	lower_ia.ia_valid |= ATTR_MTIME | ATTR_CTIME;
+
 	if (unlikely((ia->ia_size == i_size)))
-		return 0;
+		goto notify_lower;
 
 	crypt_stat = &ecryptfs_inode_to_private(inode)->crypt_stat;
 	lower_size_before_truncate =
@@ -778,7 +788,9 @@ static int __ecryptfs_truncate(struct dentry *dentry, const struct iattr *ia)
 		 * new end of the file.
 		 */
 		rc = ecryptfs_write(inode, zero, ia->ia_size - 1, 1);
-		goto out;
+		if (rc)
+			goto out;
+		goto notify_lower_put;
 	}
 
 	if (!(crypt_stat->flags & ECRYPTFS_ENCRYPTED)) {
@@ -815,17 +827,25 @@ static int __ecryptfs_truncate(struct dentry *dentry, const struct iattr *ia)
 	 * need to reduce the size of the lower file.
 	 */
 	if (lower_size_after_truncate >= lower_size_before_truncate)
-		goto out;
+		goto notify_lower_put;
 
 	lower_ia.ia_size = lower_size_after_truncate;
 set_size:
 	lower_ia.ia_valid |= ATTR_SIZE;
+notify_lower_put:
 	inode_lock(d_inode(lower_dentry));
 	rc = notify_change(&nop_mnt_idmap, lower_dentry, &lower_ia, NULL);
 	inode_unlock(d_inode(lower_dentry));
 out:
 	ecryptfs_put_lower_file(inode);
 	return rc;
+
+notify_lower:
+	/* No lower file reference is held on this path. */
+	inode_lock(d_inode(lower_dentry));
+	rc = notify_change(&nop_mnt_idmap, lower_dentry, &lower_ia, NULL);
+	inode_unlock(d_inode(lower_dentry));
+	return rc;
 }
 
 /**
