Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207681;
	b=WgUwIOqH+uLjE5WwrKbAlyZ8eAmb5ou/B22spv7yN1wqzWjNqRn+j37cPP+wzswvSQyu
	 PS7nohRp4nKPrIPkLQXiARDkSyIbplnLYBTcB1cE6WYgJLdI2k0L4n+o37KKBsMD2dHq7
	 xdhdxZHMT5a5TJpYzPg1ZFjVoI0lX5AfIarzpDx6CzfYXnK3BlnfioWFdTyDS9AeV9Ti7
	 +rDRS3PDs0vdo9ocx0WFhxNDFXMFqx3uonTlEVnubyUgBEKDAOm5/RRxZJfkdtJ8bVEaV
	 t27YhX+X3Dt/SV7BvVwdY5emmnso9scMym5KkORCFH6OYox9K2VqJNSLtl4Gq1m31Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
	b=itJ5gChFN+uIfSpJCOhGU03Q4LY/G5uHOXB4nsqV/ZapV2f0O4BUWyZvTDRz4cSIg57b
	 f0ibFDUznOQ+nt3x0t9DMQnobUUBqBw010+ZA1ocElbmve8nE+TcZLhERLD34U2GjvVxp
	 qrk67MU2IjekGg2Fc4TJFmUjd8DxiKxltSZ8nGlpPpk566OSmasEVPjtgm5waqCEG+5/p
	 TxQKGoH0xn4/EcBpmzqliA4jO9jRF+WgOP9PW8M4EPG5cI+RAcD5oyvHZQv2qWxaMYkhF
	 awMuGZWZ24Jb11dEhfAnlCBObZso7YkyMaF8xqdG1Rj92Z5NvraLS5AKBTe7FzHHxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kswow0KL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BCA60A383F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26BCA60A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kswow0KL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so11419271f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207680; x=1796812480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=Kswow0KLYPZkTVgg5iY0xCOcATsQJ8FjeBnh0JS6f826TUOL0fEKcAvusWeT6X25v6
         xi6CqpwCgaPwU9bMP3z3AxBf2morzMRfl0Biuzffzgc4VsVHU1TZnLIEDILBJtOk3ddq
         XxaoVyGCBWU241pfWkSraMAeOiXNSVdHpVw4jFFH8KgbVsWT+vduaMEn/7TwQBg5bTFF
         93evsUdvKawi3ZEUEEmPrFEhFS4/3AjJf5/SSEufm5PBZfzJBDHTb6cHUs3axJorgz0q
         qGSfX1MjYf9z0A6L36HUY7quqSjCsx3aQEnP+IxSgSvoj9dudxDIFlQ+JtbjPLfZN/7O
         w+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207680; x=1796812480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=Qi04yf4BCr50+uH5IIbPSxmObz54lP2jNEnYaOUKMxfMD36jnHSZwyoN59jZ+gRFt8
         gVYKrivZQ/USvP/gcvjdUcscz/jWXHzfY6bOu99j+d3hwvN+K8wtTk7knr8hbeBoKbe+
         Sj6AXStD1hUbBVeqiOyfibYhkQ5Tv27yBBDdmxpx0VVeZR7cYs5GBYauRWnEHiujGUJs
         pK9XgZ/ffzJge7wZn/TzSB3JatTL3sUahg7AvuyDBJFslz2b5g5BBLjyVn5mfgpAUNNQ
         h6bn3dv3apI896IKOQTtQPCEe952qo7RyNupr5QExSle9y94xWovgOYB/iytyx9Bx4md
         R96A==
X-Forwarded-Encrypted: i=1; AL+hErG3aLJ3pig8d0RGbzbJPzcpJP6tp4rDv1K184Zb+LNGoNbHIjBk1c3CgVBrhO0PbYZTEybzgtDBgGjKgcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LoOogpf6KAbuY/rsrmBNlWYN1tlH0X8Rp/YbnpjBR7ntjuMY7
	BOVXDib74yx95zURWJHMCqQeP8lUN8gcDQK+3Rr+E3yvIXxRdLiPoBJ8DqiISEs0N30=
X-Gm-Gg: AZFdTZcUn6FICwTu96V1hwTLe38PGzei/eLE6oqW0dIyk90nTzNp0hPWTWc3odjhwla
	uiTqrrxGm4kEJfrAwS/HSB5qmuqaR7TPhyIy0pkmlSTsxjcL548pm2XNZRGAfQ1kIzkF8BbgBRs
	gtVQvdOAajyVUEfZXxGHUXB0UrDShLujvUnDuXndjnB/kqyzo1qDwe7jFdRap4H7SGJukWLpuzx
	1XcjCYSaKw01YYzjwjWaHNaUXnA5g5Rn+YTfwrfHAnsqPi33J2A9SJ1xfswy1oM91/jV7zsJpsD
	KZuAbqnxHrzlrK77+AXyaHPGdPwZoW9dW1z8MGOlZz9+A8zDSS0KaY3X0/78JGSwCEc29le5Tk6
	BOqrvK7p8jlXi1mpWR7mbMueynQ8Qw1SWpdMS0FojkhNOU0ESzr9CBzwlIxkF6d5iHP6x2oRJZU
	MxIIpqusvtjhGLOtZEsFVFlKqWtN1DLJb/WO4MyoesVFJQW/hntEi1H4eROHmxH48YkXub4pA06
	Jj+tKks2bxxehRKi1tBwfa3jWCFmzHgbRYIk3WXXKhqGiAI99NE3VcXa+32uUkOqD0aTl9p+E3o
	Pr7v3rD/+rJOsRvcCUoYowi1lRSYfQR1rfUjk35YQ1Eogyy8CTP6hxkfsceWo2BAo0WRH4rrF+F
	z0Lcx3D0dih2jQD0sFcQTH3/FId0FecyvwQSDgMSQYWW8Cv/dDs57/uDeDXBuTMF9BVLfkIjomr
	Lz+19N2SnvZLZs5ZEWIpgtKBXG6vn3MaKpevruFFg8LfJWtxP9Jh/DiLLRq/BpjEH2anU=
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr56805973f8f.32.1796207679491;
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm73585160f8f.6.2026.12.02.02.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Wed,  2 Dec 2026 11:34:29 +0100
Message-ID: <20261202103431.3727508-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.1

