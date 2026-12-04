Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420435;
	b=O0zlTX1PEIjiwhbY/x/2J6e1MaHyF/AFOZSZ4Dgi9VojcM0SLkPiwuuSorrHjg3o7HYS
	 ECPs8WdL5TTnwqNIOaanLEK5BVNzU8E9fE8Al5BKyC7xpar/V3M0GFvuqsaDlPRAlC8So
	 1b4xX0ULl/BaUhGldjO8to21xZCZkd8/tWr0K5ce98w7ga3ZSlMiYvG4yaJIT4kbhBy0V
	 hOPA1kNYV/HlUMCl4B2GuFHcS59K+f86/72QcEm8DUDYlwaNeYaxkjWHHmg5OGyuGdiup
	 FrSMNJL5UfL5zaxWyMFSmJg68JbcEo5h9VF2COpjgDL2SWYObfryZX0XlpYOp+VIouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=180INdbBSPasa1oUMtn8t+6wA8R6FSTmt7ajTBpcSSI=;
	b=HftY2ePpm0ic4CUCMfMFDa2yx9J40hzFPoh/ugA64XvkPeG4XW8jmM44zAsGY0s2Htf0
	 g27Li2MdRBsunGtkhcgqosjNS0eQMy7dcpPaUqW6Cxkm10EXAjlErCmpqWl8HHAJN+Yto
	 t17SdgaQRl/Hxn4RuAFTQvgKGCTz99uienEqAvma/cYBYwx604daybcV4tSFK0c+b+Car
	 vICLY5Lvv6eDTBs4vnhEHL+cYsJuV4c2EP0hvHs/D0OldeFpVrJ+HJ6O4HsscaWGgbCFO
	 uD+0Kh+kqu6YjZQLie66FnUkFXp1tLN8dmSZZWKfZlVJamoaznIa3i9luDJ8hmTeHZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+ZxZUa7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA99606A6BE;
	Fri,  4 Dec 2026 21:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+ZxZUa7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473B01F0093B;
	Fri,  4 Dec 2026 21:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420435;
	bh=180INdbBSPasa1oUMtn8t+6wA8R6FSTmt7ajTBpcSSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P+ZxZUa7sxIduS5O3pOM7Rl4P/Mj9IpRo2/CAezNzci6dRCjnd+du4AEGT0xWTG+V
	 HVxaSgB3xsB3fdZlULiy+VYPLXgYPIAzYmptfZHL3GICPYM8V1vBHDWBjEBUQo5LfJ
	 owBFQ6G0tE4M/7yiR4b8eqOa6uphAAqz9U+ZqgmVWlQK1tPMpYXO41dD/pd0EkubI8
	 ZAAXBtpoQAgZ/4p5FtCAmpN8Cieis0aCn7A5vGZxMzjH1xU621r/KyVt0UAR1qwh9y
	 iGvpkAUPKxDfVv1OwdNWVLRGxoJRb1newOiASft1KjBmHo4/5doEnwn1FtbMQix1My
	 vgZsX9c/c3hbA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vishnu Saini <vishnu.saini@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	venkata.valluru@oss.qualcomm.com,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Shashank Maurya <shashank.maurya@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: monaco-arduino-monza: Add Waveshare 8" DSI touch overlay
Date: Fri,  4 Dec 2026 15:39:56 -0600
Message-ID: <179642032051.1328189.7660072628596005577.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114-monza_waveshare_dtso-v2-1-d35703f59832@oss.qualcomm.com>
References: <20261114-monza_waveshare_dtso-v2-1-d35703f59832@oss.qualcomm.com>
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


On Sat, 14 Nov 2026 14:43:13 +0530, Vishnu Saini wrote:
> The JMEDIA carrier card can be mounted on the Qualcomm Monaco Arduino
> Monza platform and provides a 22-pin DSI0 connector. Add an overlay to
> enable the Waveshare 8" DSI TOUCH-A kit on DSI0: the Waveshare GPIO
> expander for panel supplies, resets and backlight, the Goodix GT9271
> touch controller, supply regulators and the JD9365DA-based panel.
> 
> The expander and touch controller are on the CCI0 I2C bus, so enable
> cci0 for them.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: monaco-arduino-monza: Add Waveshare 8" DSI touch overlay
      commit: 4f722b7633a94d0aec39a6258de7c2751157bb65

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
