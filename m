Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839576;
	b=iVPJCz+wYLuOlvLFOYqMnITsKDzOvCUdSulfdne/y/THLNFbfXYJD3kQQwCKg/rHp1YM
	 fSxihOaOIAfvR/PG640gJqMMS312O8W0OSZpOzBZi4BnCy5u/qZ4sWPhgM0AK6gmrfnDM
	 DlNJrE2gdufo5OHnjPmt2bWVEwjJuCOY/n/Za32RvS4DjRO1H/svJkRws0lvcX8Jyp6S3
	 60lkpUwPdDMpyqgTz9pvQWiM+D4t6PmJgGFAiw9jKUfobs5UFCS3zj9WuUGp6GCZjqmgT
	 0N+ihR3J/EW5jcsjh/wOoUeA1W6z+Ym08uwtH0sjECxqAwJCP734EHbXuWqs9q+c9pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RB8cYy8itpddCD40Wk8cc1YaCWg3jSaq+IHsbKMPZWs=;
	b=LQAFwz7AGu59H97Br7VP2T/Ev4lWo79NyWJJjXhLfjKmgqCLJ++0dvQkjnL3FS2zgmhG
	 Oq941iZWHmDtEE/B0DVj6ZcTedI4Z2qo114ioBSdiJep9qRFGod47bpHrp5cDghNV4FAH
	 hhQ9TZouI1C9mhUlXjCmAwRLTkWUeKN0nt2VcsV/ggHBHeYg/kWoqJ1MXsXfZsDat/VkR
	 Q3k5LhaGwTQBVtlWE1ELsNee5Ktixe1eQDPekmTsqZdZ7sZ5uGkhzctMwtIikMm0n7HA7
	 mbTPVQc9ninB78MFju6Vy29ERYkhmw3dDft2uM7ZT4ph1Azwq+W4yGOSko5oiU2CKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=coXS+oWJ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9042660710DF
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9042660710DF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=coXS+oWJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760519f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839574; x=1798444374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB8cYy8itpddCD40Wk8cc1YaCWg3jSaq+IHsbKMPZWs=;
        b=coXS+oWJ6ztcSJBA9Cnw5iOLHAUYWBCcYkZukBBISekTn5EM35RxkQAqmiLj5qU/g+
         ndWlQqOZqEvNb215WMSdGzEE8TLOuhhe75hmh4P8Kc3oYl7YN8sBIGaivroiUnKjQLMH
         TvkxLOH/K3OYxJ+8Mra6Jxs25MfGtlxGjBs38aAhnmP2ddxi1/gf0kGUcP4iI4iYBGsJ
         gUyJpOx67MjBypqn4lQwJo6qRvZmp++kakjwRUQaQmACAGfur8SIoxzARlOaDHI2XEiO
         PcwrWAvpZWJufTBP6sgl6464yEYw165Qgrnp2rSyLELGF3FgjNS/WEW0m3fJhBKjwqF2
         SueA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839574; x=1798444374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB8cYy8itpddCD40Wk8cc1YaCWg3jSaq+IHsbKMPZWs=;
        b=x5O1fb7q9x9khmFGpai7d+G54OqW74wHLm1fa8fn9kyh/ySKlPsZD0VnCvwFIHSqwj
         r+lYNaxIBbzcAQkBpDPUsoRwCU/NC+tXUFtI1KzQeke/kcod+r5dmau1ytU3p5XAm9Rv
         AhH8dB05uiZ5ReD0Fd84mAr2bCGTnEP32X+KzUdpgARiZ3nSYthKWYZrdtxq5FVBncVE
         bPgcSX946Syxs4DyE2onusSIWwhERBZO9xEqMozuHLn/VSb2cTFZ0bsvxCXpbuPORdb1
         VvnkZPtOjfF1VakwwDsnmoRAxBfqy8bxWhLP45EYU1us8akVtE9G7+TH84XSWHlblm+Q
         wADw==
X-Forwarded-Encrypted: i=1; AL+hErG+8bORICR4HdUPYcWWuVop0s3FQvenf0X80HxgmRd5U1KUmHHWQOHbPmjP3mWc30bD7lQTDXn8iTcQTBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4dx+GI7qiV40sXihbcTlL+b+qEQgV0KB3ah0cwcIcu1z0af0L
	rWM/0nIpG9OTOObE22244PgNSbYKytS94I1fPhYI3XqOdF7+nvUQZjyRXmHVzFuJcVU=
X-Gm-Gg: AZFdTZcfHlX7dvTVLrnH4rCYCOz01y0OQ2Lmq9Z5zGgPWXpXUajRAwaiiIPogTznooJ
	gxZDXx3CtrbRxf9XRBMLL2XZURRKuHWHoezvYbfDaBzQC2hGaxHoVVqGQYOuC1CVHR9bw6Fm+lv
	ursd1sSu09o9h7dAZTPY2ZNaOorj2zOYEHeVlC3j8O00wVxp2tfaD/cDgOWaIXxAT2apPBqQJko
	yc5r9EXL3bNUlWwuVigLZ8GR8hENo5DDAk3xRqsigYtwsUfxOyIak5/O9nH3r4mUpHdV5o/ed1/
	6UCaR1IgddmpfBQJGOuCMDwUgP/eu7/2B/UDSeCHdvYOkTWoimEHLeLeLlw020voYmWB8I4wFD+
	qrrk/eKyZzsmrRVPG2Z5WCUq4L8NH3jGPb8dSiXc7PJXtbGpsjBI5z/CnZtXJL9HfGCXmg5RCcm
	ugbleCV+MRtneNPngJRP+wNEsQTvnIsSO/3qy0poGYUyGjvGZgAd+PANMJgTC6yVXcmimLMmPin
	IyLcEDodOVdhvrnILsIXebN3yUZDsFIR4JTXihujHeR5bd+foCxMvU+RNwzy7e0mfOrsNLbLEeu
	uLGvFTuj557KZsz1blTyHIE+oDBz/XJ7qfKzzPI5P9ouopVELtcXHbtIL9n1AknJiAdzcWuJDFh
	6cenAE4Q+eZNsCKAYKkUsXjZsMhXUVEz986dktRsmz6Pw6EWeQw==
X-Received: by 2002:a05:6000:5ca:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4ee52caea75mr14092563f8f.19.1797839574044;
        Sun, 20 Dec 2026 23:52:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 40/64] ceph: keep the position of a cap iteration when a cap is moved
Date: Mon, 21 Dec 2026 08:51:45 +0100
Message-ID: <20261221075220.308494-41-max.kellermann@ionos.com>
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
index a367215bb8e0..6d2255bf37e3 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -932,7 +932,7 @@ static void __touch_cap(struct ceph_inode_info *ci, struct ceph_cap *cap)
 		return;
 
 	spin_lock(&s->s_cap_lock);
-	if (!s->s_cap_iterator) {
+	if (!s->s_cap_iterator && list_empty(&s->s_cap_iter_cursor)) {
 		doutc(cl, "%p %llx.%llx cap %p mds%d\n", inode,
 		      ceph_vinop(inode), cap, s->s_mds);
 		list_move_tail(&cap->session_caps, &s->s_caps);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index a9e712ad8292..c9ebdeba0595 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1181,6 +1181,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 
 	spin_lock_init(&s->s_cap_lock);
 	INIT_LIST_HEAD(&s->s_caps);
+	INIT_LIST_HEAD(&s->s_cap_iter_cursor);
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
@@ -2049,8 +2050,15 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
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
@@ -3798,6 +3806,12 @@ static void move_async_create_auth_cap(struct inode *inode,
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
index 2540666218c2..de27a9118507 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -284,6 +284,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	struct list_head  s_cap_iter_cursor; /* in s_caps if it moved */
 	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
-- 
2.53.0

