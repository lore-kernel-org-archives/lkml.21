Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836226;
	b=JzKd3Tl7g+Ef/MQUSK+XqR5WkthbLMalLYEj6ZLLH5hSPHjOFWzYhJPb3wBZ5znNu95+
	 23dW2r0R/UUmjmaWnlLCZkToMNA+CRMf4+VWhSh+We4rLixknY+r+Dzsc1FWlMJknCblo
	 V4OO5iwvHnl4Ka50pn+SI17lyZqSSNhAiPhB8Ctl8sGq4cAztzyvYtK7fqiBJ4pCvxFhV
	 wvvZWA/gYxmOCpRGbHY+hfc62KmRCDGCnqbwpIAT2wcEkIr56kYGpgnZN2wlvmnZDJ1MX
	 fXA/zXodb4GbVTABM3ubq2Zr6sr5QlEVy3yZetXqgKtJ2B76oxpj+uA08bHre+d2LzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836226;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=12CU1YDrD6gS4OY9UQGZHsnb2IS79OvOmvAY7PANfYQ=;
	b=ag5S7Kzp30eP4b6Icy1xGJDy2BJXGZlWJLtJulZVd4Ne9AdWtL336JSlgUIDl8qAjMLb
	 JSeRs0SXPNgTc1o90EyTv6RbwcoQjCKe+30m8YEY+T9E8AF1PdSM7IEwflazGqj7pqjOp
	 u6XEptviCdB8gu7fTC+8bX9+5xnHIoDLvWDhRBwwIJ2tpO1UT7eT481tRDpFJy1xR2RpR
	 dYjLzSQkp2dca99KJZ1SDbeYIzLuvzwA7OHrZ6uHnWRgcFbdMAlVkkGZZBMpHBNKu6IbS
	 oquNwLrM2TI3L4DDPpD+FaugAle94KronEmgWFjVaEFOf9zCu1GgO29BGUXWZE15lQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="adb/MGXN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43084606A32D;
	Wed,  9 Dec 2026 17:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adb/MGXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D589E1F0092B;
	Wed,  9 Dec 2026 17:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836225;
	bh=12CU1YDrD6gS4OY9UQGZHsnb2IS79OvOmvAY7PANfYQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=adb/MGXNNMYBT7n+SbiBmie7Eakpqfm1FMC5GsACbIHpmT5gg1vsHkDTQFnu8YTyB
	 lcKmhUCOcieh1FNQbfUEjJ5FvKCH8Lvp1GtPG4Xw5/Ay2CghDM1QqIrEqjJwM4awNl
	 HWW6JUbGD+c1x40siT2mjkUMgh7rWjbbA6413nw8n4b1HUXICDacVr430u6sajE8QJ
	 Wt3mkKRw3tFnZ3YmiwF9c65JfyUHCeHEYJKr2QwsholFlByd68+E6Fr3AAlXt42tuY
	 IzIbxSapqWOTyQfrLo8QDCJM3oq5WMKjmrQNYX9nNyr2841q3a4bJHqFmKRTeLtBbF
	 Wzz5MxebZRE2w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
In-Reply-To: <20261130125536.76905-1-hppiscas@163.com>
References: <20261130125536.76905-1-hppiscas@163.com>
Subject: Re: (subset) [PATCH] mfd: max77714: select REGMAP_IRQ
Message-Id: <179683622317.1844.2485096872988712140.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:10:23 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 30 Nov 2026 20:55:36 +0800, Pengpeng Hou wrote:
> The MAX77714 probe registers its interrupt controller with
> devm_regmap_add_irq_chip(). Selecting REGMAP_I2C enables the
> register transport but does not provide the separately configured
> IRQ helper. The driver fails to link when REGMAP_IRQ is disabled.
> 
> Select REGMAP_IRQ to provide the interrupt-controller support used
> by the driver.
> 
> [...]

Applied, thanks!

[1/1] mfd: max77714: select REGMAP_IRQ
      https://git.kernel.org/lee/mfd/c/edb145fd443c

--
Lee Jones [李琼斯]

