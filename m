Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=Dm5hBSQVhMTJn+hgP6Px4PKzv514yh4ruYmR0ng8VPu90tfAIgCJUo6NEwkhERbEwvf4
	 YsSTDF45VFgx8IEKX9J6yMOk4U/eImvBTR6bK7PftJPhKgtYbH9FS8uVE6gC4wyYgwb2y
	 HYSS6s63TCaax1Z5vKustD3+iNrYBL4B5ujCRIqPAiOqycvj3LrwNoMp0tLF+1SPsmEbv
	 TRNEdEoQwQXtFoYBHZfp/0IhogFTG6+uQ8Nrr2Tu43An3qh9JlT2NRmQCAdtgdqk1tGO0
	 Dl9NBwcOdWEAuOVOkBZpuHnaYowZB4pYTGVTpZKW/PmPNHdL3wH7Zw38LFTGk3ZsUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ywNkJeRn3waZhgWvZ8Z2OcVrZ/RiJXyweS4nZWNIhg8=;
	b=cRp36I0ZsO/uOZKK8vLcxUVdQzXBNXet/fVludVa68N08xPctQ/o05aAMGJoOO51nG8f
	 K3mb8p1gQcrDluUpCVfe1tXtPmTnB6tf27MqKAU2t/osfK6JwrV76DTdfZtOOMRvVdmbK
	 hqAlH6x8HTBAyLRpy8PFCxo/4qIAeinPwffUNtfEOP7I67oaaS/mj5V2DHcFWPEIZf2FX
	 TgFeXhad0J3hVeSFmxVtKe41qrnljdYwBRv21kiTwFpDdK6O53hikFZIwFNPiUKTJAq70
	 5cWzFhULb7bX1EH2yfxHm4zXJa3bfU64wxCdo9lpTnCkP10SxyZ7ZbXoeHVpvWJ5nMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YsCgGsrn;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF73F606CC40
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF73F606CC40
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YsCgGsrn
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4e8cea62795so539640f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526823; x=1798131623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywNkJeRn3waZhgWvZ8Z2OcVrZ/RiJXyweS4nZWNIhg8=;
        b=YsCgGsrn5e7YEc+febUJxgzAGSlaI7hKJ4wiuhQmvD5s5+UM3cSrKRjiqMRtz616EO
         1xHaqbgKcxTrBUaWRJW6AifuY249iHiNllIDSB3AQncGaXJmIaT63aag9u6l+HbJWZ/0
         vm0D+tEqOoT9oyeqp6jP3FTjgusc7/mMpOu3wEF5eexyRHUVC1CBF+C2+98NVsHNw4E8
         R4RyQqvw1OEMMfsFos2QeUsVNAEkswqCb1D7XFiiwSlqQYHUj5KRQhjLKT1BSFSM/Uiu
         Tu1/vNOJO6bAJz/6RwezSXNI0ScnhMBQfMag+GrlL87q/heIoSfanklTq08ayper0qhn
         E4KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526823; x=1798131623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ywNkJeRn3waZhgWvZ8Z2OcVrZ/RiJXyweS4nZWNIhg8=;
        b=VxlApl4nr7EevpvECwnv8u7QAeB9apGLBjNlcpqfy5OegrRaHPbDbDR1aY+sROGqTr
         AhqU2ojACXJaHqlgi+Kg47Bd5eD22Ry/UG7DVlioP74178t2DMHLji3poiLJYWrmrzjI
         3LnHC0HjGxOimXPpQFstY94xXJh+FBARz1WTCWIEGTANRcUiPn1q+ZNPhcP/85wujvfl
         reqQgqhLg8g9tWVAj0e8OH6w6xvjhPRLF9JTssjWnDWaCfMr1ydpESxPOnQccGDo4iEI
         CRaWPTvGSWpZWVqanu4PfmTOJXIo96bR0ejpwvzgSjQKE0rjg8ty6ofjhmwc45P7KYsb
         ZVEQ==
X-Forwarded-Encrypted: i=1; AL+hErH2avLzTzezofQD6y8zwxGZ/oNt/CZ/izcTBpBwOuELPy4xZP/KoUWiHgkVH994SGZVgjGqs49a8W8+G3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHC60IXsKfTmW0sDcfMQFlWqHGYV+ZPEsIyTpuii5WyIMFx8Xd
	MIN9j0tLlJ6AO7Jejajj+CaeYRtDVeEwLHo9hRg7quaveh+oXB0676YM2Rt9387kICsaK+UvXdj
	dTfw33ZA=
X-Gm-Gg: AZFdTZf2rO0+BK5k/PLHUUCxIll8m99+VN7y1zdmXmRMIq9VvPZXJryGVBcKIhA4T1R
	kXrLLrZjngtygRmPpfGt/hsbCskyis2koC+5ty3cCxpSkJmQ5flpJUTsc7bMJeaed7+htj90vcn
	enWmibd7bFQj41RUCU+BVLICnbxgW6BXH49VVKN2kUpV9JRmEp9CI/eerfIHAgr8n4X6/xMrMCD
	EgDZA4M0EMrmYpTPNam+I04ssDdNL83UsjhFP5HwKOVIemm12K4ewmxnqjBzRmu/61FF1aK9mQj
	4wbbGzajo/PBDBZpx768jmGvYX30PlKh70QXwm9uW7m7snGHIDehXg+nMo8m5K3oxW+c57ntDiq
	KM1UMsj3+AvwcTKvKUzzPYD8Y7wA5y21T7XuCnCSzEjda628nj4cMWxBFCW6YA3q7zVZAXT8OIm
	si1daHUe4/emeQT76mt8qt4Sj+o6ziXjU6Os1ecYuSneiTXKk0dodQMazaBjBt7ibO0AHX0zpqW
	FlHPu4EDTK+cNXvFPqVO02YX+X/muuSOmcnmZvWbpwisFgdy3ox/xrdSAH28IXwUU63/ogQsJgb
	QpknrkDnn0g0HAnORcYO1pH1I/JtCJYV8Sok6dshOleV3R+Pz7jXO1KG/ZPFl/uqLv5caa4q2Vw
	FihFzXEeHQCqKNJ5XF4Ih3DZDdEDPG3QE9tm3KK3txQWyPVE3YrA=
X-Received: by 2002:a5d:5e8f:0:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4eb857a2221mr8473141f8f.25.1797526823232;
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 23/43] ceph: keep the position of a cap iteration when a cap is moved
Date: Thu, 17 Dec 2026 17:59:35 +0100
Message-ID: <20261217165956.2732454-24-max.kellermann@ionos.com>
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

ceph_iterate_session_caps() keeps its position in the session's cap
list through the current cap while it calls the callback without
s_cap_lock.  When a forwarded async create is sent, __do_request()
moves the auth cap of the new inode to the new session, and if that is
the current cap of an iteration over the old session, the iteration
continues in the list of the new session, or from a cap that the new
session has freed meanwhile.

Leave a cursor in the old list at the position of the moved cap, and
let the iteration continue from there.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  2 +-
 fs/ceph/mds_client.c | 18 ++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index ddbd5f87ac59..ef73deb0cae2 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -930,7 +930,7 @@ static void __touch_cap(struct ceph_inode_info *ci, struct ceph_cap *cap)
 		return;
 
 	spin_lock(&s->s_cap_lock);
-	if (!s->s_cap_iterator) {
+	if (!s->s_cap_iterator && list_empty(&s->s_cap_iter_cursor)) {
 		doutc(cl, "%p %llx.%llx cap %p mds%d\n", inode,
 		      ceph_vinop(inode), cap, s->s_mds);
 		list_move_tail(&cap->session_caps, &s->s_caps);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 839c287f9bdc..d6b3cc7ef0fd 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1170,6 +1170,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 
 	spin_lock_init(&s->s_cap_lock);
 	INIT_LIST_HEAD(&s->s_caps);
+	INIT_LIST_HEAD(&s->s_cap_iter_cursor);
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
@@ -2028,8 +2029,15 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 		last_inode = inode;
 
 		spin_lock(&session->s_cap_lock);
-		p = p->next;
-		if (ceph_cap_is_removed(cap)) {
+		if (list_empty(&session->s_cap_iter_cursor)) {
+			p = p->next;
+		} else {
+			/* moved to another session */
+			p = session->s_cap_iter_cursor.next;
+			list_del_init(&session->s_cap_iter_cursor);
+			cap = NULL;
+		}
+		if (cap && ceph_cap_is_removed(cap)) {
 			doutc(cl, "finishing cap %p removal\n", cap);
 			BUG_ON(cap->session != session);
 			cap->session = NULL;
@@ -3777,6 +3785,12 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
 		cap->session->s_nr_caps--;
+		/* keep the position of an iteration */
+		if (cap->session->s_cap_iterator == cap) {
+			list_add(&cap->session->s_cap_iter_cursor,
+				 &cap->session_caps);
+			cap->session->s_cap_iterator = NULL;
+		}
 		list_del_init(&cap->session_caps);
 		spin_unlock(&cap->session->s_cap_lock);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 9d0832f6b5b4..e21913f21eca 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -281,6 +281,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	struct list_head  s_cap_iter_cursor; /* in s_caps if it moved */
 	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
-- 
2.53.0

