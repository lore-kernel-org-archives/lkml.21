Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018307;
	b=eTJVE5eeB4+iMBl38Kj5z7cbnz33DIu6K0e93MfVuXrYy484Je9Qcl09adYo3GiVcZHE
	 SpHEWMSzO8XRKLDa2JdTSC0kOR6zc4sryNPBe2ZqhturfaIg4E1C06+AVh6ITdnjqHkvj
	 RMrzdbzH4yY5w4gknfvUi16ievhBiZduhL2USwl/GDKCamHGmoZ8p7V86wLOX5VX7l8U+
	 04BtYnltHpCQna+4bemUs+wNr2yoG2a1W7ulJXHrcdwIWEwd4RSX0Q6xYs0BQgwdOY0ry
	 VtfI73iu79RqiWs/9eLa7HglrlC2+hY0SBTFTpNpNEfCCoc774wtdyLu3MnU9EVvIMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018307;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
	b=N2zpCSHqd9WZ7oxT5RfVOsAZbiCJTyR3hE3LrMw379IRKIz4aGOL4VrI50fpSAX4iAUb
	 03Fun+gAvrNu9/wt0zbAQN9pbSX3//pChVHS7HtFXuSRFjgA41N28s39MIesmlI9ND1Zq
	 Klf9DC3Tt4dvcZVLSdFYhP/IYIh7pFe0rWpuOXsGYObqQp46r3ENg+PvENio0Zy4MNk26
	 W5QAH+3Y/0d78K0DRe+Wi6+zVic3Zss1wuyyHjsjRsNw7sFoPPgWAreNBXfEI6Pzi2EFw
	 5jRJGhILJ7dO4RPEBI+5bv95iv151m+qxhMGIuA7Vnq1xfAkZjI4c96P3YvVPgSpgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FZmbTYYZ;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F25606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F25606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FZmbTYYZ
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cde1479f76fso5280106a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:58:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018307; x=1796623107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=bj5UDYgjxXzxONxLY3ZZTJNsH3s/s8a+mmx2iPVbUqn+WLLrLVvKXvHvSMx3YVw1Pf
         X6EiHnqfLTOTdCjziTZwW6v22t6zK8w4mm2S4qrv5SnBg9zKJo+s3SNCjvLtc2Z/FOqY
         tgXwiS/1uYxCI/+SeNqjFoOJraZYww3je9C9Fiv3U/EuL9Q7MZG8O28iOSMRx4cHAxES
         +rEnpR3ONeSkZ3ocDwzFt1yJcmA3Hl1I7IO408YPxL5pnHE6OFvJCkp9H2yx8g58UNLD
         cChs17vrjwkHIkD3gRENgQiUe1a6T22jSHNT5F6v3rMGp6A/2/flHiv+kjeyV++TXR/E
         VfgA==
X-Forwarded-Encrypted: i=1; AL+hErFJR+m1Af7VqOccG0tInLVrvuU2qCwgtBl49GOajOWv09XnEbuKC0RH4QtYdWm5ADVWom5ZTLvX/WK2O/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UnRqsDZkMb23tszWyBtqsfjTll07EB4v78Lhi7pzlOIB9cJq3
	Lvnr0Y4eY/1Qj7iXiHnzvQ7wPTwB7Q6UhnKHBwUlrfcD7t/QQ+lLuYry0+SlTL3Z0+5iGBn/4yG
	sNRNJ8BJYwJP5r6oQR4JYzC2H0eZ/JI6NmTGbK+8UG2eyYnCaPUfhsrbd2kSmtsVD0Sg0iEgdcY
	yfBbkrJl90QbDm8Um1tQKFxX6JdUzdqRHfenL8B+rORUduF8eAFNvy6q2JN7Ox75RMU6PRQpZe+
	J7K0NDuyPLwA/yxQw==
X-Gm-Gg: AZFdTZdJw0ovt3BMq0hUFrXvQKDSa+Y72Rz8S0dY4Ce6/J+JeVSS8R0B++NWdXNle43
	AYLVid+5IYjuUHulATJ4KW/yDVeR37b5yFK8STtYuT1zLsVZ5CZGbyThAv+bFzsDHoZgtsDlpCB
	QsTnxeInNlq0tmA0qaauAhmE0Mryhnda4LufeebKcqUXU4be1NB2blpg7um00AF7MuUCEILxmuK
	JSkHk2LmC6Rc+BDPEwnuBEGiVsUhDwLm5CJvNf/YlV9dLFYiaPXysyODqkBPv8yq+fRhjWJVIEw
	XuCU8zRnrBZlClPCacakFMoxL/7UiIemst/GR/9YNxTT5EEVtxbSGVaADLmDXo2ZjTACTtZJd5h
	up9PQsUpKCH+dI5bBgSWzJ8DprJUX+8Gb4hmZlEIrwds3zsUkjpn4YXd+UmOyLjNkNWdzINKQ87
	UGACsIk/9X7AmySzX4jEy2MEYRmBBX5gwwqveO
X-Received: by 2002:a17:90b:4ac5:b0:3ad:b7d1:8631 with SMTP id 98e67ed59e1d1-3b41c8d95cfmr33532946a91.17.1796018306720;
        Sun, 29 Nov 2026 21:58:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff51aa0sm9270317a91.2.2026.11.29.21.58.25
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:58:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b597143a81so913129c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796018305; x=1796623105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=FZmbTYYZykPTvToTPRgLjgOBveAeq9UkYpC3gWe7xeRQhlQ8BPOU7KrCTUKwjPZdyo
         7rjE64Jbo15ePt2ICPOshpOrWxxZ9rgy7rDXRVRNl8IXSJXyelJ0RWcK6eiKg3nRvZvT
         8itRxxooy2CcO0sg5TfbQkl6WG5QZ2f4qsesc=
X-Forwarded-Encrypted: i=1; AL+hErFp/AQ8rAVZHCTvmDmond9WQxFqbSl/AnVqH2HCzDP/oaoRgcM/Wn62pJTKnD2s1MMsxr3nbNbw9U5FuBw=@vger.kernel.org
X-Received: by 2002:a05:7022:b043:10b0:1b2:471f:c4c with SMTP id a92af1059eb24-1b5568ce1f3mr32950855c88.19.1796018304521;
        Sun, 29 Nov 2026 21:58:24 -0800 (PST)
X-Received: by 2002:a05:7022:b043:10b0:1b2:471f:c4c with SMTP id a92af1059eb24-1b5568ce1f3mr32950834c88.19.1796018303914;
        Sun, 29 Nov 2026 21:58:23 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111911159c88.14.2026.11.29.21.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:58:23 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v11 06/10] bnge: remove refcount from L2 filter
Date: Mon, 30 Nov 2026 11:27:32 +0530
Message-ID: <20261130055736.2306367-7-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
References: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A reference count was previously used under the assumption that any
context holding the last reference could delete the L2 filter.

However, going forward, the filter will only be removed by the same
context that created it, making refcount unnecessary.

With no reference to take, bnge_alloc_l2_filter() now returns
ERR_PTR(-EEXIST) when a filter for the same MAC/VLAN key already
exists, instead of taking a reference and returning that filter.

The L2 filter hash table is no longer walked under RCU.
bnge_lookup_l2_filter(), which also takes over the RCU lookup wrapper,
and bnge_del_l2_filter() now rely on the netdev instance lock, and
assert it with netdev_assert_locked_or_invisible().

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_filter.c  | 33 +++++++------------
 .../net/ethernet/broadcom/bnge/bnge_filter.h  |  2 --
 2 files changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
index a8bb441ebef9..6316f75ca36e 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.c
@@ -4,6 +4,7 @@
 #include <linux/kernel.h>
 #include <linux/dma-mapping.h>
 #include <linux/jhash.h>
+#include <net/netdev_lock.h>
 
 #include "bnge.h"
 #include "bnge_netdev.h"
@@ -13,8 +14,8 @@
 
 void bnge_del_l2_filter(struct bnge_net *bn, struct bnge_l2_filter *fltr)
 {
-	if (!refcount_dec_and_test(&fltr->refcnt))
-		return;
+	netdev_assert_locked_or_invisible(bn->netdev);
+
 	hlist_del_rcu(&fltr->base.hlist);
 	kfree_rcu(fltr, base.rcu);
 }
@@ -31,18 +32,19 @@ static void bnge_init_l2_filter(struct bnge_net *bn,
 
 	head = &bn->l2_fltr_hash_tbl[idx];
 	hlist_add_head_rcu(&fltr->base.hlist, head);
-	refcount_set(&fltr->refcnt, 1);
 }
 
-static struct bnge_l2_filter *__bnge_lookup_l2_filter(struct bnge_net *bn,
-						      struct bnge_l2_key *key,
-						      u32 idx)
+static struct bnge_l2_filter *bnge_lookup_l2_filter(struct bnge_net *bn,
+						    struct bnge_l2_key *key,
+						    u32 idx)
 {
 	struct bnge_l2_filter *fltr;
 	struct hlist_head *head;
 
+	netdev_assert_locked_or_invisible(bn->netdev);
+
 	head = &bn->l2_fltr_hash_tbl[idx];
-	hlist_for_each_entry_rcu(fltr, head, base.hlist) {
+	hlist_for_each_entry(fltr, head, base.hlist) {
 		struct bnge_l2_key *l2_key = &fltr->l2_key;
 
 		if (ether_addr_equal(l2_key->dst_mac_addr, key->dst_mac_addr) &&
@@ -52,20 +54,6 @@ static struct bnge_l2_filter *__bnge_lookup_l2_filter(struct bnge_net *bn,
 	return NULL;
 }
 
-static struct bnge_l2_filter *bnge_lookup_l2_filter(struct bnge_net *bn,
-						    struct bnge_l2_key *key,
-						    u32 idx)
-{
-	struct bnge_l2_filter *fltr;
-
-	rcu_read_lock();
-	fltr = __bnge_lookup_l2_filter(bn, key, idx);
-	if (fltr)
-		refcount_inc(&fltr->refcnt);
-	rcu_read_unlock();
-	return fltr;
-}
-
 static struct bnge_l2_filter *bnge_alloc_l2_filter(struct bnge_net *bn,
 						   struct bnge_l2_key *key,
 						   gfp_t gfp)
@@ -75,9 +63,10 @@ static struct bnge_l2_filter *bnge_alloc_l2_filter(struct bnge_net *bn,
 
 	idx = jhash2(&key->filter_key, BNGE_L2_KEY_SIZE, bn->hash_seed) &
 	      BNGE_L2_FLTR_HASH_MASK;
+
 	fltr = bnge_lookup_l2_filter(bn, key, idx);
 	if (fltr)
-		return fltr;
+		return ERR_PTR(-EEXIST);
 
 	fltr = kzalloc_obj(*fltr, gfp);
 	if (!fltr)
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_filter.h b/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
index ea1acefd70b4..372657cba43c 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_filter.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 #include <linux/if_ether.h>
-#include <linux/refcount.h>
 #include <linux/jhash.h>
 
 struct bnge_net;
@@ -49,7 +48,6 @@ struct bnge_l2_filter {
 	/* base filter must be the first member */
 	struct bnge_filter_base	base;
 	struct bnge_l2_key	l2_key;
-	refcount_t		refcnt;
 };
 
 void bnge_del_l2_filter(struct bnge_net *bn, struct bnge_l2_filter *fltr);
-- 
2.52.0

