Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839588;
	b=2ZvoIEmcZziEtE5yFovnQgXhJS+rjhsLvAgrQfRn7mV4YyqDedg5nbExcm/ARm7eEPEn
	 WWqrh74fDCmhmse8rvVKHLHNszSUT22eUF9Qx5dVxs7H0eGHlxsFD+nvxQAn7o4iaZjo8
	 ZXL9vfOjkKWhFLV0Yh1df6cKKcKbdSdOZbApuiKFehU+U6H6084RVCe36yaTW4G+SgH1a
	 5SffCwjLQ4JYnLUgJI28thltAo8R/F1/gZLTNgLeFGTDzH6dvjUAAgG1bSCARwHOZwyRu
	 1v5YWa3vN+6PMMWsWctlUnNjSATbQ5co+HyHd+2K8pg5udANWqG0uSNZUBHmdVdTspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
	b=r83ECoKPJtLAaGKnjgixs71lhcCDcRunjshxEMu0JGhF+7ori6F0LyXF7FSOcQIaWv2u
	 Dya8wrBY+varGR4sFDhW7jYXI4Up4NWSffWNIna3GsXpQ/GwGAB8P8jRQ5NEnYIlM5zdA
	 +tqY3NYpIP2u/sbDQOu0V7Ex44Bs9uLsBmovdBMiDyOFMBQW9iev5gcD9SqQ0ESRg91pI
	 hpR9BLCn+GBtgICHqFmb33IgCwpElrghZ98pUUuJxdohEHndMqMUCQK7WwI90eTllhsTZ
	 1XpEastFjbHQNQp8kseHtKcpzlC6kpniWw4SKxNgC1hrsdR0wpQxPXy+HM7ZO0+4bbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c1VAk0zh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CAD60752E6
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CAD60752E6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c1VAk0zh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so6350185e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839586; x=1798444386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
        b=c1VAk0zh0LaGNDZSq2TBB5xHfRv58AdgccJUXzeQnYGVPeDrnGM0TaUUOAyCPrxKLa
         zU6/3bshFa3mQELYYMh9osehEvRo669UhhtrEduJQs7A3NmcCGg7FmotSOY1RpE0ODzS
         43YBluNCC0Ozdnx7O2lZmHqFaum1yvtUz/BGT3uwsjtE+CSzCHnD0duEu+hNZXghAbED
         bXGakWcGq3cRlNODiVhjktqdd3raQjAJGRJYDz4sZUK7HoZtxK1Gu1/550R3WnGexT0b
         WhRoTrWl2j2kQXFlcoTZkdfEIzZ4O1IulwuXRtfcsz2Pm4Lb3yRDwgmoSRB7GOKxcbZE
         Y8OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839586; x=1798444386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
        b=sdkEDfj7tg0+FI2g0ytmgRwzbz6FipvaEQbB2XSGgDYmpDHAIL92BqEbp1r3gGpkXM
         qvw5YCzzh+ZuiEyJJgeD93MBugtgNylgrcAb/AbfTnUtBk6NSYnj1ZesZHqoEv1WICJ0
         Q3f6YzA+8j4qC94zteLjbVa+BwVbYjUe4D4l8Y1YECxntZo+FMUPWcRpcIOxEiUecBz8
         SKMcb0cmQPHGOY30hg+PmWtrCGiuQBpzGXxPS0PDTF52KTGsM2gxkMDPuXUxTd8Ljlq9
         NkuwXT8HLDzzFBbU7epIizKT4hkB2gm9TYDSrTglfNGsutVwEBR2GWZj5SGvB7zUHUH4
         xopg==
X-Forwarded-Encrypted: i=1; AL+hErFudO6sl1hBoDpxr8QYIhrLIfZG91gSDnVyCl703vgsmZJozwH4RUgutq7dSFH2BW+JTNVr5FetOW+fNE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO/GMRpbSQ+PAofsJb9ZV0IBbhSI1YX+d/g6XK8Q3MWODhifpp
	/gKpNtOAjJG8RTMepdIP/1ZM/tjgDXqC3+59WvINqs08FfJHd+nAvX6venLnbp6phIA=
X-Gm-Gg: AZFdTZfg+Cyb13t+dFQVq1nDUytzlGSf+7Zwv0bNYcyFF/yd5GuNlS8R+ObqfqaqDuW
	6Jd5YGUumzQDNckTGEXdVm6KGA5oi43kEiyXjOuoI5ArS4889UkL3oMZATvfYCn83qh1FXEm6Gq
	4j8rhWvruUq7cpfgtTYlzxhCIoPU7VksMCjhHxc0I33Ryt7EW3hhuqPo2ByvwKiOfaz4hlinqed
	vnRTwH99EI+w6a8/oXQGDAcOGKZYd0JuD+aXhcNVfxRr2zgDydiUclsUtHZ9K6PwdI6Fh7ChCR4
	naQObHIoc5lIzAHK34TD5Qx6E+cI+hKSFA/CFpsP2GHp8Uf6q/9cT4zPsSHfQwCfzJgd2M7Idz6
	h4F8HKUUwBS8PUP0ZTzURSpLshHbImoAa0FSc6kx2+VMf9XtDQyWZKllUXqON0Suz3pvaANWpaL
	BeeZYFyB99l2E923xKINEutAndaWbo1stlcfMSxQx1oGdRht7I/pccQHdbArf50fP4ifTdtQOUb
	w3XoH6QXpVvCdwz3mb+cnLtvN2bPx2LzH4R6gfpOiX/byQDX2pwOhW5IU2+uyvv/TtZJp1R4FCf
	MpJJ3jXxVODheZXlP5K6ORS643tc3qTJBxvjD6foOlBk1xFqfO2qU+Om2mF6rRz4GwWrGAHUs1k
	x2+oy6i2Dlbh+ucov2DBb/2w89GXo7C+0Xqw8Hvvf3nMpF7cE6w==
X-Received: by 2002:a05:600c:c16a:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdb6f77d0bmr77908365e9.26.1797839586114;
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 57/64] ceph: don't free snapid maps that are still in use
Date: Mon, 21 Dec 2026 08:52:02 +0100
Message-ID: <20261221075220.308494-58-max.kellermann@ionos.com>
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
index 36dd47ab6feb..138455a5e7be 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1316,6 +1316,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1353,7 +1354,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1363,7 +1363,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1371,10 +1373,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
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

