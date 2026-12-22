Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929862;
	b=qU4CGf79qxeYy33lLZ75P+78puVz6hUiV9Vc701TdUSWj71GBKFZxu1k4xOiHBU0zxOd
	 ixEa7MDYiRkF+v9wAZ3IpTm42wfkUymuE2dAaqS0E6rMCshM42c0hDv2McDijI+ZyLFyx
	 PWS7giSak89JAhUTA+RFgaZ4527WUjuP7uCc64KxPgEgvDqWhU18kMKVTfmLTzS2dhPCb
	 +La97g05GbFKAOOkBN3uYyh/vKxHO+meZFlcTZdCKlC+YA/eeRpS0Zx3sQHm+dj3GTzHX
	 GWjSH2eY7Hek9jf6NZDq3Z54i0/jtBmB34Jxv3uJuDBslqYKzPGZVL6yEJC5XNOjqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
	b=OfJjUU6+BT/0fStSnHHJblonDPA8olyRDy6WOzlpLjxpY4wwu+BonlPqM1YzAzJ+pGXo
	 9dL9TiQCuqB1zoPiY5i2kCGc2k8ol7TBR+saCadRidQ6YoPl+zXkcxLP91PDrTwoT2B3C
	 n7VBGON59g3M6TAbeOlVe/0URTgcxmeFIuLT6EBzKg8cWYwQeS4YnQOAHiG63T0ZbtY3l
	 k0NL5NMFY98AaPfCZDd00q1+9gQyqh0hpFcAHH/vokFiUjQB7GyJm8u5TvphsBR93fDD3
	 B3FczT9rL9dQERbT8NL35EPnhfRIXTn6+YrQXwNEnFHAgXX3TOKy74RGcE4F25DHY+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebCqEERl;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0388C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0388C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebCqEERl
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso5380995e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929859; x=1798534659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
        b=ebCqEERlkN4lnphks70YakBaWfGYwPZZL4/TLRXaTQ2Jz+yHL5TE1KVzKZHoPKAdWG
         xUf+0gBUS4AvHtdROcErFNnL2GErdpGNOq37HPSedIDbHUrwdkMXzIJh5bA+FkHkyfki
         6/xFhqOjReao9hlgrnNawtQ7UaPkGny8T9l+RiSaDUusRdbJgBTLqWi/cxinz0SiYPNx
         O1cVZvR6I58IVTTzJ9JMdV8Fi9qnO1obx2dMz/xcsng/e3hiCtMAj9Zi8kKpJ4L72vey
         cAox4q8MZ5YRiQUgi4LUvGZ4e0dYaC6YF0K/ufvMBv+SQ6egOr4xOQssC/8RP26PIbra
         fbCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929859; x=1798534659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7vTMXl5+RLH4m3Rxb3PHxnol5HQ/ud0VSGa7ufFkxY=;
        b=aDSTkxpCfVK7h3HIjI7j3jA2UV189TbI3l4RDkSj8RDXa3fhkq+cxEiJD5qZZLqfyx
         8QiMwnyNwXKIV3BWeR9PbxhRPl0Vrok5ew8AQDamYX5iiDiDOMPKtSKd6kAT5MZNZpjn
         cv5ZNd0RziYUh48IpTwvw8H+Jb/fElWBVx/M1qRFjwmAyu+2oDa6qTZc5hzyTbYynw+6
         cFZ2JoIub4sf8i1Ry/u7G4f5OgfdHW4wPKBIv0jT5dtQ7ffq0eszd0aizyds1NvQRINn
         Ydu3S+ezhc0jOW7pAIT/SVxA/dqPGrI2ofUMPssW9Bn4mE3s7cfup0otQZ7rDkrdMhcL
         NbxA==
X-Forwarded-Encrypted: i=1; AL+hErHkuYLMVEUi27YLYWjGamGlE33AnKCpu61jURHOXBZEHxsp2LgvXelq0XzFVX99t1s2B89FjGk6EnFx3fg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3PJ3NXmjSBNrJxRABNelSf4kloAaQojIvZjGh3ViSQ/anJsID
	dslAeuwVIcXE4S4saIt9AeDn2BzsPqj8Zd3vh8K9rhS/7o7OWH+XrgUb
X-Gm-Gg: AZFdTZciBL8ZOcCagUWCZVvUQriE6mQz1TX1Iv74n7TbgkxAVZjwsO+4zHEypyp7CQa
	JiJl41FQhxwuVacvpZoFCKZJq04AgngQEeXwog98TffmVzTp+m9w1N0vKVeEXXVRaO/eq9ha4qw
	4uGSSpsD6NurJAAPSHWlsMeXJ7oVdKUOMnuiY3puVIGzHvxWKo+hYdUB4A2Rt+SsMs7rzui8Io6
	WQZlPZX7OnRgdQb7Z/eXf2+AMyRhNZq9lbDlPAIxTVQZtzE8J6QKHrH/yaF9Ebqt4S37yfzA7jA
	mK9ocqJSqhxNnyn4ZHIlAqgdgVF9cucCkvwwrpk3R0WzYErmq5xN193LmtAQ/u6eVdwo3S7ZU4B
	NdKKeB2KuDGX/cN4Z7k0xTTZlz7a8AtQT/uZQrSqzeLoSM5Obzl7D9lbK54dWo1gWVv7fLxDgBr
	VVdpjps3PCj1/kUoUDB0SDICwse6DmUNanGDr1XAF8CB57XlQDnahvyBf0vAfkviQLfI3eJlg+9
	9KnQLKcFAiyF8+mqcCQYPz9ZOaxkqQ9z2LQVwAWoaQTJcKK289dutsDYoJPgwJX1I1Xzve6dwPW
	BB/5te4uwOsMLBOPzPUV/AbTEFnPjZhPQK+lLdFUkXyo70/+YLHfDIb/nE6yoXAdkXPDLrhafJq
	76c+fgVpA2wWZ45PWq2zQ6y1HZx+U5P6LAw==
X-Received: by 2002:a05:600c:4684:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bdcf85c88dmr26399275e9.2.1797929859415;
        Tue, 22 Dec 2026 00:57:39 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net ([2001:16a4:13:60fb:f46a:92ce:2d9a:7e74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm209992535e9.7.2026.12.22.00.57.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 00:57:39 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>,
	stable@kernel.org
Subject: [PATCH 2/2] 9p/xen: don't read the grant references back from the shared page
Date: Tue, 22 Dec 2026 11:57:13 +0300
Message-ID: <20261222085713.34698-2-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
References: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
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

xen_9pfs_front_alloc_dataring() publishes the grant reference of each
data page to the backend in the shared intf page, and the frontend
reads them back from there: xen_9pfs_front_free() and the error path of
xen_9pfs_front_alloc_dataring() pass intf->ref[] to
gnttab_end_foreign_access(). The intf page is granted to the backend
with write access, so a malicious or buggy backend can replace the
references.

The frontend then ends grants that it does not own, which can revoke
access given elsewhere in the guest and put a reference on the grant
table free list twice. gnttab_end_foreign_access() does not check the
reference against the size of the grant table, so an out-of-range
value can make it read and write out of bounds. The data page grants
whose references were replaced are never ended, but free_pages_exact()
still frees the pages, so the backend keeps access to them after they
are returned to the page allocator.

Keep a private copy of the references in struct xen_9pfs_dataring and
use it to end the grants and to reset the entries afterwards.
xen_9pfs_front_init() caps the order at XEN_9PFS_RING_ORDER, so a
fixed-size array is enough.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/9p/trans_xen.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 9c02aab53584..91fc90355c6f 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -48,6 +48,8 @@ struct xen_9pfs_dataring {
 	struct xen_9pfs_data data;
 	wait_queue_head_t wq;
 	struct work_struct work;
+	/* intf->ref[] is backend-writable */
+	grant_ref_t refs[1 << XEN_9PFS_RING_ORDER];
 };
 
 /* One per 9pfs share */
@@ -304,9 +306,9 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 			for (j = 0; j < (1 << ring->ring_order); j++) {
 				grant_ref_t ref;
 
-				ref = ring->intf->ref[j];
+				ref = ring->refs[j];
 				gnttab_end_foreign_access(ref, NULL);
-				ring->intf->ref[j] = INVALID_GRANT_REF;
+				ring->refs[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
 					 1UL << (ring->ring_order +
@@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;
+		ring->refs[i] = ret;
 	}
 	ring->intf->ring_order = order;
 	ring->ring_order = order;
@@ -400,7 +403,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 out:
 	if (bytes) {
 		for (i--; i >= 0; i--)
-			gnttab_end_foreign_access(ring->intf->ref[i], NULL);
+			gnttab_end_foreign_access(ring->refs[i], NULL);
 		free_pages_exact(bytes, 1UL << (order + XEN_PAGE_SHIFT));
 		ring->data.in = NULL;
 		ring->data.out = NULL;
-- 
2.50.1 (Apple Git-155)

