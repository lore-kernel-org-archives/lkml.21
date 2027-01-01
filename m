Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762468;
	b=tQ3Hbto47W7hWmZtNahCsatcPOqJd9sFIfDLi59sFZKH2SfacGZdHODZUYrI0Cv7ebL0
	 RXEvKT7uu7wZiopzhlDPvlZZSeytO6rOS/KsBVpNdkEJDbrnNDVzzwOh/vYTIwRuSKX/0
	 gehvnyNCN5IVRCNVvEhhuWyEn6RRf3zuSS0UWLsVE9TnFKzbHNvDi93R9c+efK14vxHAL
	 TQlI97RWbrJaTT0eXaJ6Ge2zC+TlLsqupyB9fV4ybNKtOZwBX4pcRtpqMVSodLt1a63k9
	 YjJMFAO+zT5Qv12VZ3Ad3cL6uDRXjIX7N2vpCT4+9cJiosoZC5CM4zldMKCdMQVsTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
	b=zYa77YSg5wckaBTecpu2BbItm6+rUXzNLhiqFmBOzedRn7CnsIlOcA1hJV0z3gAxBObP
	 ysFD/ggDTERFxfZc8hRQEjLRY0YuXrWJldnoeuA/ZPUBU3m9Dho4ONWadPmPDqtCOXEPx
	 WEARyWWyDNW/ZTUXPvxFKy2MSAx+SpG4kGXV5aU2hF+YMDZOvAJOWnXgZrRo/fpX6Su0f
	 QmzIZVK1JRsM9XgSXerHQ5BQ7nnqgjpMQz3+DylTH7BU2hzAngENlLcu/KxBEWKazeZvv
	 tUhSLSrKxnPzH9SXPecNjJaxXTDyPbyVOH0jfZ3mL9WtVvuTGFO0NyKnxVxdAGxsavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwcBuS74;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C87606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C87606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwcBuS74
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3789161f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762467; x=1799367267; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
        b=LwcBuS749wzN/oAa8eqxIubHZaoxsnj+xxs7cd/r+zi5J0xJI5zzx5s/ZyBvpsrrst
         1xDFDvgIjSqWTou8taWpduc2a33rxRvw/hx6nAWvUMS/+AjyhdCgP25j1GwBO1i1ygx1
         HoqShPWSDX6y4iAcD34ERdXDgOWszCTVgnMSquihjfyYogEh8LYdL38IoRS6dNDtreV5
         Qr3q9mlrcuBndIg+Ysmw7pCGS6ye21DdfgrqDmPKJAw+Itqq1SEijTze8+BWOJGcJ2dI
         i3EGwGSJ27hpP277qdLTDPqXz1LyDY+nJg/P6/AGaMCADuMvu3/3b1BDl/4v+Tfk/rge
         COOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762467; x=1799367267;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NpxsjZ9hnNH10pwHdNQxAJ+kdsV77RBLt4m+MNEMpOc=;
        b=pOjid+H4OaAbcE4TKVOtAFv3V5Y50uXAAWSDNUqALFDGwOcljzkTDfAE4QzuWqXADn
         AWoB1rpzmum3+KDTTGuZiEr3ISqOwo/cedrk64K4EgNHPVpTYCHFGs0hGszTc55xIn0R
         f/etr0yT1VL4njkjN7yp0I3yyA4tghshqWlG0Jzvb8QKXDHM0SqbQ2yN+G5ude9i6YmQ
         FHrvNGj6nrUEZ07DfJ58BZ2kyDCBqCJxZSoPnaj/son2hD0YKweIsp9AqtZyrqGqVEKh
         cvx3QT2Syj+zVRcWSQNcg1G1JYagK+2B1oGm9rj8NqYTf7wjR++t9N3UJUS2t+9OkoGe
         ihJw==
X-Forwarded-Encrypted: i=1; AL+hErEMzoI1znNJh6vv/TA9xEdMKIkb18rb7yiu+Ia9a3bhBnFF/KzISeEuFCbSlClL/NbkFUNzKrm7VzOxITY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmgEPpkjMLIMq6Y2WFv4+QBqvIVC5UzTcfD/xX1gWmlLgyEmDn
	Uv8XIy7j5kVi4dLeEOqykvtQQZ5oQXunokoQBXkPffYXx84cRKC+m58PsJLH/t0O
X-Gm-Gg: AZFdTZc7IsZ3pSDITNwgoLA5gMafEOFwQiAXwOo6Y+0IuCNii/BySZBi/htd01Hy1Ev
	4PCzjcc0EsRK/y1Q2WTXGCzIZ7q07JQZQGumBeuEHJ5xV9/BHbue5YiNc+fj2BBtRlrJzT9tdL6
	J1zMxz+uwPDL4QMafNNcXbEkmjlAuO2qfzx7QZGJrm85ttvODSE4c0Dt9IsBcYOIxjEJBjqi/oH
	1FaxyxKxtBnFxciiN5xGbibtdy/lv2EK58o7d16olRyZcRZYbnBo2FSB3U4nAqQINoy4tb0fTyG
	urE/klonsMYUg3LM+jd2AKGFwSxJTn1amfbrRpXigsECf/lBhDvBV7xNQFLPJU1W0yy7UwFRPab
	++Sv29G6nGj1CCMtyPNsDB1OpnnE37psCy5Dt2VqsT+NVCBM1e0L1sztE7pLt5ayo+RikMODEMh
	nzOB2spuX3vQjcs/pxpKe4xYn/RreknlQM53drz+gvIcxznnfuNPXCgT2QLOXc1bUKehssgk8xG
	gmz9oiLTe4BzeWHYYTZuysJgUB6ANeDPQrhQyBHa+B8iEezsRcohxmhXzlK/mbzg11w4ZX88oSw
	GWtP8nT8BqgBdXL1bjm4PCu3MBtpa2nJjfEGG1HIMda5/X1y7vtEalzt+WdX7OxmfdZMpY88+Yg
	WeDk=
X-Received: by 2002:a05:6000:41c4:b0:4f1:532c:4822 with SMTP id ffacd0b85a97d-4f1532c4b58mr29017426f8f.17.1798762466533;
        Thu, 31 Dec 2026 16:14:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm79368295f8f.9.2026.12.31.16.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:14:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:14:19 +0300
Subject: [PATCH] wifi: mt76: mt7925: use GFP_ATOMIC for NAN notifications
 from MCU events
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
Message-Id: <20270101-mt7925-nan-gfp-atomic-v1-1-f2893bd95d79@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWXcSRIvaq5guEAY7TUQD2JgY7
 y7a5Vv8v0OkwBThVewQ6MeRZ59RPgowH+1HQrbZIIVUpawETqnp5BO99ji6BXWaJzbYKqqssI1
 WrobcLoEcb/e3f/8d1+FLJl0zOI4TSROsGXkAAAA=
X-Change-ID: 20261230-mt7925-nan-gfp-atomic-86e3d0d7a6f4
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>
Cc: Stella Liu <yu-ching.liu@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762465; l=1998;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=AYX0Vb0K5SbOXwflxThhKHq/yrZUACWmN3det2+YCog=;
 b=CwC6L57rZMka8HreKvhSMxCU0txUefPEGHepF/XorlvMLmdOxCbk7qXmYeA10THSce8ZnP2+b
 j3nLfhm03b2Dz/Fyb6CSVREeTJJ3B/PQoW4VEEuP9VQeNvqoEZxt5sQ
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

mt7925_nan_handle_dw_ind() and mt7925_nan_handle_ulw_update() run from
mt7925_mcu_uni_rx_unsolicited_event(), which is called from the RX NAPI
poll on PCIe and under rcu_read_lock() on USB. Both pass GFP_KERNEL to
cfg80211, which allocates the netlink message with it, so they can sleep
in atomic context.

Use GFP_ATOMIC, as the other notifications from this path are already
deferred to nan_deferred_work for the same reason.

Fixes: a5487a682406 ("wifi: mt76: mt7925: add NAN MCU helpers")
Fixes: 0ed6ac64344e ("wifi: mt76: mt7925: add ULW event handling and peer ULW update")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
NAN must be started, so this needs a privileged user. No reproducer was
run and I have no MT7925 hardware. Build-tested with LLVM=1 W=1 and
MT7925E=m, MT7925U=m. The two lines are unchanged in mainline, so the
patch should also apply there.
---
 drivers/net/wireless/mediatek/mt76/mt7925/nan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
index ce2571832c..4fbf4bf8db 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/nan.c
@@ -476,7 +476,7 @@ mt7925_nan_handle_dw_ind(struct mt792x_dev *dev, struct tlv *tlv)
 		return;
 	}
 
-	cfg80211_next_nan_dw_notif(wdev, chan, GFP_KERNEL);
+	cfg80211_next_nan_dw_notif(wdev, chan, GFP_ATOMIC);
 }
 
 static void
@@ -627,7 +627,7 @@ mt7925_nan_handle_ulw_update(struct mt792x_dev *dev, struct tlv *tlv)
 	attr.ulw_overwrite = evt->ulw_overwrite;
 
 	cfg80211_nan_ulw_update(wdev, (const u8 *)&attr, sizeof(attr),
-				GFP_KERNEL);
+				GFP_ATOMIC);
 }
 
 static void

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-mt7925-nan-gfp-atomic-86e3d0d7a6f4

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

