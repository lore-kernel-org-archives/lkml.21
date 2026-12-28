Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495134;
	b=F1R0vU61fnRT4madEwm3i1za5LTj8henfQrjJcb8Vow50+G3MMbiKsPvf7/iIOaswMCz
	 aNar1dgP8SvOyG+p2+pee59b5CN9ZTRrz4hc/P6VITGXUbAlj6S+ymqDWwE2kTgdkNS5o
	 D/AATFtxmbuvabkbkle2u4ElP9Zdm9CgFCk+0O9iaqsjpe9A1cgUrMV1obU2RrzkN+u3u
	 iRje5py7JT9NqWs/7R7FEwwLE8HP/8cpF9q60GlH6SsLFd+MuSMUUodfOT+OxTz8TfRVm
	 o6vJhfajbup4hUCTbuR/c1N/d7M6htRMuYhNS97S6spDfDkLrHf+CQ+yZSTYvQFvIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6NQi9LOPxbXAde5IpSDfg2rNFjT6WV7KP+/4nVXIelk=;
	b=XJBCK4/GmxdSAbyNnT+lN+O6OKFD9Q5ZhCiH5CwYSj053NMyDm9eKNlUL/5lWkpmDUdb
	 7DXtNB/y5BkCWlmCMsG4FbRiWDk3ROdL66+sGRYkSR8fKhoFQzV95hxatT+MET9TUvM/A
	 iFmmVUZs61MMEfzm3ywJRvydsqVJvfORtPAA1ORXoFgnPChG9+TycGPJKAbmWky5xgdwv
	 COdijF6e4ImPM8m+I+wsNw8PGPf8wBqxqCVIqxkHxgQa9MMPZXuK36c2U/zKw/dUDroH1
	 3RSk6a8oUBEK+j/CwXATzNHVLZfdEGZJ383HtqNnHEUNw8IjIweF9xheffyi0jj5O6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgrcmEpQ;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808FF606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgrcmEpQ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86649c36fa0so5242727a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798495133; x=1799099933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NQi9LOPxbXAde5IpSDfg2rNFjT6WV7KP+/4nVXIelk=;
        b=qgrcmEpQiYfnJrcznVuNrC4JYmsukLGrmBhAurYfSsjQZx2Mcsi0Mpe6efyMERWKTC
         +ZsYu4WjYsVuKN+WWnrG0udYMLOs+0fBN4DXtlF1D+Wlyl6xOOyA+VLv0WTd1hPL4vYQ
         8iMFYlwcYYj0djJBOhtKtFCWEtnw/48DPWmlRjkSNI2g8F+3YOZH3i3EyC2vXehZO6Dk
         QgrY/F2HaTELI5z1IKruijhH82y43UVl/foXVGJW/XiKC3GLyy+S26x51EkEtl1AWJTv
         sj9zrqupJiYx7cSxA3cUD5pxjwadMScyTxTEygNjR2wz4CqXOIp2AqX5waaozxUJ8GMG
         91dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495133; x=1799099933;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NQi9LOPxbXAde5IpSDfg2rNFjT6WV7KP+/4nVXIelk=;
        b=hvvJ9Jbc6wFZajxIAG9OXh6gLclEpsH2PdYOSSPyQ/SMxq10Xt943r3vyi2JlCEW79
         kGCK7u9ri/7QA4ry1iQqlUVm5F5Lv2ebful0420mVgyRUc1ltdQxSgHfSwl4vaKzTZvq
         qBwvwz8Jv3oZugg+kVCIgtEGRYKKr2YNoNKm0rOVz5Vn3tSPOQHNhoWwNJ3bik0wMfTE
         kUdyW29oNbUU+wxazEoBwK0Y/zbB7dlm7q/fW45jO03mE1nS1ujQZpt9efskTRVO6Z/C
         4RNyCMwaez4lDRTEhdc0YFO4YZme9Gx3GZDPWixPhTK4TT7Hl1wFRKVscSKan6VLqjcF
         CzXg==
X-Forwarded-Encrypted: i=1; AL+hErGvNFa9MaTTSjPw6lh9zIazPLR+st+AlLDL9OzOc6EgNSFCa2jkY+loTDsC0R1WP8i1wxk16nsh3mWdBdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZy3hh3riIObihq5x7EfDYaChEIjs6s4FKsTmLUOy1hQWqeeSK
	BNkzI3VgLcvBBWRV/X+SvTv5O/DeWiX0564vw55AC+pkYcsKZgr/H551
X-Gm-Gg: AZFdTZdcUcJvVILKgFG9o1cDRWU7qt1aVrccrR+oeSKRVkl6CSNDImVqetVmZB2naIv
	zlhHjp+4jfeG0145ae/FId93DxzWTTaTCjXD36aZ7Ug1Mfk/+AVE0TiUjgjC3K8UOGkH6aJs9kv
	1ql0oRodlKeD7+t0oNh9tlTq0BAp6zYB2eFj8yX1j66LIbtHcfh6DPMq0lsjKWNOHMxNa37sAlo
	mYScw+RTvcMT8XWweplSXxZ8duS1NUxVNn6NRQUk9AqupYXHOpcnpccM8OFdIov/rwwEhtDia4n
	aIo20HhJdCj7ALp4vq3Di+DXyDId/UqicIuwVLDRSSvXp5vGdxQMOGTKHR6Y8D4vAsUe3J/i9Up
	SFv33I2hJDXKNzfm1a3CKasYWfzvF/khtMRtLkskxeiGuogdYGBaszie4j1dpAzlDj8VjzyaHgb
	vD+HFHwnFtJMiQ+27lFvd6ChviAWAHzFz/50WZEF5roigCquTMjpP3Ajd1w7tROxc2dM/xVvn+r
	XTNJa8ia9EhGSTnSN/7+oudkMaE52W4IuPyn8DFYLr/NnuUKFCKxSjctOky5Tp+5A4LrKrFQqjt
	ReesUUAEbuLyYuOi2T705WZFG6DXWWlcnAqN5alf3g3O91WhuTQB6OTrPJIq5J6lc09G6es1AF3
	KCFewdzEtaLYc+GnyLis7LHJKFqxfgc0d4tCXbcGpUcx7Wtq9TfvD75RPSRSZK6QCimYaLQ==
X-Received: by 2002:a05:6830:6414:b0:866:5912:bee with SMTP id 46e09a7af769-8667b3f1e9fmr14857604a34.19.1798495133457;
        Mon, 28 Dec 2026 13:58:53 -0800 (PST)
Received: from localhost.localdomain ([2605:59c0:aa3a:da08:c107:e8cc:b58e:1bdb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665512736dsm26291259a34.22.2026.12.28.13.58.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 13:58:53 -0800 (PST)
From: Cole Zill <coleazill@gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com,
	Cole Zill <coleazill@gmail.com>
Subject: [PATCH v2] nilfs2: fix link count warning in nilfs_rename()
Date: Mon, 28 Dec 2026 15:58:46 -0600
Message-ID: <20261228215846.69192-1-coleazill@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When nilfs_rename() overwrites an existing target inode, it calls
drop_nlink(new_inode) without checking new_inode->i_nlink. On a volume
mounted synchronously (MS_SYNCHRONOUS | MS_DIRSYNC), if an earlier
nilfs_rename() fails in nilfs_transaction_commit() (for example when a
fatal signal causes nilfs_segctor_sync() to return -EINTR),
new_inode->i_nlink has already been dropped to 0 in memory while
vfs_rename() skips d_move(), so the target dentry still points to the
same inode. A subsequent rename over that target then enters
nilfs_rename() with new_inode->i_nlink == 0, triggering
WARN_ON(inode->i_nlink == 0) in drop_nlink() and underflowing i_nlink.

A corrupted filesystem image where the target inode already has an
inconsistent link count (0 for a non-directory, or less than 2 for an
empty directory) can hit the same warning and underflow.

Follow the same pattern as nilfs_rmdir() for directory targets by
warning with nilfs_warn() when new_inode->i_nlink != 2 and using
clear_nlink(new_inode). For non-directory targets, warn with
nilfs_warn() and skip drop_nlink() when new_inode->i_nlink is 0.
Note that this is hardening to avoid the warning and link-count
underflow; fully resolving the in-memory inode and dentry cache
inconsistency after a failed synchronous rename is a larger change.

Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dab3cb93879bd14d4b65
Fixes: d25006523d0b ("nilfs2: pathname operations")
Signed-off-by: Cole Zill <coleazill@gmail.com>
---
Changes in v2:
- Also check new_inode->i_nlink == 0 for non-directory targets and warn
  instead of calling drop_nlink(), as suggested by Viacheslav Dubeyko.
- Rework the commit message to describe the failed synchronous rename
  race as the primary trigger and note that this change is hardening.

Link: https://lore.kernel.org/linux-nilfs/20261226210502.37797-1-coleazill@gmail.com/ [v1]
 fs/nilfs2/namei.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
index 4a65f37533..278e89235e 100644
--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -419,9 +419,20 @@ static int nilfs_rename(const struct mnt_idmap *idmap,
 			goto out_dir;
 		nilfs_mark_inode_dirty(new_dir);
 		inode_set_ctime_current(new_inode);
-		if (old_is_dir)
+		if (old_is_dir) {
+			if (unlikely(new_inode->i_nlink != 2))
+				nilfs_warn(new_dir->i_sb,
+					   "inconsistent empty directory link count %u (ino=%llu)",
+					   new_inode->i_nlink,
+					   (unsigned long long)new_inode->i_ino);
+			clear_nlink(new_inode);
+		} else if (unlikely(!new_inode->i_nlink)) {
+			nilfs_warn(new_dir->i_sb,
+				   "renaming over nonexistent file (ino=%llu)",
+				   (unsigned long long)new_inode->i_ino);
+		} else {
 			drop_nlink(new_inode);
-		drop_nlink(new_inode);
+		}
 		nilfs_mark_inode_dirty(new_inode);
 	} else {
 		err = nilfs_add_link(new_dentry, old_inode);
-- 
2.54.0 (Apple Git-157)

