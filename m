Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645287;
	b=qLh4HLbUqqkNvLAGZGaZHRLUmX7jk7IBxQTQrPO1Ha/OdQ4hqCY/+XsfG7qJyM3vGg1X
	 dO1HDQioZZVyjLNsxhCh94kysDZvJbjGtGXT9fiZ/At2hTFPDgHV2G8/5JbURv+Bh/dTj
	 WWbTIPz7oRNhChmM6dtyhJh86VL8FmZtCw60D9N8rESUOOYIqhcy7xkTVAxC8KClTWyci
	 1gyAckcoMOqrlBL13di7c+yQb1MQnhNdtV9jmAUr/6Svrle9XZ9lTOF3hYQ6aEfc7e4v2
	 +lV6RSzE5jNLHDKjVHDoglzeGhXcfCF2k26Gev5QPU9fMWZ+hk4KFTOh3I6mSlx5cBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
	b=F0Kr3MJR6Rmg9pV90eVjeqcqqgTGcuHHD2SQc5uYYj6XlvTxr+YGJrea+rx9nCBO5zoU
	 mTtKA0iiCHW2/dWhnURm2kmi+vzSuliGk+ah3vxtMQbfvg5so0I5j/3aP2WodyyzLog/v
	 JrnwK1aYyeBqc305TKFWSa6/64Ag3dcrYzhWQhtzBR+9nGTDeyd86tw/mbO8HRQb0FjSn
	 eisfZix0lD/2/NnaQ2isY0fg/6EZGyjBhUQplGlSAK0DlTYNKqTNUbM0q9zdvoV2QvQo7
	 YOvsK6XwStju4Zg+/SlBx8mJpWB3sjHbSDmfj7QbELkGtpOT8XMQVhnXJNi7f484SuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kDpVFcs/";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC26606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDpVFcs/
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1247213a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797645286; x=1798250086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
        b=kDpVFcs/LnTrMBVvDzAtSRH8j2b1HALDaGHHcOIkdGkkIkZ0BZvYLIQbRLn4eiepd6
         zg09z9i2jXyQsvy3AiXfvdU3vCD0DJ/SEZaH+WMeVipKfnC1MzjmGjlCxomKxkpmZL8c
         VaeDBWPWB3aM1EXq+dwdchtnpq8oMN2wCmklKHGa9XgQBLJ7GFlw66hRO3uZFH18sGQ1
         cE0pdFNm1mFFl6Hv7OgevRzNueuVwmnqlfBRjb8fP6r9N1m2+gLxJf54G1aZ6xfd30zy
         l/kH3VAFuFO3NL4XbkiXlymG6SSBc6EBDxeWSuE/tP+RCFlicY1xCwAzdKij7cdOAtZQ
         CUHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645286; x=1798250086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
        b=MxLEpSVICm9mLBG/vvMZbHHITU7rqzO6vXGn+LKUqYldExpx2M+pvO+bncTC3CwmeK
         nGxh3vqwoyW7/5wyFv+3JjtbVsvQUswhezJuH95zbg5+OcSiUOSZHfW0Lu77GlnA4ejl
         7lFI3/crMVFeZKZdf+TcT+naaIrdJMnfohUMQ+nEo8oVdXY0d67oVF0JhrhLq4MQAvDt
         N185YgEeG2xYb9L59uStNshm91hrL9Hgun7QjVBVtRnv8aLk362deYB8QfYPwb3Iimih
         PgDZJf5SRKt4NqapT4yMVh3BJkvnPzDbEf99lx06mHhnpK3XLRyWnCCWQfwya5UraQ6B
         0SAw==
X-Forwarded-Encrypted: i=1; AL+hErHmMFN+aJmBumCYABeIkbobY4t5YTxbcmeQa+aD1gj+01T/lq0SvzJiHmbWfbzhqYQFtaBt5TiMJjQGqCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUQKW4cJupGBmfKlTglas3W4t4B7bpuBsZamP+tWE7jgoy4e0Y
	99DgLLq9Jx3zcaZywFGyD/KVWwZNU++gbAOy5qsuHJcS74ZzlMZsEAX7
X-Gm-Gg: AZFdTZd9Az6Y5/usASADQxeDBOj5zun3obkWzMepNxTGlb4LpcxDENAExzVEBcua1Kr
	2kEZsOdwNaOQRAwO6FQwavW6NnhkvyngB/g1RByB4IMA9x+LpP4T8XXSv7lioXIStgOC3npU3fN
	hkPQ+eG6Qzmro4StUDFQ2N4inASv2zyC338WPKVZUrrobKTKKRF6JAurQK++KpVV5d7lW8l1Ffm
	InYe+0RQFEhWxObpLXkmq968/mlqTAE0DuXUZeXspLVgnHl4a3cOadz/vntXPg2seuFSuQUKDoz
	vdplj2d9MSONjpUUmbrvaZ4MqEH6GDdXoE+LJJWn7WIARoLy9B+M14D2MJRFdTg9M9R9tSkK4ka
	/K5qnPlCl0Z4qop7Xn5YzL6/a/D2PaVRrgA/EQUo2RkYwQX7is7G8tnsrDnpJcWJxtaGnx1SeGf
	L4Jwo3Uzo9tpbATdIXwSQXcs4Y2KgoC/fOPELz+nLTjowX6QqxFCFo35mMdrEvUGRMuE7KQyojP
	Wie8Yj+gUglb9QAiA49KF0fP8IBPauUWGM8wV9l46hUnlW6DblTO+uVWm8M11Cg3KstVsR48vxu
	Tp7FJ899kh0vCSriZFPU9QTVY8XbeI/6SGjMRcG4MSenTema2d3Gpx0ZkErRrgmGmfdW
X-Received: by 2002:a17:90b:5343:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b9b691616fmr166026a91.29.1797645286379;
        Fri, 18 Dec 2026 17:54:46 -0800 (PST)
Received: from MacBookAir.realtek ([175.142.72.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5f6cfsm1599325a91.17.2026.12.18.17.54.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 17:54:45 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: [PATCH] drm/mediatek: gamma: Disable LUT when gamma_lut is NULL
Date: Sat, 19 Dec 2026 09:53:24 +0800
Message-ID: <20261219015324.18783-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When userspace clears the CRTC GAMMA_LUT property (setting state->gamma_lut
to NULL, e.g. when resetting software dimming or night light back to 100%),
mtk_gamma_set() currently returns early without updating DISP_GAMMA_CFG.
As a result, GAMMA_LUT_EN remains set and the previously programmed LUT
stays active in hardware indefinitely.

Clear GAMMA_LUT_EN when state->gamma_lut is NULL, and re-enable
GAMMA_RELAY_MODE unless dithering is active in the same block (MT8173,
where BIT(2) is GAMMA_DITHERING and setting GAMMA_RELAY_MODE would bypass
dithering as well). On SoCs without integrated dithering, also clear
GAMMA_LUT_TYPE so DISP_GAMMA_CFG returns cleanly to relay mode.

Fixes: 2f3f4dda747c ("drm/mediatek: Add gamma correction.")
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
Tested on MediaTek MT6768 (compatible = "mediatek,mt8183-disp-gamma",
!has_dither path): dimming via GAMMA_LUT and resetting back to 100%
(GAMMA_LUT = 0) now immediately restores full brightness, including
across DPMS off/on cycles, with no dmesg errors.

Note: I do not have MT8173 hardware locally, so the has_dither guard
preserving GAMMA_DITHERING is based on mtk_gamma_config() /
mtk_dither_set_common() inspection. mtk_aal_gamma_set() in
mtk_disp_aal.c appears to have a similar early return when
state->gamma_lut is NULL, left untouched here as I cannot test it on
MT8173 hardware.

 drivers/gpu/drm/mediatek/mtk_disp_gamma.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
index 787f68e..51937b7 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
@@ -124,9 +124,18 @@ void mtk_gamma_set(struct device *dev, struct drm_crtc_state *state)
 	struct drm_color_lut *lut;
 	unsigned int i;
 
-	/* If there's no gamma lut there's nothing to do here. */
-	if (!state->gamma_lut)
+	if (!state->gamma_lut) {
+		cfg_val = readl(gamma->regs + DISP_GAMMA_CFG);
+		cfg_val &= ~GAMMA_LUT_EN;
+		if (!gamma->data->has_dither) {
+			cfg_val &= ~GAMMA_LUT_TYPE;
+			cfg_val |= GAMMA_RELAY_MODE;
+		} else if (!(cfg_val & GAMMA_DITHERING)) {
+			cfg_val |= GAMMA_RELAY_MODE;
+		}
+		writel(cfg_val, gamma->regs + DISP_GAMMA_CFG);
 		return;
+	}
 
 	num_lut_banks = gamma->data->lut_size / gamma->data->lut_bank_size;
 	lut = (struct drm_color_lut *)state->gamma_lut->data;
-- 
2.54.0 (Apple Git-157)

