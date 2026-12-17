Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470325;
	b=voEZxWYb4CmZhRHl/zU1I7JZ7VgBmgxLKmbOcRLNSeeSB5Fj8t7zMFqTR2iIRtxWasuy
	 CcyVMCTlJyVySkxzrh8yY7LrXUtLSvUJu9f7pxjq1b4fcP2i8PNnjSBeqYWWj89JCtQ1j
	 9myXWNQgi27zG2LvZTSMKEWrzN+H3kV22jYF73NKUF9IVZF2oBv/lb6qhzj70my38zt94
	 HJ252oKScQg2EMUs0jJOlLZ6lSfR2qPVyy6qTim1zkvNPYd1zKKYgNRCET3H9eASkYVKr
	 Vb+sa/2FJMnlHT/myID6VMBViAkf2ZyoQOzFrVHYrey7rP+0Hx+VKhiSe4PW6vi/amQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
	b=zhrYgxyoFgPly5JumQQ+aEDuEGYUEX4saVaBJl0NVpOKlxiYy+ZYTVI1mLxX+ac9/Ac3
	 KTEmZrASjNvsuHmBA9q2WymShiKSb920EnNBRWjnJcfhB7bPAaq9PLv2MzPhhQxtibDqm
	 GDv6wiDVugwsTO/+Sq+ab1DjdaOTweOKLRZ32vS1eEjgpadRMQozNghD9KP1uzSHNQhVo
	 PLeZrpX8fxk9PVv66vhV47+lNVQYV4BDHcsKGrTDrVyaD1SCS2ohYzvA5yjr+Xdl/XRcH
	 fkvYEpkyZglGvxtcJ6sJw81sM9Seo6IBNnTUPul7Zyo6989/V9podCAOQYLlViE/H8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEutCBXe;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A1D606A327
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEutCBXe
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-86628f432easo61629a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470323; x=1798075123; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
        b=dEutCBXeRsKFqL7rPCt0Ent2qh9mMx1A0jUo8HHl7CBafRMO8Dk3Dbtjg1TWQeoNp2
         i9VrlmZ/h6NtWkLTrCOjcjWsd8koLYrGN2sQq3I33wa24uwselCavS2M6Y2w/Vra2RBk
         RwZEm31GOj08EKHlE1ATsWD11/LMJ6S/oOaGsz0b8xOWQkGjAmdTXUaH8miSV64JCONW
         pNtiO4J8I7BK+aUr7TX0HrQTHnD1E2KsoJUkcTl63VlVza5AJwF+tNLnb8fkA4PeQfFX
         hmGJJq8FyIa3rfDgGsUiu81WzM52phTQHnluHAc3JKoHiQKzhH8zYzsb32jU7Os15wFf
         R/fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470323; x=1798075123;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PDJ1TjTQOTHBEmY+LI0Ip1znFrTPHu8HxfK20zdCjGM=;
        b=WLvWH+uDTupdutsrCmNoWEIA3KPbGVKXm2vCJ8oV0b1z9zHdaIBiUJabSRixokG3Bt
         bdSnfXhxiNkUMM0d6F8fbVUR/KxzoAoGpSh2kDUO5LfNnT5kxLOhAVftm28qeCFpEf5E
         Gbc5r2oE3RYfp6Idj4ENr/mRvWav7Zp5dj1q0Zd/W/0y80Lmis+AwZJ5kwCLDwkl9t9L
         QpWLu7I//PXMAk+2muPiv5pFa4E22X7p1pc36SRsxcexTQtDdVuh0ngDz4GfA77HQaCb
         68O+gMc9ta/wOqincAArk2gDqyz3Bxkx/n8CFl2bbBwMTo+Fpzwe2M7oXfdwpBfuMr62
         EiKw==
X-Forwarded-Encrypted: i=1; AL+hErHuaewXxfrJ+cHb1AaK40Th9Py8gC1F0H4pXRiqOTehw79gvibqnDhZ+gCmcuwuKXlv+rsPqKofbM+J8LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuOqpKU2IeohCd2wDd+Y8ko3NM6KchJuJePB7eExI84YCoPXxt
	/6luBAEZmDU4ekDgFlZmYRTp5X95UctQVjo3S8DFLcW+IrNHCV/rtFgk
X-Gm-Gg: AZFdTZeGwKdIVU7A1NuM0Ja/6J9yGU8caNCtCVCti5X/t1H3CqbJ8EPp3DhUl75hj75
	qNuzoH6epUC1DOQuWMhrCM4IfB/hDa9mNqp3gORTxqJ4VHAnugZ9ojZITtw1JnN1lEpZqylUoin
	v4Go8UGLN2zidtBQSZTiJJI+FqL6b7jGDRNTTddSKoYp4jG6s4cakgfsliCNbRE6mbvXB+mtnge
	pQdlYwQ4xFAZAaATZQY0NyLIrbRL3t+szSQ8uG8nkOxKjcBx8911LozEz3kT8BWzib6GKCecl1p
	o+qcCQ4uKzQAxENXGOe1Ge9+AralNbO5Qo6ZwL3SzxVyiFaXUPFKhjv47DBRAWDKZ/w7zBbVipf
	sk8lX050cNmESt/dZsFhc+9fiTVFT8TNlDW+1Rbgay/UgsC9PSRGdqUOfcpkZgsumv0H9Fc2H+W
	av3eoremh08YJbp6oR7ibxINVIZBnabJ5Z/Ds4fvCThzWvhZNamoEqRPqmAEWznr7vfkGGkkxrM
	CLwWVvwmVhx+L5ScB4gR9sOYzBWo+G7B+4z+XUZ/VP2FBFhNAVU5j3dppE+wtMElaGJ28Dn83sC
	Kn7Oz34zi4pxyNeUqC6OQcicA7KXgMoUAv+5ZUbj4oeP2Q==
X-Received: by 2002:a05:6830:b12:b0:863:43a6:244c with SMTP id 46e09a7af769-866304bb5e2mr330335a34.6.1797470323620;
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm7388015a34.23.2026.12.16.17.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Wed, 16 Dec 2026 19:18:33 -0600
Subject: [PATCH] drm/mediatek: mtk_hdmi_v2: Mark the bridge enabled before
 signalling plug-in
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-v1-1-d42e1a982933@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBuoGRTXq4x9qI02zFZJVAbi3
 Qd7F3gXGKuwQXQXKJ9islaIrm0cjLmvM6MkiA7IU2g9BdRBD0bLvKS14rHZrtwXqTOW/YM5FcG
 TkJeElKgb2YfH0wdoHGzKk3z/1+t93z/ihOyvewAAAA==
X-Change-ID: 20261026-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-2d28ce063906
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 CK Hu <ck.hu@mediatek.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797470322; l=1576;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=4ZYvZTnnEZdHwVVHIvQL3SYEtlN3t3rUac7koVtmjus=;
 b=265e5DQaQC32CspZLpuWVDjmZQYM59SXzTb/bQ6wHm8JAeTXJerXa7+Lib3g9hxTiOiUcZdie
 rTt7cxycOuYBgsw1PFa/EL0jbkhwV6oOQS0YQeUaVnxMuZ2LwYx6f1L
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

hdmi-codec reads the ELD in its plugged callback, but
mtk_hdmi_audio_get_eld() returns zeros until hdmi->enabled is set, and
atomic_enable() sets it only after signalling the plug-in. The ELD
control then stays empty until a stream is opened. Set hdmi->enabled
first.

Fixes: 8d0f79886273 ("drm/mediatek: Introduce HDMI/DDC v2 for MT8195/MT8188")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Tested on the MT8695 (Fire TV Stick 3rd gen, not upstream yet), whose
HDMI block is a variant of MT8195's: after a replug the ELD names the TV
with no stream open. Not tested on MT8195 or MT8188.

This patch was developed with the help of an LLM coding assistant.
---
 drivers/gpu/drm/mediatek/mtk_hdmi_v2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c b/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
index f0277fcf3345..ad027f593157 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi_v2.c
@@ -1062,10 +1062,10 @@ static void mtk_hdmi_v2_bridge_enable(struct drm_bridge *bridge,
 
 	mtk_hdmi_v2_hw_vid_mute(hdmi, false);
 
+	hdmi->enabled = true;
+
 	/* signal the connect event to audio codec */
 	mtk_hdmi_v2_handle_plugged_change(hdmi, true);
-
-	hdmi->enabled = true;
 }
 
 static void mtk_hdmi_v2_bridge_disable(struct drm_bridge *bridge,

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261026-rbrue-sheldon-upstreaming-mtk-hdmi-v2-eld-2d28ce063906

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

