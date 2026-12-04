Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413366;
	b=GMv9/Zmq5exGA9KxACptJkF360xg+TueuXo/VorfEzP+VkgOh/rHPIEMiKTDDfCl5b/r
	 PuiuJ6hP5GHB46OOYgGQ1vQMLkZmgBTiocFrk0KzM2so1Vj+t6td+EubVZKxzpxgT6qQm
	 DRTav7ro3uw+3ZxS5vozL0XLIiHfQnhxpbW5bvX67CHKlxBIr/i49FZaC/Rj05a/nKtMq
	 ZOB+Elli4c2FYypg1fd8fNh9jsvhi55bAKJRd3b4a0AGCrWq0/A60K1zd73HeUilX95lB
	 Vtd6LZrgXQsaV3/7jyOJijyYgPpDCwkBnpxjJBC1Cm/vAldk4dNgBQ4lr/XXj8KNNcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k15RJNIubd2bi6j2OkC3V+vG21dyiSHiZzgAuCUkp3Q=;
	b=y9E/pYXlnTfT/7ore96U1QGLrmaa/f7Ko7luJZLpfrKOrpM0BKLjeC9y7VP8AM66Bfdb
	 EjKHJEdNOKHfXUHQ4moWPmr/t9VKGsbHQy1Ub+G0MZ91wuDCTHTcdksghg7HeWrARJJdl
	 cw5gU4jiKdAO0hsoXqz0rdYwNarpFZcRAPuZPkTHG336p5bWyTWd1m7DZGXL2V4U/3Suw
	 mdHQYjke6ejKQ/kYefm1dNDv6f4FJxf55w9cc0ksq4EWGzrPUY+oZaB+TEBdFeIfOr0Im
	 AG24yUtQA7kYAFAhdKeBFGqUc/mZ2uaVjX9ocb+R/CduxE/SDKmQ4+QrcpXu8wz8WAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfQYzJMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E9260A5BC9;
	Fri,  4 Dec 2026 19:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfQYzJMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85E161F00AC6;
	Fri,  4 Dec 2026 19:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413366;
	bh=k15RJNIubd2bi6j2OkC3V+vG21dyiSHiZzgAuCUkp3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hfQYzJMzV5jeEJIhfoLNSGtG/htei07JxaK/m+i/tS+0vuK61p7BeUS9LLDdLvHgV
	 uhjANCtntQO5PPZ2MgWeOkRLXhVVjl0C9c9fYr+WaJp1x8vjTOKbhnZeA/oYeyYsyg
	 EwJCt9KmKAbtIdRkucnrZUvdsBXtLBOMXX6W8kSyJdbb8LEsCx0RkZl7FNQ6XAwu1y
	 edyrTOfEb0PRForHib2jzHQInGIxpB4CerDuOKsG1vfcI5ZDH9h9TD79gayanfsz2x
	 6+pWulf3sOfGNCw7bx65qwRwCP5IMc30hAUoqmmdK8RKmn3zHzYforKSkkthOMlX4g
	 PzEXxKvfJJN4w==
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
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH RESEND] arm64: dts: qcom: nord: Fix GPI DMA wiring of QUP SPI engines
Date: Fri,  4 Dec 2026 13:42:20 -0600
Message-ID: <179641334325.1124094.15927078234237014485.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203151226.4108394-1-shengchao.guo@oss.qualcomm.com>
References: <20261203151226.4108394-1-shengchao.guo@oss.qualcomm.com>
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


On Thu, 03 Dec 2026 23:12:26 +0800, Shawn Guo wrote:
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
