Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526834;
	b=xXM8ZZNjtC2dpVeqiVPZqyVzWdGriCCrzliALZwlLV1JTjUWr6YxVvfMHZbKBu3GjShO
	 nZOPl+cis3ak+z2YWG/Z4sw/YRBR5VN5zxiG1d9Vk33HmMRvlGgXCR80clj0sE40hLrAS
	 GPu0YqABqXqMa1jiZZH7QhVPCuYRlrFwiAcWD0TJhRfSkbglsuSx3QWVlVtPRR9oFjyhF
	 TlazYT+yRoKLVYEKZBqKyoigfiUCRadAQPvvg8fzdG/9SbYW45Lt0583owkKp+u5+kYn5
	 WOfc/PvIU1Vb/YJl8hZGrLVfKbYA4Z7soNXArzSckUSac/oQQLLNyEUI6+HTaX27CpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
	b=ANBX6xTSRoO4ZRtchC7HirictEaJ6kXS9ikSP/xg+VnAP0qeFxgplfQ/MY2JOnzsanoK
	 wbbPaNlX/JWhsyp6CKkoOYRfVgAawFXDBt5BWROePlR75a6uapsYLPRa0ehe99Lbuhblc
	 4mrHzqPWIhKRNdh982WYwbnN2LhvxCHm2+64lySk5FoPW6oRoqGJgUgb5vGPhXeDOsUre
	 +0BtMz3/jfkycNt1mpVCvyktOYKSgvBt24PAqQp4v6SvPLYWJo3VEB3CVeqbz5mvgV92l
	 aPAztExw9zWY1NUb8gz6E+rTVr9Fojr9SDLQWJF5/yJS/fuqhvArbIlw9FX812CKj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bhywRp7v;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7035C607057E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7035C607057E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bhywRp7v
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563193f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526833; x=1798131633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=bhywRp7vz0WCbUUQ5iC+hyNDRigg6PXbwOauTzEZjcQfX+oGC+5VDU4vdULCUEp8kE
         gN0di40ei2SMrw1TWNm1W5VMsvm1UX1idmnXsE1bFThf5UN5zgVJauxFFGodykyTq9gM
         F5tPNT3hgk4eIsMQ+1Iq5Uo6QVS58+xCLSkX0W9xAHhU9grlm2lZUeaEYANfEjrTWTG/
         TNjNgHE1vIQeVbgNdia6Dngao5xEN4UX45KzZb94X1EeS+OZ5k+D6PRTi5NnF7ltWVn3
         WeXZ4fXrMB6th4/pQ4V3R2nJAGjh+k8RAvOBybUWVUSTrww4tQeiCfwUEbYtVUbnxIdy
         uyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526833; x=1798131633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=QbHmByYm6JIcv90EYrG7lTpUeh6JrVpwvcrkD9O3cWzO5nCsjHE0ygGgLynq89V1k0
         tlfmzMg2YzGtNhFi6/yk43fQLSykx35LOkOUQoZ6RlLorEws4Csin8syu0wa9UirgdyK
         IaWogTkc+9xuqAU2kr0VmJldXRWDKk1Poa8bNu4psYQkTI6V1Y2N+1cWGZLnN1ypwu5M
         eZifFCWBPuRLepvbrnmi1hv6m6RCXf4l5DGejkW7dY6Qg9JtDCKBpdgSl4F1Jne/dxBC
         aLiKe4DPorowPUQoIZ+PRr6lmSnJTvB68ffv1dN6tI/D6G8rLkolYRbHip0FGpg5LlmD
         8Awg==
X-Forwarded-Encrypted: i=1; AL+hErEMqbjk6fuP0r+/rb0fXEXwUPpFvaClokjy4J2NDSEHZVAvJHPKom9KO1vgWlV4CP3qSks6fnJnMcTu4GA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyVgAQfo4MkHyMuavcMYFcWRgZ/SMuWVmqFOItxPINVE3sDtk5
	XZMuSsDt4garIlPaC3YRf5T4nXm0c/w20m1eEqKTRGRJ+eduTCBrFp73Ie04YsB7IVlo8S+2AGE
	RpapaQV4=
X-Gm-Gg: AZFdTZeKtDsqnJdw7ddJuBSnrm7P3MxYeMUF4i4Mw+EcZdcMWaTG/EM0PpwSj1a7PYv
	4jr6E/X0iF6lOLCvtqgPCHpkjAaU5by7eOn9xdBMSjxHrQphu2gV3i2rDPhGhk6U+OfPxdbAB/d
	4uz6CESMHmi3Gri+U0VvT5KdDxsP/j0MhwFqexaMe0gXdJV07imDJAuiFG2mZDIzipL4UdtikOq
	FgrD9xtDf5vdwbacUpQYWBCQ1pJ9lCY1kRotrJ9NbJ0IgOTtYBpVTqnwBnYPj6zWnG2efR1eliw
	rfSTtQEg0vzs4Pw1kpCNzpA6bbeTs8dxq7kFSajIaRSyF3wkuWeL0hOZxWEBvKiO11pPh3STb/L
	+Vbg5hr9VpnfFsJ6QptiriBg6i4/Z46vT+D4Ow6HCCJrZTB6xjcNRqqhccqLC0v5vectpqEIrm/
	PmJm/1DGsduC783lNJBBbwrHMIycVDJoCQ0bkIz4iAK1+tf/5Zt79uHNibmSjbmDbPWajYAV7UU
	1qBvssr0D44aHabfHemQocic0dS59NzsQprs8KkEVE6BbrEM0RMhNuBZ4ZNfmv744ZVXEzqXre4
	3R4a2zw52e2XsPexv7NAF7HG3mJOiWYKYjfxBgmrXojfMZC890tRUbjC4uUovkV4r7t8SDXOrwO
	eRQjUfwbT572t/kcI9nk+YEWyeF++6pm3XXS9Y8jVf+zknhMNmCtgsMF3gbTbja7+LqQPr2eV
X-Received: by 2002:a05:6000:4a05:b0:4ec:a2b6:3615 with SMTP id ffacd0b85a97d-4eca2b636c3mr3236309f8f.54.1797526832855;
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 36/43] ceph: don't free snapid maps that are still in use
Date: Thu, 17 Dec 2026 17:59:48 +0100
Message-ID: <20261217165956.2732454-37-max.kellermann@ionos.com>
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

