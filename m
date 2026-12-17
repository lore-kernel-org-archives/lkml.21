Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526823;
	b=LmqpoLzzetbwigtzlZ17RnrLU8tGHv+PXSom7SRjpGok4cGykhyVfVOStHdzRBK9Smkr
	 nd2Tbjg6kHXioE6kouyXAi1R+sIXQYmtGc2N+woQobm5t46nY7NryrT1UQFjwT4iZOvM0
	 VnEZze2Jfk/57KyJlATTkVGonH6V3yuUJez5qM+kVM0ETM2IHP9p2TpIre2t45/sOhOaB
	 RIPqDo/jJYgEIahPTFDjrfEqhovgoQwcRQ5eG0wDhZbdJzIs2zcp/RUlGU1AcrguqMy1x
	 TqpeZFadH891qvbmVKvDyW++H9VFkVX+s7PQkj/LJhGVE0PCu+ppCYjp4CvqvFBRmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
	b=ii0/99isHpoR9s6898svRofcGI0/vP+gdkfO28VHYz/2FLyYBZhyRn1ZSe4ZubRblnwK
	 Y0jBQfHFoAkkZFU92vhszzQt3BnuMrKuArzU8HlWixFmcHGXugEA3l1XgGbga7MtoigMK
	 1haKpGTzHAb1zpVr1iInNS+Z5pehAWgTsbCDTRv1Vr4ABweHikVx8IRtcY3DHSbw0pzWY
	 ypnptEN//CseHEdTEKaYpijFAVpkAcRQlFeUPLx9G62x/EV4DKUxC26XUdwanIq2Rti4S
	 2DO8KeLB0zhm0Ce4K7ah57rPDCGYWdKn6MfRMFp5FcUUuJEKsvEFRG3RKh+QXlXVegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Ze/282dR";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAE4606BDD6
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAE4606BDD6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ze/282dR
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec11376809so557344f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526822; x=1798131622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
        b=Ze/282dRe2hZQQV3HDotNkKxWSx0ztSy4gN42m0HMaZB01oFQOc98G+YExZuoYH4Hp
         45dPufgkZ+MhYvpXqUjU01SdgYFE1W0vsLwcT3hvtZ3UwDkbI8w08V1VSb+1X4M+4Dmv
         wai4wLY2K+Xcv2/C+9lvPj1TbAJlWOfq8woHTj0lvrC5KSL5cbg7V4ZuLBNiYciwQ6ao
         exOYA9W8Li6nAY07U/RWY7CcbgdWL13V2CJrYR89z7GRPAHguFhaBlYSjicoEJNG3EPd
         gyzYtmoXUq2D6BpHIVH4rhW7tawJFBQosqIUk0gW+oQm6r0tU2Az12enshaioCZB0+S4
         Azwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526822; x=1798131622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C416vEcLrmZNrdbL0c1Em0rUX4nve3XdEISwLC0T5ds=;
        b=kQnfLWjWNlao0VV85RIMxv3u1hZPhzd4V4SbFE7XPZI43HOze+RAq7nwcGM5HrwDuY
         xEDf9FqZ3UDGpp+ac/LNjIKQ1bEi8vYPtpkF/jia/xywCqD6mivQo/YfAmAIlNSfc7F+
         Vz8M6hIz+he0EHJLFBVUNNg38kx14EQzt8E+cKNsXwXqk1sF3foyVFWaQzADLb97G9LY
         vm+u3sJDIvbuTFbhUdYOu6tD7iLyAxumAni7aPFiuJEnh3up4xicqUNnrwlBSd5jKtao
         rUfqjAyci+K8uACuNkaKchtHDgpQ3NUAjgySyeJ35zir5DpqR53sYYenB3pySZJD6ke6
         fmBQ==
X-Forwarded-Encrypted: i=1; AL+hErHQR5obDGJWp2b4ZiPkVjyZiKGzuYOXQPhr4ERYWhOB2ZEBhSSDZoPaVgR7WPtyWmMPs1iaUfjtps5SixY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcmr26coBH5/ZX8OC34Gf6ZYyi+wBBtO3tCYYw1BATGLSeYnt+
	4q3djuyLEkOZCS9ItRzKBE80DqfuSCl6behRk9Usy/jXjFT/7m7ZqsCjdWHiuox2kaQ=
X-Gm-Gg: AZFdTZd7B4VnflowgDwX5EiOxtidEtQBP3EoHQo7D0f7JeDV/M4B9qveKx8d6CBYpRx
	MOFcHKSvSBNLo1vLz6e4XzJ+X489lV/wIsVyV8AJD1iQ4ygKq4ZyJT51r2K9LK93pmRRM9ljd7f
	Qsb1tW+Kx172Ct0AJaFqdrtbrbK2tyDEMBcPiJXSgBt+kRfYUlRbDZBr6Z9gewEmuoZp4RHBk3h
	HOtx56ywUPbDUGCbQ+SX3aGCXhO6huco5yL46hTK/cia53NMNfo2S8yDMslRJK4vMozNC5PRGip
	NzrH57JN2pu34WtFPSf5K1mrSzgSD4snWrQlRK9gRgVOSG68/CPEI2+u875zNY8m3FxP5Se6PtG
	t7/bV7XPWWrllcPyfmF5f1gHWaLHGRczRIQGZD0Du5Jq+yl4ZiAzQB743vzjRBJZ9bj0yOOcP8g
	QyoAWuHh5ZWHI6T4cwJP3Ug/iZrMjDKLaRy+QWztOew4EUbyMp+5jcLOLnmW3iz5djRZJperOrQ
	/uC4xud/j62md5BUursZixvONK8tCqEyVTYKRvoDjMi19acNOhmD+PpayXi7+zE7SNvtVgR0P+c
	J6MXLZo2qZvffDq1siA/sREjEoR9iYWlbwIF4ycnUxDQfGCrHcVg8jXXpr6YWiuAof9H8/rPMM2
	nM1fMC6/yzkTzM2CRJoOKKY+F7EgcyLeQGaNbtGlkWwde5W2rpncH
X-Received: by 2002:a5d:5958:0:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4ec1e70a041mr3511710f8f.17.1797526821629;
        Thu, 17 Dec 2026 09:00:21 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:21 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 21/43] ceph: don't wait for an async create under mdsc->mutex
Date: Thu, 17 Dec 2026 17:59:33 +0100
Message-ID: <20261217165956.2732454-22-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

When an async create is forwarded before ceph_finish_async_create()
has linked the new inode to the dentry, __do_request() waits for that
with mdsc->mutex held.  ceph_finish_async_create() may need
mdsc->mutex itself: in ceph_open() since commit 845ae9d4926f ("ceph:
check the cephx mds auth access for open"), or indirectly, as it waits
for snap_rwsem behind a writer that waits for a reader, such as
send_mds_reconnect(), which may wait for mdsc->mutex.  And if filling
the inode fails, the wait ends with a negative dentry, whose inode
__do_request() dereferences.

Instead of waiting, leave the request to ceph_finish_async_create(),
which resends it to the MDS it was forwarded to when it is done, and
opens the file only after that.  Track this with a request flag
instead of the dentry flag, which nothing waits for anymore, so that
the request of an earlier create of the same dentry is not taken for
this one.  Move the auth cap only if there is an inode and an auth cap;
a teardown of the session may have removed it.  Publish the inode
with release semantics for __do_request(), and clear the resend flag
whenever __do_request() handles the request, so that it is sent only
once.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c       | 16 +++++++--------
 fs/ceph/mds_client.c | 46 ++++++++++++++++++++++++++++----------------
 fs/ceph/mds_client.h |  4 ++++
 fs/ceph/super.h      |  2 --
 4 files changed, 40 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 941cb3717de0..8823f256da93 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -683,7 +683,6 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_reply_inode in = { };
 	struct ceph_mds_reply_info_in iinfo = { .in = &in };
 	struct ceph_inode_info *ci = ceph_inode(dir);
-	struct ceph_dentry_info *di = ceph_dentry(dentry);
 	struct timespec64 now;
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
@@ -778,13 +777,15 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 			WARN_ON_ONCE(dn && dn != dentry);
 		}
 		file->f_mode |= FMODE_CREATED;
-		ret = finish_open(file, dentry, ceph_open);
 	}
 
-	spin_lock(&dentry->d_lock);
-	clear_and_wake_up_bit(CEPH_DENTRY_ASYNC_CREATE_BIT, &di->flags);
-	spin_unlock(&dentry->d_lock);
+	clear_bit_unlock(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
+
+	/* forwarded meanwhile? */
+	ceph_mdsc_resend_async_create(mdsc, req);
 
+	if (!ret)
+		ret = finish_open(file, dentry, ceph_open);
 	return ret;
 }
 
@@ -916,7 +917,6 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							&req->r_deleg_ino))) {
 			struct ceph_vino vino = { .ino = req->r_deleg_ino,
 						  .snap = CEPH_NOSNAP };
-			struct ceph_dentry_info *di = ceph_dentry(dentry);
 
 			set_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags);
 			req->r_args.open.flags |= cpu_to_le32(CEPH_O_EXCL);
@@ -931,9 +931,7 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 			}
 			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
 
-			spin_lock(&dentry->d_lock);
-			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-			spin_unlock(&dentry->d_lock);
+			set_bit(CEPH_MDS_R_ASYNC_PUBLISHING, &req->r_req_flags);
 
 			err = ceph_mdsc_submit_request(mdsc, dir, req);
 			if (!err) {
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b93de80c6e21..025dc7e812b9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3767,7 +3767,7 @@ static void move_async_create_auth_cap(struct inode *inode,
 
 	spin_lock(&ci->i_ceph_lock);
 	cap = ci->i_auth_cap;
-	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	if (cap && test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
 	    mds != cap->mds) {
 		doutc(cl, "session changed for auth cap %d -> %d\n",
 		      cap->session->s_mds, session->s_mds);
@@ -3803,6 +3803,9 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	int err = 0;
 	bool random;
 
+	/* ceph_mdsc_resend_async_create() must not send it again */
+	clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+
 	if (req->r_err || test_bit(CEPH_MDS_R_GOT_RESULT, &req->r_req_flags)) {
 		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags))
 			__unregister_request(mdsc, req);
@@ -3942,27 +3945,23 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 * And then the auth cap will be changed.
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
-		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-
 		/*
 		 * The request maybe handled very fast and the new inode
-		 * hasn't been linked to the dentry yet. We need to wait
-		 * for the ceph_finish_async_create(), which shouldn't be
-		 * stuck too long or fail in thoery, to finish when forwarding
-		 * the request.
+		 * hasn't been linked to the dentry yet.  Waiting for
+		 * ceph_finish_async_create() here, under mdsc->mutex, may
+		 * deadlock: let it resend the request when it is done.
 		 */
-		if (!d_inode(req->r_dentry)) {
-			err = wait_on_bit(&di->flags, CEPH_DENTRY_ASYNC_CREATE_BIT,
-					  TASK_KILLABLE);
-			if (err) {
-				mutex_lock(&req->r_fill_mutex);
-				set_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags);
-				mutex_unlock(&req->r_fill_mutex);
-				goto out_session;
-			}
+		if (test_bit_acquire(CEPH_MDS_R_ASYNC_PUBLISHING,
+				     &req->r_req_flags)) {
+			req->r_resend_mds = mds;
+			set_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags);
+			goto out_session;
 		}
 
-		move_async_create_auth_cap(d_inode(req->r_dentry), session);
+		/* NULL if ceph_finish_async_create() failed */
+		if (d_inode(req->r_dentry))
+			move_async_create_auth_cap(d_inode(req->r_dentry),
+						   session);
 	}
 
 	err = __send_request(session, req, false);
@@ -3979,6 +3978,19 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	return;
 }
 
+/*
+ * Resend an async create that was forwarded before its inode was linked,
+ * see __do_request().
+ */
+void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+				   struct ceph_mds_request *req)
+{
+	mutex_lock(&mdsc->mutex);
+	if (test_and_clear_bit(CEPH_MDS_R_ASYNC_RESEND, &req->r_req_flags))
+		__do_request(mdsc, req);
+	mutex_unlock(&mdsc->mutex);
+}
+
 /*
  * called under mdsc->mutex
  */
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 06ca11b57a3c..9d0832f6b5b4 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -362,6 +362,8 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_ASYNC_PUBLISHING	(11) /* async create not linked yet */
+#define CEPH_MDS_R_ASYNC_RESEND		(12) /* resend once it is linked */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
@@ -651,6 +653,8 @@ ceph_mdsc_create_request(struct ceph_mds_client *mdsc, int op, int mode);
 extern int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc,
 				    struct inode *dir,
 				    struct ceph_mds_request *req);
+extern void ceph_mdsc_resend_async_create(struct ceph_mds_client *mdsc,
+					  struct ceph_mds_request *req);
 int ceph_mdsc_wait_request(struct ceph_mds_client *mdsc,
 			struct ceph_mds_request *req,
 			ceph_mds_request_wait_callback_t wait_func);
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..1754da0a07a0 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -368,8 +368,6 @@ struct ceph_dentry_info {
 #define CEPH_DENTRY_PRIMARY_LINK	(1 << 3)
 #define CEPH_DENTRY_ASYNC_UNLINK_BIT	(4)
 #define CEPH_DENTRY_ASYNC_UNLINK	(1 << CEPH_DENTRY_ASYNC_UNLINK_BIT)
-#define CEPH_DENTRY_ASYNC_CREATE_BIT	(5)
-#define CEPH_DENTRY_ASYNC_CREATE	(1 << CEPH_DENTRY_ASYNC_CREATE_BIT)
 
 struct ceph_inode_xattrs_info {
 	/*
-- 
2.53.0

