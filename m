Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835070;
	b=ESCRNTgI6bCTa3tZVkl0WU9cwNiQWRR6kLQZrPnrmlvdEYLYCgkU/SgttfMrEzpKSQhd
	 xSffgOZ66gEux+lhx29yi3OWAn1aKDupRxRqxzTgj5Mpx4fWMMbjaPGxNSo+/FpZsOsIk
	 if7VfOJOAAUhJGMLyg6aiI1rp8Gf6AQIB+V5jVKAYZRUGv/Qw0V5VYubkRHF7N3xAQjhr
	 /k/Q91zLb0wJ1NjD/Mf95VlRzuSWRprW9vDhMbCNPNz1lAXQbLdzdAUApIiWQ4xcIiuAE
	 LOHNrXONndtfOwvnk8Mdtn+4LykTg440IhCns2Ak2DG+eEPWPrHrJtx/K2iJcmS0pCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835070;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MhVNlooqMUbzBb7VDfdcUCsR+2OrjUUfaeoIHcR2E+I=;
	b=JTHax6r0scZ401X2OBvAtH3RMgMgVgSl2rGzeIV0icJtmjCbUmTHUB69vvsQhTtLQWCL
	 BdlOpyQowjzPTr2oVatwV3/vCg2e4/n+AnJN+wCeiQAa1ZbWdSQJIRdOKdsCFCNy+8ae/
	 mj66j0OhwD5BLJf5d9e9gQj95nfNZgAegmf5MsOYTt8rsnLPzia8FkKAoKoOipw5K/s4G
	 Qhy7W5oBwu8YZg6r2QFG41uoDP6N3cjgbHcEgYn31sWO8nwfcEMyB/3eSGdtmqGG7ENms
	 2Ms+O1J/RgCe1l43HlxT6AvSWXLYWCebPXiYV40rKdpufGNW80pwg6z3JsXYrF1DgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dPpqCl0B;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A31606A680;
	Wed,  9 Dec 2026 16:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A31606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dPpqCl0B
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 667E615CD;
	Wed,  9 Dec 2026 17:48:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834898;
	bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dPpqCl0Bs/yLec4bnRYldCQmsONMh2lGldzSkI8GrNMVjDSDTpgqXFCDCqSVukDcn
	 nbps9rJsw6DIZJ/rw/JvYR5LwqidkKvTd+f70aE1cjljCRFmjaf6OseRoG+r+jL6eb
	 CA71SZYT47qjxB9EB9vudkU5OOrc8BzmGhIFmeiQ=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:27 +0200
Subject: [PATCH v6 04/12] drm/tidss: oldi: Use
 of_drm_get_bridge_by_endpoint()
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
Message-Id: <20261209-beagley-ai-display-v6-4-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2276;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbs/hSxe2eoHu7E1qyZTNwmaCkGLzUqVORce
 t9Bf24rwWyJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7AAKCRD6PaqMvJYe
 9Y1YD/43uVZzqVZnMHfosYGvJB8s7cU4+fqmBC1Ge9aPMUWv+fk/Wuxi6+7C0nybj/81CY1KvHE
 wbchPjumOnc9r2ioXNQiM49+ZDNeYehu1BP9pfVVBhKcnrlnbXEH0x7tbCf/n928GTbrBB017xd
 VPVfW8+KFfBSAIe0pfwT2jtiimN0uyRYNJ6L1z8ZB4QbVpPa0mJ18URHLL0ahP7uvKvd8rD9GZn
 QAHudKYz7a12W1jV+kX7UCHe/zYBrdUyGsddmUyn7NINloJYmkq4v2xxr+b/Bi1XMPNAPVUZel/
 ASmP10cjb0Tc2++In0EHNo0EUfGM/pCri1aua/K9oTT/FP6CGg4FDlCegXl5gkBjSjkMjWGu/mn
 JU+uxarnN4vXbo2FSOI5F/5Hentx5BGpJYnVPJyz537Bik+AlMCVV9aZcSSQEsqNXjKuNBOTS00
 U5f/FuUgGt/GGkNj1srUx9sagxf9YL/Iqt/xYBnJqJAEA/3K7qrHYjno5W/YfDgZJSH9W9mTXJZ
 Zxzr+MknmJttikjKwLHnpXfhrMuaofHP9LZnHDa47DeLyFIZ9R4A/8ByI0GRDrMSkjMq4Zaa1Ci
 gzPADhduiw69kGlGO3xPbcPRF1Lv1U+jwofUVYJ7nONjwSs4kVNQLCpGaeyTZhzNCzMPZgIJn11
 agW3iqlfhAd101Q==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

devm_drm_of_get_bridge() is deprecated in favor of
of_drm_get_bridge_by_endpoint().

Use of_drm_get_bridge_by_endpoint() and store the next bridge in the
bridge->next_bridge field instead of OLDI's own tidss_oldi->next_bridge.
The DRM core puts the bridge->next_bridge reference automatically at
remove time.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index 2952774f30ba..f5af745d5de8 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -25,7 +25,6 @@ struct tidss_oldi {
 	struct device		*dev;
 
 	struct drm_bridge	bridge;
-	struct drm_bridge	*next_bridge;
 
 	enum tidss_oldi_link_type link_type;
 	const struct oldi_bus_format *bus_format;
@@ -71,7 +70,7 @@ static int tidss_oldi_bridge_attach(struct drm_bridge *bridge,
 		return -EINVAL;
 	}
 
-	return drm_bridge_attach(encoder, oldi->next_bridge, bridge, flags);
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
 }
 
 static int
@@ -544,8 +543,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	 * let's continue getting the OLDI sinks ahead and other OLDI
 	 * properties.
 	 */
-	bridge = devm_drm_of_get_bridge(tidss->dev, oldi_tx,
-					OLDI_OUTPUT_PORT, 0);
+	bridge = of_drm_get_bridge_by_endpoint(oldi_tx, OLDI_OUTPUT_PORT, 0);
 	if (IS_ERR(bridge)) {
 		/*
 		 * Either there was no OLDI sink in the devicetree, or
@@ -563,16 +561,16 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	oldi = devm_drm_bridge_alloc(tidss->dev, struct tidss_oldi, bridge,
 				     &tidss_oldi_bridge_funcs);
 	if (IS_ERR(oldi)) {
-		ret = PTR_ERR(oldi);
-		return ret;
+		drm_bridge_put(bridge);
+		return PTR_ERR(oldi);
 	}
 
+	oldi->bridge.next_bridge = bridge;
 	oldi->parent_vp = parent_vp;
 	oldi->oldi_instance = oldi_instance;
 	oldi->companion_instance = companion_instance;
 	oldi->link_type = link_type;
 	oldi->dev = tidss->dev;
-	oldi->next_bridge = bridge;
 
 	/*
 	 * Only the primary OLDI needs to reference the io-ctrl system

-- 
2.53.0

