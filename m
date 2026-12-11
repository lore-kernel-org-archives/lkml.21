Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796995434;
	b=Esnbkt+UzDeoIiSPaK1e+gbzvBl4w/9z+4SLWOw9j9GFl8xXAe5tvpNPJTbWoimCNAyZ
	 rx2+/1yZJbeY/EqIXW3zfnVVplFkP5v2fAXvpP65yQUcytydZE21m4WYFxj6ZF+p5aRec
	 v5KHj6m1znzgNrFtiqHuTyY+ywx1FiWyQ32d30cRTj8u+vQqSeDnXdaTuxl9k/Ot6XI/M
	 Qrx0xd+YrXujCMd/zjvNUjexifHy53Y3tZaQhD2OjyXwgdwS4cqCLoVmVSFtUCQ6ZuNIZ
	 fPtZf8rA5f78SPrQkWS7iEXLil6CjDZGdKKITemHC8qB57vt+Q69IA8T+qZMyV+hrRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995434;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eLkU31U84drBsFeA+6XxhyFcMl7Z67SA/tjR0eZLDsU=;
	b=udM+Z3ZKOyNywMb6r8OfsiXw5QOxth7sPYH50eF0/o+kpfLDRQzKSPDIu/Bq7WpQQqBF
	 DGiUahZQIcPN9M3UpYymW3dAPGL03acTrfqiSBe5slup1lZBEMgk+bAoO4t5C0kYdz1LL
	 wEnJMn9ZhszwRjFavbkIc8j3ziOw39qVKdeFcuEEFD6bE+xZl/eClzDwLlMq/R0AN3F5H
	 z6W2LCc66wdheltTuBKlWGB0YOktx2aYvuNwe6HdG052PLK9ijWaHBOp9G+p8thCNx/fb
	 //qnWyXNdYxMBRlTOlHSAtZrmekBYrg1TbRM+hRPA3DfV7MOtQ3pv24b51KEdOaZ6dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAprPxaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAFE606A336;
	Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAprPxaB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796995433;
	b=TV/wjittnJuxLYfaBz6Fq+qoVXOuTadAkvC/ltwsK3Ja5hXtu1ObQ7dQOnDUDCX7JpfN
	 bGUz2Y0XGtXgYGHIqHKXKJIc0sP+Cte7zJDHHewyR5fsT2Wb3r4PYvoFv1RKLvX7Pjirh
	 HxWJr+hcErWjDre45pXQfxxldwyM2bU5+h0UGRSZSlyioeRkLo3o6Jf1vB0GaN3a4hm7W
	 rYRG2jwBbo5X8lROcvyd8gYZurRH8S1X7O8VjOVGBdaesm2bmbofTs7iyD4tIBxK384+n
	 fAtTp7qmHEwJK7qJyYw38fQe33DnrZowt6QTX0HKARwm0tfUd088/4XAl5l5ZCtGgLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796995433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eLkU31U84drBsFeA+6XxhyFcMl7Z67SA/tjR0eZLDsU=;
	b=mPnkFAu7jwTKsEe8coGTCT3VI+Xpj7hVcAJEsIN1IvJttmgcz4i6K6kQxJpFNvYZ1lo2
	 m71oRt43mrc63IdGaJfqdtGxFchHsb+bIDC7lsXW/20kDEQM8xBcHuuLzj5kHo9IEvYBv
	 DBfRKZTjhzNhrcNyYCdKGFAoPm9i9B+c1B/d91p5dyo++ew/nCzrlSy4EvjiqAj4R74vS
	 EX70uWNeTN69HNTM1Q/cM7BJX0Vh2RgxFyFRCtFIij/319XaDqQF8MnbK2qkBGn26+3/n
	 EPsquzLgSV9yrg7PIAQ7Byn5+M6lzae/j/sTLrOX5AcDAiSY2PCZyaPgFt7f5eIKttw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1821D1F0093B;
	Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995433;
	bh=eLkU31U84drBsFeA+6XxhyFcMl7Z67SA/tjR0eZLDsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SAprPxaBnS7CSQdhHG968OD4D/0JpfZ1xb8rBcIVnE2eEUf4Ljy8LFQsOIQf4sucH
	 VKSX4HnIEAvfAu8bB8Cq1oKxBbtYbxOmShP87oD3aPwee333GFLHhZOpBMa/HzuXRj
	 XL+as3FZ+XcMurpf2YrMA1aBJnr+FlgZZJ94Aa7M3aE6PVbYpqBu7oCgodBqKMQFPr
	 BC/tVcjCt/yXtcq6ojUhC5HSh4YxOTnFctLiyX2gfa8FXwCEqDqF0eZwnejuVtjaMV
	 2Vh/5UR0UVERp6mOHucKWjbZn1VYX+a8ks1xHA5GrfHJ5ThletSBvo92WYDQ3nF/hu
	 HcDJIuLVN07OA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91B9852830;
	Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:23:53 +0300
Subject: [PATCH RFC v2 3/5] drm/mipi-dbi: Build the default read command
 list with SPI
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
Message-Id: <20261211-b4-almondplus-drm-gpio-rfc-v2-3-b018f31ac0bf@gmail.com>
References: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
In-Reply-To: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Noralf_Tr=C3=B8nnes?= <noralf@tronnes.org>, 
 Thierry Reding <treding@nvidia.com>, Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995430; l=2371;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=g/QpjbYA0Tgj+uiZ6v1KMJGQTfxpgmpnDFrYAfib47A=;
 b=/uJBrAj0ovv8uP3u9ooep1feHYY1lQ1v6qSKMWDArJbo5VnLYCC1xBAvkEFKbaCt7hFQaqiTF
 /s1wkTUu58yCWDOC1WUql7Z+2jZ73S6azjNmmH9VOfyhwP7Na/1M3y+
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Only the SPI initializer uses the default DCS read command list.
Keep it with the SPI implementation so a parallel-only configuration
can build with CONFIG_SPI=n and warnings treated as errors.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 48 +++++++++++++++++++++---------------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 7dca74a8770f..8ddcc86aa59e 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -77,30 +77,6 @@
 		DRM_DEBUG_DRIVER("cmd=%02x, len=%zu\n", cmd, len); \
 })
 
-static const u8 mipi_dbi_dcs_read_commands[] = {
-	MIPI_DCS_GET_DISPLAY_ID,
-	MIPI_DCS_GET_RED_CHANNEL,
-	MIPI_DCS_GET_GREEN_CHANNEL,
-	MIPI_DCS_GET_BLUE_CHANNEL,
-	MIPI_DCS_GET_DISPLAY_STATUS,
-	MIPI_DCS_GET_POWER_MODE,
-	MIPI_DCS_GET_ADDRESS_MODE,
-	MIPI_DCS_GET_PIXEL_FORMAT,
-	MIPI_DCS_GET_DISPLAY_MODE,
-	MIPI_DCS_GET_SIGNAL_MODE,
-	MIPI_DCS_GET_DIAGNOSTIC_RESULT,
-	MIPI_DCS_READ_MEMORY_START,
-	MIPI_DCS_READ_MEMORY_CONTINUE,
-	MIPI_DCS_GET_SCANLINE,
-	MIPI_DCS_GET_DISPLAY_BRIGHTNESS,
-	MIPI_DCS_GET_CONTROL_DISPLAY,
-	MIPI_DCS_GET_POWER_SAVE,
-	MIPI_DCS_GET_CABC_MIN_BRIGHTNESS,
-	MIPI_DCS_READ_DDB_START,
-	MIPI_DCS_READ_DDB_CONTINUE,
-	0, /* sentinel */
-};
-
 static bool mipi_dbi_command_is_read(struct mipi_dbi *dbi, u8 cmd)
 {
 	unsigned int i;
@@ -717,6 +693,30 @@ EXPORT_SYMBOL(mipi_dbi_poweron_conditional_reset);
 
 #if IS_ENABLED(CONFIG_SPI)
 
+static const u8 mipi_dbi_dcs_read_commands[] = {
+	MIPI_DCS_GET_DISPLAY_ID,
+	MIPI_DCS_GET_RED_CHANNEL,
+	MIPI_DCS_GET_GREEN_CHANNEL,
+	MIPI_DCS_GET_BLUE_CHANNEL,
+	MIPI_DCS_GET_DISPLAY_STATUS,
+	MIPI_DCS_GET_POWER_MODE,
+	MIPI_DCS_GET_ADDRESS_MODE,
+	MIPI_DCS_GET_PIXEL_FORMAT,
+	MIPI_DCS_GET_DISPLAY_MODE,
+	MIPI_DCS_GET_SIGNAL_MODE,
+	MIPI_DCS_GET_DIAGNOSTIC_RESULT,
+	MIPI_DCS_READ_MEMORY_START,
+	MIPI_DCS_READ_MEMORY_CONTINUE,
+	MIPI_DCS_GET_SCANLINE,
+	MIPI_DCS_GET_DISPLAY_BRIGHTNESS,
+	MIPI_DCS_GET_CONTROL_DISPLAY,
+	MIPI_DCS_GET_POWER_SAVE,
+	MIPI_DCS_GET_CABC_MIN_BRIGHTNESS,
+	MIPI_DCS_READ_DDB_START,
+	MIPI_DCS_READ_DDB_CONTINUE,
+	0, /* sentinel */
+};
+
 /**
  * mipi_dbi_spi_cmd_max_speed - get the maximum SPI bus speed
  * @spi: SPI device

-- 
2.53.0


