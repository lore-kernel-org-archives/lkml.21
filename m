Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660714;
	b=16cuKRsiypEuoNaL0moMtiGRT0V/iRnlsR+vhsPWxS7SH7sn+v4P0AEWCKfKnxPJfs4y
	 q0Facey6Bw3tnVEvVkwRiAQmHdSJOKl6FTFzPtnN1Rc4LvgOlE1K7rfthcygd2u9qIsoR
	 OpFib26BlQMlAfA4TEFF+FYdxRmnT3EO6CNFBbXK+0iDQUfK/59DRq/KGEV92SCen8Gq0
	 BiVCMhaDVuklwoXmjyDW++ISokHTdWn9kx176Mu//pYLUscSuKEtflDmfqU/P54mH0ONy
	 HeoVNdhsDwOTkAhJbPwenHc923zabMS/LS2B6if2SyyJSIA9crjsScjvKvZMr1niNGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660714;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=V+F+wPYWGG9hWiA2y9Lnel2X+IAEu2FXHNfauVWG+uo=;
	b=I3WubFwYkftEIoYsqe9Rb3JRoQFIxdWm996Vv3tRVXYG2P6gPVHZ4qd5yMYN7LyMCW4c
	 Ij/9wmmN0fMDVUjIjF1D2y4yNHuObGkygceaGCEeUOfM5b5bK5263H/Wm9WD8QkM/c8TV
	 VA/UJpTuEDYl8EcpYQ5sz3ErYuHsJft4jEiA/Y9ErRFL9kulhn4bkTl3oZmVYZG4cJwHz
	 CAmJMS7LmQFNZar67YPILYTVYYHoHm0IGD9R3wtQLlG8dxApXL1qjEiPs4PBbR0B9XpVa
	 PqsXFKQ6XfCA0HEdKBXqDWoMgthPov3BeBHRyAFEIc2WS2dikxTMKqZ6Kl4d9ALSqbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw7Ws6Zh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7AA606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw7Ws6Zh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796660714;
	b=THEZzy+M06jGq3dkGKJBZP3Xa63uFkYxkxnPUbOE7626Cglabcow+N1CNxLdnU1mgh32
	 dePUTAMmgRSsqQ8PsLEZzUvCJqFQVL3TzYmPTHEgCJJt16SOIk6xCo1/dYl6yFqAXVKs9
	 6MylDiutYsOyP7IUC7ceMHJvydNGLkIjy8RYeJATIaf4Vqg0V9WDiFvzmda119QLrCweq
	 yvEf6Gpdue+JTp488LvwoUotILEhKOfY6HAIuB/wgCP+k4Rd0gaumtlvHoWFpkp4dVJ06
	 z9J4d8pxH21GE04jzU5HBvXb9eIF2KIgwibir39x8gg03R5H+DRHATZjt7PYpTG1V3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660714;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V+F+wPYWGG9hWiA2y9Lnel2X+IAEu2FXHNfauVWG+uo=;
	b=PizTPft9waxsgAP/p11xcDmxO9UVuJ675HW7QYH/tKsU24US07xYuk5OE5BbGMfDOjCL
	 OxEBjj3jpck2FY5guERnvo5hBImy0r9i+rhVsvUPwLcqY3dEBM2+U2SOwJGvBSAnKiyhN
	 F3l/cDVKuZn5U4JhPUcNKQGkguL5NjtAgLNCH0CShhaQOr5z1tr36cChcnxm4K2+slhS5
	 eRsfBkv77iI/fqkFdQyaR1XwA952uld5+GkfT1YtzC8Y4V104I48DNahCu4PHOZtSXQIg
	 IbdNnGhijtEK7W/r333aJtXlTeC7ViHvjvRv2yYSQ1O9Zsv72rHaNTEYU8lmRIr26oQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A94B11F00936;
	Mon,  7 Dec 2026 16:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660714;
	bh=V+F+wPYWGG9hWiA2y9Lnel2X+IAEu2FXHNfauVWG+uo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Kw7Ws6ZhTIQs3X5mqx+UJaVOlBzlRpXCjmUmx41SzbDtVs+On6eXk/fg/oBBtvf1t
	 ZI0oTVEt4axrwemwqoCMokxXqrFh9Lm9bOCvk9B0Qpbo3OVALqm188zEQmPsM9xsLU
	 S6Mjdk6zuPqJ0InjiGa48WP5vkDSeFVLx0atm49JSlCbeYlIZKAEVn6SrgJssIeqDV
	 j3PIUzP0ewAqLuEbitnPvGhuiQWM48xasvFyh+kwyZVxml8fUcLlSerakAdQBjVXR0
	 30T+ksgDNUl6yYn/s+tjoojbwwXS4SXzMSaUOGkHoT8CENWpeJqgVYPBaQvFsjBk/Y
	 mvEIAITik22Pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C5A150DF1;
	Mon,  7 Dec 2026 16:25:13 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 16:25:12 +0000
Subject: [PATCH] phy: xgene: Use devm_clk_get() for the optional clock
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
Message-Id: <20261207-xgene-phy-v1-1-1ebfb7eedc49@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOfdFmsC/yXMQQqAIBBA0avErBPMwrCrRAvLqaaFhVYY4d2zW
 j74/Bs8OkIPTXaDw5M8rTahyDMYZm0nZGSSQXAhC8FrFia0yLb5YlKWlTFKjspoSP3mcKTwvdr
 utz/6BYf9HUCMD2qODEVtAAAA
X-Change-ID: 20261207-xgene-phy-6634dd96f9da
To: vkoul@kernel.org
Cc: linux-kernel@vger.kernel.org, neil.armstrong@linaro.org, 
 linux-phy@lists.infradead.org, mani@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796660712; l=1324;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Iv3cR97pRm57t6KE7kNjT1DX3tvKHH5LWpdv9Gygul4=;
 b=Lwp3m36ijQ8UD4AAcw8q9NFj5H4N+mQZSmaKDRabzolMR7UwgC8eYGofQnQubjYxdB65ZFvnl
 MXveChFtY6lCbfdluN/bdTzNI0uGBx/SufmHKMi1PR0+aV0VYqLj8oi
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

xgene_phy_probe() gets the optional clock with clk_get(), but the clock
is never released. It leaks when devm_phy_create() or
devm_of_phy_provider_register() fails, and when the driver is unbound,
since there is no remove callback.

Use devm_clk_get() so the clock is put on all these paths. A missing
clock still returns an error pointer that the driver ignores, as
before.

Found with a static analysis tool and checked by hand.

Fixes: 88e670fe9d24 ("PHY: add APM X-Gene SoC 15Gbps Multi-purpose PHY driver")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/phy/phy-xgene.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/phy-xgene.c b/drivers/phy/phy-xgene.c
index 615e9fca97a2..89e384514c70 100644
--- a/drivers/phy/phy-xgene.c
+++ b/drivers/phy/phy-xgene.c
@@ -1667,7 +1667,7 @@ static int xgene_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(ctx->sds_base);
 
 	/* Retrieve optional clock */
-	ctx->clk = clk_get(&pdev->dev, NULL);
+	ctx->clk = devm_clk_get(&pdev->dev, NULL);
 
 	/* Load override parameters */
 	xgene_phy_get_param(pdev, "apm,tx-eye-tuning",




