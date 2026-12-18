Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=CVT+V0zj2TBmGh3BfNTs9Vxi8QGA7uPWipuRB2dBclFSCMdIPoMhD0ZwGPL212W1hCEd
	 LAFheQK8lv38PsOWEtApWLVh8y9qUwZihVZWHgTSUYBc6hawyXy7MjHAOv3LrOfxpg6EJ
	 GFQ+rIQZkWo4jxtvSqZoEj+pWg4NY8IWTCk7AszVTWQ0D44kq7L2wPmCv1cJZjjKAdx3+
	 YryNo4IIrst9RbcqoesyTTVAaha7ln9SlEpluXBy3MsuBxkfTBbSXi/LCIG8XEcqqeujR
	 KbKquVtGmIx2egKGr/Foybu6gSRhZAx4xHKrawBHwibHSiXuHUmcY9d569HJHrd7IXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
	b=xm/bOcHkaDgViX0xrszKe4OLyLC+vSWYGCjX3BL/dLizkiBLdjIaQgp8ciWWQ1U2wrqi
	 QKshfw5hS2tMKAhQIxaAPz4kNd744JLE28MDtpsx5xwTbZHZuU0lT/KHNkl2A3sNYg8ug
	 i+UpGMhDltc/2TMahYVmPvg601m0cmd7UdSYYS8t6EEKdpFTe40Edzw/n6aunpNqXIGg5
	 EsKSfWPP3+BQCCySShhQan8JJDUUGtiTIZaCBYDhrigjyuIxt0lF4VwlA/7XNXEOR/nOk
	 1+zXVuQjHXRxtvHg0Cj1y+kvzD1zoLFE5yhglt8fRjlrm/JAe0seSJrhZBwfpv7HROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dom3zBD3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A42606EF2E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A42606EF2E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dom3zBD3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso16221255e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596756; x=1798201556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
        b=dom3zBD3bAsVpwdHcbnZi0DftgMqFaBsX4KzZ1H/X5tqFGL7nYBhP5eBkVakrxR6ZP
         i2oEmZuM8XvBrcXQGhsHTukXu8ONFPUzimFrehl/j70X7x3qoK1WhrfKquOWJxcTX89J
         p9p8V1xfdatwrddTd50GK9SV996Dje03gszmhjchpiURPODdYMRzy1QrKSnZqJ2o0iJh
         nI+pEYh2Lo7EshLa9JSFh9JBWcf8Y2S2X18yy1Lmgvk8S2r7/EZAMTsqsFc+mUo3SdIl
         LaeffWix7mgYa5TULqFW9/rFtZop/IMvbmGqu/uBWyqk2fO15RbCsCqUrkt7OJHhL5M+
         PSZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596756; x=1798201556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
        b=T7jAeXdnDyA4OZNTZtSP+UE3u2WuUnLAM/Ejb6o4zFIL+mpH+9DA1wk1pOuGDmixs5
         Jie3BUYwQgtrO8zPE9JX4qSnXvnKQOhnJIhSwrkM7TZA4LdpBjlsmduYiU2NVZNacE/R
         PrV121siJRxS6x2wuUiGbTuArQNMOBmw/Kb23PB9/osliT44PwP+QTjvxDzHBEs3p3ZC
         bGRV6yOJWuDK0wAAx2BfozOWGhQEtmj2fox5/bfsTroKpS0gEK9aaFEmpYOtHOa0/Dl5
         OXuMPikxlra0Ado2ApMebYi1+aXYcmONhNkyfOA+GRGSGxGFnodE6YKHEtp4+g3dAiA3
         Vrxw==
X-Forwarded-Encrypted: i=1; AL+hErHgpafn5mOGxa0CWaoNlHh5392FMhHX57gxkrbO7syMM+preOy5YqwlzaYCfS+VYSOTKxEzkTPuHLrwJOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcf68f/JFrw+nc3FLoCK2TT9Z+LChnW+3/p9K72tEiiXGvB0Nv
	rw+xjt8skmaGqJW7JJpq6BTLeIUBS5vnatrWc23bCXmvMUDjaWEEd27NYCHqoyElcCk=
X-Gm-Gg: AZFdTZdW21fhOxDxfLRmFsbdr2RumP96aONSI1HOnxP6qs5Lvqg6SdeztJRFxRUgrEw
	qYvCj44h4d9A/Cd5N3ZaWl4dPn7tZmjYRbxGeMBCz+plGYm6/XDZMuf93tjvDZHTUQ8k+476r+R
	f1c02yigJwj5dvdKvfac8h+sG763eDmL1nUDMg41OEQDkGFVa+83ru2KkQP7AkewM0xU0rBFmi8
	6LarRwlwpWtj+UAPoe1Hn5c1qq1watew20Ghlf7WVVXgWwtHGeNH6AElWQick+IJoTli4cv9L07
	ftg41PAer3EOVLuRcyIKINqTN3qr54U6YsnF3Mdp4FGvO7HBNlPjuEzAZ5wsI/rlOOLLx5tFW0q
	0rgRzhd9GpXperhGlu2nf8j29ZXujRosytFtC/q/Vz1WUhiIjQYKwysRt5XGVXiMYgHdRHrTRe8
	mwKo9luSsxW4Ts9k8WwdZ5NGYfpbwyP2l6XnACSqRA5yoX6jNMRW+BNVHtKxnUaWgMGaQLIBTl9
	i4MbJm545Qeyjyuabu9hwItYQSPhf2PeNQqCQM2cEtYCpHyJrEcc4HgvC5t3/+jfgHegoHBDgr9
	SmvRG2gUKx3LnxSX+/c75/Qpm3zso+ZJq6TlaT+Qf3Tq0CZ9DnQA1S0iqEj4npkPNxvcqzlCt1T
	X7DwK3HVBICrX8Dy2f7LHT2YE7rN2CCSYJmNiAKn7t6Dk63ts5mk=
X-Received: by 2002:a05:600c:4e54:b0:4bd:8a16:c794 with SMTP id 5b1f17b1804b1-4bda5f3fe98mr30669195e9.11.1797596756335;
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 32/51] ceph: don't dereference a cleared snap realm in async creates
Date: Fri, 18 Dec 2026 13:25:06 +0100
Message-ID: <20261218122526.3429257-33-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index f98350741059..a02f97f8f66c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0

