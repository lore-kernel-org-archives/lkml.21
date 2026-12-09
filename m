Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847990;
	b=pB4Ee2Zs6s5TE25eY+b2xVYJ4YcCAkNN7G3tn0JHn8ybJzhc2g8IsJ4EF0o6CXmn11sZ
	 g5zqwSPKQaFyXYGJ0yWIlChZbU0akOFznY9lLF0dVVnQZNl/wSx9LI5Yf5nO4OkWUm0wI
	 VC0xmrjRK0yccn/Ozbjs0TTDSq5Hc5MDSvQAAJpj4ZA6DSBM62QzDuTepenbzE2nxPrFM
	 efv87sqt/oHxm22nDfgBWmHMpWYG4BHhSBR1QONm51JP97AV+/cbv2NmcjLx1g18TrKZk
	 wXWl29tNUECQtlQ/uLuwBsJZ5gere8Qx87aL3uWr4c4oLRhEpLqKN5IAr4JEUQRBvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847990;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EPc/yA4TRgCTDU0CjMrasdD5CJJsxJ9TXRjB9AJ2uqY=;
	b=kPY0T44IpajBOtWqrsPbYgKWVs0pU3Y2NQXDrTVhobH3uCMd9sSuvo9UhVCwH1ZllL6g
	 PbtWisyEjrLn3sLTOibAOE1/2CDvrIUKKpsQMi5oHvDlNPe3Ah1kMvSu4Q2zZFV01/zPx
	 SOEpxbvpWXVIVfj283slFanPzzMl4PAHM4sxbdKkRJjdSQx1cP2sicjCzlqdOM0klyPdY
	 pkEdl2pK6yCTzKoaOor/AcLLs1P4d8doKVCrhYcVN6+vXScMxXWhAFrJwoXgfkAUZaSfi
	 ASHjRb3lBQyUDxlgs5fiamATke81MJ1BViW7UgZg/pBR9efchKYT1OKqT3UHb5Ng//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETU2OPnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA959606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETU2OPnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935001F0092B;
	Wed,  9 Dec 2026 20:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847989;
	bh=EPc/yA4TRgCTDU0CjMrasdD5CJJsxJ9TXRjB9AJ2uqY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ETU2OPnAhIP3Pq6FQomIIq5FxU60OG6nyenlgeOD/BF/JJxxVsRKJ60oXvw/V+tp1
	 2+kTBzP99nPfnYNP7jeeD9HbNBGMOeuipBSRiDomCTSVF1XGEhadkiLSYCj7HmsSS9
	 +LABsd/ih1PSm0HA0epBT77xZqQw2/OqlqAhytIiyZmTRJt0Q/PP65O/jbYx92v1K8
	 dchpb4AW8qzOtANRjhwtatpxSYgSRZiyR2cdL/a7PymamOpe0DzJrrDq7Cprw5k/r+
	 YiEXZD3Bcp8MNgghKHp+w5OPeaaQH+Ct5vN3UkzTOdAKjMTQM0tY3YYAS3OaBX3SJ9
	 qB5gEBfdHQDtA==
Message-ID: <e33505d4-67e9-44e0-b761-da5fb1d5d814@kernel.org>
Date: Wed, 9 Dec 2026 22:26:25 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] media: microchip-isc: fix SAMA7G5 image pipeline
 and AWB
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Cc: linux-kernel@vger.kernel.org,
 Balamanikandan Gunasundar <balamanikandan.gunasundar@microchip.com>
References: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
Content-Language: en-US
From: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 09:16, Balakrishnan Sambath wrote:
> This series fixes the SAMA7G5 ISC pipeline: DPC black level scale,
> black level correction, Bayer bypass, gamma curves, CBHS hue and
> saturation, and the AWB histogram bin index, outlier trim, near-empty
> channel skip, 64-bit gain product and EMA smoothing. It adds the SAM9X7
> compatible and its maximum resolution, and changes the SAMA5D2 and
> SAMA7G5 contrast range to unsigned 0..4095.
> 
> Depends on: https://lore.kernel.org/all/20261202-isc-gamma-fix-v1-v1-1-3862e1f60842@microchip.com/ ("media: microchip-isc: fix default gamma row for SAMA7G5")
> 
> ---
> Balakrishnan Sambath (15):
>       dt-bindings: media: microchip,xisc: add SAM9X7 compatible
>       media: microchip-isc: set SAM9X7 maximum resolution per SoC
>       media: microchip-isc: fix DPC black level scale
>       media: microchip-isc: enable black level correction on SAMA7G5
>       media: microchip-isc: bypass SAMA7G5 pipeline for Bayer output
>       media: microchip-isc: add gamma 1.8 and 2.4 curves for SAMA7G5
>       media: microchip-isc: fix CBHS register names
>       media: microchip-isc: add SAMA7G5 hue and saturation controls
>       media: microchip-isc: fix histogram bin index for AWB
>       media: microchip-isc: trim outliers in the AWB average
>       media: microchip-isc: skip AWB on near-empty channels
>       media: microchip-isc: do the AWB gain product in 64 bits
>       media: microchip-isc: smooth AWB gains with an EMA filter
>       media: microchip-isc: use an unsigned contrast range
>       media: microchip-isc: add driver documentation
> 
>  .../devicetree/bindings/media/microchip,xisc.yaml  |   6 +-
>  .../userspace-api/media/drivers/index.rst          |   1 +
>  .../userspace-api/media/drivers/microchip-isc.rst  |  70 +++++++
>  MAINTAINERS                                        |   1 +
>  .../media/platform/microchip/microchip-isc-base.c  | 206 ++++++++++++++++-----
>  .../media/platform/microchip/microchip-isc-regs.h  |  19 +-
>  drivers/media/platform/microchip/microchip-isc.h   |  18 +-
>  .../platform/microchip/microchip-sama5d2-isc.c     |   4 +-
>  .../platform/microchip/microchip-sama7g5-isc.c     |  97 ++++++++--
>  9 files changed, 356 insertions(+), 66 deletions(-)
> ---
> base-commit: 8751dcd0a5fbf885079325db7cfe277915125b5c
> change-id: 20261202-isc-series-v1-1d223a3cd997
> 
> Best regards,


Hi Balakrishnan,

Please resend this including linux-media mailing list at least, if not
more, and CC the proper maintainers as well, use b4 prep --auto-to-cc

For the binding patch also the devicetree mailing list must be included

Thanks,
Eugen
