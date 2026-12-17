Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526226;
	b=QVPQTjnZUQVdDT95eqsXS3UnQCi/so8Vt8z/ddNXAtbtzd8v/bCpEQ4Uf+WS6X3zp885
	 W/ghoK/inUHxi74NUlurC5Ohv1s+KJqEqBZ9e/AXZOGheCmxe+OyuDZTKJCLoRu9mHDos
	 C9b4pVw1dE3hakQQbq5wRtcUe/vC26cWzk7NOl7iXI8SUsW8i7LUf24HBLE2Rv6NXgb45
	 PQ9AEiXDiO7D9T8+in0mAL3YEk+zh3lA+aveYnK6uCY6hq0v0jAcXQziP7qQ1tF6o6J4G
	 +btzcFpqGp3oMFYfUhO6PKT/IF9vK6FDrVhTh2Tk+3Oe5jotczqnN0EFi5P/HDhHe8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526226;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MhVNlooqMUbzBb7VDfdcUCsR+2OrjUUfaeoIHcR2E+I=;
	b=zCpJMCqdMV+vBws9aCtrioGJMXxjVSi2uvCJZML6fI5D/eIeQgtv7DmCHT2VWlmJ0VB4
	 H6GJVh9U/L6bYUff/6mDmsxPmF98p3SpyJiE6zGnjpYulfqJHjUjByVU7KEzGlajQEQQm
	 ol6OONJiMgraM5q/mY7Hun3m+1zenJ5BbAMIV42hdy4ShTQVzaOaQMwqsn+BGdQ06pMJS
	 LsoOgkAaYE3h9v/sR+0aMcyPoy2875NpRUVKUre/aYlJN8tBLEaW21TiV72JkSzr+oWhD
	 fj/JhixSbAwisxlndUt5c4IbhEzLN/SNHwuUtwAPsLpwEx7F29IuQZw031BEcFlmQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Wb4rJMcI;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38BC606A6AA;
	Thu, 17 Dec 2026 16:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D38BC606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Wb4rJMcI
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 738FF1AAD;
	Thu, 17 Dec 2026 17:47:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526054;
	bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Wb4rJMcIy6lXXkPcOEalkDs3OznLxFtvQ1OtHqQG3a/PPw/JxJDEJzFXSwUyreLQs
	 JvdT52RPADvz1332dEK9/NzFJEPH1eQhYOpx49zep03to/OHcLHEvTFAqqAGJSGFAE
	 eefKh+ijbirc0SWl/BWxYSFyx4hNw61WYdRt1Tpk=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:53 +0200
Subject: [PATCH v7 05/10] drm/tidss: oldi: Use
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
Message-Id: <20261217-beagley-ai-display-v7-5-cc226a0642d0@ideasonboard.com>
References: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
In-Reply-To: <20261217-beagley-ai-display-v7-0-cc226a0642d0@ideasonboard.com>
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
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLFHK2BLJuqNWmCFWPNLyv7UKfw9T0StEbgd
 KmkJbbNgaGJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxQAKCRD6PaqMvJYe
 9dQAD/9CA4jnWbp0KKlbVJhWNpxRqQ5tzYspmBbSaq4NvzRyV3vNoXRtw6Pi+ZsEH4yqTjXu+ta
 7QWk/co7onUZRheD3hCeDdavC1I7oIZJdVfJDGNa980OlbKrsyQQMuhTvfY0Y77yJ/GSiM5KQdq
 AEc4OzqC8XQTZtddsvyAis+5uUOg6P66h8hGBq7IWSXYgOMqYSTCNZWHv12/M0Odv+oc3YtYXOS
 PRQvmpCkYDO2n3oIkYn6WxdKXXdllsG4jUr+2etMvcac+LyTVpq3zOnJs4G+XqfAG5FmsXjTX4g
 0VqrOi2tOs3QfUicGWaOsFT3x1XBo9g3HrgsWW2nRIer9xBOUC7skfmn0DVDbZndUJQdJSP3FIa
 8Jk9DvL9q0Dv+Cryno66U7Y4xCvwt0VYOgoeFuzsmZGFyMSro8IpOJvKYnIjXr7U5WPFfv8z0xq
 uY+IhyN+6VHjf3FufI5mznCrzvg9l+dNGvls5Ej7xm9Wf83bZiYK98VgFBMiWRD8kas4gWkoMKR
 bPr/GsFS1lnyvHGgxRuAGrdCLMaJmYiV4Tm1szkySMpyNmSPPHOQPbbT4dyDAb8JTgvAsibpQt2
 vYdAOmgknPnzNBJ4r4q70I6T/4teOKe5XN+LyWqw7zq6txXRuqTfBu38J3DE4TMsZYpfs5latWc
 bHHdeR4N4H0hAdQ==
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

