Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686917;
	b=X0KYnDlCEeh6pGh3g5QVIx5dGV7dN53m/xhjta0+1560XF6IhTcWSkeOo912Jn9swxs3
	 3Ylf+xacqYQwYLWFcUrEymZilMaJPRfYz/tLdIIe9HT0PyJDqjiTPfhiXTpyDyOzqBYFB
	 Sx7pSYT8eoOaPXcWcKL2nXuyfC64UaaE8G4DSQ8qrPNJjLBqBY5Hoc1pE/dVHjSPlPFyZ
	 RD3sUvgKiZhlSrxnWw+MyXIM8PZAjMjnd+85vHM1ivn5aYyLsYvEBmq08zznQt5HnNXgV
	 P8ZlsHmhKDz4QZFkZpW8JeTUj07vuUlAel7Gv0uFES1xU8eJcXAPx2CCWEdaVboLSNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686917;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=n9HCJPZP4xHMhboib0Lgi3rgSyE0PAuuOfnH+LIPtvI=;
	b=RMD68w6v6llOuxWTzjmqZicNAK6vr/q+QaQhA/O6kGKa4xc4L3uQ3So1ex6YVXURgyaY
	 LriqB4yNfYwdcxpoX5KSDG5nbcZStHhg+PAw3aAQQqikiWUPZPl4J/d3ZR2ksw2UvT5i+
	 flbnxPaLBj7QBcsSRjCo/3Ens4MmzwxouExu22TTNhNtbsONwGpRkCp1+VNh9BZ8L7Q+3
	 E4yJ3ohRPg1+YIA4l6nmUneu9U2gMuFtJmQH15guSAyckrd+yTo6MDgFl/QhjHGduCQDX
	 k8fhOkc1111YuzFXJ/Ty4ryNBQ9RDAjl2S+K/oDtzXE/PoVyhz09uuOdROU/JfUm4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H+ZJ5E8G;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFF3606A693;
	Mon,  7 Dec 2026 23:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFF3606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=H+ZJ5E8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=n9HCJPZP4xHMhboib0Lgi3rgSyE0PAuuOfnH+LIPtvI=; b=H+ZJ5E8G/ZC29vBypduz32DbUU
	MCD4AFw4xQ2a2DPgGh5bwVC7Sa+NXA5CMFecESz16DplXxPFPrstPqrX0hFnp1FF5/tSWypF5Xp9g
	55RnsCPcNF6tjRMuqlM3l3nC3N6rTPo+1edFshOryqS1AWfUvZbnsWbztDGn3r6YXLBW3eEUER+i2
	O26ajhFlMgqsPv/d0IFfquUmMHQsKetZoTpTRJ4QHKFho9orc/Xt3wvJkaxn9HZh4jllHbBBD5hrC
	quPfLIdpHStIL6fwX+vi8/d8iz8xD5y9NJuVf8UABg8bjXxeIIacGloTt3+h/OcpEICIFGf4IydBH
	NZopQhuw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bob Hui <bg9oxa@163.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Andrew Lunn <andrew@lunn.ch>,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v16 0/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
Date: Tue,  8 Dec 2026 00:41:18 +0100
Message-ID: <179668688579.2247511.10794867138219025450.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
References: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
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


On Thu, 05 Nov 2026 21:03:29 +0800, Bob Hui wrote:
> This series adds support for the ALIENTEK QuarkPi-CA2, an RK3588S based
> single board computer. The binding patch documents the board, the DTS
> patch describes the hardware.
> 
> The DTS was rebuilt from scratch against the vendor 5.10 BSP device tree
> and then translated to current mainline bindings, so that every node and
> property has a vendor-side or schematic origin instead of being carried
> over from the earlier revisions.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add ALIENTEK QuarkPi-CA2
      commit: dea40b643f5e2be8f35c5a19acfe21ee6401ca8a
[2/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
      commit: 98d5b6654b38897ffc6afa475d60b1850dfd8980

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
