Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839562;
	b=E2ni+e+RyQ5ekMgERy9o0W65i1oF3QSnw1w1Dctf+VtKkO8onck2qLtABs1qw825rr/4
	 PVxeWA/HgDsRCncxKLpZY2plDNKbfgPD9WhkK0tz/tDeKq3CU7+hZIlknZVBcHWIvCotx
	 PfZDl5dKAzPmcM9Qa/lx6VkPL+lj0vCDBjZIIA0MQWSzSk7wOKWQVXge7biL9eROLuQAD
	 NYSLKxtUP2e7yDz+YZO3EHgEWVd/KvKIlevT3zcWK3QEn0X1t9lTync2SJ2/3yRx90WRl
	 QKRlVKr+WCzSY2uwqunSOtr3vqzuhpsDXVqAehFD0GGQUlZ5sa5TfhLNG7uF0TG3tjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
	b=DCmnKTBM7mXurXJOZOHda/lR7d+DcqwyUJ/2vyxyPQeAz9iZ0KzTqPkmW+K9Z8PrDBK7
	 G4KS2tQlHwUTY1ObBI9z5Ru+2T+56IJZwIMNB3lGaM2Oq0WFd1zK8G8LinrCbcEgavbBb
	 lxcF5eLjzAw4p34skhQNSlrdtRBmO8/CdKTduKOvF0ArpjGrIxtPslY9VAYKIRQowteuF
	 r8H61SI3TFpMCuyDd0lwmwNKTtRw7iVmoGTjXdHldiNtCTePPilId4PS2pCSVU8oR2R/n
	 7VtRuY7Xnh6G7+bquFZWVpRFizigPR4sigg8M/q2s1Boz5MvA3q3Frkx7cCyTusxhKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PhhvrldA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3818B60A263C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3818B60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PhhvrldA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso917296f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839561; x=1798444361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
        b=PhhvrldA4c+204zT+umG4O7fUsVL9yx/LOmuMgTtZektHf6eWbbSGNZ1PBHQPqq4pM
         gGsXFebcC4OvBY9NSpa//eRNIDAEZWeItVVZsQ0mHYIzBhE/VFy/s3SLhR63MdDwUKQS
         wvf9ljxXCGrznF6SBcwOlNZejI15SYMz0d0I72fT5RIkt2qOm0XVTfIYnCxnHRlldijg
         Wjk7469H46M4MoLDXxiHqWHkvNcStx8DCac+uNKiOYM+DjSFgE7nVFCznrXrX4JIG1/6
         YLkxl8tiz9ajissAmxvRrdF8uR7cusHSZWoysH2nvH6HPsFryEtxn94E05/JJUdtM415
         3Kwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839561; x=1798444361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
        b=jWQl15ZZLwqq5WN6dEGkYMpdurSIQ2+Xfx3V3txZGdigxJC/mHmlkzqX9DG1tdHSnq
         WAOnYxNa+x8rXct8TOMkAtmq9KEb+aL7PMVVnXNahcRya/i5J5IFo/7r8D/31MThKBLZ
         Nae/84ShvWL5RWsSv4LBPvYnTF3Byow85mDnEDhp62R9L3LYFhh5xXpbe3YISqLvrneM
         64Qg4yz9E8G2mh8espwGnyru9qWGxZz4eMfffr+2c7wT613CfYmm1fBsvXiWS+0H5raD
         1NmvC2u49Nw/KwXnroRkCs4yrMYjJf8Ja79ztiEz1FhFmkFWpLpErR4ylgxLBQqsDYY0
         yTZw==
X-Forwarded-Encrypted: i=1; AL+hErG+OORUt4r6qWxQTbDAthIT1DBOHoYFVpXZTvJ2mIYpxNqZVgxFe9CRnSHw2TZZdTO8dQpL8bonzkCLaak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn9Dpg/ovIfTyJi/HKgnJLXxmQoZI5AmSbB0LKouzMKdU4URGr
	nZ4nLXBw1zbWpKcL/Z50FBGSXyzhG88iFOwYYTCALZCYMVu366SZdPOhyoLCr+pDaCQ=
X-Gm-Gg: AZFdTZeu39BX8JnRBKgKIoZu9m1WlHjZrRhgW3XkRN/54QasOqX6oBEac3f2ISPCAxl
	rIeNQ9XIevbaROF+X9KpD3Eor+7S7zMMA/iE4tO4FbZWQAE/tN3ahkwK1YHTxVLfBwugZgzt1lu
	+GTCMPvhtRZbQo8SYTtHmLmS08+sJKgzpKfne8+r9Z7sIY1G3m1z+FFUah6BpPFo0+gUoT0RfVF
	edofZ+DGYgSUaNia+y4gUzJ4NEV+DMi0LNUaEaeMOrUk4Cqu2Bj3lmxLW0ejGtAWOhGpp+QLQzP
	Wgeq7JgNbFMVrmimHOjMgXJoKHou9/ttin1GMc4gCZmv1QY7uDJ7h4WCXeqvrkQiSs587KYwov6
	yn2Nmjb7w2VLiYM9esHFbuKLFPFr6QHDbqBUD9T9xMHW1g7HmfEXDTOTg3S3Sy3IWLKINkdZ/gP
	teVjmWQHpDvW5idC1uqKZpcPOug7oG/pYLAupBem/Rtr9dXDWsfQF/nS/pRZKInSBSQik494pwP
	IZQqUZ8QXP7xPgdtBQG8lDpG96yyLxGw5Ispn0hhzZkEDVIVR4Ne9UmFLfKFjmY3GplREHExNW6
	QHU0lkrwqrdfIz4HMPOOKXZeI52aQ2q8VG213O8YPFUOPqt7g8yutpiyUgaDvt48R+ALbL5CR76
	UAHlJ1lq4Q73N9b4j9Gpo14Frjjz1QERTYASD0v0hlRFwW8JQpgE=
X-Received: by 2002:a05:6000:1785:b0:4ef:a68a:49fb with SMTP id ffacd0b85a97d-4efa68a4adcmr5595556f8f.36.1797839560695;
        Sun, 20 Dec 2026 23:52:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 21/64] ceph: drop a reply if its session was torn down meanwhile
Date: Mon, 21 Dec 2026 08:51:26 +0100
Message-ID: <20261221075220.308494-22-max.kellermann@ionos.com>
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

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it and removed its caps, and ceph_fill_trace()
then adds caps to the dead session.  This becomes likely once a fenced
client stops waiting for the close replies before the teardown, as
replies may still be handled on other connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex:
cleanup_session_requests() reads req->r_target_inode under that lock,
but handle_reply() used to set it without any lock held.  For the same
reason, clear it under that lock before releasing it in out_err.

handle_reply() takes mdsc->mutex while the target inode may still be
I_NEW, so nothing may wait for an I_NEW inode under mdsc->mutex.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- commit message: the teardown doesn't fail the requests yet

v4:
- clear the target inode under mdsc->mutex before releasing it
- document that nothing may wait for I_NEW under mdsc->mutex
---
 fs/ceph/mds_client.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 5a0ccfe6f802..2311d804334e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4213,6 +4213,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4327,7 +4328,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4339,6 +4340,20 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/*
+	 * ceph_mdsc_close_sessions() may have torn the session down.  The
+	 * target may still be I_NEW: nothing may wait for I_NEW under
+	 * mdsc->mutex.
+	 */
+	mutex_lock(&mdsc->mutex);
+	if (__verify_registered_session(mdsc, session) < 0)
+		err = -EIO;
+	/* the teardown reads it under mdsc->mutex */
+	req->r_target_inode = target;
+	mutex_unlock(&mdsc->mutex);
+	if (err < 0)
+		goto out_err;
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
@@ -4419,12 +4434,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	mutex_lock(&mdsc->mutex);
+	target = NULL;
 	if (unlikely(err && req->r_target_inode &&
 		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
-		iget_failed(req->r_target_inode);
+		target = req->r_target_inode;
 		req->r_target_inode = NULL;
 	}
-	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
 			req->r_err = err;
@@ -4436,6 +4452,8 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		doutc(cl, "reply arrived after request %lld was aborted\n", tid);
 	}
 	mutex_unlock(&mdsc->mutex);
+	if (target)
+		iget_failed(target);
 
 	mutex_unlock(&session->s_mutex);
 
-- 
2.53.0

