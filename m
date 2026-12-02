Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184822;
	b=CM7IxClnfXFPE4MUKVAqo56yfa80q2QVV9NO5tXHHfpLTrShxR2meMMa1mxRYB739/2J
	 /zI7R85arNdmwxD/exFYJlH+A5vKM/JDMRZ0jB+pZ2JIyox0cLlCjwFGNT2CXQQkDmnjI
	 PE+g14uPYIFcyNnfgEzBuJqUrHksysXgqbhRgC685/qR/E96zfczidvcAwDCLAoedlnBk
	 /yJYnKuskU69rMLLKA3ul+ZgcnGG1Gg4vtexD4j1vPd4yTb5Vw/CBL70OgqjZNkspmCws
	 gLCriYyu/I69EE7BTncyMF+2fKNECoFFmiwuNo5GuJrs0BkuQAJQiQOpYJRPs3ArNsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
	b=IhSUIfDKFGhurqNo9XSHxGkgAqvebGM6A/5r18JvrL6oQFoghAlBo7HF0Jvs3+9xMzr2
	 kxrsyjaBCphLWSRSpslgekxA/APQJBgSNat1V1YSFXhyh/DxycBfvzp0MSZiAiwrjXhGr
	 lh+T4FRMi2DTC//a4dk5nvkBvIKWNk72qSL4SAxjyYL+5FPrCA4uiEFY3AWl4cODOpOkp
	 chXEOQsDkOTsVbzleGA4T2hR1TFqMkqXpH88ClTGs3OZXd4i0YZ5IN63RiqQjGPRBH05r
	 WMSJKQKl1bDXsZIA/B1ksg65GZReKrceFvs+UysUmiG5xX4TC86pR7UrPwsVR4d//MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mdKkAG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DB2606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DB2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mdKkAG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386cf1041cdso13173127eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184821; x=1796789621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
        b=r6mdKkAGWMPCPxu+02Xr60ViNaYjjZBsHSARQ44W1HRTOFcdrwRouoqwoa7Pbby3qz
         suOSBg1ygWWCXI2aJ8LuMS15Hox9sBBx+lwbRA/L/Ix8eB6ce98xDU4ohsjpymOVdJ/Y
         V7NKYr24y325QWIMgezebC7yr/jdI4UXky6zfmXAgSlL/aKp2m1Z9aAzkxY1plvAM6qr
         IGsVCO25V+Vgn8hURWQbRRY5tvKwfoPTo1fm5ZhCWubiGmOIq0VX88FR1q0nT8e4Qj+C
         g1bcFjBHpT5Vm+t5YG3aMaQnjktQ5/s4V+FOYiCW7ZWv9lBCb9gEOTIgPYACf2puWMQf
         nilw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184821; x=1796789621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
        b=cp9qsKSjWZ3t+0KiSyNd+4DCii0LLd3ixRq1LzhUEN9efiWE618bRHkkBjxUxJx80Y
         /bVk4k8qeOAgWqMMUV4ZX/XyODQ4Xl6hZcbLrBtLxgSdlQUao8HyhgfXciwj9QsgeO93
         Pw8WOh1gz4invdrN68MBpjpvhpcsYZV4bPwnoAMLk7ZkWxBZPnIHpucBVyDFOLAS5iW2
         I/SpFbujUCkQ5La84AVWxOMinAWbMwiLimTnzFt3URKz2YJlZ0AczfNGxwYkBV3/jzl/
         Q8AjZ2jowbtiZQfqBZW4IHwhn2RDM4yOX/2Nh2CuaZjQkSPFh6iIwTiNfQjEPAB6/gcI
         uTYw==
X-Forwarded-Encrypted: i=1; AL+hErGFXOsGINuWYLg2qs3ySCeCeS+OQ5F816UJV1LByirNSlgW0SVQiuKk9ZxC6//K/GE1byzxrl3sOI7oSsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aKqJiGF6R6jco7Ey7TJkNZMJeRH1nA1EeFvsZqUBa4R1qohW2
	FMoFHdYlhXfPTWCo3E8SxG5V+QvHOA44YeFkUwy0UJ8abz2dj5gqGzmk1Q+afm4SemaOUCtk
X-Gm-Gg: AZFdTZcpLR/hciXSZqX0cVq/3p107qWhQGiI566ObjwUEijf5yTyxsrw77NVAdMn+9s
	EgU2sHxd2sB69/dcabM4bh/7Pu2o5+tzwd0erOn2694/X71mroDkGc2OqWjA6dd+hS6XcY1bpCX
	V9fi8xyDa6tS2HmIWth6oCzubb+OzRRx9KNbS/vFCC9ypX3dZtBgy3CXRwQp2sf9e4buqaLTXjS
	9XD06gbpqsxGRfdo0l1FHLlzMAOTOWisUdaslOAaOkkmCt1Td1AVMS8F0YroFkTITu08PCbtAeq
	O0Z54MjOAjlUxsZLnmOLgqlUgXD3h5wkOcvjTEJab/6C36IZqnp14pfXaEl4w5yQpvz+0DcB40F
	5jp7PW9MSpNyyLC69Sf+OmlBgmqBznSr6B8dzoyUMHZIDBbqV+ghMDDkQIqx8VFt67xaxDU1J6B
	a4Hl7FiD5cdLuFKyhXM8Cy0rHNC82WgVwyp2dZl1z64Woyv3S9mjvjl9/d9qCtUPChlS4KHAcD5
	PqHU14xfgTlQtUamB0hQ1vbCfAYAounG17gLXSPpC96Kt8P6tTHpoa3PCEtCfHsXIiJCnAhccRp
	HRmrlVqfEvJ/HPCwYogBlCAHnhISCGRP3/JjCQt6iQ/0xSydGZK5FUrkpDe2d7wqySjV7x5JL4G
	T8kmv82FDv9jB29b6NkelYu9AF28=
X-Received: by 2002:a05:7301:7107:b0:386:b494:8642 with SMTP id 5a478bee46e88-386b494879amr28375754eec.13.1796184821420;
        Tue, 01 Dec 2026 20:13:41 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm101373373eec.8.2026.12.01.20.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:13:40 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Subject: [PATCH v2] md: flush running sync_work in stop_sync_thread()
Date: Tue,  1 Dec 2026 23:13:27 -0500
Message-ID: <20261202041327.616-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
References: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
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

In md_start_sync() on the not_running path, MD_RECOVERY_RUNNING is
cleared before calling mddev_unlock(mddev). After mddev_unlock()
releases reconfig_mutex, both mddev_unlock() and the remainder of
md_start_sync() continue dereferencing mddev (e.g., mddev->thread,
mddev->sb_wait, __mddev_resume(), and mddev->sysfs_action).

Meanwhile, stop_sync_thread() fails to wait for a running
mddev->sync_work in two ways:
1. If MD_RECOVERY_RUNNING is already cleared, stop_sync_thread() returns
   immediately without flushing mddev->sync_work.
2. Even when MD_RECOVERY_RUNNING is still set, it checks
   work_pending(&mddev->sync_work), which returns false once a worker
   has dequeued and started executing md_start_sync().

Furthermore, while stop_sync_thread() drops reconfig_mutex to flush
mddev->sync_work, md_check_recovery() on a read-only array can re-queue
mddev->sync_work before reconfig_mutex is re-acquired.

Use work_busy(&mddev->sync_work) instead of work_pending(), flush
mddev->sync_work even when MD_RECOVERY_RUNNING is already cleared, and
re-check work_busy(&mddev->sync_work) and MD_RECOVERY_RUNNING (when
MD_RECOVERY_FROZEN is set) after re-acquiring reconfig_mutex, looping
back to retry if a new sync_work was queued while unlocked.

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=58beac388fb46ea52592
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
Changes since v1:
- Re-check work_busy(&mddev->sync_work) and MD_RECOVERY_RUNNING (when
  MD_RECOVERY_FROZEN is set) after re-acquiring reconfig_mutex and loop
  back to retry if mddev->sync_work was re-queued while unlocked.
 drivers/md/md.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..a05dbb0d2 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5199,10 +5199,16 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 {
 	int sync_seq = atomic_read(&mddev->sync_seq);
 
+retry:
 	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
-		if (!locked)
-			mddev_unlock(mddev);
-		return;
+		if (!work_busy(&mddev->sync_work)) {
+			if (!locked)
+				mddev_unlock(mddev);
+			return;
+		}
+		mddev_unlock(mddev);
+		flush_work(&mddev->sync_work);
+		goto relock;
 	}
 
 	mddev_unlock(mddev);
@@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	 * never happen
 	 */
 	md_wakeup_thread_directly(&mddev->sync_thread);
-	if (work_pending(&mddev->sync_work))
+	if (work_busy(&mddev->sync_work))
 		flush_work(&mddev->sync_work);
 
 	wait_event(resync_wait,
@@ -5221,8 +5227,14 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 		   (!test_bit(MD_RECOVERY_FROZEN, &mddev->recovery) &&
 		    sync_seq != atomic_read(&mddev->sync_seq)));
 
-	if (locked)
+relock:
+	if (locked) {
 		mddev_lock_nointr(mddev);
+		if (work_busy(&mddev->sync_work) ||
+		    (test_bit(MD_RECOVERY_FROZEN, &mddev->recovery) &&
+		     test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)))
+			goto retry;
+	}
 }
 
 void md_idle_sync_thread(struct mddev *mddev)
-- 
2.56.1

