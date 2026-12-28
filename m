Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491690;
	b=r71rF69AQFoiF7fSsP9/mwdG0jX4Tnx6iucriWP31n/zqntucodV05pskVuurQzdVwti
	 ln1pEc/Ncs2NnamCel12xLJ60iv50beGJ8xwSxrkXLbrp6khb+YgjrVZWrui5SI/ICjzS
	 3Ot8D/lu4YDvoC/0ss29TpzOtl4BtVbSemJrkgIW1FxDk1WMTjFuNdRNaY8Z0GP+I0inq
	 UywMfMpo6Qeg3VXPOt7THi7TTsmPwL9ioy7Jffxuaa7PXgPUgUrRDzgqfMpgq6r8Qfcjo
	 p7nV8p4OTqqrCKgxjfYp6w06QTQofGWgj5qpxhR2G2OZms4mNzoexD/aJjB3OohnXLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=fY1/XI2ZUush3x9a7/6H0L4NoIpnQWK4ZPBFmlqA2TW4Am77ONheps4JbzdB5x1b6K8Y
	 PhERDM2rYvQPhFEDW7RMzrBk7MpJJ63rJz6z2lNfVE1JJ8/q6MOrsIpaON5jvWxVcoLWN
	 S1uClo7aajBQHZ7XTNylYOzIMi0H7MXdNCXY98qZ54+rK7/aFV4FXQbtRYogr5mL1RFRf
	 ag7ygQSNmKsizKeu8Bb3mnIrViEkx9T23Eez+9eu3Tgm2uN7XwrMH4PIJV3U43hVLD62Y
	 j1i4OcmoA4yC65F73ytrcASn/i5nIG9s9rJ4neHWsxDj+GmbtkdqUYnoGHiFOe0qszg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLzSWUPz;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD6A606A691
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD6A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLzSWUPz
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6e560e00a86so3308557eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491689; x=1799096489; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=qLzSWUPznqOl4+aFMN7Uafty80izzXgvRMapSJ7tmRFOBI2eiccKKyqxMizpMVlu+m
         NfF3drGd+Bo4U5aw0TBZ0MFxhAMVjS+XdZfqU0VedrAL5dfO8umNFP99oeetni4ZlvmU
         Lc7MRoecP32H1nbGqYO0i5fwKjfr3FCdyBrNrKYaSTH8MgoTa45LTNLG6YwePcMgHPuZ
         SyoWYKWd8DhaEUyEmr7ELmihQIUUKFOmVORufJZjIp3zoHu4tfVPT2qW2m3SZO3mMTkg
         gYi5Ig/dEeRns40rk4rVYZOgVCNWC4JYcT+wh76dZ9Gg6tgY0XUf8QHYkk+gBxhxYtRs
         04pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491689; x=1799096489;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=m8XhfdeH3wKe4M/MHIByfJjGdwRd5X2WiFUmObKEmcZW93I179AH832GjFlp9yaJZ5
         kIsx9cnwZcvY+cThp6XRCdFDGRybzMSODynslDhYMkclGFNxyPepd8eeYoDkCFT6U6ah
         afK1naJzDgyrcc95TyZrQ5N1SMoOXOXKCrLBL4+NV+GrXn4WLLDTY5YlEDCwS+CWDTj2
         T4HeUA9SvUHVj5uLKPp+0CNgi1YBQfxdTBRZ+w50DBtZxmIaQsmViK/tNgrz1IF18h1n
         1x4cRfrAT1AJZGt/MHC13SSxcWfgunOz6YjgNdGNGXkO8Rq8RS8DXwvxR/EGVJRrCHz4
         r2fw==
X-Forwarded-Encrypted: i=1; AL+hErEiSw886Vlm8YCtEpsZXkmoYB/3qdevIhzjCw3+ukEVdtMYWrQqQotlATldNAfLMOFBKaWDdkKgu6ApFJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQwE808uTYynDab3JtRFSezFl94SvbqtNL9vTWrZDuZ5ftPaGx
	kusjm+zTClS8EYPo8a1cnSIml9AdBdhLEcaIuXvolVFPy8XX6sIOd3NZ
X-Gm-Gg: AZFdTZdIfG+SdBs54mMHHynpiQV9dQW9tP+s1jqg8622EjCNrcINppBoZVFh21GD0k1
	iNx6wm23U5xghR/oXAgGgrrqKKyPg+dQ9BBXxiEvh7RBqVuUFcU7IAqsjsjIiffglgvbufmwYJf
	3YkQeTffG20Hf1hrmpKZBGonoa7RFC2Bgjq1QUWx68r9zFjDrooUjlYXSwjm+623F3A+xX84+OA
	n++fIp914vyqpTsylZohwovomJqBLcdEdniswBKdbDSdOk0/k+QowFWA9egloDTmUjuxh+cOYZm
	hkPDam8vgLEtdZ0T0RT3q/em8FJYvq7Hl7+Q4l3R/SyQry+/v8MBBFxrAGj71fTw2fxjm66kc44
	uHOOxg6mvBBklw0q29FTi/r+Dr/Mn77z6I6hCu8FzEFyGW1Sl0nkpV1UPrTkYha8M+dgnlvM7uY
	nnyK4DGzq1HYonmB4jQLW0508lObHYBqrICoMRt9DdrT0Qw9FYudBXSj3C2SPGuIePhF4r7mssu
	zefvWkpvgTxy0imEhc+SAjH7bGybH1yzed2aKLQqamI5wwEtGl1FqfB7laJPzl5W4Iulxx4Vmq8
	ZnTwK4wI6PorlVblwbeGBFR2bG8Dmm0/3qy0XQRJ2WSdg1LxAGX5EV1Izr7Kz1ITQqdAG6SMdoM
	aI+WF0FjRoOqKOsEtxtYLmuTQkREUfztHdiohp5IM7OwekN3fZB2c8MmFpcIS6hduEkGfDVtggl
	AzxSP2lqn4mhMAlOH/ye3Xc2Qt52d7Gj4alPZdx8DNkbhIYygqUUUiIRKaN/1n9degB/ss6n5Cx
	9ERD+Az9mS98h/13BIrwr143w==
X-Received: by 2002:a05:6820:4b88:b0:726:ee7:7f33 with SMTP id 006d021491bc7-73ac5af184bmr14083002eaf.43.1798491689315;
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:59 -0700
Subject: [PATCH v6 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-3-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

