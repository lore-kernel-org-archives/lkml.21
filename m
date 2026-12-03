Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327921;
	b=wPHpq6zO/UutPxku7E3ur0b+9FFLm9YXtphxUS3t/Ar8id3WkzHA03eAMT6gsgArTGv+
	 OWx3qv0sk5zBLQroCCyj0kJScrj7j+ndEf4y1DgHP2x/F7Jf7aKCjuqJRJoBO7dQ0PXRq
	 aNDpY0PhLeIkhvLfLDQxN60fdqJhsdggGXClYmpZPhu6DhEITCH+41Ph9xWIonSZBV3cY
	 XbTdNTPgSwvTAVZxDjjjAwYqVcp/RTdThego+2Z97tTF10hUw9KkvdQR1oWVUTQxFMvcY
	 hC/x6bvZVpjQn+zU3TYwpIkJh7HtA02kthkCHO6yrWffSiNMu5QC0etuFqVc45Jufog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
	b=DIWWPuFuzCpEqEolm92qkmCazJwWy/7YRquk6GjPuWftRWSK4Rrh/vhZn/iI47Ki7pFz
	 5Wca/yIYrPrGkV8uXuJ4VmGT/xvqB9GqyyMTWTWD3fgc6Gi7kvzncHvEQJGyqsm3G1KAX
	 2Js4k2qcQosjh9UNBF7CI8805a/IVPhP4puVikpMDZBj3nLKmOYmR/B0p/QiRaiMh7gr3
	 htWDCFSurSb+SOReNMKj1juQrDf4sMoZkMPMgVpMfLdeA9udx8gtiXsgwCVXZ5GC21gfc
	 ANvxtvAj6Ld0Q7ZSunxHyVMM6TMIK3dMp+Oa2R2WkyIx4+TgNY2ITl/aGzCe4Bpsljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iwKULpLl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293F1606A6B1
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293F1606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iwKULpLl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so1233665e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327920; x=1796932720; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=iwKULpLl3EG9HYpciK5FQ8+Uh9OXfTCRfBAOJT8hq8M1iHnuyJA/5z4CpZdGrwYosV
         fjsWvRXCTrD19mx3Rvq+9ABhq26GyYEcEPdp/qkqsvzQM0kXbPM2+c90PtGb5akKBygj
         ymubhxekXxlwI9RF8mlH901b6Hm5SIUF+j1U0eg4ZEhvaF5bCv93iXm0fYZ7l3c15g3U
         h8kfkR9+ggDTMeDl2HKHUzXzpRedC0UCpsOuAMmG06vSFv0vdGisBktHxIzs4qLNsewZ
         Au8LN3apc/9OBQvOpR5evpkX4wPuwS49wx5VdaRGF+D4R1XfwkAjRc4u5ZuC65EPgJYB
         /gaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327920; x=1796932720;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=V2g6S+6sBqL6ODzZ4iDlmF7lwPhbyV/HCUsiafNAv5ZQByExiJZXcCN1ALgNCMHD3G
         h2QMJOeRwDUQGiTt0B20SqkRxrtmuyq8IwottnXo2xZtOwn9frkC8VNk4cgYaJSc3iHu
         K1UXpUBao686c10D8JwqonLKJPUzqiyyVAtXXx7X9pSCM+dWXyLbmsv9CrFw0MvrHnH0
         fmfZAY0bD8l79+qMG4jMxM2zCzpCW3BQcDWeByWaITTbNK3W55pbkqHmv2p4s2IfdgsP
         v/pmzdVB5hTQw6SmLR8lG7oTrdU8KE1WtGmFpQUon5IfUG7tUYs0xFqslfy2SNxkligl
         ProA==
X-Forwarded-Encrypted: i=1; AL+hErFQke7NYMZdJnRApqdnLXmK/qw7gijmdZOeOmYZVxESamWTHrX4wzngjZCK0VwMiFNrFH476cyWsWrulso=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XXI3/d2PktW3mJyoShOORcqojXzkOfL3hLezGTn6TebHqBY8O
	EfPbIeviWNoviGk4ZZbE0RDf+ktukxrErbRYhu3pLwuCNKjlaBa8BI8mdSWgUb8kXdk=
X-Gm-Gg: AZFdTZeBrHtO+aENlHhDpMFCcdUGCBD7iCUIExdaIRRip/0qBw/4BBAAxfB4mIFal4O
	/2gfcFO/BAj0ZfhyMxX+X/hMjFL9WKXO7v8hEZqbavH5oJN61FGSqIxHoWazlciGpeYIkuS2RV+
	kFtEkST1bNF5icr0pbzOmPFPOKom+1snG0uFeTJdndHjqYDjwlqbGvo+asRI5K1OhYS+8y73qnY
	gUKDfojQmlUC0VfpspTYSKoHy6oAhNmVkZ86M4jFK2jhtfzGcR0jkAY+GIAzPLmaARK1jiLSeuU
	9+/C6JENnHtv0C5MqTEDQTp7UTPHvwfmNmdoO8IyV7Wlc1JmVqNvkSGMGCDZnFF0pnefXISdnK0
	lZHMZlh7VS8gmLXcV7J9HJT+uFV+zYwrzYg4JEW1Hb5W6c3WfsnbX3OXTpHtpA3KQqXODy5X190
	BW3gG7Xiz0bqsCUW5PfSmbhFwkxFv5id7s+EZrLw/r+SI/ja4uWdmk6SsVeX44wpdDCOvL5ohk/
	4Lz1GfzP84DeQdjWkoVYzBgtOOnczYM10qyahFrKaOrwX563AeLMFinah/dalBGxfO6uNfLaxzs
	UEQUazvmUhc6AbV5yKJV4rEvbzkDO2goNuFLum/D2A4qWYFk5O4=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr908271025e9.31.1796327919640;
        Thu, 03 Dec 2026 11:58:39 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:39 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:56 +0100
Subject: [PATCH v3 8/9] drm/meson: clear pending primary updates while
 disabled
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
Message-Id: <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1080;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=DkX+3wMHaN+dsicCYvWtRZVapel6tq9E31O19zpJzKM=;
 b=JIOURxTa4ebIYMByqnqUI8F7/p88WSlbXmLQeWrfrUX4wyMXvnxyulMwrDU5R8HX2aENNTslb
 JW/0kqV8KzTAM4LO4iCipaXvtw/Oq08FecPAiJeChbOsEKDBJ3cS8Gt
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

A flush with the primary plane disabled leaves its commit flag set.
When the plane is enabled again, an IRQ can consume its new register
cache before atomic_flush publishes the update.

Clear the pending flag at each vsync after handling OSD1, including
when the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..19412d0d7432 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
+	priv->viu.osd[0].commit = false;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 

-- 
2.34.1

