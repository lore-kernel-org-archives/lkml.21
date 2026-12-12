Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051340;
	b=RAjl4f+rtBB2HYNK+feLtgo2HT7Ljv/bqO6tTXidbzXEBq+Idk8KqReUcLm0V5qp1fVj
	 hN/0xYp5uxCaOEaAB2trxWjQbyVWVTZNWMAV9fB4md9kSggZzEoJbB82m89hRgnH9qIEk
	 0qqvj3H3PhPJ5Mfkqua3UdHrBD0HixV0oVJWPX8NU/8q2lm8zjjivPhTmYw3u3ujEs+qK
	 jzCjfV1RWaUcDvo0EhYOD60++9+6JMqywXLR22TNZypYf5IPvjkggE0FSYB9n5vr8re7n
	 SjJYqvylFdTgRv/Zuad6/A50SVmgVsRSLar43L6gEBoa7WGKOcj3r1au5jN6Rw8Utzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
	b=AIQLKypTxAZU6bvhDL8QUY47VnNXcLwYEj6sJpuTUd+C77jmVjIggEFYe9V7Nj2C6H5g
	 5g724am/qAVKd1cFJeb/+MCNI6A4HjYM0LfYAKsJ0zqbg+5QSRiXJ1ESGFAoEP0UHHwW6
	 U1x7hdJbJ4gQOeX5YSshhxuzZ2b+SiKoXhY9mDfM14d2bwj1mTH6qCPXL0mX+PJvwoz0J
	 rUWCJAtP5C7Ee+k14MO49Zv/Yt5OBOOzE6ephm7Ydi49dBCPPZua0nBO+HfiCkLGZl3T6
	 tNkhFKWx6ZeXUUMvZ9IBZdPt+7yYzQcrQe2N/OaBzO9yhPFwWtv7uLxrNYxaVcc2VRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBIuAzyF;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763DA606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763DA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBIuAzyF
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso8850005ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051340; x=1797656140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
        b=yBIuAzyFk3HSdVivWO5xMbQwWSWx4zKDUZLIZpWAwor2JTfRs5Zm4AvaEoKZH260Db
         aGf7lgdii+MYEqbMaw+G5w9HqFJtVvli0Yn9+EnDgdo3UAiZuEQ4aMuuzndR4PINOeZV
         SdXxxMvGys/LrYzGwtI57v9/XcSb2qyFWe8Kw7PkFjABenQBbBeXps3T5NCgiduBJnj5
         bTINm30n9p3UjdECoawD4p2NAJQWBIVxtkNwozi44kYLLOfTC+Xgp/yaFDgwG73qVIq7
         CQOpzFPiOM/WaEbkNHtpcOpRUrhdhwHwxd74YI6BcFpshNEOC46ehSQT6BVw3zrj315g
         cWvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051340; x=1797656140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eX+XX0H4yV6RLRxRqUcuSZoLs5y0MUNGObvCKDZvIyc=;
        b=a6Notxp309gbQZEAXTE7IEuBpdmadQfBHKWeQw/8eYjT/8RHSixlaVoRGPXA+PJ749
         knVBBA7nXkvVO6h1/TM0lFD33wGUw69hT/Uv6LzHCE7mXM9Dvqa2GIwzsCXj7dQ0A86J
         aj/4IVvB6DE8ioMsWdIUcYgMNBBGTWZtaadRJ3NlO2Wddnzj266CR63CGrWv4GShi2ML
         sowZ/CpKt5RdVZIfg+6PaCKozt+mMPa3hMJ4fy9vpl8o0TPzVtTaoD1WfkGOVz+UhcV7
         070oRDiY7aZ7P6+HpcPAwQvArZyLKCRSrCJAFcH+ICm7u9HG2vEOasvqbUmBkgp/DXTg
         KdUQ==
X-Forwarded-Encrypted: i=1; AL+hErGYI8o+LQY4Qi60bBME3psl6cmZU9zYn2RG9kPRCL/jm0yiRQFVnp2gsHOMmR9Wfb56I5qgRb85cLbRvqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNY3i64tLZHP5w88iFad0luP481/G9xnEkG3ln6Eg0NeZwbaW0
	psTmYG7IhmBcu/q/0X/MH2eSJv+s08dBvhC3SVdAJBfR0P03p4VG2WxM
X-Gm-Gg: AZFdTZesqK2KPFkyfgHz8QPFwwmjJJYErLVQaTz14tbgwtBWlOmDK5dqo4D9rOXoGV2
	U6dGOfk3ymyu14dECUCE6qJDLVB435uGtf9N033fXL1yz4g/5q3pt2CUC0LYgefjh9HjUA6ficg
	0tplPP+J/Nraxbm9+Ch+HHhQQrBi0dRMfEJ5fYma5nMbkL69FvVczb8n/c4GHoFID9LjMGNbUl3
	ANGWxAmCOl1GcapB1FMCMKSPfWVETzl1TT3fSnBqE5IOAS71QUkj0NBZQu8PYgxRB9XHKrpgyMu
	B3yhsxJ6P49mDJpqB1dbBVk9Q/ybR8bfyKz+81qRTI94AA6mHIwdGLOmnfrODNOZzK9ZfcAp172
	zdHREc2NDQ11YP7ey6u1CU9W/gtsF+SuaTIRRq1ezQ4U9j1i2QYIIqHTRRGdQcTmlAv6WpqtzzU
	SUg5/wzG1qblmKQQ6xZG/GJPVVVwPZdFK9ocK9AgTgEdzKnqhSYHAm2Vhh3QD4NwWKoowS+7QyI
	eLgVqvs+3oFePdE7TN5X4UWrkrbLIqo2Ui7H+ClFSIAngj5j0GOPB9k8cCGfXJ0sH1yiOLIN7N6
	JwTFepgPXz0I9BZh427RJNYd+yFPbfOjP0O+ZYVQYtdL/jl1Ux28Fjfu2+oAtJptOLhu9Eq1c4C
	0p5+soPQ/ihyzZVtA25m2RMwGrhvOtk3Bdx0o+Eb4XRwv3r55htjUtiE8HSiaDo43yE0PcySSMM
	xGJeplAmnY9eK99YFEmIzAZqKwLIVviNm5m19Jbydw8AHjdLvBgM9oPK33xS3+cocuysE5uXwxp
	Z9P+Ksv
X-Received: by 2002:a17:903:120c:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f49a8cc3aamr9638605ad.9.1797051339772;
        Fri, 11 Dec 2026 20:55:39 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:39 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v3 03/10] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Fri, 11 Dec 2026 20:55:20 -0800
Message-ID: <20261212045527.1437149-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

mt76x02_mac_process_rx() ignores the TKIP MIC error bit of the RX
descriptor, unlike mt7603, mt7615 and later. Report it with
RX_FLAG_MMIC_ERROR.

That needs two more changes. The ICV and MIC error bits form a two bit
cipher error code, and with both set it means that no valid key was
found, not a MIC failure, so report a MIC failure only when the MIC
error bit is set alone. And since commit e6db67fa871d ("wifi: mt76:
ignore key disable commands"), mt76x02_set_key() leaves removed keys in
the hardware, so that frames still queued with them don't go out
unencrypted. A station's group key then stays in its shared key slot
after the station leaves the network, and the hardware keeps decrypting
the broadcast frames of the next network that use the same key index
with it, even when the new group key is a software one (CCMP-256, GCMP)
or sits at another index. With a stale TKIP group key, those frames come
in with the MIC error bit set, and two of them would start TKIP
countermeasures: the client disconnects and ignores the AP for 60
seconds, on a network that doesn't use TKIP at all.

A station never transmits with a group key other than a WEP key, so
those can be removed from the hardware without that risk. Clear the
shared key slot when a station interface's non-WEP group key is removed,
and clear all shared key slots of an interface when it is removed, so
that an AP's TKIP group key doesn't stay armed for the next interface
that gets its index.

With the IV stripped, mac80211 relies on the driver for MIC failures and
skips its own check that drops frames an AP receives with a group key
index. Any station that knows the group key could then send unicast
frames with a group key index and a bad MIC to start countermeasures on
the AP. The RX descriptor carries the key index, so don't report MIC
failures for unicast frames with a non-zero key index.

On an MT7612U client of a b43 AP, over WPA2 networks with TKIP, CCMP
pairwise with a TKIP group key, CCMP-256, GCMP, GCMP-256 and CCMP in
turn on the same interface, no MIC failures were reported, and pings
went through both ways (TKIP loses a few percent with this b43 AP, with
or without this change). The shared key mode register held the TKIP
group key while associated, was cleared on disconnect, and GTK rekeys
every 8 seconds caused no loss.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  | 15 ++++++++++++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 24 +++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 619b9afd160b..de6c7be49ef1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,21 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 *
+	 * A unicast frame with a non-zero key index was encrypted with a
+	 * group key, which only the AP sends with, and only to group
+	 * addresses. With the IV stripped, mac80211 can't drop it like it
+	 * does when it checks the MIC itself, and would start TKIP
+	 * countermeasures on the MIC failures that any station knowing the
+	 * group key could send. Don't report those.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR &&
+	    !(unicast && FIELD_GET(MT_RXWI_CTL_KEY_IDX, ctl)))
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..42fd7a94a936 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -342,6 +342,16 @@ void mt76x02_remove_interface(struct ieee80211_hw *hw,
 {
 	struct mt76x02_dev *dev = hw->priv;
 	struct mt76x02_vif *mvif = (struct mt76x02_vif *)vif->drv_priv;
+	int i;
+
+	/*
+	 * mt76x02_set_key() leaves removed keys in the hardware. Clear the
+	 * shared key slots of the interface, or the next interface to get
+	 * its index keeps decrypting frames with them, even with software
+	 * crypto, and gets cipher errors for them.
+	 */
+	for (i = 0; i < 4; i++)
+		mt76x02_mac_shared_key_setup(dev, mvif->idx, i, NULL);
 
 	dev->mt76.vif_mask &= ~BIT_ULL(mvif->idx);
 	rcu_assign_pointer(dev->mt76.wcid[mvif->group_wcid.idx], NULL);
@@ -459,6 +469,20 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 			wcid->sw_iv = false;
 		}
 
+		/*
+		 * A station only receives with its group keys, so unlike the
+		 * other keys, they can be removed without frames going out
+		 * unencrypted. Do that: a stale key left in its slot keeps
+		 * decrypting the frames of the next network that use the
+		 * same key index, which then come in with cipher errors.
+		 * WEP keys are the exception: a station also transmits with
+		 * them.
+		 */
+		if (!msta && vif->type == NL80211_IFTYPE_STATION &&
+		    key->cipher != WLAN_CIPHER_SUITE_WEP40 &&
+		    key->cipher != WLAN_CIPHER_SUITE_WEP104)
+			mt76x02_mac_shared_key_setup(dev, mvif->idx, idx, NULL);
+
 		return 0;
 	}
 
-- 
2.56.1

