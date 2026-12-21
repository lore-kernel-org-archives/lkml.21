Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839569;
	b=BriABzEOzcU+GxgSPzvrAmBIFX++SARs07+LE2jtukFtBIvX3mPk/s0OfGyqry5wHtgC
	 NO7smPiAqPJ89upzmSVK9qGrWjxF5ct5slcee9l/rkxkKxT/ajjkeKKIpkHsgZa6HJwHX
	 goymZZ3/MHavCQILFONBBI6vKFl5xRYRBQHfcdye7E6M21gqzDomE//qx/Qb4jRCwxR+3
	 pUJX0tnF9Z/kIMd0UZ/YStyecdb3OmOCHQHubAbfYKhE4P2GeT0GIBSkWCQkYRlFfm/04
	 almZPhUuTvUNqDS0JGNB89w8U1qXh+rO4HtyyfayricPNgHVmnGr6+iD4afxWVqZXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
	b=BVwW7GNeGzSpiwK5tQQNLyHrWQVavdwyLls8CKQLnk8JoVWPVaqp0cid0+phlsY/slOu
	 L5IsoKeB/Qwy6lZgUVeoAhPB2hKsLSYHbF05E6X49lmNu3Ai4KW5S6BfTaBNNFNM5RSJj
	 LaiJk64mPzOkVmTOpayo0wjHo/CN23+u/7KVOdGN9dJFTYD4lv7gsCofPyMPnW3U9WVG6
	 P2I8bTbUXB2vgNa4OetVGj++btjmEOOnu2dKWDJUKELp4QvCKj7lQNtLmutyg6xHmz+kd
	 c6EuQ9XR3jRSaDT9q557RG/hsad64Isu0BP+TwdUGnna12oaNW8OpV32PG9zuLo1ZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=fUjHhcv+;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8EA60A3830
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8EA60A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=fUjHhcv+
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so665189f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839567; x=1798444367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
        b=fUjHhcv+WGajys1qdbQvJnXE1m3XBPN1wwiIGnRMNNyOm4RVkGAoNc3L31wvpo7oOU
         S3T2Q5HMYbjl8qLRwKJy04T59sB1kFixFnQ+S24DbS9/1dd9+3SB3VCX9vgL8jNG+Qxb
         c5sVGpYuSiqyuwKvANFH3JYbBh/o5wZjqE+fkoXSxfmTzfBZ539meh8vCPHIEdg/V3OV
         uPEsqvqPgv53f3XN4SI3fn/TEJEFSf/+3EgT/1PyfQHKToPLyYPMKxeNIafj7Zh/B2zO
         2QLzyHfoyY0S4xK+xe9yqzOYgdBg8JBVNP4pn37t8FS0wFCuxAUHWUULHMCNP/T7c/G2
         Hj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839567; x=1798444367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CDcoClfuykqy0VYta3t+L3Z3nwXX9G54b34kytTQesw=;
        b=FD7Hn3i/yWRA3QDoAi09fr9Nia8qV8CnF8AbHHP/5mhuNkBIlr3b/grO9RedEg31zA
         Kb7B5M3OHQ49d9PfXvJpL5Gw15/HgitXJl1yA+YqAKQXiXP/qfKYE/7UrT8tmYV38HA1
         8nJdh+czX5oxC/99b3wVl7hDKeh45AOxCm3D2Jd3hnoNkGSbgs16M9qB3RcPBZ8P7Gc7
         ApGC3259tKSxM9UcrBCyRzY05KsWHU7nEDMAWLQrh0wS79GZEoxjUx3NRam5l8jhXESY
         pMZ2gLlkYAd0dwORV/U/euLGm1vh1UsHlMIBJ7IhEz/MU+JwNj8zJtKA7qP04y51+h+R
         YhGA==
X-Forwarded-Encrypted: i=1; AL+hErHvMVQE4bgsesrSoztNUztc2Q6ong/rVZUZoU3+el7goQo4uBc62l6qFbvYuHw59ggkFTpHVGFXEmDAae8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2i2W1Qv5KmQg6DcFgSGzYTpQnCzgEF/8ebUk+ggh6Az6//VDt
	/2rXOrTCVG6rTw/4TEhiNdgEjfA/ryHuTMDlEHzvInV7mdH4HVni5tUhElOyWB/zEZQPdUDjonm
	mtPLZoko=
X-Gm-Gg: AZFdTZfhC6X+BOPn3O7HoWlesG1qhKMAA14dwVFMGZ/JTNWrfDWL5nx5rvGQTg/e4OF
	L90KXMXuhvan8Mt+8mWkMeFJJVVg3pYjOqXgvs3yCkl62F2F/ZpU9Nw1wRfeDgDufwiJpqQzM/u
	v+hyiS0NEZjRicuJYnUXwjeH6deqrgHU2IcwfWeqnkJm1u60adJznZm4PJDzcrpBAfqVtQRKgnF
	/M4McTUH3m7tF9HnT/45b6DhQ2l5hue87BAgYtXKB3c3MzYf1tuovrlExvio8g78hrd/LmTq5dD
	r+f7m7NSVeh+nuRGo71MrRqnM0oQIF99BFdsk5IPogtpcdPHNTRh3crcyt+f1FmqS9nOodnxz6N
	2aUPLFihH0nf81A0QJvtrB2qdlRxiWuQgFEkUxGXzQMTcN3YUukYSYaGyd1AgBnBQH/1+x4yNpT
	aH3ILXCsD9vWVQlIrCZ5PrLqQozK9AlcND+uJcUD/GPyyITrNVT/q/Mv36fFH/x0KwnrvjRnxXq
	sjvBhgD2Nfn44wg/12tfi0aG5ifiGZy4iKAh6p5A5ZG6P2+3yQKlddsS6BdHVEPxkxQPKEskhTm
	8ugRhjot7lk7JBaCpegmFG0EzoGiK85037gNGsWkMf8JhSzTqlCySjmpjObHjhr5UJVAUejr0AE
	bKG+dlkqyGLexrQG1nVp5LXhG48SNrQNsjtw1U9mA9FqZcXeQRtE=
X-Received: by 2002:a05:6000:29d6:b0:4ef:e29:396a with SMTP id ffacd0b85a97d-4ef0e293c49mr6172480f8f.0.1797839567204;
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 30/64] ceph: don't add caps to sessions whose caps were removed
Date: Mon, 21 Dec 2026 08:51:35 +0100
Message-ID: <20261221075220.308494-31-max.kellermann@ionos.com>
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

remove_session_caps() expects no caps to be left when it is done.  The
callers of ceph_add_cap() that hold s_mutex check that the session is
still alive, but ceph_finish_async_create() adds a cap without it.  A
cap added after the teardown passed it trips the BUG_ON() or outlives
the session.

Mark the session when its caps are removed and let ceph_add_cap() add
no cap to it until an OPEN reply, or an EXPORT to it while it is being
reopened, admits caps again.  An OPEN reply for a marked closing
session (forced unmount) is stale, and cap messages of a marked
session are dropped.  If an EXPORT can't add its placeholder, retry
with the replacement of an unregistered target session; otherwise,
handle it like an EXPORT without a target.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- retry an EXPORT whose target session was replaced, and handle one to
  a rejected session like an EXPORT without a target
---
 fs/ceph/caps.c       | 36 +++++++++++++++++++++++++++++++++++-
 fs/ceph/mds_client.c | 42 +++++++++++++++++++++++++++++++++++++++---
 fs/ceph/mds_client.h |  5 +++++
 3 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 6b4c3b516395..45a7310ad825 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -716,6 +716,12 @@ void ceph_add_cap(struct inode *inode,
 
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
+		spin_lock(&session->s_cap_lock);
+		/* torn down, see remove_session_caps() */
+		if (session->s_caps_removed) {
+			spin_unlock(&session->s_cap_lock);
+			return;
+		}
 		cap = *new_cap;
 		*new_cap = NULL;
 
@@ -730,7 +736,6 @@ void ceph_add_cap(struct inode *inode,
 
 		/* add to session cap list */
 		cap->session = session;
-		spin_lock(&session->s_cap_lock);
 		list_add_tail(&cap->session_caps, &session->s_caps);
 		session->s_nr_caps++;
 		atomic64_inc(&mdsc->metric.total_caps);
@@ -4499,6 +4504,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	u32 t_issue_seq, t_mseq;
 	int target, issued;
 	int mds = session->s_mds;
+	bool replaced;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4565,6 +4571,9 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		tcap = new_cap;
 		ceph_add_cap(inode, tsession, t_cap_id, issued, 0,
 			     t_issue_seq - 1, t_mseq, (u64)-1, flag, &new_cap);
+		/* added none because tsession was torn down? */
+		if (new_cap)
+			goto refused;
 
 		if (!list_empty(&ci->i_cap_flush_list) &&
 		    ci->i_auth_cap == tcap) {
@@ -4582,6 +4591,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	up_read(&mdsc->snap_rwsem);
 	mutex_unlock(&session->s_mutex);
 
+open_target:
 	/* open target session */
 	tsession = ceph_mdsc_open_export_target_session(mdsc, target);
 	if (!IS_ERR(tsession)) {
@@ -4600,6 +4610,10 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			ceph_put_mds_session(tsession);
 			return;
 		}
+		/* it may be reopened after its caps were removed */
+		mutex_lock(&mdsc->mutex);
+		__ceph_mdsc_readmit_caps(mdsc, tsession);
+		mutex_unlock(&mdsc->mutex);
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
 		return;
@@ -4611,6 +4625,26 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	goto retry;
 
+refused:
+	spin_unlock(&ci->i_ceph_lock);
+	up_read(&mdsc->snap_rwsem);
+	mutex_unlock(&session->s_mutex);
+	mutex_unlock(&tsession->s_mutex);
+	replaced = !ceph_mdsc_session_registered(mdsc, tsession);
+	ceph_put_mds_session(tsession);
+	tsession = NULL;
+	ceph_put_cap(mdsc, new_cap);
+	new_cap = NULL;
+	if (ceph_sessions_torn_down(mdsc->fsc))
+		return;
+	/* unregistered: try its replacement */
+	if (replaced)
+		goto open_target;
+	/* e.g. rejected: as for target < 0 */
+	target = -1;
+	mutex_lock(&session->s_mutex);
+	goto retry;
+
 out_unlock:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index b7a5697bfbcf..c1faeb532d14 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1124,7 +1124,8 @@ bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	alive = __verify_registered_session(mdsc, s) == 0 &&
 		s->s_state != CEPH_MDS_SESSION_CLOSED &&
-		s->s_state != CEPH_MDS_SESSION_REJECTED;
+		s->s_state != CEPH_MDS_SESSION_REJECTED &&
+		!s->s_caps_removed;
 	mutex_unlock(&mdsc->mutex);
 	return alive;
 }
@@ -2107,7 +2108,12 @@ static void remove_session_caps(struct ceph_mds_session *session)
 	struct super_block *sb = fsc->sb;
 	LIST_HEAD(dispose);
 
+	lockdep_assert_held(&session->s_mutex);
+
 	doutc(fsc->client, "on %p\n", session);
+	spin_lock(&session->s_cap_lock);
+	session->s_caps_removed = true;
+	spin_unlock(&session->s_cap_lock);
 	ceph_iterate_session_caps(session, remove_session_caps_cb, fsc);
 
 	wake_up_all(&fsc->mdsc->cap_flushing_wq);
@@ -4608,10 +4614,40 @@ static bool __session_open_expected(struct ceph_mds_client *mdsc,
 
 	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
 		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
-		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+		/* not after a forced unmount removed its caps */
+		(s->s_state == CEPH_MDS_SESSION_CLOSING &&
+		 !s->s_caps_removed)) &&
 	       !__verify_registered_session(mdsc, s);
 }
 
+/* whether @s is still the registered session of its rank */
+bool ceph_mdsc_session_registered(struct ceph_mds_client *mdsc,
+				  struct ceph_mds_session *s)
+{
+	bool registered;
+
+	mutex_lock(&mdsc->mutex);
+	registered = !__verify_registered_session(mdsc, s);
+	mutex_unlock(&mdsc->mutex);
+	return registered;
+}
+
+/*
+ * Called under s_mutex and mdsc->mutex: let caps be added again to a
+ * session that is registered and opened or reconnected again; false if
+ * it is not.
+ */
+bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+			      struct ceph_mds_session *s)
+{
+	if (!__session_open_expected(mdsc, s))
+		return false;
+	spin_lock(&s->s_cap_lock);
+	s->s_caps_removed = false;
+	spin_unlock(&s->s_cap_lock);
+	return true;
+}
+
 /*
  * handle a mds session control message
  */
@@ -4819,7 +4855,7 @@ static void handle_session(struct ceph_mds_session *session,
 					 session->s_mds);
 		} else {
 			mutex_lock(&mdsc->mutex);
-			if (!__session_open_expected(mdsc, session)) {
+			if (!__ceph_mdsc_readmit_caps(mdsc, session)) {
 				mutex_unlock(&mdsc->mutex);
 				doutc(cl, "mds%d stale open ignored\n",
 				      session->s_mds);
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index c87aae55cef9..161210453432 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -284,6 +284,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
 	int		  s_cap_reconnect;
@@ -639,6 +640,10 @@ extern int ceph_mdsc_init(struct ceph_fs_client *fsc);
 extern void ceph_mdsc_close_sessions(struct ceph_mds_client *mdsc);
 extern bool ceph_mdsc_session_alive(struct ceph_mds_client *mdsc,
 				    struct ceph_mds_session *s);
+extern bool __ceph_mdsc_readmit_caps(struct ceph_mds_client *mdsc,
+				     struct ceph_mds_session *s);
+extern bool ceph_mdsc_session_registered(struct ceph_mds_client *mdsc,
+					 struct ceph_mds_session *s);
 extern void ceph_mdsc_force_umount(struct ceph_mds_client *mdsc);
 extern void ceph_mdsc_destroy(struct ceph_fs_client *fsc);
 
-- 
2.53.0

