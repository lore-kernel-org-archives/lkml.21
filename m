Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890111;
	b=BiZGWYKCFB7cL7gyUNn7I15V1YkOWsock22fBlKvgjGo1TwC+8MkJ/IvE2ZRoRhKvrxq
	 85eTsCAwxYchoExwqsiDf3mYSzTS+S7WhJG6euv1Itw8HWsjoQAYPDyWHkFeVNMtFqw5F
	 mJD0g8K5CKp6KX0AZQiSwDWqMfu9OtkPrhtM5uqOw3pG4Tmz1XLx8awzKHBuzty0hlziB
	 TAkclgmRRK9gcYhAvH+7z2w03FYbfm6t1gWBZ0xXRaQ4s0LGJ0Mtus2oNsC9ZI5dbZtsv
	 OSCSCtvXLR1nsn/F0gkPOwe3BdnNAknL2BDPo+gmUydHGuyf4vjXlO7vsanT02Outyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=;
	b=BdgBUnmGx1caGSKmBs9UPYGf2mO4Jyli6p2fANJOoCQ3QO00p4ef/YGxyA3m4KZxUsDJ
	 lYKcpaUvs4AmD7ElQnRmgGO9FlVJKSpueWo/faUMM2SBNtcK0o3+zj2ItUyF4vXRRY83D
	 QE6LWAHQ+6Pl2ZYH8nDYuEtDGW1UaqB7orEZA8mvN/wmwtbrC/fa7pwTsFgMLoqcX+hI+
	 vv0tXWZpCmawK0/JmcT0I6bhffumOT5/PwsWDyM4Dva+9cw7WcHG/fGvK2AbINzPvQash
	 ZvKXwTcwfZj+YOYjwAxP68C/XYV5VM7FutXxQTTWJeAqFCtF4IDznzSVylFy3akIxUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SohXepxM;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6604606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6604606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SohXepxM
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b83df6aef6so832335a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890110; x=1797494910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=;
        b=SohXepxMMeznz3MTXaCePxGPEhW8k8Yliv0XajgQ2t+gTuD1uEgmQThATgu7vL5JVL
         b8cKBxtMTDhvIcmrRY45k2pRIJrVNwclhLU41PRlI7SVzT6HrikzlvAIxJ/7f/CWOfR6
         00EzALHovganQ3MvHXpgG+n2mlms9mG01WNKZ+6l2ZksHVhKJdXl/4JY/MjLOAvu6JfQ
         lSH09azWzaUor/5KF+dZH3gTvfZgiIOwMBVACZgmD+gmDCiMhhySuNGxqyEqZEtigTVX
         bg362z1qENK9D2pVA34syE9XQw29nQvJkrPxzVcnlfwIK5IzOwcOYpvzNfof4yrxNoOU
         Jz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890110; x=1797494910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhXzLRQdNbnB0c11qg/01hWeCQ09XU6LDRj7AQKh28w=;
        b=QY7U4ZN6zkPoq4h9mAg6eMSSAiyxrlAiHisEDqqHj0E6NMWr3HKqvLA7eLkL7j+gl3
         iB1y4ql+UZo6Sl0xakKq8AfrFpCjEBb2LueZCB3k191DiDZG4ugaS4dXNUVJF75iN69A
         XT+pQj9V/Yfr04/wv7IVWoHh6kG+21HQh6PvOR1p8r7eRzhpC1boKHptIYmido73lqo9
         NjuF5KqYuS7rDYcmRoomONjizSmJ0fwNbLZKNoR5KX0A/PmYfAx8Gmjr+xi7B58e4wV1
         /j8/M6kLYrb1KPw8GqzPHISJr6zGBUfU/9dqIskweCGJNWFg1XXbGx4Ur8AV3ofc01ww
         l2EQ==
X-Forwarded-Encrypted: i=1; AL+hErF9HfcYU2mkqFWBP/1+DHiL2ns1dD1deZLtuHiC2wlFvUt2SMf0ezy9p+ROtFtr4AvwDdbj4VHkLcCWkOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl6oRMw68RQngJDpz15QtRmX0OTWJt4TkYk+kn9Ob9UGp4NqsR
	DQ/llede3RpWdCo8UnbGZTS3O0uHKpn1sHc/NKbzf7VpXS3djQvzbX5s9G0/DdYDkVwPcA==
X-Gm-Gg: AZFdTZdHrB9PR8q3sa+FP/Or6WpkjXpK+s7qt0G14fmWgL77EaubK5MkPk6zk6LVBfg
	sLz0wZGE7ZMApF1PiktwqgT8Uy0adFxe/FSR2j+XnKaljksBahpcfJyIpKCSn3Arr1M3rKcgvRt
	DDYDT7F1OnXmb1x/Dg5FXyaHRQfMktKngVWBmpy0Q8lqrZx4UtoO/EuH8JGUahm6Ti9LXmYAlah
	tpDJW27VtuPNwkxyO34+GfsIHJlstUBTzQXURMZ28EF4yDJgM5iTZXeXnl37tc8LTtMJhBfpIyT
	SBVLIuNIrk8qbwLKe157VEqOsc7K5q1OgII5EKFIBBjo1sPxG2csFnZy9h3ab+/avcgqRD4sbsD
	bixsEbkj1sgU/qkgA/O51T+aii3suCC43Bbcmt/4KWXKT5HgVtjfLk9O5cmF3DJW4Bt5hqvaYjC
	QEIZcbeS2y3CNdvFzzciHT7kDdlEZYGdfjGzhPaZkOTg5qXDJkiyrrvVTG9uZ+bQFY+URxBRkbT
	csXFdY//PivHbuuvTx4Kf83o2rxYYtWIAEP/gxEEpiFPIteMxxGoJLWDqRm27PcealrN+/aQ8Lx
	3L6cQaZR5OenKdn7nPzdcj/HxHdE9Fo2NdJS0jBDjw==
X-Received: by 2002:a17:90b:2ec4:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b86f35a79dmr5014660a91.10.1796890110099;
        Thu, 10 Dec 2026 00:08:30 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:29 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH 3/3] f2fs: report a failed sync in f2fs_unlink()
Date: Thu, 10 Dec 2026 08:08:20 +0000
Message-Id: <20261210080820.538533-4-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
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

On a dirsync mount f2fs_unlink() calls f2fs_sync_fs() to make the deletion
durable and then drops its return value, so the operation that hit the
failure does not report it.

f2fs_sync_fs() does not only fail when writing the checkpoint: it also
returns -EAGAIN before trying, while post-recovery work is still in
progress.  Any non-zero return means the deletion is not known to be
durable, which is what this call site has to report.

Observed on 7.2.4 with the block layer failing writes (fail_make_request,
probability 100): the sync call returned -EIO and unlink(2) returned 0.

Returning the error from ->unlink() is not an option here: the directory
entry is already gone, and vfs_unlink() skips dont_mount(),
detach_mounts(), fsnotify_link_count() and d_delete() when ->unlink()
fails, which would leave a dentry in the cache that no longer matches the
directory.  Report the failed sync with the inode involved, so the
operation that hit it can be identified.

This only covers ->unlink().  The other IS_DIRSYNC call sites keep the
previous best-effort behaviour on purpose: for create/link/mkdir/mknod the
object exists after the failure and reporting an error there changes the
retry semantics of those syscalls, which deserves its own patch.

Fixes: b7e1d800031c ("f2fs: implement -o dirsync")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/f2fs/namei.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 451a0ed..edb78d9 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -622,8 +622,21 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 	if (IS_ENABLED(CONFIG_UNICODE) && IS_CASEFOLDED(dir))
 		d_invalidate(dentry);
 
-	if (IS_DIRSYNC(dir))
-		f2fs_sync_fs(sbi->sb, 1);
+	if (IS_DIRSYNC(dir)) {
+		int ret = f2fs_sync_fs(sbi->sb, 1);
+
+		/*
+		 * The entry is already gone, so ->unlink() must not fail: on
+		 * error vfs_unlink() skips dont_mount(), detach_mounts(),
+		 * fsnotify_link_count() and d_delete(), leaving a dentry in the
+		 * cache that no longer matches the directory.  Report the failed
+		 * sync instead of returning an error.
+		 */
+		if (ret)
+			f2fs_err_ratelimited(sbi,
+					     "%s: failed to sync after unlink (ino=%llx, err=%d)",
+					     __func__, dir->i_ino, ret);
+	}
 
 	goto out;
 corrupted:
