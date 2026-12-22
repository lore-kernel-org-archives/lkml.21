Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927310;
	b=dDulDhX07xkTa3fWxVm1BjNu4ZWdMmNYS374Bgv59XC7haadnyyDy/Bq+YXZ61xjbcKh
	 vHnRNDmeDOO7ckkkbGgVGCGDyCzlBxu2wkci5p9F9eDP3NGMPJ1RPZqo1+crjAU9cMD5L
	 Azbp2j/fwnibI7VgDL+7SVBSHiasCBa8wPwyr59Zb7A15nZ3VSYSCOesQ9Fu5d8YHz/Lw
	 j59lV3RLSH/qxvn/6PcVJs9tuH28O37qQCqQ0W2odh7J/pLQfi4yNiWwXvxWjRnlvt2hB
	 uH39UNeobZyDHkSQjVj4VeKjcfqqBW4RwbmjGiYrpP8NSZkG8Uh0Dj/HBm97xrUQdPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927310;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MhVNlooqMUbzBb7VDfdcUCsR+2OrjUUfaeoIHcR2E+I=;
	b=zeeakzp75nICRTUOpHBGWJFTfx5K4gbz6T9JwpKKocUQNjjh83bU9AKeT02YVDvYdShY
	 x2rh6iKGQSH/ES8OknEuWBGPGmYLW83nr/bAWLFOWtjV9hL2gipF9nigCeZ369VzjP9NC
	 PjMADJFSYJu4eAY8VvZWVqQf3+FhDcVWWM90C+guQt4dZV/syVlp7ZEmQoXfHV6pdcYDE
	 O9fhpuLgSv7eZA29d7iyz8YxC7Z39s0Bic3Y3HDNXT6S6Ahav8oNn9VJmyowHbWrthDUk
	 WOioevFCdstLSTtxEqu18F9A4LP/PU37wioaX7lHjU8yuLIgJ5LR/MVT6v1USe6dC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DL6DiKnX;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22448606A699;
	Tue, 22 Dec 2026 08:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22448606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DL6DiKnX
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 79B24C49;
	Tue, 22 Dec 2026 09:12:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927127;
	bh=ugHAFTdHDu1KwXvGnpIgaS4OJeawKyGYhb3ye+u03BA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DL6DiKnX9DkwvKQMzpcwaZUW+r6GPT3MaO9JovpynVYDokVc08lN/s4RfDYvZ4q6F
	 jBtngaDLQiTXOXXYo1SXu5NgoU4M7alKyBM+JovynvQUaUEOmNvokDtKAxN735zd3X
	 Yz3inzexMK07QgYEaqD9SxgIpv2R/wJtJJ36jlqs=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:22 +0200
Subject: [PATCH v8 05/11] drm/tidss: oldi: Use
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
Message-Id: <20261222-beagley-ai-display-v8-5-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
In-Reply-To: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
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
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF5rB2bjM7g+BvbOnFgl69rOH0MXcT831Xj+
 J/ObtV4bViJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxeQAKCRD6PaqMvJYe
 9UeSD/4ndzfQZDfymXHr7zsTQIGBRP63HZGq2HtNyuBo8VEWltVHaxFeWg8k12ftg1WqutZdOWq
 DRjfYqOQsG2Thl4n1hYm8+2kDV4CMyCthnCI2kGNTI7nqr8jNJ27u9weH3TBk03UdHTU1h/svFw
 KP7nETIRhwolscjk96VrhPaXviTUAKkfJlvmpABpmlfjcfDb1WzVoVLYW/0jwBjmu3gM0iuYkqc
 qXs8kRZXAjYae0vomVb/oVXogTtV4kZjbupsTZreV/iP0oCVRBYEW3g58lI063rREyZmnPFQPAb
 sdGnRvbauqmVRZqqKTOqETqAJe5FhTU1N9BmCBLgIRIikSbsf4ZeO0qPPewZWUmTki6tg5LOnaT
 RH5oxa8VlOzvZM460bz+uCOtVhQRss/917zgI/WE2LY3OHSdbLPDLwdEUx2b93eWJmpwMe3NSym
 Mf1h3gKD1B1skAVf6w8I3max7JwN22pyI29TKc+P+HwaHcvSXTTb+MBvVblZJmaActBWgiiUFEb
 63g10523Ez6opztFb++8EyrSUF5EbEtYNkn7CmpVI42obVoTlOc8dt+1ROUMIUFRvQpf6rfZM/h
 nHX7c2x44Es9c4spgLDFf9wlxvjDTEa3r+QshK4gvA6ajF5Lglvp/ZeYxpoy7nleTOzC2Y1md3F
 dcGucWRA+j3UZsA==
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

