Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256484;
	b=csOu1aPA+ogJnyxR6uaOb1xYzyZ0aVFlaIgbk8PeDmOwdR/WmGxyY0zMDRkncbX6qq6T
	 UCaOhsfkUCfkI0bPXafvLWRh2gCalGElUwOn6eFEuStwBMd49gKv/CM+JvwhnSC1QrA6L
	 ujAUueYBJ9uF/PAiBnE0s354e6pjnHz7ng9o++LUv+DkhVrpA0GSILZyXNXK3ArUHx0PZ
	 PoMxN6mz7sHukcDmpiPRlezov7miKxzVS0r0GukR+pBJ9dCuuNGWnuukfW9FkSNncYuuu
	 XVNn/lZkOqlgfVfv863p0C6Y9uY+HVXK/KGPwMB3XIADNEw0jcas3JJ8rpk8RSuxmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
	b=Pl4K89okItPBrcbgPyrSCj/IbI7e1s7FvRsHuxwG0U0+s4sX3hKQCBp7fdJdoZg2YmG/
	 qbSRjfVhjuCDNy3h7JAneiT/cb+3Rg44WHE+/XdIN2tFg2SrCMAcE4ikJN+Eqf+z+4VPZ
	 8uh4x3YEhdM5iChsfJS85bfN5BxAKeihK9BIpgbeSaGYknhGjq7to3b5P8yk3pyxxSFyz
	 56dvq0tLQc7KvAeY9PJ9sNYiD9pGBMscuvViPLEQT5r6ie0FJjwCw/8UmI0u6/ZMp/QL8
	 2waggZ7b+8C9j5yWk61EFhoIUr7x4dCh4xYJNpC1VCd/3vzurtMnPev7aAC+g8H+K8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="A/LuapmI";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DC3606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DC3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A/LuapmI
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5518143b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256483; x=1796861283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
        b=A/LuapmIiW+xujxCm9hSuw7bE9LJaecmf1/z2oZwbBvxSLjDyYSKTdde5TbzaWAOvZ
         5r9/sDh5tKUtlBI4eBqx7+xzagg+Iu8SpQzlmBeyvkth4ZCGfOAHxt8qcDdDCEOJeX5U
         SveucrnBMaZf8ZndDl/4iaS/C6HeSUOO3xcwx3cAJExRdnfsIsBVQoyM4yfrEI0Wb2v7
         HPDgxYXSF55h4AD7Oyrnq6aSZgYbnlNEVvHCeEcZ5esBCMioAGeVQn/25K7uOFn6hcl2
         gejkKElkspyEd9PNkVLU0FiX62YDtdzQndrQkCZuMg6qVxvLw7KTORlfcpIVAv7oYQ6S
         9dwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256483; x=1796861283;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
        b=1dt9pAPkazCugd7jPXAG4pTzx0OLkpHD1sOkP1WKagHV6GNkNUrDKR4MqFP1iCi3rw
         BiqngSULFQYIQbzyCXJICms3iw7rGwp1djYGWgjBNgEtXWvBllOaGRs9rhe8Q4MnzGkx
         Uv5UBHN9EjjjbjCMNEDgLtO0JjfGZle7IxHxqlAuJOfgAdWsD6rMtT6MCnmcG7oFstrc
         76tp9B6hcr/MW/r6MCt+I8cn7e4nZe47uip4LTVEjZQb+/JvBbe/oLS5N4eqs/LcW4Im
         7pdaGlGf0sOJyPBQD9cYHPfCjF8bArQVOwGbuWVNRaY7K5AUNvaQ5PvcgMLzbo7EBbiL
         6zRw==
X-Forwarded-Encrypted: i=1; AL+hErFbmOUk1Ed+dR6ioM5g4B/lJJcdfSmEyJfMZOEeeEBYN/5hho+TiAI1NeoB0DG/0E2ZxBenmovfxSB4OIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EX7iAClWMoAPO4p3zi2qCqhYO2s4DoAyRYEGIpiXq0STsuQWP
	ZbZ23SjWxXwBTM8HDvSiyKIdbEhQqQN7hm9HTAtCAqxCX5+PjTBZXk2RKzbgoJX4h5k=
X-Gm-Gg: AZFdTZceYvn+G2QMW7QprzvmgGmyFvVC2nOuajFZGPlkgV29it+hqcXpOwB76KPROko
	5Kdt7zI1KdA5x08BU4PNmuHXaSn1TbsBbHXmWwIAhAHJa3IZ5mkuhPT0cORy43gK0kjkUJa9AJ1
	szK1zyLmGTFSH4u7Nj6EuTChbK72dlQSst7vtEI7kuEpXxVgeLqRM+VgfVrj8fPp4uaW6ijoDh4
	NckVj6OR9EqQBup4cWakqX3kCyjsB6Rimn2NO2hyTbSkEdYlbDB+C8YHMSmcBawXaKIH5spiZg6
	gV6PBSsKayp9OYwkC16Fi3DTinV7jcOiGFLuH8Aktfxu/2fXLCxzrmtAGXLEtCPwPQJSkovA1ON
	vAwoSEnmf7y2VBxpSG3xSiOqLoHm0vu/XI8eE/PS+12co9kR3JIRR7Xz3nAzcl0pu8S7bzgTyul
	OCexSnYAGBsSYVTAm77LZvcORVKeEgFRMixFtAuNwxSEsTFojwDeBtow9Qu0CtFuvEOrL2/gb+9
	HGyNPzl1xohsR7EM73BRC7I+p5Rv1ZN5HFNW7K2ztt+Nr0ma4/hRRtDRBRAlRTR1Mj2EkDTYzdj
	USwTcZzS0MZI3T6bBTGe42BRtA==
X-Received: by 2002:a05:6a00:14cc:b0:8a0:681a:8f4a with SMTP id d2e1a72fcca58-8c87d8070b0mr40151727b3a.56.1796256482924;
        Wed, 02 Dec 2026 16:08:02 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c872e45756sm22816059b3a.27.2026.12.02.16.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:02 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Kevin Hilman <khilman@deeprootsystems.com>, 
 "G, Manjunath Kondaiah" <manjugk@ti.com>, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126101947.28547-2-fourier.thomas@gmail.com>
References: <20261126101947.28547-2-fourier.thomas@gmail.com>
Subject: Re: [PATCH] ARM: omap1: Fix request_irq() leak
Message-Id: <179625648195.815688.11970076953705188740.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:01 -0800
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


On Thu, 26 Nov 2026 11:19:44 +0100, Thomas Fourier wrote:
> omap_system_dma_probe() requests one IRQ per channel with request_irq().
> If an error occurs afterwards, probe returns without freeing the
> requested IRQs. As dma_chan is allocated with devm_kcalloc, it is freed
> if probe() fails. If one of the allocated IRQ is called, it dereferences
> dma_chan causing a use after free.
> 
> Use devm_request_irq() to make cleanup automatic.
> 
> [...]

Applied, thanks!

[1/1] ARM: omap1: Fix request_irq() leak
      commit: 7c518e39a057d558f2525b34592445e43ccb711d

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

