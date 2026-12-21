Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839569;
	b=NRpP9rnZ1x0tLOfYzFLoLnNOueTx7CrWQuY2Bbt0kKzyoGXjrykpp1COwRMJnH4fydzl
	 rs4Rf9PrjWJ3Cn53dE0LNYf+yBspKf/styZRhHnPFUCjvdlyZhLWL2mxWqgowom4zpnjJ
	 jbPsu6WlCFqPv9ZGD8+54XfagaPDN/b0vEu0qstY0UCSXFB8jlLz1FHAFU7Ot3KHao//O
	 ReZyclJbD2mUBhvCPSvxPBY1sprdIwHjjxc0VE8cd8QM7GfWc6Y0CGhA5vqujxtxRIfly
	 ek5muV6Ab4gfMhgiSwQZVV6PA4iFyNvVmx42u8FjF/dJuDEVmcePwY+Wy31c8ru890w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
	b=Hsn25E3NVCnxwDzV9FQC7PTvw8EnJrypWGba39ttHDnLNfnpqhbv1Nf+QU1/IeALB6Cc
	 77doqrWlV+n8LIb2u1w8ybtzCpUSEYrX3yKZERt5Oi8F9bZpKdi/wXwniGNuE2BXVHDBT
	 q0VCkCMptOouIjtwXnfa7YvGYfYNqJ2HebIdt+tCnppLVa8cGUo/0I7/P+1TBlt7F6SGr
	 r9Pq3YBuFVUd0oHs/w61eKUlACagexI9JZNGKceMmc5M92ma/G3dozmVNyQJrUEGA3EIO
	 Di/GWyYpF2dYPqMrSkBo3s2xnOIgRFlLXYHHLD/3ccwV1hCFIhRDeQWur7bMkGXZ9ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GVy0Ieu5;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E253E606DEA9
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E253E606DEA9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GVy0Ieu5
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471222f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839566; x=1798444366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
        b=GVy0Ieu5HuFpDhURurGszG/1qlTwFMdLAeWZuYH356cPlXbeB4S+X20I7qzGr9RJzu
         0J0NJmSclacRpwE6qevTtRwXvBHEobToedmCEuw+7zFYHZUDjpCrXzQoU5GTeOIC8pbm
         UUrCD+awSwXCAUjhmw3N8219Sb3h0CogG2Lcn3TrQEm8uHQYNM8mhdVs10nbGI7X2sAm
         4yaWlVzUu4VKvCBqs8/8zuq3sDO63LXmlYCuLbcmWkxx2a+oA3uABmN1xDEF0XYSjYmr
         6GbihkuXoOcqdt5K2IePoQh8DZKZdjTqDDVoaMseQd+8nklp7K2lgUGYGPqrUsEzlleG
         7S6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839566; x=1798444366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwVJBmLNau9bQ6vUGmrTqDzgYFQrzjrLN/3mwiCOgp8=;
        b=fbJezEvTmJSKJg6Bjsr30XHZY1AOIJigiAoNXGpNpVZluZ4Z0Q6sqivO0Wh3qJfYYH
         S6dYo7+zPnhYjfhs25Sw4htg3XkXNh5p/w7grA8c02yEFXtwXHwU2WgDpHf3/mzZ6HhI
         nTGN/XwuGstksCQiT3mLnntM6KwzZu7IiKn88f59XsIM6nT3PS86fnJO2V70RtKcZHVk
         FGG/r1jm1bmTLztYgZY+EahRO6IVJsDeqR1tevVTMzEk3/C4p0a1z09e60/Mp8W4I9uB
         hruYEfIW8UKoYgGoYER8QK0PtxTgFysdTZ3M4rY+MAZSACwRRNvAC+A0lchTELHfVCdj
         udMw==
X-Forwarded-Encrypted: i=1; AL+hErG3KQQJfCZOhOUnDiI2ahZyiCWvyRGlA1iN9R7lphLyo+G9ImN722Gv/H+NxCg/cABNMd6T6fbOcP0+510=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM02DVw4ErSiMITaQPekqmUbXGENvrnTmU+7f8iWlpOb8TIiHj
	LbdtGtQssjT7OjYU65o9Y03VApW8hikP9bTW4tW26kTHRItGWfvOPytBvJxFqsmhyGk=
X-Gm-Gg: AZFdTZd6mMvkbBiOb3E2kNX5twA1MI5UyScoWqnJTNQ8X8vsIwhypCzqLf3ao0RHm7r
	8Z+5Nj39ZGqAj8uMZTMTFK2bTao18rIgbklqMdkUQeVbW830WPT8H9B8dL/kTCa44lLAj/JsQ7d
	9D/YtjiXPf+7dRPcfsbmWVHvtVJ322iiyzUTPbPL07mvFLomclestcPFaC99tDsffz+mx++1asZ
	2xg0jLKzVnPUMA1gAP84+UDtloigUlUkRZuAbo3MiVogf8tLt3FkfUkFQG7wAMZeUdYhRxuFyvq
	xkI1tRnfhCW/eISsbPZQsqUIZT8GiYWtDODX9IG4d20C9WVc1v79IoDRXPpNM/v8PSNDU/YYeH4
	NITL0x0eIs5yYPR4dE++XqJ2WwabRgUCwp1Ojupmc4e29q1N5W+bIFNHDFG4rwZ/9Kj8ZUR5hzE
	yJmgznhqOUmkxEMv6+ADU1CEDHr1+5xKeK5fJVFy3O7cCpiwxkpU92QotR6x+sjYJ/a+MQpmIZW
	oSvolkHoYbQ+ybtOUH4r5F9DctEcax2phwbmYS/OEMLHgvNfpjVrh3dJdqdyCEWlI2+HWfNr1/D
	omhXB3hHk9W9dLW+NO1iaiksQkXFMlgs7wunRiA3c1brOZ8KeZjt5FlP/ZJv0eWNZgzwIH8evRI
	/2UkTUXWUeD6e8TiUQb3AIbNrXQFHNY0YeRO+l0c853uA295Nqys1xo95v+ggs9Jc8gq3gP8=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr105631455e9.22.1797839566493;
        Sun, 20 Dec 2026 23:52:46 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:46 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 29/64] ceph: account cap flushing by the flushing caps, not the list
Date: Mon, 21 Dec 2026 08:51:34 +0100
Message-ID: <20261221075220.308494-30-max.kellermann@ionos.com>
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

__ceph_flush_snaps() puts an inode on the s_cap_flushing list for a
FLUSHSNAP without taking the inode reference or counting it in
num_cap_flushing, which both belong to i_flushing_caps.  But
ceph_purge_inode_cap() drops that reference whenever the inode is on
the list, so purging a pending FLUSHSNAP puts an inode reference that
was never taken.  __mark_caps_flushing() likewise skips counting an
inode that a FLUSHSNAP already put on the list.

Key the reference and the counter on i_flushing_caps, and still take
the inode off the list and report -EIO when only a FLUSHSNAP is purged.

Fixes: 0e2943878942 ("ceph: unify cap flush and snapcap flush")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 452b00f99e19..6b4c3b516395 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2094,7 +2094,7 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	struct ceph_client *cl = ceph_inode_to_client(inode);
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	struct ceph_cap_flush *cf = NULL;
-	int flushing;
+	int flushing, was_flushing;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
 	BUG_ON(ci->i_dirty_caps == 0);
@@ -2102,6 +2102,7 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	BUG_ON(!ci->i_prealloc_cap_flush);
 
 	flushing = ci->i_dirty_caps;
+	was_flushing = ci->i_flushing_caps;
 	doutc(cl, "flushing %s, flushing_caps %s -> %s\n",
 	      ceph_cap_string(flushing),
 	      ceph_cap_string(ci->i_flushing_caps),
@@ -2122,10 +2123,11 @@ static u64 __mark_caps_flushing(struct inode *inode,
 	list_add_tail(&cf->g_list, &mdsc->cap_flush_list);
 	*oldest_flush_tid = __get_oldest_flush_tid(mdsc);
 
-	if (list_empty(&ci->i_flushing_item)) {
+	/* a FLUSHSNAP may have added it already */
+	if (list_empty(&ci->i_flushing_item))
 		list_add_tail(&ci->i_flushing_item, &session->s_cap_flushing);
+	if (!was_flushing)
 		mdsc->num_cap_flushing++;
-	}
 	spin_unlock(&mdsc->cap_dirty_lock);
 
 	list_add_tail(&cf->i_list, &ci->i_cap_flush_list);
@@ -5524,7 +5526,7 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 	struct ceph_client *cl = fsc->client;
 	struct ceph_inode_info *ci = ceph_inode(inode);
 	bool is_auth;
-	bool dirty_dropped = false;
+	bool dirty_dropped = false, snap_dropped = false;
 	int iputs = 0;
 
 	lockdep_assert_held(&ci->i_ceph_lock);
@@ -5553,7 +5555,9 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 			/* the callers wake cap_flushing_wq */
 			__detach_cap_flush_from_mdsc(mdsc, cf);
 			list_del_init(&cf->i_list);
-			if (!cf->is_capsnap)
+			if (cf->is_capsnap)
+				snap_dropped = true;
+			else
 				ceph_free_cap_flush(cf);
 		}
 
@@ -5566,16 +5570,17 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 			list_del_init(&ci->i_dirty_item);
 			dirty_dropped = true;
 		}
-		if (!list_empty(&ci->i_flushing_item)) {
+		if (ci->i_flushing_caps) {
 			pr_warn_ratelimited_client(cl,
 				" dropping dirty+flushing %s state for %p %llx.%llx\n",
 				ceph_cap_string(ci->i_flushing_caps),
 				inode, ceph_vinop(inode));
 			ci->i_flushing_caps = 0;
-			list_del_init(&ci->i_flushing_item);
 			mdsc->num_cap_flushing--;
 			dirty_dropped = true;
 		}
+		/* also if only a FLUSHSNAP put it there */
+		list_del_init(&ci->i_flushing_item);
 		spin_unlock(&mdsc->cap_dirty_lock);
 
 		if (dirty_dropped) {
@@ -5589,6 +5594,9 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 				ci->i_head_snapc = NULL;
 			}
 		}
+		/* also if only a FLUSHSNAP is lost */
+		if (snap_dropped)
+			mapping_set_error(inode->i_mapping, -EIO);
 
 		if (atomic_read(&ci->i_filelock_ref) > 0) {
 			/* make further file lock syscall return -EIO */
-- 
2.53.0

