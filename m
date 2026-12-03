Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256486;
	b=teuLMfayBskBEjoyGxmSK7NSEpWHp21LTslF0+/D5hl4QeRjLHJ4yjA/4wX+BBZ5TA2N
	 h6jTMqudG4E9o4yyRzwTS4t4Ls0YsMb1Kds+EMFUQWYnZGYvKLLJoIrO2y5SLdDxYxyY8
	 3ppfdUr529jtybbOuhjoLBBxdgxK+ieZw2Gq3JW1bTndtJO+OugOQYz3PL/Ypmd1xR2M1
	 n/mRImifPDRdfo1gcXhXs++BXsNYqr0N3ciena0fShKFACjiedD+k7nK/g8HhrX3/iHeq
	 g92u/TAh2USYLIK+dxEqu7IUWKYVfvqKVFkbKzqaLFeIp4q0/gy3kXPtx+IpedAIzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=BIC6bqSvoNOJwCfPLJrTF0ZrwyMWgRjYTTPmmNGQvQ8=;
	b=QHGhOkdPYHzBP0d7rjyuWF1REVcatncNER9o9s3JdwjeU368PasMitCgy0hpPIrYKeAF
	 nc72ansD9JqcKsBCYqYces5bu+f5ix5pL+xe1Whr/ZLhwEyvoTH0wiytpRjS1CbzV6PuF
	 vyJ8rtHawADyEkHUXP7wFvCjjYQF+SXFARfRqav+matEEHPcH5hWn1TIdhmTyUZDpXqI2
	 vzQaR27BeMntitOJqCN2zd/S8zlh5TFJsw/M+9SLRKziUES3DxER/z0rBuD9H+1vLciJJ
	 L+E1rx2kSwqdjG1HiQNBaXjuxBIN9lagYZkpCDiUnWV2iv5sWOzsIvm7xPZsd3DyvBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kw56YNAa;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6CF606A683
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6CF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kw56YNAa
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so6890768a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256485; x=1796861285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIC6bqSvoNOJwCfPLJrTF0ZrwyMWgRjYTTPmmNGQvQ8=;
        b=kw56YNAatVLbuSiUvKq8zV6z2XLOB4/xTO3yc0d3mlLoyDbNLOEVtxZFgJi/mxqlLa
         zh28muUh+SmPI+wETZOSC6p1BG0G8U6PJH85aLXCDj9Vu4gKokTAOHNqxlGdxgerf8Yi
         0swbJB9H498/Kh9pZrVVLWE0IvKC8HkcCNd7sPLBYLtRReo0LeNP4BY4TiR2ITPYqkF6
         1tWQuII9Gy5t1BR43t032MIUC6G829MT8gdopPvGuwRmGmUcsmO+eAv6wHF5IhnX84C6
         qwMDijtt03wNgKRETXRA4SnI9R55PPhjnkegnshLTri6nk2ubSI6CsAUg4zTcCKiVWl5
         4uqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256485; x=1796861285;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIC6bqSvoNOJwCfPLJrTF0ZrwyMWgRjYTTPmmNGQvQ8=;
        b=l++CjcYw7AFHjdZkUUJ4ONIdzMl+TO3IWajDVDsMebh1me/kY5ostEO8M98T+mx2OL
         8q3ULRTm6YKyEnslIlJCmm5QapNwKIvaTJhCP0Fw9/xjbMOr3wYViqpjH1fepME+FruK
         YYy1lVu3Too2iAR94+hbBQt3o/+ZFnn7hsPI9EUSz0MO6E8XYKinB9EDDcG8EU3okrNX
         K+tDp7tvxG73eNHaqkXiF2+ruszUpOjnPQhcphpjOHVDkcAcNjYF/MxNEeDSjkyUMYQq
         8wxEoA77EZ4xykPGPGAKY6ZvdyEnZZRfrXd4sgRHlz7HbiIBq0uADrg2ld3X8CZU4JYa
         bMpQ==
X-Forwarded-Encrypted: i=1; AL+hErHU99ezlEEBSC2R7oxsAvCjv3IJ2weGLr2taLu1RrX5QRX2X9419U0Fo3Mj5PD22IW+8LDOwARIex3We4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z85U+/i1Gg/X4YB0I83P1epCXewIWkiqMqjfB52001lMv4a+O9s
	H9DPnQgjDwLsONGEri6B7+FXB1DJuZs63+gDkttd1WWFX/o0pYDYaLYmLfi9EFZ1HRs=
X-Gm-Gg: AZFdTZe6zeJHYHbYNz4/AhfjOD1/Goftu0LI/dsFN7EmRtyzcWu1kPF+o1rYJ91HuV9
	ojMLw1IcXmoChyJQLoW6R8RUGNPS7bRnhQcaKwgnPt5K2ubTCtE/HS6ubE5iW8845ba68vpA9eF
	ZaXKRIjlmTKO9OKBYw2FrK76NSCnZfvPsoJ3htpijOWHi3dsufbqbStZha+BwON4CwRpOoAIFg8
	hZpXubmSwYCujKI8gnPjN+FcqNRO24VdADK939TmLPECmWnI136BfyMGxA5IhLGtzKAhmior5C8
	g75/2aL0lFPTzzi0UWuGYkMaWPCXE/v6Lg3f+lpUfNWNwNl+ZpwSRHU8+UITqeVURH0qRi4L3Mb
	Cb5xxtur6QIMG5BtX8G9PMLs3RrP0E2SZdl70OzucBSWFN4VSuxkispynWhvNvGKJuYGv42XbxA
	sJmf5zJ/yDmbRHWRaDRpodevSxaNHLYBojwA12mCrCvBRy5c/LyqdwaVCP/k67sXmAW7WEFskCH
	Cz8uTb4XHNwkwT1F/XEp3fNdxg6rFWdrd+IE2cLCJRn4Ljc2pFR9Zs8zPfd4ANYbtYm7EeyMAX5
	Y+1CjpFcdY1oObDISX5RvCeNqg==
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b41c98a389mr37799707a91.12.1796256485191;
        Wed, 02 Dec 2026 16:08:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b44b73b2b3sm32384763a91.2.2026.12.02.16.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:04 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: aaro.koskinen@iki.fi, Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: andreas@kemnade.info, rogerq@kernel.org, tony@atomide.com, 
 linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112071651.154465-1-zhujun2@cmss.chinamobile.com>
References: <20261112071651.154465-1-zhujun2@cmss.chinamobile.com>
Subject: Re: [PATCH] bus: ti-sysc: Put the OCP node after checking
 compatibility
Message-Id: <179625648414.815688.2678028855003127672.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:04 -0800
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
X-Mailer: b4 0.16.0


On Thu, 12 Nov 2026 15:16:51 +0800, Zhu Jun wrote:
> sysc_init_static_data() looks up the /ocp node to warn about an old
> device tree, but does not release the lookup reference. The node is
> not retained in the driver state.
> 
> Put the node after the compatibility check.
> 
> 
> [...]

Applied, thanks!

[1/1] bus: ti-sysc: Put the OCP node after checking compatibility
      commit: 05a26935e38d2d99ea228d3542bec793d2a106cc

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

