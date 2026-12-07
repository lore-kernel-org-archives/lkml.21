Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627601;
	b=zh3mMPnYUmUGFsRtvMJUsLYLShT6eeyWt+Cr75WzVKsaJ6lGa305rvTHzV5K57sjutZ5
	 e5t9Zn+iQ3FXMHvFpxugyzjnhuQgqcjZn0ghYkcI21z0HwQmu1IoU8MappBW78qJTs4Iz
	 kdn2Q4xqGIYpbt31NbBwR0sTm2G5LdzuvknwDuVOAwRSGjabS+ksaddwxEU/0+hy6PA16
	 YoMhLOPLhkNZgb7r6EZfSFXz/jykUezAwVIuqH5Oh4JWyXT2eTCOHYTG1OTLhUVseI7Io
	 o9nCOlZcpUmLsHJB9vMdw1nCPPbzMINq1VnfVyKM+N0gTj1v9M7qMmV1aASLtdu0aTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627601;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=+vyCg55GbUNnJF6a34bvOz1TSwi9n8VUCLei/pZQrKI=;
	b=F8lC2kCXX8G6hq8heuvPlW6NrkvmXmyCoGLY9NjK35/9QVsxTaNLCMr6gsEXTXYu8Aem
	 3J3ouhZ0tIMjXrudVLkseT1HZB+zlphablfuX4izNRgcJZdSa1k4MwVjJXEtQOQk743mY
	 x1KYbGbDYYvD0RECjfY5RI88PtbaQw5RDAq1l5sZtf5FJlEkZZjuLe7cQmuEq+3TWwedm
	 4XXLE7gzTU2e8T2vCr1vawSq0sR1jHwE8Fc2vantnGAOrYGtC77ZrkXzliRpOoRGXB4cU
	 m2FbeZnc5y+ZfT0tMD8xvkK8xZ7RlRiQlHyTYZWz8QQaWB/e0EWLEe+IhcgZ3gPvruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NeT0vPTG;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A6C606A31F;
	Mon,  7 Dec 2026 07:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NeT0vPTG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796627599;
	bh=+vyCg55GbUNnJF6a34bvOz1TSwi9n8VUCLei/pZQrKI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NeT0vPTGL8O9i/PeA+qcNczjy2V5kTr+RUnMAD7gpxe2IRszxu2ktqF1YYN+u97xy
	 KJ669071GMJNc/H/lhKzZnNcUrE7RgN9gk/bGKqgw6KZbcHL9vdDciRacP+vuxL4MK
	 PdnRYQLxrDw3miofXtSR7MsS4+hgQdhv0CEKXODnqqhIZErfMsDubsh9Tu561smuYR
	 WMLJd+QWgpOEFPsTG8pvR4oq/AdHfYThby30wswXNj1aRU3uHYSt129q3uJuX/2PlB
	 PUP0xqHhPBajMGi9Jt0iFSpb7DWX1rcDyDCB4l+6OSRdKe/N6RMVG+IMQ0KEODR/y8
	 KI2TasNewwt6g==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id BE75760349;
	Mon,  7 Dec 2026 15:13:18 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Kyle Hsieh <kylehsieh1995@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
Subject: Re: (subset) [PATCH v2 0/5] ARM: dts: aspeed: ventura2: Add ADCs
 and GPIO line names
Message-Id: <179662759872.3456342.15905012529434428988.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:43:18 +1030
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

On Wed, 11 Nov 2026 14:14:41 +0800, Kyle Hsieh wrote:
> This series adds hardware description that the Ventura2 devicetree
> applied from v10 [1] left out. Patches 1-2 add the LTC2305 and ADS1015
> ADCs. Patches 3-5 name GPIO lines that userspace uses to detect the
> COMe module and to reset the USB-UART bridges and the 88E1512 PHY.
> 
> The LTC2305 ADCs use their internal reference and describe no
> vref-supply, so patch 1 depends on [2]; without it, dtbs_check reports
> a missing vref-supply.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

