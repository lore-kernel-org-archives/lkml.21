Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596766;
	b=uPrmhkuUCfKwrKMxX+dJn122vevUYe6nT+niF7cuQtKhSzm/9AeeBjGP8mYyUwaa6JRi
	 zh7FLxRiLLOEYdbgbHkUJbs/E2QMrAN8YFODokUOiTceDq7du0VnqHcV7LumzKcg9z0bL
	 ZYAxlfuEuHnXCKJg77DOVNxFZlE2+O7YINU0Ady7XDhg8eNDVJ97B5R82KK6vJFAH4XX4
	 4sQtEji4ZXfoB13n0zMt+C3AMvg7AQn766fHW+qZGgh2t9iW8oqXsA6YIxqj/pcTohvAB
	 PVxky1geOTUwpkJsuXwWGNGD8vRZscSSg2D75KL3+NehH3nh6+CUsxqo5LVP0bi/CPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
	b=BIs8r7UEK0REO4lN5efDSfpd7OnTnzNhBr3lOdHH/OUtCYX6hcMvHvn64iIfEhTQv2Xr
	 IqTWYGK/zET4fvy53tfhK2Rwl/iOU3kjixSL40HSbR3p6qgItvB9L0bG89LT6Dg2tGpbQ
	 pWVu31TZpq4TeD+ZNrmp4lxo6MQJp+oDQJK4T6xEBZCBwplglO6eHmLMCIKneTqQEwxxb
	 RHYzXVbBsE3WcqGScjGdEoUmjaE0pTDYfql/y3plY39snwcJBQPenw/wUJzq1OXWJuvys
	 AuJIQPT+ESPUvNJs5ja3/j94JwypMdJxjUDKRsYOcL8t0hFxyB0+3av7al04icXgvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X9gRiEHm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDFE6071AB3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDFE6071AB3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X9gRiEHm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd81927addso15203275e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596764; x=1798201564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=X9gRiEHmTbk/BnwPahFHGSCpYoPdYyFil7upNE3XN6FDB4Zhmm/Hk5XL/vtRF4eXLD
         iF6LPdxJQL8bjHGel8FO/dnpiLyGTU2rH9EDZFLhi8avz0SH4QMbQcy6w6MlCK1hIwR8
         v8oU+iWnUgL39IIVqo8U9LqmTqDNa0DjIY8IhMaLq1CdliK+FP7bDvJeBRwq6T1b7GDx
         9KBJrG+n2dcVdbTq28Gt/UJFbdC+WHROmwERZOr8XyfFKoRVffAOy0ZjuI40M1zAP7aC
         8KyVZgVA8ROLE196PiSiuq9NBnTh0aQHLTu1UIH2KfppYJkpgM4sMQk+h+0J2/zWyaq5
         VkFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596764; x=1798201564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=FG3JEomanda3nY9Pb6TNr+rFlhUiDUrdDkn9qYdAi5z0oAD8n0W4CRbjSfdg9kY5sg
         5d6z97rhGtUz3fc4gN23uvd1NwPlLFz93i7PwM7rsxLIstPyZkWon6N30Q4lWfOVatPW
         0YWBdQclIk3dAi3YS6+n0Vcsn8yUJZGvDCo3vss7SLCof19g6AJA0yFIN4PgsSuwUuZT
         /YQ2CRVTOd6K3Qgmvzbda3nfUWVKNAeA3SwydGSyvhyqCncFXr4S33aei+OI4iaBV3Jc
         L1lsRXz3lt5AAl1oeqfACsTKSasAl0RXlU+qLK/+fm0oaWXD1dz7TcCihIVtwxIhPaak
         vUtw==
X-Forwarded-Encrypted: i=1; AL+hErHDqrwRfYIq2NvQrC4SkDyub3gMOJuNW8Kr92fsM+vOLLeH+TAwdKY4Mhp3CBX41C/jpmuzDS2X34BQ3cU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC4723LGtYGnVcLARtWx15vfHSRrpFenve7YeHIj+IJpKucif/
	NVGVT32smcQOSCAy9P7dhrcTuOQE9wjyMlvVmC06MaCgtSsTPVXDVJelsR1lkLndCys=
X-Gm-Gg: AZFdTZcXaVLrxGIlFATLzWZ3LxoZEX6vy4jho55IROtrJ3wI2MZd88pEoQBeawjeFno
	FrzoWJQ98PHQdISQWioZdLA8/8FI4w5WJAZEOGiYNemZeL3lP2w1L88cXTXTiwiRU8ZRLcsSsBz
	31MsT5NJorYdtPYvkK9IHbPjVUbUj7Od65GPK+1hfCdJr4JfaALPMOdEspMGtQgZ6RIZmQa5+Ht
	uvAPRCVR++pC06M/XcwWytFeptchMTHsw9ubB/HRniHLHdIwvaVhiHYppSwhp7+uVmaGNjYKb5i
	Wv+6pppkh1JR9FM1M6F6VdxIpm98M2EDHan5u3uQy+MFSu1H1QNRYxv9+0Xw0oLzjjivMmCaXdc
	75SGna7QsGhEK8oGiFKd4o+5OzBrc0cGKGQjI7aHuGEmJcofMJdvDwPJbzDk3uSecjLwYGaJOuB
	pG+Jrc1d5/XY5ZkL8Q1f+t4DB2rQVz7SXUcRXu+MiiuenXC3SIgJ4gwKOMu23VhK1CYHuI3tZ7i
	9SUdYbS3ckErr1HYuS0RBqmvHTxNYIe0X+NuBHOgF//ltSnlQwmndPVTGDFaVFgH9DnPgcPNL7r
	isO3wE4C+EEMmEBGcy6Kqr71kVlxM+baOhZOYpHsnvCR8vxeCliknJCwf4qiVMyTNbLgKhud14t
	HqXhgH0SwXSXUu4ZA8AksxuCENkdFZ9SSSlopQDaydJH35olSQPsp7PyyXLoDHUsk1CgX7XAJ
X-Received: by 2002:a05:600c:a00f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bda5f4f632mr37499195e9.16.1797596764437;
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 44/51] ceph: don't free snapid maps that are still in use
Date: Fri, 18 Dec 2026 13:25:18 +0100
Message-ID: <20261218122526.3429257-45-max.kellermann@ionos.com>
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
index 101d02ae77b2..f11f7443d25a 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1314,6 +1314,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1351,7 +1352,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1361,7 +1361,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1369,10 +1371,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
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

