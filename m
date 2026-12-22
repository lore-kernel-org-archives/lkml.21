Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927307;
	b=KrSudEkmuiLR/40Lo8wdHpGfsklqQ8HMH2DGezw9utg78U1DuWPTy3hSn5An8lzn+wI9
	 XgJpgKRrBAQAjvkCeVglvulaa7/e4EgYylXCZtsYpNS8NJib7sQ4HFMP73uoiEn3z9/a+
	 iJrgHkItRuxLbNkZxSjwNvTax6AllcurDO/16EfTSwzfr4bGyfznomuhZEgY1oIZdGobA
	 z0Nr8IL0RgNDqCtmqysUL7AgRT0otsqmcLVaWIdo3EsrZPNbPd0nawMJftDadHtWfOgx3
	 59z9M/9gN5pSo6zq8uzeq4HPs0pGtoLlJT5wL1O/6I9O8q1c/Wf81QAodimXDnyzOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927307;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Tg1Jmz6m1gGdJM7rwUsx8P9bCB34SfNwZawl1W1C2yM=;
	b=viBPUK6rAjE+gybe4fdb6n4/QpmtObPdUh3wpo5p5vdKM4rwaN1emHREfV4YYsROIn4Z
	 97UltsI8+Rcr0jXeQdsfJIP1dUXiNZxdaTJd8PMwxGqhb5DOHf5Jd8YA/Q84FPiKdfLCJ
	 da7TpadYOkddI0lTqHJsGiZPl3lGknDcIl5PsX/Qx4W5sP3kDM/SiEKQp+uDPjNEoE8kN
	 W8uQCRqtJSltf7g8IBaWj5qzsNKBnBdGIj2PdkDDjjqY9Vxs4VY8pVnoVRh+ciMCughlL
	 TYbZmZsoMjbXoI3+Bw61Y5Bbn/XRICJAOjl590iNHEfTTjGKdmCMdMfuvj7i0xxJ0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JcrL02xb;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029C5606A6A4;
	Tue, 22 Dec 2026 08:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029C5606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JcrL02xb
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D56D2B46;
	Tue, 22 Dec 2026 09:12:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797927123;
	bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JcrL02xbFpQ88ls7EB8xDRDrZdyxKbRLPggAEN2/Yb8fpZJL5wmwqAsSZFNn+RzDH
	 gItov4FD7AZH3LZZZI+usZ8FVigblsf5Cdw52y/4FC4Xmrcps5rd9sPmDRjXafKcUw
	 kAI0n6fMSWkF6y6Fnsv5YbtQH1o4f3ORv78x4+s0=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:19 +0200
Subject: [PATCH v8 02/11] drm/tidss: Remove the unused 'is_enabled'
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
Message-Id: <20261222-beagley-ai-display-v8-2-fabb678aefee@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF4wWLz5BQMoYgICv3AKJ5uRJfbqEPPFOJJZ
 4/ns4y05dmJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxeAAKCRD6PaqMvJYe
 9b5ZD/9veROIsGBNXrOZdusUO8puL8v0XukYw2d9y/NooLpcC6QIh0EldtyS/BqTQdUvr58Y8wr
 1vqi/BVtxzbJ/VMNWSbkvQaIGBfnbuKwWFT0frXuxJJ055/QTL5hbTLmPuG465C8wf6SUiLC33c
 wgB80lGVp5vox6AJWzBn6BLl1CV0bL+tTs1516gxOr4clCCIAZ989mfoFrj3d2EVzQYiP3J2jNi
 fqGv/j/3tWFVoVF7ynWes8p1YSAJGx2YHFAesck708+ot3ZRVpybQ3LEyu7IDF5VnGrRugH7/vd
 ruMelzRu+AcrWob4+FfbhOMCANMBphD2083rM5+c6FDAnxoMN6MjsjHhZYiB84pPL0Gp29pUdOj
 T3MixNT6yyzwsSGuBOKx8e7Lu0r8SpsNrF+y2tWlBiIUXvkQP3Y4Hn3QOKLFruIBSqq1vl+c3tq
 KWsB7qEWtiP01qovp7zhtiTJv1YyBfN9wmRX26uPGrs5UR0hZ31M2htOo6gMW5jrgzad1pix+kJ
 yHskcosp6eskKcOavgqCaynSTR842M7K9xXrTb9jfOuFhAvUY9BX2Iu9pWZJBxPBpaNAPe2RJ+I
 5rlwu/v/tkVyOaHgOSr7olIyi7YeY8aRu51aMcStrFhvTpTRSBwPP8QbPlF29sWqe0Yo2Ju2v5b
 IIR11axDfRAVLQg==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5

dispc_runtime_resume() sets dispc->is_enabled and dispc_runtime_suspend()
clears it. Nothing reads the field.

Remove the field.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_dispc.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_dispc.c b/drivers/gpu/drm/tidss/tidss_dispc.c
index 8c4d7e148eb0..9705e25b4b6b 100644
--- a/drivers/gpu/drm/tidss/tidss_dispc.c
+++ b/drivers/gpu/drm/tidss/tidss_dispc.c
@@ -407,8 +407,6 @@ struct dispc_device {
 
 	struct clk *fclk;
 
-	bool is_enabled;
-
 	struct dss_vp_data vp_data[TIDSS_MAX_PORTS];
 
 	u32 *fourccs;
@@ -2721,8 +2719,6 @@ int dispc_runtime_suspend(struct dispc_device *dispc)
 {
 	dev_dbg(dispc->dev, "suspend\n");
 
-	dispc->is_enabled = false;
-
 	clk_disable_unprepare(dispc->fclk);
 
 	return 0;
@@ -2757,8 +2753,6 @@ int dispc_runtime_resume(struct dispc_device *dispc)
 
 	dispc_initial_config(dispc);
 
-	dispc->is_enabled = true;
-
 	tidss_irq_resume(dispc->tidss);
 
 	return 0;

-- 
2.53.0

