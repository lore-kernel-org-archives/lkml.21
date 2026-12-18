Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596756;
	b=Up//J6N2H7Ai3FOtjjZYJ+SQnKKHmxbsHGtqqe+cJ8O8xois27Zb2XAoT8mUUgQouoRl
	 CwXu9KcGNJ5U7is/Qyr6LwI2cB5KHLE6Krt93ZN7lCt6U7NvNKA2jT/BoIuZ1JeCOdJ/D
	 S7uI4/NtALJPjrSSBFVTmbK3l3y7KCwjl5iUO/0qi5rDjqJOTPw8U4N/N6q4FnT4zZWe3
	 +KIc4c7pTOK0jN635So3GxDAvaQjdgCBsoIT7lPsWpfBt7erYBbQnEAhcL78bkyTfQ1Rq
	 w2picvxWmhU14Syn3SjR2mZWrols4cXE8dEZWZRbSkwZ9P/i10WZlWuO1OvKoRtMVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hhy0TWzm/CCF5unab0QjBz9C0KM9xjIJTLuZGxEDS/8=;
	b=1rk2t3K1wDRThntdTw/25IREhzPCvb47AMxxuXRWPi3dzP4w4GwEk/DqsfRm1uRvC5DW
	 NGj1Ik3Dphcs6wJgpNKNscH0C+7nv5/hlLxUOfPIp16GsmljPxdh+YpElheGXDMzyHMd6
	 NDvvYtnvC2cxVhHc34ySMl43fUfg79ECcHazz+bHNXmNu07nqxh8WdtUE4nfAIGz6UhC4
	 C3SsE00c99lo/UCv6QuTERVU4liX/w3ifq+99dnNWMWNKM6mZdOF46RMSjiKkq2BJCBzW
	 w5cSaTMKmLWKB1wfLa78zLI/tRJ4x4G/+U2Ajrldu2odYZPeABzSjTnLPju69PKdsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NiiMQZMk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3896606E1EE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3896606E1EE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NiiMQZMk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso597550f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596754; x=1798201554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hhy0TWzm/CCF5unab0QjBz9C0KM9xjIJTLuZGxEDS/8=;
        b=NiiMQZMkY7ntZZWKbhuhx1qlaKjfMFLnew6ttW+JtiFMXIoUX49qAQbz/3PMtBsGwq
         CjRFSXhiULZzEjA72TaxQGoXCIHxwOApR3AHabdsYLc+AbbxVnk++L0muunYFm+hRj76
         sG883IDPlXA2OhlkNovSOs+fDVXJ+Tn7EJAq3OI76eCvFa2xCNiAISxJ5/ItQpkIKJVB
         THjsYvFvhHCCKMqtykCjEehxhXwSldbPhX5cCtthRNUapwx4kVpEFde5H7BGSP/d7A+v
         Xh61MBxU39P2zY84mZSL/eRISKaLSvp4T2yATGzheBoZVAYJaeEyPO779VfQkvGoPpWa
         7V8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596754; x=1798201554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hhy0TWzm/CCF5unab0QjBz9C0KM9xjIJTLuZGxEDS/8=;
        b=0Buo9dyJ86nz5Bjov3nohUxj1V8bl+2Mjcp+6O0zUx2PaQEFDfpMLd+M1SZUeEekww
         utpTQB4CsEmm+fTfm0rhA0z//Q/fMz74OpLz7bKuP/aZh7cvXKBg7I7qGkdxXkzE+/jM
         x1TnEiTGNfCeFyA7nnMCyPAc9j7d//r78XJKjIiEEM0keuEPgjIfPYATthOcS+UWCPMH
         DglvqR+cUUM/tHWOzHENI5Pp99KX9hXccVBUnK9vJ7E5z3FsUkdGjYn8jf3nie32LKWj
         XMzeJ7wr3jtfAbPrclL9sW2XZTZRVqrNyiwTarYV9eY5EkD8wu+gNW/MoYj7brm9Gr8V
         RGYQ==
X-Forwarded-Encrypted: i=1; AL+hErFKYYCd8Q5yMQzOq7EE8CLAo/lCBdxZMKiLmqly3OwQtBA86dPB6LGMVS6R9DHBImNxHmMJD0RkttDSCck=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5T8ga5RQJxRKlxalLZa+E/5e6RHAMEXCnzVtRatnIzlUxraVL
	TLRw5xbFTSl52V7hTr5OYlOHB/8Yh97QrF/fEeX0NEfKcbHPZkP7QmDcHmx+3LPZCDo=
X-Gm-Gg: AZFdTZfk569CABPX3SaDt1/QvvgljRUQ/UONcuVYx9TjGuP9dgCveNZmUJrpSkyw71h
	SrmJ9T/pBEd0xligA4tzp1kRPA3QgQQQwXYz2Km6p7n8EfTTfMXLbSA4zL3EHidJVZHN1B4/EXN
	Q9GcJCut2a0+zdy5INNHyoFFCguQEnR7F/QJJvF2m2i78Rg9UdLYITCveqBv8ndie2ozk0RwC60
	Rll9BQti+5KJhnis5wi7/MFW3JKTnXWb/LhcoPxBHAwS2gaRY3YSTQawvqdHWaBkUdw9MeFXv9/
	JHLEmz0WB2l9Uc3FuZNb6YzB1SbQ4bHXcaX1jSDOe6UzC2cpnPMFtrqixsOW7wTUzbS9KuFSNqt
	Zqzvg+2uv64LndbV9yu3s3uKzfRoNMvKkLN0K9a96RJky1OPUlwc+H8CZNuuYGoMpiz508NbA9M
	SF0FRHwWwcl8I1DvJmSYyLyB4lIUxRlMbUR/KgRs2AzH5fEMkuR7TnMm3X3FNXiCRGV5lRk9x3X
	NROkX6OVLOzfz8UtwNCp3E1V2rrktQhxXaU9P6SGi9gA1sV2tEdTVyd+E8rUB8819oWLG/V8a32
	Wtg7fxaFqixEaKMxtAn7KE90YoUn9Y4cbnlHGJ2KFnhFChpwZr1max3G2i/6cTQfLon/3F/VBx6
	0lNGaLZR1Kh3vWHFf0rhDa0vqTrtPspuYFV5fizvFBJjym2jXuGY=
X-Received: by 2002:a05:600c:34cb:b0:4bd:8f9e:f225 with SMTP id 5b1f17b1804b1-4bd9df4bd02mr90312505e9.2.1797596754373;
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 29/51] ceph: keep the position of a cap iteration when a cap is moved
Date: Fri, 18 Dec 2026 13:25:03 +0100
Message-ID: <20261218122526.3429257-30-max.kellermann@ionos.com>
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
index 84b100f6f614..4956d22cfb8a 100644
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
index f82abbb5572b..e84709ed8a1d 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1170,6 +1170,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 
 	spin_lock_init(&s->s_cap_lock);
 	INIT_LIST_HEAD(&s->s_caps);
+	INIT_LIST_HEAD(&s->s_cap_iter_cursor);
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
@@ -2038,8 +2039,15 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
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
@@ -3787,6 +3795,12 @@ static void move_async_create_auth_cap(struct inode *inode,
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
index e2f1791727dd..b4c6998200e7 100644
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

