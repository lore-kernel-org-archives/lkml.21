Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526222;
	b=w+7xCOwXYvpkXAWzW4N7Ff7MNSvtINvVd4cNssIARCZerGO84LulDwZw72OGIy1uFR5m
	 zUuqS9vypvC/fBhCNjipFsqFve5v1/G7dXpXSlANf8aarF15wqdKDQGjFdDUBYM5yde40
	 ZVuxRnOp7HcTv6yO0CeO7xiyxr/f18DG7rCgxcef9F6wRFtez2lU12EmDSiCsf9YQAI+p
	 aJVPEXIKBn8oaU/x10wqRAucSwhO4UJkCY1axhbGZ65Mi9BEwK7orcGt8xbTM/Y0AZzfP
	 aPhuq0zLADNa6mZEl3K6IUgKz1IwjxLg9rxgAr9/ns1QMMu2MOvYkJMWMUMR5+PwL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526222;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Tg1Jmz6m1gGdJM7rwUsx8P9bCB34SfNwZawl1W1C2yM=;
	b=1EWYPCzWwkkAy6YrS1CZ/aOAXiiPy/7nd+lESGP9rgjnGyeSZISJvXCiZUlin1dRG8me
	 vJc+5NIkxqquqW1B+7njE264sCO0fXFEnq+Vx1Bg6uuKzAIlm/Cb0JiVafpka+jmdSFV/
	 olmrLieQVZ/AgybQA63AHw5zJEsdH5iRX2ooTddmKHODa4Nwir5JVIa2pQl3Mul9Ta+6v
	 8WBoplAOYPf+yrIdBAqsd/oeM4N8zjiq4FsuaprdxiPvie9Ldh1rvd6M2O4TjP8VF4Pls
	 y0OByNAQT/Lc/lPbdcHwQzG5Wnhc0F0tfeKISstu9a6/YqLxiADKdBxse8MT0WBwIjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="eP/MitzY";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D095F606A33D;
	Thu, 17 Dec 2026 16:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D095F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=eP/MitzY
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 36323C59;
	Thu, 17 Dec 2026 17:47:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797526050;
	bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eP/MitzYH3+k4b5zfNbHJMHPI/zg6et8Louo1hr9sNdEalsi4ZceC2S3ZmlAOtXYh
	 D6wVbJye8u69+Q+sycE1cKM6NV6W7mgtFbFycpwvU47hJaaYLmz+gnBSgbgKFbLRXp
	 7E97PiXqWp0RPJ1ElHiIRHmwYKcFOsoVXk/oDIOs=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 17 Dec 2026 18:49:50 +0200
Subject: [PATCH v7 02/10] drm/tidss: Remove the unused 'is_enabled'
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
Message-Id: <20261217-beagley-ai-display-v7-2-cc226a0642d0@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=OdxoBMgdJChWbcbCzH6UX6tveqwpflm0OqTm+/3BPbY=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrJBLEZwyFeXdudDucUzg3eu/Lq0yCdtKaRwVp+
 1xuBLeD2c6JAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayQSxAAKCRD6PaqMvJYe
 9QU1D/9whXHiOblSRPKzIggWPTVxPod9SPB2LYLUTUzvvZg5l3rDF+lQO5p+qPjsf/RV0YHT3b7
 g3LvUi7LWFGTmoINqpp/GG8VV1ppbn6+Wwqe/mX6x7XX6ki575Sfa6zo5qJwTCANy7kDfNHRJxw
 8gi068S1KlV0DlOxqRTGWBxiVebVmS0CqlBma2bqdkRWCAJLXxfiogOK/9hgj+8g87lbi8EeXA7
 Vax4BTuLU1146hjM/P9ldyGmWn4UFVBt2jMOVjPUukdukgRG+HBy/WfWkL6THWkOSQLWGtBjTH6
 8rIeImzvoWMd+uaOT1zW87XXMx8pMdjiqARX+OmzU8ojKKMYYNBHVkFLtgATDDNEhPf0G1ZDs23
 hjyQ4ms74CyM2Ty4x6dus0kuhb+34vnT08/eo+eP1wsW+Dvv1gCgkx8zvLqMhp68j2i6kXUFhmh
 j4FFjwtSNerN7XF8Jn2uasEn0xPGaM/e+rRrZ+uGOYJ6IDTCIhUji7FIj5I6A4HOOcnJNJX/8EW
 LtPvOGdikh0c6vrEEB76bQWAm+kkRwXRYJpaJMA9mS5oOuXu8nvrivcqIpLaWnvGYa4YvYWfvco
 VPRVVn5M27iFKqPz76OUQnEtT2Dr7j0zlkEadIYA2OShn4cp90XakraM5gbdwVanE4d4ZjkIYB6
 JuExpL1Pgsyilkw==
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

