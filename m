Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526230;
	b=1EwQ3/pgMSBbf4YgFW++wZvZDLR84L/2AFJUFtQGtEYPozFSfBJD5FeSRuKuV2lYeHzz
	 eLiG8V51GApa9IfmZIeRUl7eLYaoNhzRYJel3qPyxJnoaqgq5+aSCxNcV/v1GChtBNUC9
	 UiQbHnTrzyXTzMuQR7RILKrbM6H8JZIyIU+A5MLnqVmuMK0OvKigmsevG5DQYNetkA99N
	 DqCtV61Kn/7K2O3rcV62cd8Z8wfrgKUnENd6zaG/ZxjPcQ6NuVUx5nVmdFnEjrHpYLSkn
	 Dl7tQk9mVbTtCfU18zcITAUFRm8A5xqv1jUy788diewc8iZG4uDCucgYLPEg53cdQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526230;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UVZNzHftLD9bKinsybk6OYRomsAoi5H6aLMKPI8CCJ0=;
	b=BAPbDFi80floqIBbS4OeP0BYtYXY2QooUIHLEUTsCtuF6o5AJjc+Ljx5gryEMemBmYd2
	 8GXz5AonVdP6q4DKAujG8y+XCbbteczHJ9oRmOu/YJH8n27r5zTIpl65Qkh4Ws88JYnue
	 4L/9B8Bt2K7s7M8wE/i3gs0J5nLkIAUfXI5GZCd4zzCYm1J/dXlGuL0ArUElqbqOi36WX
	 xxAGKjDhzA+Dtw9W4dxYgoBAP0QW0ZEqu6xbBDzZnxOMyCcfolpVQa1OcC9ysb6WO7Riv
	 XpLI3oommNuKVtVd1lJEgd4OVkEZbuG+NGbfd0IL8aocFF7dnIQvqj0n2CldrcohUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Yy8f3S19;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C5B606A6A2;
	Thu, 17 Dec 2026 16:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C5B606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Yy8f3S19
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id CB3F6269;
	Thu, 17 Dec 2026 17:47:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526059;
	bh=+P+kLrwiUquX9ucZzfm7Z8Dh4bPSCQELy+aDWZa0gCE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Yy8f3S19CDgFFNbp7JkKeIxDi6td8Z0R2NewVcZtXArzBHgxC8XGj5vrgLKSl510Y
	 JDeM8oG5a9IIvDUlUE4QI/onpxeBeRaK9jDA+RYYVyMeLvFrD3ahXI8FV3UG+kgEl0
	 3JqdsiS2TyaHYrRNVxHDIMt7DcwGfCb4muW69QGA=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:56 +0200
Subject: [PATCH v7 08/10] drm/tidss: Add support for AM62P display
 subsystem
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
Message-Id: <20261217-beagley-ai-display-v7-8-cc226a0642d0@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1532;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=Ocah2BgPgDTYFVFQFk4MgwMlSCb4uMmkx2EYyG4SZBU=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLGM9664v/A5ML7xr/EM5uZ2Las/juXbV1wK
 yQR1zBf4PmJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxgAKCRD6PaqMvJYe
 9W1+EACTy0PLduVr1/lyH+q4ixOGhlVUvNYmRdcBv6C9XG79ILExANp66N+3Gg8UmjMtx30Aznf
 xcgQl1JqhhIo5P1wykLjO8C3kk8GekSh4FWcpTysU7BOGt4P2EmXJm1cTz8wtiyhU/ysHXIT/n6
 oamDqyp22WEkio9tD2ZKOFQwf91PbBcAAvirHZXzk8R2Jhr50d/52ElsXfA/GVTuqllQ6u4zBPI
 vCB012XByWGfjVdLKXxlaaZl40yqWHBECAxM0FvzYxG0ZN8Zow7b4AKSei6atg1rDmJ+hG1TDSl
 76Y6z4/RIC4IKi0LGjIrJDliaST9zAhUFYBmSgxtAHnSl8RD4lgDX2zs6tGlT5YiTOdQLrLKd6n
 dUFSDBTS61quUEFHmiXxqy3lcWK6I9+kpKq5IRsLZ8t2FfujqdgHJnWHkrowYqr1XqQzx4JoNOV
 DKjhYxQBRQQeBDQZdVfxmYtYyAJfVRvkBIASZqw5A327BZD4p22D9VZeY7Q02LAPDRaVRoxS8Fj
 zYjzx1o/ix5oWPqME6H/lNGw//gRzB1B9x2VJbLoWJFzl6I7//GA/n8csJG0H4KT8zvHnS826Ht
 FcKICC+y9I82QExDyh7fKj/V8yKEf4+6ntulmaFefRfI+G75ztMXPlHl/MXbhf7Raz59ye7JWme
 FLHfONePpQi7QdA==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

From: Swamil Jain <s-jain1@ti.com>

The DSS controller on TI's AM62P SoC features two instances of the TI
DSS. Each DSS instance supports two video ports, similar to the DSS
controller found on the TI AM62X SoC. This allows three independent
video streams to be supported: OLDI, DPI, and DSI.

Since the DSS instances on AM62P are architecturally similar to those
on the AM62X DSS controller, the existing dispc_am625_feats
configuration can be reused for the AM62P DSS support.

This commit adds the necessary device tree compatibility entry for
"ti,am62p-dss" in the tidss driver, pointing to dispc_am625_feats,
thereby enabling DSS support on AM62P devices.

Signed-off-by: Swamil Jain <s-jain1@ti.com>
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/tidss_drv.c
index a16101fb9ad9..9aa463b81b86 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -268,6 +268,7 @@ static const struct of_device_id tidss_of_table[] = {
 	{ .compatible = "ti,am625-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62a7-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62l-dss", .data = &dispc_am62l_feats, },
+	{ .compatible = "ti,am62p-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am65x-dss", .data = &dispc_am65x_feats, },
 	{ .compatible = "ti,j721e-dss", .data = &dispc_j721e_feats, },
 	{ }

-- 
2.53.0

