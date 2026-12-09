Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835068;
	b=onXInTdkJJoMwTDM1YeXzY+aUILtbfzjaAKEa+Jvahk40ToWN3FFRJ0OSXLIFb1FFVNS
	 21+PnFE1tDCuhxupbGthCnuomKmSfc6OtPm5YlHLqOCeRbjOudbi4w0FFhGDh2P+bT+nV
	 kuqDMECPr6ZPeSZmyku1VwCHtQYkUdjQPWrfykiHgal1ktACEW7Ce019G4xX4+3tRkf7i
	 lt9zVNNzphOdGDhYRb5AGqj5IQMXITQnWurrLQ3YMaXuR4kIXG2p/4HE5zkDZkpzbm1Bc
	 LBHxRWNaybm44qdLAqlfR6fGjhG/424cQyEIJ9+qAPkA3efd8tvSC48H0utCapa4RBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835068;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kAuIF+0Ygx0qglF/scdiM7X+r6l6U8TCyvkLvQX926k=;
	b=yXf/soud3ld6pFE5xXea/P7yLU1AuG1Jnqp9jXOyzLXFlGoCS2UEfCvcUDfWH8mQBNiO
	 J5g7+GXfK2Km8aYJsu6HylL9Vhixt0eIXJENaWckZlYJwTVRvG+UUe+6+mL/w9S/WzjKU
	 N9ScvsDUoO2U1nzL8SiCxxoQF7VEBnkMO2aZ59psAD5ONHpxAO3qEGiD718V+rZTc/fLI
	 fEP1G2j6OvWmGrUyL/8joAMS+5+9PBfzG1cl+bYIQZGD1onpTAqQLSIr3x5cZNPGs18+N
	 bpbVNyoQzus71KifL8K4y7yGRtugJCulCojbS6L+wBGm1EaGatYjNwyKRD8II6QD/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZUF8sOcL;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6339F606A6A8;
	Wed,  9 Dec 2026 16:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6339F606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZUF8sOcL
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0F6BE802;
	Wed,  9 Dec 2026 17:48:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796834897;
	bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZUF8sOcLselKfSvyGuisLxaKsFsjnNfNP1WatRw6AvwJLBkYpxuy9+qlgz1WD13oA
	 UlmddMoCFgO1bwluGa+TymsYagjESAT3wbvBHi/68cxinYvQ6ghFUSmKAoZTrG9+3h
	 UiNI5SGucK3EtSFbPSOkZ3y27aQUQhV8RULOa7Gg=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:26 +0200
Subject: [PATCH v6 03/12] drm/tidss: oldi: Remove the next bridge check in
 the bridge attach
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
Message-Id: <20261209-beagley-ai-display-v6-3-191e4892223a@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1045;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbryXvXlgq7RckXrddfvBcjl4JEXqnmlGZ2t
 hRRjXszDBeJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG6wAKCRD6PaqMvJYe
 9cabD/49L97NPgkgybFnjqoCEz1zAYhNQRGUlrzPRN9hIPKUT2sGBGUpfGxovtRKsiOH5jcTC+L
 QHaEpvhWOArp67F1NJuzhF9mHBi2xe335FqfgJHtcVCEqS/5p8nxRB9qej/d7YlZ30uscfk543e
 Ab86shygaHV2vKXUjGFfeCwlURcRZLO5wSqVFP5ynPwe/q2HUIPajkV/XsMdZCJj7QFoq0NhsR0
 hJmxLDsJGyC7qE57jfqjKNjAgqQsvoLSTqOvl+mpw2CfVX09QMWqF0mPiVYAW4M2H9bFVZPtiAJ
 vUiY0wm4G9r/41OXNqs0sZLGGYi7vcWvYyHEuVUA/dEdB2g9VqTpA7rKKKjj6g01l5cQ052N2eU
 svKr7hoMfMeAfRxi6bA3H4QiMg0+TLALNmJsCl4zOLVgDHA2vZ/yYJEJ6gnTV7aySl1BCGK/HFY
 DWxZs7Vb+1EkPD6wrh8BvJhkSQ5QJaaoHbyffzpI3hEX78c0L0H/Zft/IQb0a+EJ+fxBSB/V/7q
 EEEI4uM99UTaHvCvRDYCRthTfukUcTIPeGumEQY5yRkeUQDPEd/8d0Bu/gkP7fWXwjBXESWzj/M
 jq2yvh7iukT5VJPZl5bUWt+AEAgjabnZYdBhuYfw+cZpruiRo8iDc7oTxs2Itcm2T+ZW9mwVc05
 xfuju2sg5p8Kd9Q==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

There should never be a case where tidss_oldi_bridge_attach() is called
and oldi->next_bridge is NULL, as the oldi init has already failed
earlier if the next bridge is not found.

Remove the check.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index bcadf9d124fc..2952774f30ba 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -64,13 +64,6 @@ static int tidss_oldi_bridge_attach(struct drm_bridge *bridge,
 {
 	struct tidss_oldi *oldi = drm_bridge_to_tidss_oldi(bridge);
 
-	if (!oldi->next_bridge) {
-		dev_err(oldi->dev,
-			"%s: OLDI%u Failure attach next bridge\n",
-			__func__, oldi->oldi_instance);
-		return -ENODEV;
-	}
-
 	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)) {
 		dev_err(oldi->dev,
 			"%s: OLDI%u DRM_BRIDGE_ATTACH_NO_CONNECTOR is mandatory.\n",

-- 
2.53.0

