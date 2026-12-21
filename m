Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839579;
	b=sGaTKrR+wynj6X2llMxkqrEPUOTMOAjhXhvtWctX8aDARlCD7IRLSKSgWxDtFs10f6L6
	 crvsQaPwh1yq2Ch55lA/GJEQ8NSiQiqL/dJqcyKige5jKia3w/b2O5zjoLCi1lH0Ef62N
	 6xfHZTSiqvfAv/2fGCOl75NCTdor95LRyfU2gCe4OsXq1BMqomyECZJk1k40L2MtP3J8C
	 tS3Wa9GxkwpU8seriYxeEgqakYsfs8PhuswYw/jHxhmASIu01IEsocvfyrugFqthjg7ls
	 CKRobh/O8AORgvCPWbbOa8xX5GZJaTylPJ9c6soBlKsn+PNPbk03Z7fSIEL9u4RV5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
	b=ve9bCvXit2pTUSi6H3gPHv9R/aeUnloFcFs+58LBm/wnqFaPxMRNZsdatuI7MOcmRhb9
	 HaSMjLyPKzJxk/c9+X17LQTFwZHzJZNqOhEs9VI1ocdGftippM4vqlyCrrwfPFd4A0Pv4
	 /DONQX/jq/RxUoTjLyqqYgaGoHtP+BKk4M1c5nIKHkvMqP+WCbqJyhi6n9UDRniaNn3qx
	 8kVdozaeQKR2g6XbLRMWOPmEXxrYFJPHR1APa5L2rKaLi5opOq1DVYP5gbMyRQB+ZAfiY
	 nD+S+Yqqe7YQUXF1fjPbZg6T0RfnN26RLVqykccPsPQlfsNOrdrNuFKDhN0EbVMWomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7guWrUJ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BDC60710F7
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BDC60710F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7guWrUJ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1773729f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839577; x=1798444377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
        b=a7guWrUJatEoGorIcPMxvpHHxt5QtZ34VyNh73Qd6t95Hwf/kS8ElP2hZeSyFZeiwO
         tM6JXCJFhFeDdQI2Hno/YSM0IXjmLXb2DI+UkM2wPcrpIoDhr2qzPZT9fQoaDWGigzMr
         VzZqSgSM7c/P83O74jNE/j9kiYgwdAsz5jdnLs2bN34SHb0Fr8DjTf4cHc50e3aWXDM3
         DDIDmWQvvFq4S428PgNTnGVIHng1S/ad4xeUEZoYk2LI9fjlROracZ1708HOLS2hklpO
         1A2m4HYq/ufSWSHzVGbNVpH2k6xfPD1PiZYMDOy5YhIQVyRqOjdPHtGfGBhRJ1Qwe2fl
         KMpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839577; x=1798444377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3cON2n3AKT+AkcINlbnvlIZoxzUcvsxJzFwnkHnugw=;
        b=PC/N0oA+/XAOpa5fHQhChyOyn1ADCPWXQ3sv4Y67ILG2wsZtJrepGDtR8qbPEtZtmz
         CxbzQgt+xDb7kvruPwM0ilvWuBijpodEy0x1VxcSGB1bRjNszYYrRgif88wdUj1D2FY8
         8pFk4bp3qMSh3PDsNuHEPnFVGYu8pW+M3MKgwLcOyw4S92azBzAAeLiuY+mqHkM979RG
         AACBp0FXKNDg5q08E+8tnnthqNMxHDkee6+QcDma9CFqGDj36PCmd1XAoycjmTr57fNZ
         pvFPspVYWuz73wgkfnXkqFx/IPfLTc/VNXciRG6Nnvlz4dOsVSEu0Tyv/2h2btE9u1zH
         XgWg==
X-Forwarded-Encrypted: i=1; AL+hErGQRiLHOJz2RgN+Bk1raZwHmLGzodd80Lk/EDFb5E7vzb0099/V/mMvtsBiZcd/S96xVqmUaF9hdcoeq8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQDC5i2/xQXJFdyljskww6aOag3foXE1anZZHu3rbjwaq3G9Eb
	YUW67ojHwXgdMrNx4cFuZul2CPDVX/E8EKjM95UrExxn+61qMoYEgJX2Jw+xK6FLZwg=
X-Gm-Gg: AZFdTZdv1U/h2BRNx78NmH01l1sHNHEP6jiLJ/3SlJJ/+olZHGT7HzVRANG1vsSnh4p
	S00EYAtpsbw1LfhaILo1LrZS99eygdzmjJe+5iShA5AUFsvRoE7+36rFtd54QtYkm41YrGrCLTa
	xXNDLI6/n57de2Gob3Vno5dZMMoSo0EleJEORNYUngoG5LFnIlgucNwOCR9bMJ2kSD0PvjqRiF1
	qfsCiCqGMARUKDt/7EP1l3soxu36DCc8MZcJEFErU6kjF2tLBojSChxoM7bGMuKJpVWNutJK9S1
	aoPUufU9N3w2GlJpvD5Tr78pwieOZDrzo1P9KPZ+g4jD+t6w1anZ2y3rq9EMD0p+Wg9nQj6cSnI
	IZjdQLT4CypnUlfN4hT7P7AdNKmFGzcdzkCRnZC9IIUfQRzjHlYXRvnhYCML0PgZm6DWK+ts84+
	SiEfCP7tBv0yGpH/rQFYayja1OUiuw5RPtEWIuxG51OfwuggHfOACgt2p3B3TmDZRqQkS2H0kxr
	klgSIWcUdaA6jGwhRefVxPsLazy6zzKooNxWb7HQUY2pAdD4GPo7+U7ZMAu1fHdYTHSa6a6Ih7D
	6UtCD+K0B7UJ23BOW6s15twX0smvSHdlhrtznaCKpIQIEN8ylgtuMRqilJZ+QmKNdJitN6Aig9o
	aaxpRZTrN9yItBYKzjDryIfUX/wf2g6hb/gsQtnea4nXuSMhVsw==
X-Received: by 2002:a05:6000:4201:b0:4ef:d1e5:4a3f with SMTP id ffacd0b85a97d-4efd1e54c20mr3213560f8f.28.1797839577536;
        Sun, 20 Dec 2026 23:52:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 45/64] ceph: complete async creates that fail before the inode is published
Date: Mon, 21 Dec 2026 08:51:50 +0100
Message-ID: <20261221075220.308494-46-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

If an async create completes before ceph_finish_async_create() has
published the inode, e.g. because the MDS replied with an error quickly
or the session was torn down, ceph_async_create_cb() finds no inode to
shut down, and ceph_finish_async_create() then sets
CEPH_I_ASYNC_CREATE anyway.  Nothing clears it, so everything that
waits for the create hangs.

While the request is marked CEPH_MDS_R_ASYNC_PUBLISHING, leave the
callback to the creator, which runs it after publishing the inode or
failing.  If the callback has shut the inode down by then, fail the
open instead of calling finish_open().

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- fail the open if the deferred callback has shut the inode down
---
 fs/ceph/file.c       | 38 ++++++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index a1a87129c307..7448de1a0cb4 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -621,11 +621,21 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 {
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct dentry *dentry = req->r_dentry;
-	struct inode *dinode = d_inode(dentry);
+	struct inode *dinode;
 	struct inode *tinode = req->r_target_inode;
 	int result = req->r_err ? req->r_err :
 			le32_to_cpu(req->r_reply_info.head->result);
 
+	/* not published yet: the creator calls us */
+	spin_lock(&dentry->d_lock);
+	if (test_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags)) {
+		set_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+		spin_unlock(&dentry->d_lock);
+		return;
+	}
+	spin_unlock(&dentry->d_lock);
+
+	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
 	/* MDS changed -- caller must resubmit */
@@ -673,6 +683,22 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	ceph_mdsc_release_dir_caps(req);
 }
 
+/*
+ * The creator is done publishing the new inode, or failed.  Returns
+ * true if the request completed meanwhile and left the callback to it.
+ */
+static bool ceph_async_create_published(struct ceph_mds_request *req)
+{
+	struct dentry *dentry = req->r_dentry;
+	bool done;
+
+	spin_lock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	done = test_and_clear_bit(CEPH_MDS_R_ASYNC_DONE, &req->r_req_flags);
+	spin_unlock(&dentry->d_lock);
+	return done;
+}
+
 static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 				    struct dentry *dentry,
 				    struct file *file, umode_t mode,
@@ -809,12 +835,16 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	/* before a forward can see that it is published */
 	if (ret)
 		set_bit(CEPH_MDS_R_ASYNC_FAILED, &req->r_req_flags);
-	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	if (ceph_async_create_published(req))
+		ceph_async_create_cb(mdsc, req);
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
 	ceph_put_mds_session(session);
 
+	/* the callback failed it meanwhile?  Don't open it. */
+	if (!ret && ceph_inode_is_shutdown(inode))
+		ret = -EIO;
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
 	return ret;
@@ -986,6 +1016,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -997,6 +1029,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index de27a9118507..7f4f759a9ddc 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -370,6 +370,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
 #define CEPH_MDS_R_ASYNC_FAILED		(14) /* linking it failed */
+#define CEPH_MDS_R_ASYNC_DONE		(15) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

