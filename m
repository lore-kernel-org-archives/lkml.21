Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131263;
	b=T3v/S4QMB13+6WCuFBVw+4LmcyX6I/3ujHV2llpyLBsiJjGJFFyAwetlkycUb0YjxCsh
	 6ieF9o1XTDtJHB5YpxV8Hq9DJOAa8KIE39THZlSHHuoLGt1RNRZO8xq+r7DhcZm3S1yJC
	 sUSHre8fNj+CMrD/RKuYUVWDxzVkrLsYTo07vOVomAupoP5K+TKZEHwvp8TwYsSxsWC2M
	 xErL7ZnddFOc2EwgblMFWU7ynZGMVGEy5DN4G81LoG7y/WU4fn7tfuHL6BRkJ1RvV4UoV
	 L3j6cbYf7NBW6az+LZr3IRtNXJJO68T8Shjps9YGQ3YoPL0H1CHV6oCo8hmWmKUqZ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131263;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
	b=N1mAo+3pxQz/8mW+P6BmzWwJIYJrI0ZPmx9dDviRqRA8l41mECj07vtdxpcTzgPYJIdU
	 YMmOnXviHgri8AH0J4+H/bWZ0A5ENSU7GL17agBSfvK7kt0u2d4GLpRogRCbCDW5vSx0B
	 aJkMlkkK8jMSOSqEpHuy39pcV+fTZsMQPurjsqLipVBB5bsqyqPHrfIxhI2wxDoDHz/2V
	 H98A4DBkGkybOmBmfVtNvEFUuYzkTHd92OOIzmAdTR/HkcJl/GARdT0vzywCUarth3P0e
	 UPYM54WakmKjSrwNQnob+PFawxpA4KhEaxiJQBNvbx1dmRMzh4KCTFh2m/OmipqyJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UUWlkKZs;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA305606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA305606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UUWlkKZs
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7666420a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:21:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131262; x=1796736062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=YTDx+K804+3kz+2dXKz2YCG1bFWW+4xY2ZpJuROnvo1Wk2CXiYCSCY2NFnyy/+0WOq
         avZiMwdmh87CcQeM8EMzPl1NJzEs8LQM0LherWAZlvxkLq0lE7u6AWdCDvA97IZVOG5A
         8nAywnspF1DcgLbHNh/WYSNB1wBn77OWiWjuErfNUhS2NU63zFxO+TmbbKUc+jvYYzGu
         wnwqJLVNMnaC+pwPuwCrbH0hrxgr/USeLZDWswa8Aw67LW1SXmv3RoJUBju9o0UPxcIJ
         A3V29W6KhX8j90b2H2gPdOQfUDd6gNgSTJdgvohibnhDuaLefan4B2kkQ4e4nkuL376I
         d9YQ==
X-Forwarded-Encrypted: i=1; AL+hErFcbJf19EOhL/EE6dEWLVwaDRFDHFNePlZixCHGxwXxcvGoSEgZ3igQ+hmtmwtJyzsHubZL2XYIiFvZLqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tvNFnybMyk2J2vaxHBPg2SDx59DGDHeiCXk3UdeQRvYdrDZSe
	ULtPC3mbiq4w6VioIEsRv1WsMIi/nbGJdGbAVZcoD48WXeaF1yW/QWGi5vrxPWskzXvPmUPyoQT
	jX1z3BcidryvFv45ZFLr1BktcGrLDI+0xaRidZmVuYz432iKUH8kLQdY485mGUxnIRL+R502D21
	/uIXzgG0Y1Jp5e3m/SfC7m6/O0bOghjS8kpwqxTDXy7lB3YoOHIM8urt6pvnrlwqRO6GawVhHNI
	lPYUK1x/JLcQMA+KA==
X-Gm-Gg: AZFdTZcTp5rCDfkCAgyd+tsaMEDaiyGz6w1QWQCVUWADp3RTnkNu6+SQsPcTY9aousN
	Ane/B7ol7QSl5st8REST3OzxYOQcBh1CGiQgtr1HEsDD8Vs1eYlOltaJfjKFBxG0FfZmJdqYro8
	klNLTHpmfjbP1nxBX/Vsy23NL7Y4TNCuusttdQcxobdMPZnsLErsT/9n1bsF/IJN2E+VI/MfA3w
	wJlqQhU2XZTYT7/vl6Cny76CknhXHKkS5Us36OiPxpH4BeLWdYc2ji9zixtqo5ECUbuIuNXac21
	nwwJnZe8Qpvyzv5JKdUI2sNjtlsB62cwk6f5ftzKlMiECWln3iy5c5/YqwG0bD0Am5yN03A2prF
	9PTWkHCOW7N91BsU6e+11YWj1tKAb8lOf+zIxQToChWnMrdlbbpFORJfjXVl7NZfxO91elqIFGM
	1SmxNafQ2BahCMxSPOtHeelPnz2iaaE2nYKUVP
X-Received: by 2002:a17:90b:4b:b0:3ab:e588:c2a8 with SMTP id 98e67ed59e1d1-3b41c9ba0e4mr35514832a91.64.1796131261823;
        Tue, 01 Dec 2026 05:21:01 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b40625d683sm24764747a91.3.2026.12.01.05.21.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:01 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d09fefd7so104812527b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796131260; x=1796736060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGw+GuWFY4q1fwKrolCVhW/WJE9ZxtYtJk0eTf7O0+c=;
        b=UUWlkKZsrIca2CCL3+r6+24M2Nu/qVjbVVWXVpgyXWbO3KSNcrL+mEtwLBbA+t2j3h
         SXtowz5Xl4eqdk/sSjk96MK0sp5wASXyzEtGSJPv1YFlEqS25lAdIObkaK5DgzKNU3mA
         4gV+e/nVHo9wwLj5dzPXFFT8RKIo78X7b1kMA=
X-Forwarded-Encrypted: i=1; AL+hErHZZjwAnOhvTrfXbeUmrlqEyWqCbcNcqCBiSLR8UjqpC5wepvrVaU0BO1P2BFMoUuApC8bp0uyPDYxuGBE=@vger.kernel.org
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154302347b3.54.1796131260251;
        Tue, 01 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154302167b3.54.1796131259714;
        Tue, 01 Dec 2026 05:20:59 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm143419527b3.37.2026.12.01.05.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:20:59 -0800 (PST)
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
Subject: [PATCH net-next v12 06/10] bnge: remove refcount from L2 filter
Date: Tue,  1 Dec 2026 18:50:07 +0530
Message-ID: <20261201132011.2705569-7-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
References: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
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

