Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413365;
	b=rqjqxFd/Opq7RFM8RKVZDBu5R3kc9KgJ6UuMYOlQ8ikjSLrfoKU6moDQrVWNasl+TywT
	 HJRbZmQwQOcuLZEmAb86QjaVcNj/wSLAhRjSGIPvtk710MJcmGxYmfozOQLO2WCGQT/ug
	 xBILkpa1ushc4PC21ercdKvXPUuKZcGfxi/SS+lbZjUQa8hik+tIJ+8EZPMPkIQtLuBfq
	 6wm4iGT28Ar71QtfMrQXQhM73cj8G6XfeLTucWuqeMxxHq3Z7oScbRGtC7NTZEvIRZhYV
	 vmvw7Zxs+Do7uuhFwkyquXRz2N8DIZcENe1St/4me0yRqr1P0RWUmPmIBz4QiYgy2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7wl73SAa1LUoXYuizvMfpVpv3jTQvx1ZVq/VIvKY14=;
	b=ACxxLUHAu/FyCqyZFkU5rvaVB5E3S6l+zLr2fudbkm8wDj+9cTqxKR+ViqWE1UOx3eZp
	 D/jRYxtw4rq8wFEXIjhy+RwalC0krCWz6giozBIPoktopqWXHSUP+RTQjveW3IcTM+8z8
	 Yz1CbHnHLF63gICf5U+4gtIk5h7xBpYbydB/4MLK82k1ncuBaBkYhE31B34OF9Sf6eno6
	 7aK/dcDUuzZHSDwMWNV8gPHY7PQkXb3UCLGU8QYmNhIOXH7EVvXS2jCyySTvfIMXPtTWA
	 qBxEN6D7aE97RZk0pzXhws1r5tP0yG5ffqlgZ9UqfL6KT3SCnkWpXCohhpkPm0Qi6BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxY5keh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91F060A383A;
	Fri,  4 Dec 2026 19:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxY5keh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838011F0093B;
	Fri,  4 Dec 2026 19:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413365;
	bh=p7wl73SAa1LUoXYuizvMfpVpv3jTQvx1ZVq/VIvKY14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CYxY5kehSZuCNy07WyaC1JOlrHixvaPvgKGWJUEYTn+4Pc0xDilFp2fwBtmrh3l//
	 G2H3MJWZnopaHczwxDzv7z+AoE7vKqY0oWT9+lbBa5fw1vqCdI6CrMyLnunms/t6ou
	 Wc52qwKFRA2WeFDcav7RF6P7ig+gCoeiaNYgK5ipE2M06W7HMKWEUJoBYlz3QdyMnB
	 w9dWsIkIYT1aHnARYyLT+kKraxw4Kaj0LnKjAfw7Dztv+tGsYsYKbBDIYMOpiorOyL
	 uH1198PP5QvYTWM5NVPCnLkiiceI/RKZ8hEODiaX+7byJHRp5Jl7Os1n8kpOaE/Zbh
	 G1tY4NotpM0JQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
Date: Fri,  4 Dec 2026 13:42:19 -0600
Message-ID: <179641334318.1124094.13551330026518404188.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>
References: <20261118112407.103412-1-shengchao.guo@oss.qualcomm.com>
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


On Wed, 18 Nov 2026 12:24:07 +0100, Shawn Guo wrote:
> Commit d8005dd04efc ("arm64: dts: qcom: nord: wire up GPI DMA for QUP
> I2C/SPI engines") put the QCOM_GPI_SPI channels of SE 0-3, 7, 8, 11
> and 12 into the uartN nodes instead of their spiN siblings, and left
> spi4 and spi14..spi19 without any. The UART nodes now carry dmas
> properties the GENI UART binding doesn't allow, and 15 of 18 SPI
> engines can't use GPI DMA.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
      commit: a2116845add7cc00b741914ad4f21338d508057a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
