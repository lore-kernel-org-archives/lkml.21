Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187958;
	b=QZMMilOjcKak7KuG8m3vNHcqejyDR2tkA1Zo+O0IEOsCczr6HljbJxohDjQWYONlI4cw
	 pPGarbfj0sbEbpsyloTDL7OTBsTELfxsffkLoYWb50+W7WNr1Q1o2X64LDa/+qC30s8fC
	 qqfmIOND+5LDAoyShR0j24YHFdRN92RfSN/vPngHP9qtfciVe1uSuCwDZQZ+pxHY9AMCN
	 vG2fX7DuKxA2W22qm1BA82VyzDJxmurMFfaKaWJJx/f7RSTcbcCA1e7REGJmU96GnpFEg
	 dQk7l1yi234/OSAIL/QLGWv9lMIl20jgBDANxLNVFb/iBTLOnUeWxNm+ZENjTjKNsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187958;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=D+8fSS5Ux+lsu9qtfhvMJjbeukUOWjOrVdEOSdMM/Lw=;
	b=PxE1epHP15p6VfZlLytMPwhe0Pj2xwNy7aOR+6wU8/H3LihTqoxqF1GgDj1In2dZFF3r
	 EEZn77IkHg7zXvYVKdGqEoZ/9iRHqKfR67Ymu6As4BMwj52TptoNVVLz+nfpLpGRGz21z
	 EfjK/fid8gD6NrcZa9a0rkEvtJ96Gq3FNUSQp8+UXG90caH0sVG+U9fb2CcG59knF0oLk
	 ztpXIGhY716njQrYBIJujHCjlWdSRP7AFhB/VTPd1mAcanx59bojDAejydRy4+2pZKSw7
	 pNxibC5yhpLc7Y/rDKpoTTrF5Vq2I294xGG27tYnkIjAYTCGy7m6d+zW9kbe/0tH3iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ienoy+jr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E67606A31A;
	Fri, 25 Dec 2026 08:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ienoy+jr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5DB1F000D9;
	Fri, 25 Dec 2026 08:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187957;
	bh=D+8fSS5Ux+lsu9qtfhvMJjbeukUOWjOrVdEOSdMM/Lw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ienoy+jrq5Vftq/EoFKio7mh85RSDAFflFyONV488uULDi+D+wDLj1vSpkzb50eaG
	 u7H+Pzf5BEPwYbLLr5brbQAu92KFd94xwUDZk5NxDLmb9t5Hn5/O1ut4iu34tj4odU
	 Xz4okUQHw3ukCEq7gVfD7jTX20nMDVdritevTxZGioeZq8/CMZ7rXZ8tMU1+iNfA82
	 F5Cij4QVa+C1o2HkR6kZ/91x1wFr2tVBAycjQztlopTTUHToL7nTEnRCUyOWtD4x5S
	 ws0dfyhz53atfNmJYMZZMo82u1/N2uWkaEh1bL7UhyrvyP3i5/NgjRPWhP8um1VFU+
	 BCg0JyvDX9PkA==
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhushan B <sinofsovereignty@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261224190336.1439-3-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
 <20261224190336.1439-3-sinofsovereignty@gmail.com>
Date: Fri, 25 Dec 2026 09:39:14 +0100
Message-Id: <179818795439.33409.9330891791561932839.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-24 19:03 +0000, Bhushan B wrote:
> Add minimal Device Tree support for the OnePlus Nord CE 5G (ebba),
> based on the Qualcomm Snapdragon 750G (SM7225) SoC.
> 
> Supported in this initial submission:
> - RPMH regulators (PM6350 + PM6150L), verified against stock live DT
> - UFS storage controller and PHY (GPIO 156 UFS_RESET pad)
> - USB Type-C / DWC3 controller and PHYs (PM7250B)
> - PMK8350 RTC and PM6350 volume-down key
> - WCN3990 Wi-Fi (ath10k_snoc) and modem remoteproc (rmtfs 0x280000)
> 
> Note on gpio-reserved-ranges:
> Removing &tlmm { gpio-reserved-ranges = <13 4>, <45 2>, <56 2>; };
> caused the device to hang/blank during boot in two separate
> single-variable bare-metal tests on OxygenOS 13 F.64 firmware.
> 
> Intentionally omitted for future patches:
> - Display panel (s6e3fc3 AMOLED cmd-mode panel driver not yet upstream)
> - Battery charger / fuel gauge nodes (not yet in torvalds/linux
>   pm7250b.dtsi)
> 
> Tool-assisted-content disclosure (per generated-content.rst):

You did not even read that document, right?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
