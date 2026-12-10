Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861803;
	b=OQExZIu+b3nxP0ynq2UYTiCVDZoaKOLAvRRQIHiNPFpyqCpV8UKcG7a0lNLfSGjkJ3Kt
	 AHuY4C2tawR0/0LVXlq+NRUrXJNds23Z4wigT3U6NsM9vyYRTOVRM4fNey2KOJo3th3Ck
	 CcIucrWt7C7z+Tloc9suGKyp2CEguTvvRGkjthWwmX0zEJsEeGO0OBO8tskH/H337VJaw
	 fksoCFYsw0AG+S+11rB+BrczJM6A//QQYfJbGVW0UyRKh1Yv2SJseTFr4otMplMXmIoCp
	 DLbu53hQUQML2FtM9LUteDPcFqAX6lu/v4UfAmPQM2xDlDRFaoKx7bxZvQNT83PqPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
	b=b949/xwk7KXwSpdVOUkVC0ULs5cm3cRb9gnFDraK/qAvG5LmykIiqhKnVATdE4MAX9Dn
	 1cedjF5ere4rSC7eFdhzIc5q5OH443e3I+MEfO87icEAQCfLApEDST7UHbJnHaRaY5haU
	 IgQBpRR1sa/so3OzDVMa311Rz7uUUN0Luc5/4HDiIGxkE7mfnKM9UKJ4fZb43cMp4eGqj
	 TE9cp6l978BN+Nfb/SMRBxNLYaiL1M46Xmmv/1eWsWnokjpPSrrrA8FEHRspfhW5VgaUb
	 E50ozRn8OmZe3r0IFS9N2gAlcTnr4OfQqP7nMJ43MhqTI2TeQ5VRgCbXxxsWek+l2ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6xb8QK3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E41606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E41606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6xb8QK3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so105861eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861802; x=1797466602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
        b=s6xb8QK3NlC3eNYhwQBL5ncICQlwGhsFImxExMCjzGdGU98eB6GJTggeXRts3chAi7
         MkRCx2T/ba7hNAUILrKRlfVZe5RdDkIC3z8cSM2vdgrpeKrbgM937QirFIveuGifdKQi
         mx7uZo2yGP4Mxs5G8kKuv5C3lEYCwOL0mStlCWLTC/cbtmrvRIOk7jb4dCg9CnWtd7CW
         B6HHxbmcZIK28eQVQNcxYIkyDHj6HkCNVgIRmk1dUpCVrYpJyS8lmwphInN+PACxSO89
         hiSA8Q0a9c1Z9lLl8cRkHtzDcL+o+2zt+OpyvVUI8e0WXDagwNrZW8ORuZRJ0WttSniV
         3I2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861802; x=1797466602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOo+97cyxYYbD0aG9S5Q/yIjR1hc4mnuR5BJvF5ORc=;
        b=iteFtR8TqR5p0Qn/Fel5jZ1LC4zGuxMp5lSpNQ8SNRbbVQs/nU8pr84AqaPx7hnHr/
         UIMuV3g/ShD50IV/R1mUXhxzk8ZGzMVzD6KzYBUMyjnKbjoudaq4Y52kjvRSOc7asoo+
         nI1hRvZuaqBQNVCDt+T9bxS7AgFDj7mYtoQiIty8nFkJuHyjoT+z59d/aMWgt8bWOovR
         +DMXUvlNJepXgLqWPxP0XuNcrbOlKAzUNXKCYPUMosJT28XSmZIvg7lKSxelDQAWgD19
         cdWY8xUTwf+hm22ORSBGGrJscCGf7qPMvQCU1GSg3rMBNjtRXe4SHH8A6npca/fH3Ubr
         +RRg==
X-Forwarded-Encrypted: i=1; AL+hErFMIQxKmp5Dar58nXRs8LW8bnNUz8OEB6F2LUMhuFBr3VTSgukMAnl9JIHOT/fqI1xdEO4LLdt4nYS4FbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvitrp/CnSdBtCLBEhx+9WG9Bf9+qGMA0c77x9hrqPYpg037KQ
	qZjCTdh5Gy1jm7bKS5/pgMHYZ5uPia4jzShqhYyoeXRW0sFoR5brYpir
X-Gm-Gg: AZFdTZcjg0XQOddHK+DuFL4CHJGMkbLTUJu1sepW70aa2BMPVmD+/D2SLqw+4MOieR9
	zavDbTM/+Rrd+UYozUBRHL9O1DIBioC1M3T69oboBYebYCMWPu5i9PbDOQnDjac4xPh7AdjbEbg
	qNQqU0CR0XGCjk2RIzWIlU9eXhPG6/ZaWB/g3eVAeAeNnKMywPtmB8dIfdCy2LF5qg6JY/fs/8a
	WEirPvmMCdDSImHJc9J5bHrvcqHMABMTzVtoI6YCeHHGRoWsjYb+nvAQ0NiRweALj4wDXbtBNqH
	e6cVeGK6FvVtipBjCKr4+7pwItnZtIghvlLUaUV/05QnadImxLFc+xd1gOCP7I58kGuph9MN2rw
	84T2TVaKgbLnjuISx/i6aSt2x9gZiOD5W5h/aGbB1nNAPQHYXMUwhSyLx8hEQsOhzqyWHgWqBrv
	zeDfpTPvRsPd4YtNISFTeVUq1dhAPLSpkeSgGyegBsw2LaZKtzFM6/YCDHwoviaaR0pEVcFosOM
	0gjIKNuOPsgrruKIr6bXWfz2sPv9DvZaSASFOJyTmLT6OyWb02S51l2t1NIwhsuS0BN44NDqaO6
	K2+3gs50jF77u5p1fddT/5LC2rt1OF/1kUUW5FruC6zrrDM1vEZIpoQtMhM9XN2/ns/XdlJ2zk9
	GFMCDAvxfpLCtbVcycAhPZF2I2X2hBDw5103FIh9Mp6+MA98xVHOZfYwur2rOOfnwkw0jHBMbzs
	OjW2QXGC4PIC9F/5vjx/1CyWs=
X-Received: by 2002:a05:7301:1f0d:b0:386:3817:354e with SMTP id 5a478bee46e88-389bc3199a0mr5676641eec.9.1796861802327;
        Wed, 09 Dec 2026 16:16:42 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:41 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 2/9] wifi: mt76: mt76x02: report TKIP MIC failures
Date: Wed,  9 Dec 2026 16:16:12 -0800
Message-ID: <20261210001619.110708-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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
error bit is set alone. And mt76x02_set_key() ignores key removal, so
the hardware key slots keep the last key programmed into them. When a
later key with the same index falls back to software crypto (CCMP-256,
GCMP, a group key in USB AP mode, ...), the hardware still decrypts the
received frames with the old key. With a stale TKIP group key, the
broadcast frames of the next network then come in with the MIC error bit
set, and two of those would start TKIP countermeasures: the client
disconnects and ignores the AP for 60 seconds, on a network that doesn't
use TKIP at all. Clear the hardware slot when a key falls back to
software crypto.

On an MT7612U client of an RT3070 AP, after a WPA2 network with a TKIP
group key, no MIC failures are reported on CCMP-256, GCMP and GCMP-256
networks, and the client mode shared key mode register is cleared when
the software key is installed. As a client of a b43 AP, no MIC failures
were reported either, over WPA2 networks with TKIP, TKIP group,
CCMP-256, GCMP, GCMP-256 and CCMP keys in turn.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c  |  7 +++
 .../net/wireless/mediatek/mt76/mt76x02_util.c | 49 +++++++++++++++++--
 2 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 2a9b51c8e251..c25c4616f1cb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,6 +809,13 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
+	/*
+	 * ICVERR and MICERR form a two bit cipher error code, where both bits
+	 * set means that no valid key was found, not a MIC failure.
+	 */
+	if ((rxinfo & (MT_RXINFO_ICVERR | MT_RXINFO_MICERR)) == MT_RXINFO_MICERR)
+		status->flag |= RX_FLAG_MMIC_ERROR;
+
 	/*
 	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
 	 * interfaces. Keep them away from the station and its block ack
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
index e5d9d1bc9415..52dc596343a1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_util.c
@@ -403,6 +403,41 @@ int mt76x02_ampdu_action(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 }
 EXPORT_SYMBOL_GPL(mt76x02_ampdu_action);
 
+/*
+ * Key removal is ignored (see below), so the hardware slot a key falls back
+ * to software for can still hold an older key with the same index. Clear it,
+ * or the hardware keeps decrypting the frames of the software key with the
+ * stale one and flags them as decryption errors.
+ */
+static void mt76x02_clear_hw_key(struct mt76x02_dev *dev,
+				 struct ieee80211_vif *vif,
+				 struct ieee80211_sta *sta,
+				 struct ieee80211_key_conf *key)
+{
+	struct mt76x02_vif *mvif = (struct mt76x02_vif *)vif->drv_priv;
+	struct mt76x02_sta *msta;
+	struct mt76_wcid *wcid;
+
+	/* management frame protection keys have no hardware slot */
+	if (key->keyidx > 3)
+		return;
+
+	if (sta) {
+		msta = (struct mt76x02_sta *)sta->drv_priv;
+		msta->wcid.hw_key_idx = -1;
+		mt76x02_mac_wcid_set_key(dev, msta->wcid.idx, NULL);
+		return;
+	}
+
+	/* don't clear a group key that is still in use at another index */
+	wcid = &mvif->group_wcid;
+	if (wcid->hw_key_idx == (u8)-1 || wcid->hw_key_idx == key->keyidx) {
+		wcid->hw_key_idx = -1;
+		mt76x02_mac_wcid_set_key(dev, wcid->idx, NULL);
+	}
+	mt76x02_mac_shared_key_setup(dev, mvif->idx, key->keyidx, NULL);
+}
+
 int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		    struct ieee80211_vif *vif, struct ieee80211_sta *sta,
 		    struct ieee80211_key_conf *key)
@@ -422,7 +457,7 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	case WLAN_CIPHER_SUITE_CCMP:
 		break;
 	default:
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 	}
 
 	/*
@@ -434,7 +469,7 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	    (key->cipher == WLAN_CIPHER_SUITE_TKIP ||
 	     key->cipher == WLAN_CIPHER_SUITE_CCMP) &&
 	    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	/*
 	 * In USB AP mode, broadcast/multicast frames are setup in beacon
@@ -444,11 +479,11 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	if (mt76_is_usb(&dev->mt76) &&
 	    vif->type == NL80211_IFTYPE_AP &&
 	    !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	/* MT76x0 GTK offloading does not work with more than one VIF */
 	if (is_mt76x0(dev) && !(key->flags & IEEE80211_KEY_FLAG_PAIRWISE))
-		return -EOPNOTSUPP;
+		goto sw_crypto;
 
 	msta = sta ? (struct mt76x02_sta *)sta->drv_priv : NULL;
 	wcid = msta ? &msta->wcid : &mvif->group_wcid;
@@ -481,6 +516,12 @@ int mt76x02_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	}
 
 	return mt76x02_mac_wcid_set_key(dev, msta->wcid.idx, key);
+
+sw_crypto:
+	if (cmd == SET_KEY)
+		mt76x02_clear_hw_key(dev, vif, sta, key);
+
+	return -EOPNOTSUPP;
 }
 EXPORT_SYMBOL_GPL(mt76x02_set_key);
 
-- 
2.56.1

