Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639563;
	b=1vxH6wRFcBytffCOlIumeBPZE7piGbH3SL+QiUUMbn/7e/um/+KARlMYRkZzIMD272G+
	 X57u2Y2xQxJllmAPD7Hb4b8uodc3Xnr1zFzk/A5WroLWK3yh4jF3nlHADQOblXcd+Z9eK
	 xx4TSwX4qtis/LMjzuGyFW/nHJyssq1DMl3QsHGS7K7Z5nibNDRtmBV+hAgpfdv5vnZgz
	 6kUlwDoFCvgSMwDosxMjlQ/W4PHTA6idcKTTigziM/a3L8E3O3yCg4cqz/41y404K8Pyf
	 FSgt4VDjK3DMc+zVlqVCkVd8Omjand4CV9Bc33MG2yxTMd7Zx4/DbtrByDX/o+f6+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dq2a542d/i/oPg3qdXwqzW9rjltIb/wCj0AtRlWkw9Q=;
	b=fFPFHUfcsg/KDSUjTSHJ0oHLOhl+HezwIZx7i7ndDyOIUxOqCWs/T+9zuiXgAuA5Ee4r
	 mZjDmSsnoqMQQysNI7fMElwibjKXkvKzEPZ9KHVqzmWJrvlHW5uh5UGhCKK5r0+qfIDiS
	 g/i0cTUEmEUiuL9l13QvH/yA0r5RahX+szWj7nNx8uiZJRWnrJXYurJPgo9hPtn0f8Z6p
	 ZogY2nmqQeDe3y1VIL+sBiqzwa7pXWFrfBan++K6j2GocK0H3pSr9ahncDyeXTYbq0aqT
	 2DbBh/3NIRIuioqdJ4t4ifZYGGxfuAueLQUC7Vo+nTY6owbWQSUUI3cHz92DvEG+OTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iFEfIKLR;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F041E606A6A8
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F041E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iFEfIKLR
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3188604a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639561; x=1798244361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dq2a542d/i/oPg3qdXwqzW9rjltIb/wCj0AtRlWkw9Q=;
        b=iFEfIKLRzQfwXs9e6aItmHfy2f79PgBSl9/QR7FWqXtY61cMLdNpVK38dekqzPcI1E
         z/McYZYCXNT5chr7JgDg52rjCu2ikSMyhxYmjmK41I6t0NT24sX8G+DqGT+N6EskEV4k
         zHsL1GwRxOt0TAgRWLi2fUu9hLv2sKeoMsF0cvU47DMkpv7rnduvHwLGOqF68rrJjfRH
         +EEa+0iRn9T8luAbQ6CPn9zyOm15ODM9PLTBaMh6gS9YvefmX076TXO31sOnC58N6vIO
         rHcLkiuEXjnWMHdzwwpftz5GUKlPts3ji0DpAjNUs66gJBEP93ITPzVWP509jehvWskn
         MpAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639561; x=1798244361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dq2a542d/i/oPg3qdXwqzW9rjltIb/wCj0AtRlWkw9Q=;
        b=BssMukwY94DtxJ2JtylQn0H+j5NXkIIJKnTfI7marZ9yrkRgDqNZE3BiB2zltdHVb7
         F6IsoqHFwaMZsJC0jPWVyWvHg3g/9b957S+PAEkXN0jbjMLMK5IQ3T38rHeRKDfGw+ek
         oByLe5S1KMb8YwlcELx7n+xN5g9nX0de2/7jbxwfaLix6PwZjW4soZyUuPyh5oaFHi9m
         yYeOvwRT+/2g06JNUzZGtdjTzEelR/R72tUJ5Oeo83+dtp8s4LTlnvSRJtTgSOLYdtHR
         YV5BmmS9ptqzgp803qlVQj7esSX6pYenrnQt38KwPLGZWB6Io/+GId55+qCWfYrFu78f
         NybQ==
X-Forwarded-Encrypted: i=1; AL+hErETmOGx3/ndzWcgZlEbsaLjwlGps/9KSrDt8rUsdeNJ6Oh8bKgXQRqQTuZPYb0ZhtG+j3n3qh5523iGaFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgJfGco413BqxxhIvqFLmlubo0fw4RJs13dwphEjM4xpZNcob0
	rruDoaU67X6ia3Y6jyCIeOysIumHOzKPQk0Y3kdBgrSWkZ9I9jjHvCzPDgvG9MpISA==
X-Gm-Gg: AZFdTZepqAYgMMzQZ3rX9yPf6q6qsMG7DF1HF3YYhTuNWLe3NGh7g6vdDX9NTuGsb2u
	K80YH6uotYDez+GLAHxkgGCiy/06PAOojgv+hNQIwEZ3XJ7Sr+rzXW7rs4b+jneUh0q7Ned9Gpm
	/lw2CydLMlcaRa+plS9U1zmgWj+ShSmO/yjX++lRDrHBvzpL8OrwFt5FoAQuJ15M1xQ8uJF3hpu
	ZLsHvi5Zoug02tqcW3zBq61Tdxq77D7FlK3VQXlaa8Vko9oYsBGspInrCPrpZAsEdZL9iLj5s1v
	kKHGd+hJ+siFPNyW9eS7AdQUtdQWYQa5MQrvotrnbgIKImIlyqcW4BZM/HnKb0EM5BKedNwBx8B
	El+4GP0P8j7LCknEYITfVKmJaz/Z/iVcC60lEq8oK4Ih1EQ2AwvUnbjLZaUc0ZjqT21d/ietgWs
	UXFtzT1goJifNKpWLkt/DkE5anyYhtOF17wdLZ27avXFzNOjl2DLTZ7aNwliIcRPcZWAXB4gZ0V
	SRayz+rW1deCyG7otrYmw7m87gVuUPnZfIs7Gr5H0fV73WcmutcPnUT123ER/aKyM1ptvGk/SAO
	YcBVYkAf0+1aszAnS+UNVPJLy58sCNCwFJXc5k2CUIISwywa+LCCwXhw2YvNbEsSWCaV8+wFg3F
	FRtWg3SF8sJxy94zXNDTVUtKAi2A1bl7tt4T70TDtH4kmEJ56aPfTtbRRE1AGLm5fc/NiJyT8Dl
	yNdHenue0T5pqX1j3dC8RAzOJ2w6RTGUx9Rw379rc9/Reb01aXnnbrFQuZtDyRcu7/ZBhdsy+yb
	71pR99Y9/jmk4YQ6bmtyN45q1geAX7pfdENAXwDFxy0sC2YlK9jQDI0HLtON+Kt24zIVJfx8QZP
	nCcepD05R2p3x6APbsfzS5lJrJaNy/aKfGI=
X-Received: by 2002:a05:6402:c886:10b0:6c5:a534:9ed3 with SMTP id 4fb4d7f45d1cf-6cb35a53906mr3390950a12.20.1797639561261;
        Fri, 18 Dec 2026 16:19:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 5/8] wifi: mac80211: advertise TSO and SG for encap offloaded frames
Date: Sat, 19 Dec 2026 01:19:08 +0100
Message-ID: <20261219001911.4120896-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

A driver whose hardware segments TCP frames and takes frames with
fragments on its 802.3 encap path cannot say so. hw->netdev_features
applies to every netdev of the hw, so a feature set there also reaches
the frames that go out through the 802.11 path.

Add hw->encap_netdev_features and hw->encap_gso_max_segs. When the hw
supports encap offload, mac80211 sets the features on each netdev it
creates, and ieee80211_8023_xmit() passes them to
ieee80211_tx_skb_fixup(), so a GSO frame reaches the driver whole.
ieee80211_tx_skb_fixup() segments a frame only when netif_needs_gso()
says so, as validate_xmit_skb() does, instead of walking the GSO
callbacks for every GSO frame. A frame the features accept went out
whole before too, as skb_gso_segment() returned NULL for it; it now
also goes through the linearize and checksum steps, as in the core.

Whether a netdev sends with encap offload changes with its type, 4addr
mode, fragmentation threshold and monitor interfaces, and mac80211
switches its netdev ops when it does. The ops of the 802.11 and monitor
paths get an ndo_features_check that drops the encap features, so the
stack segments, linearizes and resolves the checksum first.

AQL charges a frame by tx_time_est, which ieee80211_info_set_tx_time_est()
caps at 4095 us. A whole GSO frame to a slow station, or to one whose
rate mac80211 does not know yet, would be charged less than its
airtime. Segment such a frame in software instead; the segments keep
scatter-gather. The check uses the rate of the station when the frame
is queued. A GSO frame without a station, a group addressed one with
IEEE80211_OFFLOAD_ENCAP_MCAST, is charged at the lowest basic rate and
is always segmented.

The tx statistics count a TCP GSO frame as gso_segs packets, with the
headers of every segment in its length. Other segmentation offloads are
rejected in encap_netdev_features, as the counters do not know them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- Segment in ieee80211_tx_skb_fixup() only when netif_needs_gso() says
  so. Found by the hosted Sashiko review of v2.
- Pass NUM_NL80211_BANDS to the AQL check when the vif has no channel
  context, as patch 4 makes the AQL charge do.
- With AQL, segment a GSO frame that has no station (group addressed,
  IEEE80211_OFFLOAD_ENCAP_MCAST): AQL charges it once at the lowest
  basic rate, capped at 4092 us. Found by an LLM review (Claude).
- Accept only TCP segmentation offload in encap_netdev_features; the tx
  counters know no other GSO type. Found by an LLM review (Claude).

v2:
- Take the encap features away per frame in ndo_features_check of the
  non-encap ops, instead of setting them by interface type when the
  netdev is created. v1 left them on a netdev changed to mesh point,
  whose fast path then warned in skb_checksum_help(), and never set
  them on P2P netdevs. Found by the hosted Sashiko review of v1.
- The AQL fallback clears only the GSO bits and keeps SG. Found by the
  hosted Sashiko review of v1.
- Segment a GSO frame for a station with no usable rate, which AQL
  charges as 4 us. Found by an LLM review (Claude).
- Say in the kernel-doc that an encap_gso_max_segs of 0 keeps the
  default of the netdev. Found by an LLM review (Claude).

 include/net/mac80211.h | 17 ++++++++++
 net/mac80211/iface.c   | 28 ++++++++++++++++
 net/mac80211/main.c    |  8 ++++-
 net/mac80211/tx.c      | 73 ++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 122 insertions(+), 4 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 241fa53a75ce5..b4af72708ef0a 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -3271,6 +3271,21 @@ enum ieee80211_hw_flags {
  * @netdev_features: netdev features to be set in each netdev created
  *	from this HW. Note that not all features are usable with mac80211,
  *	other features will be rejected during HW registration.
+ * @encap_netdev_features: netdev features, in addition to @netdev_features,
+ *	set in each netdev created from this HW when it supports 802.3
+ *	encapsulation offload, for the frames that are sent with it (see
+ *	%IEEE80211_OFFLOAD_ENCAP_ENABLED). A driver sets scatter-gather and
+ *	TCP segmentation offload (%NETIF_F_ALL_TSO) here when the hardware
+ *	takes such frames whole; other segmentation offloads are rejected
+ *	during HW registration. mac80211 hands a driver a frame with these
+ *	features only with %IEEE80211_TX_CTL_HW_80211_ENCAP, and segments or
+ *	linearizes it in software on every other path. With AQL it also
+ *	segments a GSO frame that has no station, and one for a station when
+ *	the airtime estimate of the whole frame is more than AQL can account
+ *	to one frame. Such a frame starts with its 802.3 header.
+ * @encap_gso_max_segs: the most segments of a GSO frame the driver takes
+ *	whole, when @encap_netdev_features has a segmentation offload; 0
+ *	keeps the default limit of the netdev.
  *
  * @uapsd_queues: This bitmap is included in (re)association frame to indicate
  *	for each access category if it is uAPSD trigger-enabled and delivery-
@@ -3330,6 +3345,8 @@ struct ieee80211_hw {
 		s16 accuracy;
 	} radiotap_timestamp;
 	netdev_features_t netdev_features;
+	netdev_features_t encap_netdev_features;
+	u16 encap_gso_max_segs;
 	u8 uapsd_queues;
 	u8 uapsd_max_sp_len;
 	u8 max_nan_de_entries;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 7fe0aca2545bf..4902b73ae685c 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -13,6 +13,7 @@
 #include <linux/slab.h>
 #include <linux/kernel.h>
 #include <linux/if_arp.h>
+#include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 #include <linux/rtnetlink.h>
 #include <linux/kcov.h>
@@ -994,11 +995,28 @@ static int ieee80211_netdev_setup_tc(struct net_device *dev,
 	return drv_net_setup_tc(local, sdata, dev, type, type_data);
 }
 
+/* For the netdev ops that send without the 802.3 encap offload: the frame
+ * is built into an 802.11 frame here, which cannot take what only the encap
+ * offload path takes, so the stack segments or linearizes it first.
+ */
+static netdev_features_t
+ieee80211_netdev_features_check(struct sk_buff *skb, struct net_device *dev,
+				netdev_features_t features)
+{
+	struct ieee80211_sub_if_data *sdata = IEEE80211_DEV_TO_SUB_IF(dev);
+	struct ieee80211_hw *hw = &sdata->local->hw;
+
+	features &= ~(hw->encap_netdev_features & ~hw->netdev_features);
+
+	return vlan_features_check(skb, features);
+}
+
 static const struct net_device_ops ieee80211_dataif_ops = {
 	.ndo_open		= ieee80211_open,
 	.ndo_stop		= ieee80211_stop,
 	.ndo_uninit		= ieee80211_uninit,
 	.ndo_start_xmit		= ieee80211_subif_start_xmit,
+	.ndo_features_check	= ieee80211_netdev_features_check,
 	.ndo_set_rx_mode	= ieee80211_set_multicast_list,
 	.ndo_set_mac_address 	= ieee80211_change_mac,
 	.ndo_setup_tc		= ieee80211_netdev_setup_tc,
@@ -1037,6 +1055,7 @@ static const struct net_device_ops ieee80211_monitorif_ops = {
 	.ndo_stop		= ieee80211_stop,
 	.ndo_uninit		= ieee80211_uninit,
 	.ndo_start_xmit		= ieee80211_monitor_start_xmit,
+	.ndo_features_check	= ieee80211_netdev_features_check,
 	.ndo_set_rx_mode	= ieee80211_set_multicast_list,
 	.ndo_set_mac_address 	= ieee80211_change_mac,
 	.ndo_select_queue	= ieee80211_monitor_select_queue,
@@ -2441,6 +2460,15 @@ int ieee80211_if_add(struct ieee80211_local *local, const char *name,
 			sdata->u.mgd.use_4addr = params->use_4addr;
 
 		ndev->features |= local->hw.netdev_features;
+		/* ieee80211_netdev_features_check() takes the encap features
+		 * away from every frame sent without the encap offload
+		 */
+		if (ieee80211_hw_check(&local->hw, SUPPORTS_TX_ENCAP_OFFLOAD)) {
+			ndev->features |= local->hw.encap_netdev_features;
+			if (local->hw.encap_gso_max_segs)
+				netif_set_tso_max_segs(ndev,
+						       local->hw.encap_gso_max_segs);
+		}
 		ndev->priv_flags |= IFF_LIVE_ADDR_CHANGE;
 		ndev->hw_features |= ndev->features &
 					MAC80211_SUPPORTED_FEATURES_TX;
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..054ceb00b3e37 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1243,7 +1243,13 @@ int ieee80211_register_hw(struct ieee80211_hw *hw)
 	}
 
 	/* Only HW csum features are currently compatible with mac80211 */
-	if (WARN_ON(hw->netdev_features & ~MAC80211_SUPPORTED_FEATURES))
+	if (WARN_ON((hw->netdev_features | hw->encap_netdev_features) &
+		    ~MAC80211_SUPPORTED_FEATURES))
+		return -EINVAL;
+
+	/* the tx counters of the encap path know TCP segmentation only */
+	if (WARN_ON(hw->encap_netdev_features & NETIF_F_GSO_MASK &
+		    ~NETIF_F_ALL_TSO))
 		return -EINVAL;
 
 	if (hw->max_report_rates == 0)
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index ed12ceb05b216..581f34c12bbe1 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/skbuff.h>
 #include <linux/if_vlan.h>
+#include <linux/tcp.h>
 #include <linux/etherdevice.h>
 #include <linux/bitmap.h>
 #include <linux/rcupdate.h>
@@ -3774,7 +3775,7 @@ ieee80211_sdata_netdev_features(struct ieee80211_sub_if_data *sdata)
 static struct sk_buff *
 ieee80211_tx_skb_fixup(struct sk_buff *skb, netdev_features_t features)
 {
-	if (skb_is_gso(skb)) {
+	if (netif_needs_gso(skb, features)) {
 		struct sk_buff *segs;
 
 		segs = skb_gso_segment(skb, features);
@@ -4804,6 +4805,53 @@ static bool ieee80211_tx_8023(struct ieee80211_sub_if_data *sdata,
 	return ret;
 }
 
+/* A frame's airtime estimate has 10 bits, in units of 4 us. A GSO frame whose
+ * estimate would not fit, or that has no estimate because the rate of the
+ * station is not known, is charged less than it takes, so it is segmented in
+ * software instead.
+ */
+#define IEEE80211_TX_GSO_AIRTIME_MAX	4092
+
+static bool ieee80211_8023_gso_fits(struct ieee80211_sub_if_data *sdata,
+				    struct sta_info *sta, struct sk_buff *skb,
+				    u16 queue)
+{
+	struct ieee80211_local *local = sdata->local;
+	struct ieee80211_chanctx_conf *conf;
+	u32 airtime;
+	u8 band = NUM_NL80211_BANDS;
+
+	if (!wiphy_ext_feature_isset(local->hw.wiphy, NL80211_EXT_FEATURE_AQL))
+		return true;
+
+	/* a frame without a station (group addressed, with
+	 * IEEE80211_OFFLOAD_ENCAP_MCAST) is charged at the lowest basic rate;
+	 * segment it, so that AQL charges each segment
+	 */
+	if (!sta)
+		return false;
+
+	/* AQL charges the vif of the AP, as ieee80211_tx_dequeue() does */
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
+		sdata = container_of(sdata->bss, struct ieee80211_sub_if_data,
+				     u.ap);
+
+	/* the estimate of ieee80211_calc_expected_tx_airtime(), which charges
+	 * 4 us when it has no rate to estimate with
+	 */
+	conf = rcu_dereference(sdata->vif.bss_conf.chanctx_conf);
+	if (conf)
+		band = conf->def.chan->band;
+
+	airtime = ieee80211_rate_expected_tx_airtime(&local->hw,
+						     &sta->deflink.tx_stats.last_rate,
+						     &sta->deflink.tx_stats.last_rate_info,
+						     band, queue != IEEE80211_AC_VO,
+						     skb->len + 38);
+
+	return airtime && airtime / 1024 <= IEEE80211_TX_GSO_AIRTIME_MAX;
+}
+
 static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 				struct net_device *dev, struct sta_info *sta,
 				struct ieee80211_key *key, struct sk_buff *skb)
@@ -4814,6 +4862,7 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 	struct tid_ampdu_tx *tid_tx = NULL;
 	struct sk_buff *seg, *next;
 	unsigned int skbs = 0, len = 0;
+	netdev_features_t features;
 	u16 queue;
 	u8 tid;
 
@@ -4842,7 +4891,12 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 			tid_tx->last_tx = jiffies;
 	}
 
-	skb = ieee80211_tx_skb_fixup(skb, ieee80211_sdata_netdev_features(sdata));
+	features = ieee80211_sdata_netdev_features(sdata) |
+		   local->hw.encap_netdev_features;
+	if (skb_is_gso(skb) && !ieee80211_8023_gso_fits(sdata, sta, skb, queue))
+		features &= ~NETIF_F_GSO_MASK;
+
+	skb = ieee80211_tx_skb_fixup(skb, features);
 	if (!skb)
 		return;
 
@@ -4872,8 +4926,21 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 		info->control.hw_key = &key->conf;
 
 	skb_list_walk_safe(skb, seg, next) {
-		skbs++;
+		unsigned int segs = 1;
+
 		len += seg->len;
+		/* a GSO frame is one frame of the queues and of the airtime
+		 * estimate, and as many packets of the counters as it has
+		 * segments
+		 */
+		if (skb_is_gso(seg) &&
+		    (skb_shinfo(seg)->gso_type &
+		     (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
+			segs = max_t(unsigned int, skb_shinfo(seg)->gso_segs, 1);
+			len += (segs - 1) * (skb_transport_offset(seg) +
+					     tcp_hdrlen(seg));
+		}
+		skbs += segs;
 		if (seg != skb)
 			memcpy(IEEE80211_SKB_CB(seg), info, sizeof(*info));
 	}
-- 
2.53.0

