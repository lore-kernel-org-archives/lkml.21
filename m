Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383574;
	b=fpuqEAkccufvKWDF2VlO4yROMVUZYE89QRydWXP8cNEsUwNbL9eQs2zGKbqfCiBdGz7n
	 sgzPZPBJ9htMuzUtPqMaTJSzYszpGSV6G2Ea+HAIZbKHan9GXTX3E3hnJsmEuKduedu1B
	 z0Il8MTtUIGGuNA+JCDhWkXAxHMcv09Iq5SLPoMyl/cOCFlykQlE+MhRsvSHuCwPElwF1
	 HLYSEnakoPz4RowVa2C4R2HU/k1ag2fAF9LdUYyU17mFNWFdGewZb+l662RmwkZQyU6Su
	 p2aEmCqZ7/SIM99OBx4E3Lm6f9PmkACwXZbpBiX6vJ1jrBUqu4bOKXdvIFp9aypMI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
	b=sME6Uup+CaGLwXfDyKYLBbQX80y5/N28E2keuo4x+2Ch0FardsYbTZtelIllQ7G2VMDC
	 KlEoosCVG4DsyAKKdj7uNNua78BTk8+utg1A7/1jJs/QCOM9RE/PAVx+tdsZeCWIf+uFM
	 kAcQOw8EuQ7/WFETqxxyT33cZaM6r6R4g/kT1GQASoeky1RMckcudWqvJ+OQrlSlpVmb1
	 NMM71ahBcf7gNtxyxRF5SGcCvgByr7Cia7WgBHFJue4kr8tuH51LeGQpHWdXMHug9bsIJ
	 4KC0sxx6/CG9QEugI/BEkYvBplB3dsifnHJwwAJnXRdpdBX0H/SJozs6yl2Gtw2n/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAKUfAFm;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E897B606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E897B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAKUfAFm
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57ed36fe509so775241b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383573; x=1797988373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=UAKUfAFmCK1jHYr1BanSAfW0l9XsZ9YXgvl8bjWBV9CQir4xBqSkdeJFJHPzC9KMKn
         jhQWK3vwXubbe9yQOszivCCydloQeGaqZAFqTuGmeRjOIY49Z1IImaHYAZDa9UwUABE2
         /rlkUVxDkpeIn0GHI/49JYQM8gnjW+cFZH83+uQD0A8BcRvkS0kEZpI4Bfy1jE/NPnEB
         Vda+FO+gPP3DP6P8TiH2V1m3AY6cf1Lc5C/ZyuI2TLnGZnlETyaf+0X132pzQI5leoFM
         djiavBMxH/zyfbqtI7aOEu25t2DDF/T5pA2dhsiU+7r63cpe8YaswKTwi3tSlEqpV2np
         yNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383573; x=1797988373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
        b=cVlvJKuSXrNXR7F+Ef7vaVGFnJUUpY/Z+po6X1W2SRG4JmopRyNtH01RIZME5azQMy
         mushkL8sLtYj35+z78Skev8i78Spsmt3KlhB0h0pZ1Yf0QUNlLC51+M406s6OxcHTa0Q
         B6AdfHCRFX3fz8A3T9oCkJalls+iVejh7sW7buhg4ZAnedKpMUyCqB5pSKWtXBu5St5j
         OMAyZGs0fnH2JlUkLLkYLeOgMsoGi6E30nodUayIrkxCmQeKbl+Pxj/h01HhrE8YAElx
         U3ZZsEzA/LW3inrgE6DdfVMXUwfBeJToF1PfSXJNKUDKfWPIljBAM/f4Ki8MKm9VWQdH
         ruMA==
X-Forwarded-Encrypted: i=1; AL+hErFq1yLSF+A1rFPE++hQd2AFpfJ8lRPYzcvJ2uR4QL6uFjDrXgqR1YUtez8kIkLO8zRr781VsHjXIaoLPPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX9m8WECC5hXoloJDeqvHUChj1APZ5yKsQryU4+pAc0ehMMoU/
	KvEuZRxZfychjHHmWp04spD5ARbVBg37fygG3bnqmLGDSn/sApuonfnG
X-Gm-Gg: AZFdTZfl90On7J95rH/zTYMIiZgy32iOP5KH89561oFi7prp0Kez4A3SJ0VJhyMoyxo
	DYT7RjHWvePsRzZPi4cIA1WRdMaMKG7MhWRUJWsV09zuOc8FkthkxaCBr/6en3aosUw7OK7Wy89
	KyeI9Y4ogOMmAG8KzUdayVeEANb233xAhxoJKebkvj+HXbkfOMncSiDSJ61ZOg9dDwv/xl2wgkR
	59c5XjFY4YulIHoASuc7/ikarQZsSUK5o5IeHx5CCg1bZGRlcdD2IpwTTxT5mNP3uaoiAZVcrrF
	obx0ro14eAfP1cVB4RGJ6782oPCDKbCXSLPACCdp187n2GgCkOWtvgxhcM2Rwf50TRcFnxWwCWJ
	KhRc1ZpnjQjxdH1n5FnbbcRPUjHv2f3TcAYqSmU3jJYdE10RaTl0vZuA+sBsoE1TE82SOy1iSdC
	/EV5uBoVmkLZwuMnnq/9ZyJMWYgJK7mMZ5bCHsYORpByqTZHUBwUxjIa6VNoNqnFFNCY1NOjDxX
	IHC9ZssmWb/JUIgMELP8QFpV7O1GpVriDhd5X0NsNYs86gQi+tnnqb5pAALDxqwexniVM/s6gCr
	+iJSGmOPvvk3CCLaaJWIUAc1/8rtLu70hWZC9vWEuWIBUf4cr73UCLcbqaMtvqN3OOoirIO325i
	BwqWI73WOUbPH1gC3alZtHnmDpka2Mupe0MlezHO+rif0XpDE1phJpcgVA+GgCTFK8pUIgh4wDV
	y7TeBfgp+8IUoDqntvabmdFWf+dlwYwrzA/PLPQrZ/UHOapl5u3M6ZXVk4BsatWqVNtPSOcMAz2
	DE=
X-Received: by 2002:a05:6808:2389:b0:573:1dfa:f0cf with SMTP id 5614622812f47-582426e0bbfmr602980b6e.51.1797383572962;
        Tue, 15 Dec 2026 17:12:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:25 -0700
Subject: [PATCH v4 14/20] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-14-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

