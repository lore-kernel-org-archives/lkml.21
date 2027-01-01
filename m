Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762846;
	b=cRaRRo8W+Ydz07AD2y2fsdQviDq+lG+yacDtvABARIEno8IwrTo9SkEJ/oFQe0bRQueV
	 4Owy03C/Sf4rTFjKLIih8k78JAbPWd+pyjsgFgtra60Sbvg3QGrJeaHVl8uciEGbepklJ
	 N6n6j/A6GnCKQYHKQheKvPwuLjYaPfcnCXfPCDe55SV+OhRn4Tzgqt87fEzJ3U0MqIspk
	 H0nL0LZTnBpA9c67Br8IkRbbFZtm14+9zNUnBbib+Aldn+leVw6iM2NTm0UciB4Nv6+dz
	 N7QsiZlHxXJ0iYcX3UBTBNGaNtt47B3jYzwpyTL7h1xrR9Vc/lqrmzfHNv3Yyqxp2aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
	b=XfrYzJC/9qvV1MPL+SI4IBNUXS6f4oDay6OV30Az4Aa99jw0ecDZXMR6gasiYVuqGYot
	 AjpSP1gFm8orKmBgDhf1gTuDV8R2KX9R+7MSgAJgGtOsYE3I5+xEWUAdYDPOTB/KEQ0lB
	 7qHV26GJuznpFQnjqU2kfrOKwBknsWdS+7Ix8C5Sinqc8dIvje6oPC6NYHAIbGeDU9zSD
	 fKe22Me0Zvnpa1fWvMUCWmZwGuRCc7Rqaj9rqpZhEdpkAhonF0xjT+VkM7b+qqnsYNZk+
	 5VMesRAZpIGr/zntM/J0c7roWo2+ryAxbiBF86h25wBH1FVN0gZDziqY/E3+vWyKwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGg7H71g;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB274606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB274606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGg7H71g
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so1592415e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762844; x=1799367644; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
        b=PGg7H71gknHz7ab3yioEHmOS6vezEl5BmiQSIM2JOWx/9bujUOB7qoXytP7KN2sS1f
         lSXzTUAYcKr91jOeC5PkUYXikom87ltQMygX/wuqX33D35/yACbfSXLqZlc6M1bCp6He
         oowZFU4m1CW0OmzSGJ0wHgdPv73+iByfWRvJWNQjjmP2RNQnTsA1BadY3Wvf/L6Y/Vhn
         b5ZDKBztxY50XmjLk+nBZtvWs2d4dEXCU8a2xxbDtBuX2qN3/Iny2pn2zd6Hb5T2MR9E
         gFpldsTFKq9qb+PbHLjD2R9P8MNysawqwuFAuXgTTXtUMsYivHhpK0wXyfi6mrOzYynd
         mC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762844; x=1799367644;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/k5zorNro95YuL4pQS3e88o4TkzNdF/c2iIcy6nTJD4=;
        b=m2GivXXNorHIeLptkTWvPD+luUoTBG2u9uHE9W3ZbV7vxQpbS++ztN8qRHT4fjyNhu
         s5pP8Uep19c8M5BFhRmMwt2Novb1FoABCfam+mNKkikKCWMkoUqdWSl0JM+PfmxNz9+Y
         GHgkmEgCEmvPNlMb5Nhm4YmnO/3x/w5eKQZ/aXYx6KhWQUyLV45uCjaeoYE3dCs5O6fF
         z3py48WwiHaQImKxfugx/YrWmEq7r5YjxGGblJ2eaobbV/Xn3yPmCVVHzdceMxhAV35r
         8LicmmpSZIXPgXPnWX/7zfeKlXwf3AWWryR5fxvAYahmQ0VKEnCliiOmdxXzD5zpbdGh
         q70Q==
X-Forwarded-Encrypted: i=1; AL+hErFWxm1hkVz9O45Hzit/d7Se8/ZcVVC8V1A2sV/DdhjYFV58066pXWcFC0lQGwM/ozJL/TmxBhfkWrEsSSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Uv9Hq7AzYZc/kFt2nhnJi9fmiknt8DZhuZhYeRpYXyC8ZMvi
	JYHbOhLnCOa4oAenOH8bfXLbSK8coFJ/yzajasiwdKuPM2fFKyVBh5/Y
X-Gm-Gg: AZFdTZcN7u4uFP4SgfJyxdcGLJ6z4VqZ86WiVfxBuxTju2ODCnp45/fBCoQ4QtL675S
	Ryd+75xhFFTnsqM2+jRb5IluHUcDBFTw7MGFuGsoyxbsAxBwBRPXLOYFThNHmXWyJ3zTGBK84bI
	Qh2BC3BEd9ezrfn215oTnkHGRRLAqIvfGedhb9CirP4ad1vQjvWoh84RwcmH0nc60MZbLHqrHyM
	AZ/Hr2YKTzuS58x9iAlPbOJA9r87n/+3xVDZeln/0GuGRriAmYPGttAybPNlmKby8W6axKNxi43
	exJnkhGDk1KXv8TvLhExeGCXWjyQOsCHMu0jhpgaq0fFLQN7otrT5AYSswiw5ycJz787/2UrO57
	qi21AwtM0KNvGFoM8xlYuGGU/F+hrQxWtLJQ7SADTCtqfFh90ZZvPsTNUEEPtSnMapJUvbLTjjA
	2KECWLZ2FqIrkTTjG2Nzm8BRegRcJH0hL6jod6EwjbGjCiOqBEcOukDxdqfu2HMDQrhjv8nXKaF
	n0gaqjn8LextPfvVxr2SleIci0tKTQekop8aBKIhJKNepDpy+IsE74r8Mnv6UoFhFbzQvbd5Yj1
	U3LWugHIYTy8RkewGDca4G81lViBl+TjI6A4j+Cmi+sQmzT2g0BGJPs60w==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr469360525e9.31.1798762844166;
        Thu, 31 Dec 2026 16:20:44 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm887858945e9.1.2026.12.31.16.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:43 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:37 +0300
Subject: [PATCH] wifi: mt76: mt7925: Only walk the linear part of probe
 frames
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mt7925-p2p-headlen-v1-1-ee96681a4bf9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSOlwUX8W4wPIXxmhtWjQmh
 He3wvJbnLNQQlQkOhcLRXw06ctnmENBdur9CNYhm6SU1khl+DkfO2k4SOAJ/fCA5651rq5sfTI
 lKIchwul3m16uu9P7doed/yda1x8V9w4EdgAAAA==
X-Change-ID: 20261231-mt7925-p2p-headlen-96ff43c4810e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 James-LY Huang <james-ly.huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762842; l=2843;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=8opIOkyiCaDyeM9MtQns5rUIJqXmbzYNEXVNlqmvpWA=;
 b=qe+3flqVBdiMQoDEz+vcMIrLOnHj/uzaEDc3H1Yug2IyU6BsYpqWByg2nd5vyldd9GQDqFpBs
 vD9LHektfeuAwVcQqJOGLdE6ZMOoqnO5YvaDWDLG9MZ1ZAMak+yXRNX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

mt7925_rx_drop_p2p_probe_resp() looks for the P2P and channel elements
of a probe response through skb->data, with the element length taken
from skb->len. On MMIO, frames that don't fit in the first RX buffer are
continued in page fragments by mt76_add_fragment(), so skb->len can be
larger than the linear part, and the element walk then reads past it,
into skb_shared_info and beyond. A probe response larger than the first
RX buffer, received while scanning or during a remain-on-channel, is
enough.

Bound the walks by skb_headlen() instead. Elements in the fragments are
then not seen, which only means such a frame is not dropped here and is
handled by mac80211 as before this check existed.

Fixes: bf9493ce214b ("wifi: mt76: mt7925: drop probe frames received on a foreign channel")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
The read is out of bounds but only steers the drop decision, so nothing
leaks; KASAN may still flag it. New in this merge window, so no stable
tag. James, Cc'ing you as the author of the P2P series.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on hardware.
---
 drivers/net/wireless/mediatek/mt76/mt7925/p2p.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c b/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
index 042a05de24..7dba97d0c3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/p2p.c
@@ -167,11 +167,15 @@ mt7925_rx_drop_p2p_probe_resp(struct mt792x_dev *dev, struct sk_buff *skb,
 	    !test_bit(MT76_STATE_ROC, &dev->mphy.state))
 		return false;
 
-	if (skb->len <= hdr_len)
+	/*
+	 * Large frames are received into page fragments, so only the linear
+	 * part can be walked through skb->data.
+	 */
+	if (skb_headlen(skb) <= hdr_len)
 		return false;
 
 	ies = mgmt->u.probe_resp.variable;
-	ies_len = skb->len - hdr_len;
+	ies_len = skb_headlen(skb) - hdr_len;
 
 	if (!cfg80211_find_vendor_ie(WLAN_OUI_WFA, WLAN_OUI_TYPE_WFA_P2P,
 				     ies, ies_len))
@@ -253,7 +257,8 @@ mt7925_p2p_rx_drop_chan_mismatch(struct mt792x_dev *dev, struct sk_buff *skb)
 	struct mt76_rx_status *status = (struct mt76_rx_status *)skb->cb;
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 
-	if (skb->len < sizeof(struct ieee80211_hdr_3addr) || !status->freq)
+	if (skb_headlen(skb) < sizeof(struct ieee80211_hdr_3addr) ||
+	    !status->freq)
 		return false;
 
 	if (ieee80211_is_probe_resp(hdr->frame_control))

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-mt7925-p2p-headlen-96ff43c4810e

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

