Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118056;
	b=ysD1MTnbUIPnHZWuVsZdn147HqDyVonineRYsazem0Rh0eqube7O3y0ULnaBwKpMhW18
	 OPGwfVUqEtwuvrB1Wby36N6G5srKtKBhqGvKLsfp8U1nWJFTPvQiLLvXtkq5eNCU1zWH0
	 /KUdIXsQoyWImjoipVzWRc7U/JtQP+TYNwSa8ifT9kGLydWubNlanIz3E9XHCtiCWtD6/
	 jxpE21kEE5YxFl4V+Ot+avb8l69VWzB/1KtSmUmiyiDLvVawaljYUd3/bccQHRufcnaMC
	 u0+49vOxH5zSRR+EVygnUSkVNF0pT5vF5FohJGbGNRINxmCquwuf8F+WNZOM71DkgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=iCsHL+x2goox2Qyr2DlNQRJR8l+O3bSBeq64KWGYd6g=;
	b=r5X4ji5qdqBfmqoggro0zFTMWxB1CnSow6dQlm0pZ3r2cfjikKbbYPYkGdVlfLxdqihY
	 bxyqIYyW6gWeik+Iwhc02oMsqExpawbxgEnDkbsdVHbNOeBcnzubDG4L58XzsZ6xswRZl
	 xKIPugEAP6m9PNivCAzpJmqOym84SUzp7Xieml5YrJUax52VKZO4adRqNC8cw8D0rjAnL
	 T/FyVnU2KrRQKJsV4Q5HXYoVe9z05npKiynJp/Ny2J8ybOx/eMfDHUwv7jVpl/IPSaHnY
	 jUrdfEH+YTvbeGiReG0IOSPCbeWu638sllqyKTzV8fD/5w0zAv28gofukZwwsAIEHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=AFmJetFG;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A45606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A45606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=AFmJetFG
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cddc250d815so4437328a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796118055; x=1796722855; darn=vger.kernel.org;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iCsHL+x2goox2Qyr2DlNQRJR8l+O3bSBeq64KWGYd6g=;
        b=AFmJetFGFB9D2fwebOUmi2tgvsXXt4AC1PQjFpZ2Gu5alhRi1gkKesFzcR5MnDw2Js
         0r1DeKh0FlBe9d2itBTXXFfwNyx8+U7nuVKD8yeUVLcxnc2q9olUXlTqt2TIVVW54rru
         Z1FUQ7a7WK776sGWzSBNeNx6iq701zkUMFoai3p9nEHjDtSab1g20W+/Brtx4DJLjzV9
         D87kthJRyWiOWsfL3GyGy0iLRudzo3wwRmGYXT240oKo4dUazy8GlWqiMhLozfKnhjX9
         BhohKLDcQKSW7Tw0hxPHD89Y8PBwBFMOWn9UoaqG+G8gWisRMYsirlyvJTX0uJxk2DD0
         a4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118055; x=1796722855;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iCsHL+x2goox2Qyr2DlNQRJR8l+O3bSBeq64KWGYd6g=;
        b=hJaDhkDVXXaOi+tqL3H40EHo4FARs/+nUofqhSVfx51S+UQ7GMYeM+GkfTjVRyQAMN
         8gDYfxJtQSVi8Zws6lBR8q1ueCltX8Mx8c7iUVXBIUTRhVyy32lzK7i0NJ2DGuOZsrFQ
         6Xu5fvAzH+++9y03P+U5P6yOtLKBNTJSKupcgrLgcNkcWPDR3nSR1Fjc5iW9HFr7f8WH
         isoPIoDsTXDj7DTJmg+WoXJlK6/tU0T4pHFvpoVegMvChI0k4Q6uvPgKvrYywOS4HYHr
         nCOgmNpNVTyFsKoSg7Kpaja9ffRPdWeHx3oGsVSynwDiAfGPc1rDOig6OJ6LdMgb1nhu
         33/g==
X-Forwarded-Encrypted: i=1; AL+hErEabvJ2gzE6vr7Ehm8F8Gd5JUdr5rFTijjBXRl+tYidSCXuQsmVRRtuvwIqJCkYn9Z7KPXzKXbwwzBXExU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9leVtNWghnaiYBLAhCnuJbaLhPiHO8sdZRri/R5tm2Qf5Hph2J
	h8sUx/qGmJ6YKC1RImObuSC+I9iJXHBIe20v8LVAlZmqn/fYzxmKy/qsAZ8LZROSZfp6CKrch0B
	3qxY=
X-Gm-Gg: AZFdTZfCcP5ZGDvavDL9iiKIiltknfiDJMeOiK+JWr26ERE4TNc2SU438zt3Thnt7uP
	5waeQMDfeLS//WFxvN6dfw+8C9rrfSKtzPtx5VF49bgyVVR4bpmhGLxueAPEJv1XOg41sfBEBMD
	HR8E5m8LMmku0ukV20g8mV9jUpmQN1jp0hWRdfzuU6Ao6M1168VLvqL+YnBw9ZwGh1ZtOxpl89z
	XN6jqRkosdE1cKgCg2QW9zbYrCO4YUTnvBhQwyEBSvC9Q2eD5p6c07ZFcwWyJn1xtbYC5T6ktYf
	9S1k9PhJ1mfJ15Wte/CjLoh3aMPzeHDAmxa/BcbGJfZNySrAmlvEy7JTMhR+rVtaH2QAIyu1fiL
	X+Zx3nLgK5hXWcXix9Z9H3elk3VhpCCBWShhv52mj7mDWTFX9l/12LvkjolrY3LkSqb9IZKnN/Y
	PkR6uRnTe4w1VZ6NXcDMXOpeHquBXBEPhC2Si8ZQ4gK/KPOcynX92xUENobl05n4l73gH7DvAGK
	QdKJxpSZ2ac/zhsvdWUEVIKib+EUMNvcIi/uxW5RM03GNM/2YZL60AeOVa+YZOY2ZzUeGm9uYd3
	AZRhf+UnyfLqpkD1KZ9DqK+Ay/5rASo=
X-Received: by 2002:a05:6a21:8903:b0:3fb:6e73:ce4e with SMTP id adf61e73a8af0-4014d25483cmr34125197637.23.1796118054749;
        Tue, 01 Dec 2026 01:40:54 -0800 (PST)
Received: from fedorapc ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d028a54sm18304553a12.18.2026.12.01.01.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:40:54 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
To: Tomasz Unger <tomasz.unger@yahoo.pl>
Cc: Ayush Singh <ayushdevel1325@gmail.com>,  Johan Hovold
 <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Ayush Singh <ayush@beagleboard.org>,
  greybus-dev@lists.linaro.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] greybus: gb-beagleplay: Select CRC32
In-Reply-To: <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331@yahoo.pl>
References: <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331.ref@yahoo.pl>
	<20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331@yahoo.pl>
Date: Tue, 01 Dec 2026 15:10:50 +0530
Message-ID: <87se0hgwyl.fsf@beagleboard.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Tomasz Unger <tomasz.unger@yahoo.pl> writes:

> The firmware upload support calls crc32() in cc1352_prepare(), but
> GREYBUS_BEAGLEPLAY does not select CRC32. When nothing else selects it,
> the kernel fails to link:
>
>   ld: drivers/greybus/gb-beagleplay.o: in function `cc1352_prepare':
>   gb-beagleplay.c:(.text.unlikely+0x34b): undefined reference to `crc32_le'
>
> This was reproduced with an x86 allnoconfig with BLOCK disabled and
> GPIOLIB, SERIAL_DEV_BUS and the driver enabled. In most configurations
> CRC32 is selected elsewhere (OF_FLATTREE on arm64, EFI_PARTITION with
> BLOCK), which hides the problem.
>
> Select CRC32, as the driver already does for CRC_CCITT.
>
> Fixes: 0cf7befa3ea2 ("greybus: gb-beagleplay: Add firmware upload API")
> Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
> ---
> An AI coding assistant (Claude) helped find the bug and draft the fix.
> ---
>  drivers/greybus/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/greybus/Kconfig b/drivers/greybus/Kconfig
> index c3f056d28b01..9c08964dd8be 100644
> --- a/drivers/greybus/Kconfig
> +++ b/drivers/greybus/Kconfig
> @@ -20,6 +20,7 @@ if GREYBUS
>  config GREYBUS_BEAGLEPLAY
>  	tristate "Greybus BeaglePlay driver"
>  	depends on SERIAL_DEV_BUS
> +	select CRC32
>  	select CRC_CCITT
>  	select FW_LOADER
>  	select FW_UPLOAD
>
> ---
> base-commit: 4f618bb81ea5403c0922bda75411c4669b8a4641
> change-id: 20261130-gb-beagleplay-select-crc32-f668391304f6
>
> Best regards,
> --  
> Tomasz Unger <tomasz.unger@yahoo.pl>
>

Reviewed-by: Ayush Singh <ayush@beagleboard.org>

Best Regards,
Ayush Singh

-- 
BeagleBoard.org Foundation
https://www.beagleboard.org
