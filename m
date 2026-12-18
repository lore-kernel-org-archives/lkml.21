Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596759;
	b=bhVR2p3EBS8Viko+4OIpoVPpQmeccANzwYVxSHoZwR1LMYJP8xMDtwie2gPb4jEn7im5
	 6gaC9Xg+H97uXz/Jyl14VIqqjL9OFLPiXTZ+UK3UediyYa4oG9L4XJ28R4PMOKYMS3Tan
	 hVvnRUzbCwYUhb+SxGm/ztISmAtMxT8GGe5Abo8ES4KYfwYSHLaLR734hwiwbSgJtJeTb
	 rUJhGQogSpW88OzcArUWgPpv5yThDBtZU4yc661XnMIMxfTFEu7wiujeeW8sNai8uLs5+
	 neWkR4q77a5XwTfd4zPf0pB4s3SVWVpquEhlq4M4WaNQ0y2JMDk4oC8ooXP7YHw0u2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
	b=y96NepBYL7dyLlxzGwlZAiZ1WOAiDfySIHq7B8yDCPvxzoMAtN/Rx40ls5BYGhwOuhea
	 J598Tm8EWz3YzN1Xr86qJY4EyhEB2689OTpOzmsMHftWMeCsoQE8+vSCEbdMTjF4n4km8
	 zwwAHl7++BPvoTjL9RbRmQKds0pA03p0Qr4MmvOvd7ZK27xO6rZbF8RoXl3OXpa0RpuEX
	 BAH9PKWUZ+mxdnVUSCBuOgXlUHlB/ZRLOw8Xmxs0Qz3vDUNQDy3fMFe418+bktjALQthV
	 sdmzPsfwDq/OY3lCREK5IWyvUrIH3wZExVKKreRS/Wxr47rhs+yrLjMCx49M6oun++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XgJMZFeU;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384CF606FA9F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384CF606FA9F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XgJMZFeU
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19009035e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596758; x=1798201558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
        b=XgJMZFeUbuAdymLKi8/IjzFEBM43xPoTVEuo4fseorfUGlG6fQy1jwXzS4L0lTcwEv
         Qtk0xi+wwNDr0JuKvAtlV8BGpYB6jKa7Vb72dzh+M3/izkc651fFvs/yaz4x8I4mfdyK
         AAo8kkvpBol/mEZC+Y9vclnzsIdKKrowNf/7NwT16iPa600rBjiQNAze/C/pkAzmjAHr
         nDuFAukxtMBEJ+pynrFZgAfUyLQUE7Ka9qrYmgaLf0efRZ+GmFStv7Mn5dlynWDsWtni
         2JMuwuFYTSTd+O7woAwpAbZHqQQtjqzkDa0KekGUc86nhSvxfIo4LnLfThjcxkB3a4+r
         aimQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596758; x=1798201558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWhNswdYDzOCHaoxY4WMeWsLkig+IQQYZ/iC7KXYQr8=;
        b=pfpQ9SjiQlvOKlcXJY3BysI5OGQxBoqBKJNzcoYiyoF1vSMMQT1Ie+ZGaiHlLJ8FPp
         +DVPYc+XgPv4vYQGgDdhnefInDFV40U4RdC1KrfrDymoc4sy5mJ69Bq1O+DBj/n6tTYE
         mLgwc1zx79EM0idz6fan+madv27E/0tgk+8ZW+gEYGkkWvxkGhhNLS663tKx0H6R9yvv
         T6TzGtZADecJxDQ8tJo0JuWyfw4YM75DE2+vWx5oms0QdfTrxU3IjimiAGlQOEXywu02
         uRBYS43fx0TR/Onlx/UXZG1XgoXri9dvgNwuvEjZKYRqq/xAcJQ/M0+uFC5An9OInyKh
         2YNQ==
X-Forwarded-Encrypted: i=1; AL+hErG1Rq4kQ09eFQa3AalXEK/butugmG3TYr+06++hFm/9OMXHRaZLtpbceo7ad+8M0AqlW/Y01cVb75hZrd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGROhz9srC30N9/QcjhHjEPNU5NgFAA7WbYc3urelN5ufTC/Ha5
	fZp7VOPwlprC54kqfO4m7wpdCsvuj9CrEV+eKWGKbnZt90vmk+sgmldda6g4QheLoX4=
X-Gm-Gg: AZFdTZdtygCsVIImey5/pnSldc0b/1myzswIcRialNNyrbIRDxxwW3ajdraQP4age1e
	NcHiJv4010wjCuzXZJSNQ3VOb0Davoa0ikp9tnMT3oAmhD3eMJx/eE6G1NcvrTt1FoKHvAqvIPi
	d9FqDvRSJlm3KEvtpFo/hqAxAeNgAJIXYr7cFzrOagmOmLtGbcma6sKORrqfOGnO7/SYvnLusVx
	/C4huukHzNG2RIu3gcz+iwPxaVpzovW+gQWog1kM1tZaznpTZs9msQdZUByrP0C4M88uwPXVwEW
	vJtOKrHMC+YaGVDZaKqHgMimtCLOBUiYPwhxk/O1EzbfhJJt0Dy7E7ynQx21LlVtPzc/8umS69T
	afdp7IQqWj6fJpH+V1AUeCER1VnJFyZIrBhe0CTG5qW50WYe29g4DdnAn1to7kmk6mbeNQKmy68
	v89wpwEmGsRpIfMp8wH2RP/i3kNMt9YqfPNOOrBms7N1AO4gYY+w0UAf+b59TGT2nXbKgTkDQJ6
	NM3OgZgYzuZ8BuLA3VzX4joGhkq0yIf5ABT+CYQNyusz+8/WzTxrvWV9HaenCofEfT4pNjrOer4
	1GvdPmBlLYFK3832pRuQW9IEeBXtrZvs8s2WdOprSFOiKMqxazamOjA/fLnWxn9KQDqNVu/G3//
	Ji3hzulb+64K0BHoBPeVYCA5aICtTjcigSTDxAWioqlhTYy06s2o=
X-Received: by 2002:a05:600c:34cc:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bd9e0a64fdmr94641015e9.6.1797596757677;
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:57 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 34/51] ceph: complete async creates that fail before the inode is published
Date: Fri, 18 Dec 2026 13:25:08 +0100
Message-ID: <20261218122526.3429257-35-max.kellermann@ionos.com>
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

If an async create fails, ceph_async_create_cb() shuts the new inode
down and clears its CEPH_I_ASYNC_CREATE, but only if it finds the
inode.  If the request completes before ceph_finish_async_create() has
published the inode, e.g. because the MDS replied with an error
quickly or because the teardown of the session failed the request, the
callback finds neither the inode in the dentry nor a target inode.
ceph_finish_async_create() then sets CEPH_I_ASYNC_CREATE anyway, and
nothing clears it, so everything that waits for the create hangs.

While the request is still marked CEPH_MDS_R_ASYNC_PUBLISHING, leave
the callback to the creator, which runs it after publishing the inode
or failing.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c       | 35 +++++++++++++++++++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6de8c5db1fe3..ea973eb80e61 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -620,11 +620,21 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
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
@@ -671,6 +681,22 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	ceph_mdsc_release_dir_caps(req);
 }
 
+/*
+ * The creator is done publishing the new inode, or failed: whether the
+ * request completed before, leaving the callback to the creator.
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
@@ -804,7 +830,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		file->f_mode |= FMODE_CREATED;
 	}
 
-	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+	if (ceph_async_create_published(req))
+		ceph_async_create_cb(mdsc, req);
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
@@ -974,6 +1001,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
@@ -985,6 +1014,8 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
 			} else {
+				if (ceph_async_create_published(req))
+					ceph_async_create_cb(mdsc, req);
 				iget_failed(new_inode);
 				new_inode = NULL;
 			}
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index b4c6998200e7..239c8d6f3558 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -366,6 +366,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 #define CEPH_MDS_R_ASYNC_PUBLISHING	(12) /* async create not linked yet */
 #define CEPH_MDS_R_ASYNC_RESEND		(13) /* resend once it is linked */
+#define CEPH_MDS_R_ASYNC_DONE		(14) /* completed before it was linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

