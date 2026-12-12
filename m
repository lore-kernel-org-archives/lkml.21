Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075406;
	b=2y82aZSA7ALr2P+/SWiCbsx6w/gx4+7nLbLOeBVa0AZbqv1kcqok9OEq9Fk4qnPIMzFN
	 hcDwQN2dJvHxtY/ki+EVPetD2x/aJC5NhQyAYwFIWA/PlKu9LaCNbVJEiGQWylamijM3q
	 A2xat1IVCEFsVNk4RhZRctGqz4AAPk/EM5/rKCUBL7MBIX0dI+JMbrk5bUTLBKA6YmzDK
	 ff1NuYYeJDhgz9HFZB6rKwVkdkdlGbVMXpTQKdOaQstVrO38halzUUqe4umH7ALftia+I
	 FHcw/CfRCXmzZ6fRYUwCftdmbune3xUuoeSuHN7MzQgrkBqjbeScOGSywzXREMP3Jpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075406;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:Date:
	 Message-Id:From:To:Cc:In-Reply-To:Subject:References;
	bh=qgziXCmYBiYyo36KGH0Fh3zB6AqoaO6wTJOttuUQiNM=;
	b=v4gDgsF1wsiaJxKjcqrJUkl7YygVeh04QitYYqAgGGK/Ue6nQS35a5ps8VGs/jwZ7f2M
	 6ZoMeufN6/+IKtxmYSPZ461ONVXTKDg42dLbGDZi4vfoDxjzgmynRwndk1EY3u6aa2Fzy
	 IgVEl13ecroJ5EIUh86+r1TZKNuoaS3vCnE6/SbGUx/bDd4d7IzXsf6Lv+5iO7SHMljVU
	 DpcZMIi22CnFpjNyrRKy/wAb9d/wLAvrxMhbzbJXiStX+XV520h5Wlf1nGPEYvT3/qfLI
	 kHBRbEO8+NyE+x+Vm+X6UFpbM6FSb9m5et7/2lptqJEXTDvZSall+C/uts+B4JJvWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=fLlzwJnE;
	arc=none smtp.remote-ip=195.121.94.168
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80837606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80837606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=fLlzwJnE
X-KPN-MessageId: 499ab7db-f620-11f1-b8d4-005056aba152
Received: from smtp.kpnmail.nl (unknown [10.31.155.38])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 499ab7db-f620-11f1-b8d4-005056aba152;
	Sat, 12 Dec 2026 12:36:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=subject:to:from:message-id:date;
	bh=qgziXCmYBiYyo36KGH0Fh3zB6AqoaO6wTJOttuUQiNM=;
	b=fLlzwJnENB2ENYLjVFukoljGaKA7TB3zwSzDzR5wMjy0F/ODvIaLdwGPhVUGpQ6XcWULWGIG9p/av
	 KqJKzBHaddt3Fvgc1dlsL2aGeB2EBDJrrWCsdQNgNWz/cMOxVheTc81ucyJHydlOT9/my4igO/MpIt
	 1N7J0aCUPUUydDm+Yda3TZ3xdF62l78GB3Tq6laBTe5WWXvcsF411i1LiGh2gQJAZGQAUodD4SvL2P
	 ZKNzJVuWCcn7BW/joM4m7tfS/GGSzii/BpjNB5A//bvBPJjz0o2uIvsf0RwxVADMLBlU68IjO7+kQQ
	 fNzSgBSzjseZ+3G53ezH4dSCMimt34w==
X-KPN-MID: 33|wOUkdA/gLX4AYGFk+KLh78erN7C5VL0RqcHSkUy91Ga+oNrhlW5Awg/9kbepu+A
 GvKNuW+e/ungHeU8oEW/mukt1ZH72n78MdH82Ur/SIG0=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|swCGSzsAKmxTT5FPrGcB0pHlWVVCBzHDJYQ1ldvpBiMaCZQgJr6Jk+yUIPUs7mp
 0AHDyvpnHzDlPWZQ21XHrzA==
Received: from bloch.sibelius.xs4all.nl (80-61-163-207.fixed.kpn.net [80.61.163.207])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id 4921a289-f620-11f1-bf29-005056abf0db;
	Sat, 12 Dec 2026 12:36:35 +0100 (CET)
Date: Sat, 12 Dec 2026 12:36:35 +0100
Message-Id: <87v74yg27w.fsf@bloch.sibelius.xs4all.nl>
From: Mark Kettenis <mark.kettenis@xs4all.nl>
To: Ryan Murray <ryan@aurorasilicon.org>
Cc: sven@kernel.org, j@jannau.net, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, neal@gompa.dev,
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	dj@aurorasilicon.org, ryan@aurorasilicon.org
In-Reply-To:
	<20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-4-54315d7a72ec@aurorasilicon.org>
	(message from Ryan Murray on Sat, 12 Dec 2026 22:00:07 +1100)
Subject: Re: [PATCH 4/9] arm64: dts: apple: Describe the full UART0 window on
 T8140 and T8142
References: <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-0-54315d7a72ec@aurorasilicon.org> <20261212-patchdrop-arm64-dts-apple-correct-the-t8140-and-t8-e5nkx-v1-4-54315d7a72ec@aurorasilicon.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

> From: Ryan Murray <ryan@aurorasilicon.org>
> Date: Sat, 12 Dec 2026 22:00:07 +1100
> 
> The Apple device trees give UART0 a 16 KiB register range on both
> SoCs. Describe the whole resource so that the last three quarters of
> the window are accounted for as well.

Why?  Is there anything there?

This would potentially just waste page table entries to map what's
just a hole in the address space.

> 
> Signed-off-by: Ryan Murray <ryan@aurorasilicon.org>
> ---
>  arch/arm64/boot/dts/apple/t8140.dtsi | 2 +-
>  arch/arm64/boot/dts/apple/t8142.dtsi | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/apple/t8140.dtsi b/arch/arm64/boot/dts/apple/t8140.dtsi
> index 8d79c9f8a..091b65df6 100644
> --- a/arch/arm64/boot/dts/apple/t8140.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8140.dtsi
> @@ -341,7 +341,7 @@ i2c2: i2c@385018000 {
>  
>  		serial0: serial@385200000 {
>  			compatible = "apple,s5l-uart";
> -			reg = <0x3 0x85200000 0x0 0x1000>;
> +			reg = <0x3 0x85200000 0x0 0x4000>;
>  			clocks = <&clkref>, <&clkref>;
>  			clock-names = "uart", "clk_uart_baud0";
>  			interrupt-parent = <&aic>;
> diff --git a/arch/arm64/boot/dts/apple/t8142.dtsi b/arch/arm64/boot/dts/apple/t8142.dtsi
> index eb0ffc6ea..b331865a6 100644
> --- a/arch/arm64/boot/dts/apple/t8142.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8142.dtsi
> @@ -477,7 +477,7 @@ fpwm0: pwm@3a5040000 {
>  
>  		serial0: serial@3a5200000 {
>  			compatible = "apple,s5l-uart";
> -			reg = <0x3 0xa5200000 0x0 0x1000>;
> +			reg = <0x3 0xa5200000 0x0 0x4000>;
>  
>  			clocks = <&clkref>, <&clkref>;
>  			clock-names = "uart", "clk_uart_baud0";
> 
> -- 
> 2.56.1
> 
> 
> 
