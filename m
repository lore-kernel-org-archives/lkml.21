Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927309;
	b=B4h1wSvtZwdRIbWvvO8PZQ6CpuPvUxZMtS0PxyC4BJnf/lwTkOC+4/GD/VukCMxc2wsX
	 tfq3X3k57eNQU6PvDDcirSzgTUw4EfJguyBCnAD00pwdFIdJnJW0ui43uByydrIKSB1Ws
	 S58z3kdBggJlXau3oC/ePg+Sn3ry/net1q86Uo2GG7OxjCA0/EmduO6j7ddtgor3EfIrs
	 AYxxHhk7yzsMzURHdH9uPrEgf1smdSEOCTtglOgIhrGtHokErBxsdGmybup5S4pABUb9G
	 EXuViDCwySznP4yKfPisYKtENtpwQsUtoVUN/auhrAUlHKdluy3Y2ycFg4+oj5UGaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927309;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kAuIF+0Ygx0qglF/scdiM7X+r6l6U8TCyvkLvQX926k=;
	b=RTtrc/aUACiLqyWs4/t1Ox9vYVWJEGVVDs0FoMxKQlUyRnt0Ja4NkUXTjiGD63GRxqGT
	 dVK9873kDtSzgHuP7OWuqQ/uW0pWSvOV0kBUSwslZLabU/Rm1xvkvE7dejttWzKAPlP3p
	 aRhn5+/ph6EWvEH5CLAJXKt5zLwxqezZehgNpbXAo5evYczFROrPPIqO/Jd7C8HGAl6yQ
	 NlJoizqBOn39W27M+/PU55ysY8ASc3qAjqm4baSFVj4V7iDfI5yCjuBrpXjkgLtSiLuNE
	 GiA5vfULlou+GU8XSCtv77rIQaCCfnK70VWOsMFxlKbp/QqUQcFp7IM0MiOun3TzHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FawrcXR4;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB9F606A698;
	Tue, 22 Dec 2026 08:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB9F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FawrcXR4
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 05951B07;
	Tue, 22 Dec 2026 09:12:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927126;
	bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FawrcXR4v5SVvb0YKZ7Jh3qUSAEccxlAVteVdEtOQSiBBjPQ9meKrbDQzILmtQnkw
	 4qD+pD4s6ajHSnMYSgteTGMX8fu3IkT/L5PP+e2YTM8NMXNbHLiWVmt6mavXnZ8TpA
	 JnXP2FZVvIEOGYCcv91AV6RvwwKzWtqYLqE2rX+I=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:21 +0200
Subject: [PATCH v8 04/11] drm/tidss: oldi: Remove the next bridge check in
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
Message-Id: <20261222-beagley-ai-display-v8-4-fabb678aefee@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1045;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=kKfwr8icRvo7v+88ZrFv8YYcOHyH4DrLlxufpQPOLfI=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF5iWCAvLZi/2+GTokyBnwLV9NJC0jkO+qPW
 NA+zWqsXsGJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxeQAKCRD6PaqMvJYe
 9SdYEACuLpRI6lFow716N9sL2hhvDRSqMrlBbJoz1CVpsfOy/PAXys6+0g8dyfU3abPpTaeH9gl
 aGLBSkvvhiv4mr17ZT0rHwr/LJiPtI16YdM+cV+K3QP5BJnz6eSvUoZP+Y62NXOSyxntHjpdMKU
 lDBgPH8z1vdG7H4yMNl8BL2B1RkJZaZ5WoEZrCXWmIKjKQbPtYylXeLyb27uQhn9WEnbUfsuFi6
 fEX2BX477OwB640ZlhvUKlJfA1OmR3ie3uZmXwktVSEZFgUKV5sAZHhp9qj1aHGfXpqpqZgLoHF
 eyfk/Rffos0x5uwncGM8m5C7NmKxE3qtPxGX23bc+sMbbToqm69riKgJGbSLTYfFOWuvhJ/tAjp
 nplcdAmtN85oGewIpv1BE4vUxktKT5I82ro6RpQk724tD0tvDikViOxfQFuobpFuH9NmelqD/UV
 w7hp2Eb5Kdton1A//UgffBaZNI4MEtYqM668+zZAEOldFVQppssieIlJ2LtRTBvc2B7i+VGt2Td
 kx/ZcBzrZUHH0St4n4P1GaTZYc/T5iInIBdMwX+WF0TCKeDLs9PZZU8jgZ9P7IbkbvnvklJJk1m
 GsMleumU1QkJWsWs3KeBBTTfy+WSLzt9DG0WYlFQxSKlZk+4VXuTW2isqwxx5hEDrNYUrSUYOUf
 NJaGv8joK3/wa9A==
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

