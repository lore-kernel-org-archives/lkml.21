Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441163;
	b=0IyKGuf0BZIxYw3zTz7oT1kRprKwuLSm8EMz+TY/vmcTDAyB+lLSM5pP5Vgiil57vnNe
	 o1hXZYf9KMwwUyWtxUXQqV5y72MVDW6kEUKmVxQDxD++AxUS5KXFcgk0Z2e6Oagx6eVEL
	 ipYQU2fCUuYGJnP6hrg/N3wlRIIt63ziB9MbUQ1gtwXjK7A6eQ7VTza7x5/k+FYvW9WGP
	 TpUfA0h1+g6wPoxmvALdeOoxoMGHIr2BfO/4A8IB8SLbwCOxhNAHgDBMhShSJyCEXCLE/
	 lp6N4ed6JVDrKXcb6IVkf4viGyU4RVFCQWMyyRmhAlHgev+vZgNpL/Bv4nnnvSuPm8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
	b=R2zCeI4ZmV83GJLgd6T8o2EeIPGFY4RZGtDnPLR2Qwyrt27E5x1hDZmGJs54xL8OUluW
	 Z0K2XMsAU3HBFPBvHwsMvxxCUhmovGFHKIjx9w28fwKZ2yXIPHiHtlck1ty2ZU4dWT57/
	 JqwYpopUVH4wOS+YtYuFzyblwn9Oc+uSGGeeP4KU7/J9mp3xL3WFu7/SAZLgJZI8wSw4V
	 AeCq40bEajtKfNTDTHlzwCYw8Z9+P8iCZ3grrgh0oB9ev4ylWq6AjQWvtxzYeIrMnBAzm
	 fNsTovG4M/wUi70D0rhX3mDVSh/OxZ1QYQ/dyZCVNW/+RAe4/u/dz6UA0DrED+G0XWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XJWptCzb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6041A606A695
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6041A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XJWptCzb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so9268675e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441162; x=1798045962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
        b=XJWptCzb09k+wpEhK5GCU6s7F+nfZa0uX1mNGBA7nr0ZTSDjPRauJjsLrTyeuOPb4J
         /CtY/IVIrLNU+MWKlfaHsao91jxHKQH1Mv/1mwttrfc0klUmouFV5RRKDWOcRpMEysrY
         u44xbYuUcCAensqHbXPb8oXl5C94jIra7CZyFZAYKI4UUGC26VMGJwUd2jZpDoc5jkrV
         JqRJ+GerFHPm2oSR+1VlrOvlKSWP0I3oG7hgjUYMzS61r/Do8WIPtB/z9Zft7ZkJsD8R
         2kvJQQ4Cx3wgzA4ivqwBQ8X+M1zdPt5GzoZ6SFIisb/1PhQ/8LMUpgcnCwssD7hdhF+l
         JX+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441162; x=1798045962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
        b=PWgwxvgVpbIPtmuew8ZG7ACPRrX+KuhJ2qS1l7Qp+/a5VkaA8p3XqmQJptXhs6XqxB
         XES9YE8XH6vXOsMgtsjNx7OwDmJmaI2cdw5gohP2cmHOQIroYQotS+/Aw1QmO8qevyRh
         NFhgU3F3TzjcgYnLdhWpJymofYldIUY8GwsGJg6OcVryvbqTufApP7PwOaUvP0jBK0P6
         UNQFB2UZ7Xbu27VZ4QFQWSwTRTQuEp0dmflDoDpghGVu7UNdkltbn8TairmNiTlmsRnn
         AN93T8gsXs9CDeKlaaxyVeWDdbTM+Lb8CVE+zHUfwqwt2f20ZGWmyjEmKNUz7qHjHag+
         oYBA==
X-Forwarded-Encrypted: i=1; AL+hErE5CrB9tO3IkNQHfcf3ZsxagrxdbLJmfOL3G+HnPxPefLLfeWnsU+IYlwD/Szog/OjiqPZ+2D2QRFJ4lUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEryl7krBFJDbRt74pYOZy6e9w1Z6hUnrhM6x4UfFs3rqJsznKV
	BPNLMWz0AkEmqXoy00GUf0N67mH4cH8RkYmaiipMr5hdhe4pgqfgTsvmYXVlts/0ieU=
X-Gm-Gg: AZFdTZcMXUbbCWwOVFJTpRitotAvKn3kDKwZ0/kdykFvtxknIgGPvNI3X+ksKKDvOX5
	wFAx6af8dztM8e0aAKtjYSw8AM0SYoCrzNH2lo/GYf5rtx+TUCVpXophrVhVGPcQfrBxJI33dsl
	9c+sdXivVLrstyWnm9U+D792EUDEMzi0Yx6HRr0lOOkeChf2uk7TilXDJXcSOGZ+Mrpu9peqxvq
	JrgG10UIwi2Qk/eocm0ag+Xd9NId7Exb2OzgrhZO4wKwNpV0glBtxT+sPjRWkDnV5R2kA+0YMmG
	h4CgNsx9ZszXQvih4rMKs7+4UNxYmQWxp/4540huK4tB1Jtn6O5gc9kmaHZJPvf2Xsy9tyE0HtI
	C1f90613ImjvegFHdJw1quGiRJ/L/keEitoDhgOmZqe25InmXG4VxYy3F7MxYTBtp6O1wLtAAJ0
	bZLgoE/JTfI5RhuNivbTt7aKI7zS2blZYFu1jjD5MI6Wlt+Bzmm48ihXz5WhSjaWiMqaWZmXnhn
	FhTDljFyCUM+Wu0b4s8Fo6n6k271AWg0l6Zxm9zUoXOuBglABcDXJBcKX6sjUgRsMU8mIhPdjrg
	J1I0IcpP0TyGpV0Dy+xNLWDDvXNvwO6zT9r35lugjNRMfNO2bb7VQz6+hzzo2ly+L99ZkTmImFj
	gmrvgGENk2bmxaAZhN64ejQ0hXzfTnotkAxfE2oIoc4fbpEad9g==
X-Received: by 2002:a05:600d:8:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd92ffe3ffmr52012175e9.3.1797441161553;
        Wed, 16 Dec 2026 09:12:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 09/16] ceph: don't free snapid maps that are still in use
Date: Wed, 16 Dec 2026 18:12:17 +0100
Message-ID: <20261216171224.1546604-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), a corrupt snap trace makes the client call
ceph_mdsc_close_sessions() while it is still mounted.  That calls
ceph_cleanup_snapid_map(), which frees every snapid map, including the
ones that inodes of snapshots still point to.  Evicting such an inode
later puts the freed map:

 WARNING: fs/ceph/snap.c:... at ceph_cleanup_snapid_map+0x40e/0x660 [ceph]
 ceph: [...]: snapid map 2 -> 40 still in use
 BUG: KASAN: slab-use-after-free in atomic_dec_and_lock+0x1b/0xa0
  ceph_put_snapid_map+0x36/0x2d0 [ceph]
  ceph_evict_inode+0x59c/0x9a0 [ceph]

Remove all maps from the tree, but free only those whose reference
count has reached zero.  Leave referenced maps and their anonymous
bdev IDs to the final ceph_put_snapid_map(), which already frees a map
that is no longer in the tree, and now releases its bdev ID, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..d87b3539c342 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1308,6 +1308,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1345,7 +1346,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1355,7 +1355,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1363,10 +1365,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = list_first_entry(&to_free, struct ceph_snapid_map, lru);
 		list_del(&sm->lru);
 		free_anon_bdev(sm->dev);
-		if (WARN_ON_ONCE(atomic_read(&sm->ref))) {
-			pr_err_client(cl, "snapid map %llx -> %x still in use\n",
-				      sm->snap, sm->dev);
-		}
 		kfree(sm);
 	}
 }
-- 
2.53.0

