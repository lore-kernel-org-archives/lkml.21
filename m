Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399899;
	b=EDxWLDPGXvQhFlwPHRxuEDcQ+IVRUXH35EG4lrzt2UHvLYCjx04rKoKeLSUs4PnvcwqA
	 8VIBjkEmSsDharlLH6pAXYSSrrbRdcV2qKiUqsZtm6LbZ5OeoDHAyZIcmFn1cxlBx2Rgb
	 wfmKIhL2ixdJ/8k8q/zA8x+gQbF3WOYdk4T985+E2s7myTFA6kNn54usk35xk5UrROAUP
	 ill9i1UvCo/cl8fQw680+qzU7C4BsysREe4TdrBX0ehszNyeBhLtmuN8iJ2mAVnYnsiC8
	 fDAuwOUNhpHncpomKskCut/fq1UwGmrq9kQeAtlo4Pl8032pkKI5VDy/FQ99FXk4H0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
	b=LKiiPMyvRM+fO31fAoRIJYDOF0vmBPSciV3rp6ETJBg0VfuW9SH4d99//GvmbGi0uYeO
	 NGACVjXilgonZ33kFLjQVoQq+mffMPIZx73ThgFR8hjy2HSRheVyVvODr7X3vN6lz9q12
	 i5vicHrETWSkj1YCSziXUtCUloQRvd3mFug3kdpKOOGhfGypwab3ZZvH4tH0eY5EI7z8u
	 5FbVrWNO1ZpPVBXrhugouMupD3VrEtYSbmBmAnZPHUvcz/0SaSSS6skMWXpUeH4ZZjRpA
	 4XCu7obJrP40rc8HYpXhtdXh5WuPc9crlAsImi8yQw0gd4DqHLLmpFU2u64rhcIIGEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=DmnRlrpn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60945606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60945606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=DmnRlrpn
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5365d725440so9293321cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:58:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399897; cv=none;
        d=google.com; s=arc-20260327;
        b=FCIFKSEVeReiOL75ofAUjFdT8RKrP2t9eJ6vqyWZKd6kzZtB2qy4WV+UfAy3zRpPD0
         gp5srQZLFTBRoU9yn80RC0Up3OUp8SbflWBw3bXAHY0kAzweFJH4fn20AkG7oNxz9mlS
         WSTYf3cGQECl52EL1nTEMY119OXpFKdUYtexI5Zos4US9NR13knDo2ufLX/NZTyT1h+2
         t4glqaUyHKV2tAFShZoiDIMEkrFpF6f3LqaMN7Komewqzjj8/Achi1rV4HsbSGlRS2IP
         zGIdRTl6DAy91GwWkCP6iO5rJDmjFQgIJs1K6vKcGcKq24E+DIkMQ3WxnnQtG3EyDi+3
         MzMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        fh=Vl/0XfiGPFgxAJOcsO6EW8mC1lcFjp/yJTyklOD8THs=;
        b=XMIKIkCrkAf2eRj+8ILZFn3sdDIPzYc0IcGgWcsGDuXaGOyNMEfyi4ZxeFPkInSG0h
         ZnHL6oM6ya5z4cKwlEnca7rPeLIyR4n+euysK/Je+KctiZc3zBT1BmvBJphRwz4+1Nkb
         lni3k2Z04IcJwS0mTD0ykny0tgvts/t/+X4CWAXp5J+u8AvQP1S8oO3Lu05/KsWEvoNu
         0c1BzwRuKhDg1j1U+2SZGv7SDywhid+xtO1Xa1slstMCC5n9MWJZz4Dsgc60/VLr7ewY
         47eJXNSDJQoo+GwwGD+dgSw/eSa8bQXt9uJG/n7mq09/6L0I+/2ADJ+K7AeVutZC70r9
         KwpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796399897; x=1797004697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        b=DmnRlrpnJU/cR9si2YZhiRgWkN5gLf3/wExMVT2YGnYeWTLGOoK7F04EmxbzEdXo7F
         ju2uIkuoyWIgyrpaiSYGM8htsxeTAEPCSUcpG3QV0vEjRq7bCWch8UfkMm1eiG9QxuZq
         Pb5auLR/ngNIU5lwPpO0JZCe8Q7qS1E6ziVuxd9isdCRqeO4MF43V4W3gory6APxqstc
         FkLmLN7QvQzjX/KIkAeKTj/yNlVioW5N9hWM6WiLE8ubzyvAz+9F509YqccxDItZRBHR
         ix/9LaSy8A+BiV/hdGiswjE7UlSDgam3y7mW/ctLWdggbMN/q6irFFMiUHd2vudsv1f+
         Cgug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399897; x=1797004697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
        b=Cv5UAuZPrAJgySjS3QFPZGpDe+zq1CgPI5Yxedi1NNg2uBpvBeDeHFVvO+Tgoyd6jN
         8kRKDyrGHeFEKt45oWGKH20ugmfyNGA3IU4AhfZeJJFKws4U6HuIPn2kREcnm/xnnnPj
         KYpzwAcwqI6Qn4pFN3qBPfcq+8c5z/UOzTKmiGO/ihvovX3YAe0I68lMPDhi+Xj0N/fg
         n7GgfrW1sIDxtVlQyS/Sw2eHqeBftlfODbWvBzhvgmUUpG2yMZ/gJ+yGpYFgM0B9hoDT
         SZEQ2tOuttEUSb8tM2RG1vCqwDgw2fjfPgOBVHDSnuxbQDBvLaK3Ogze6nZJYK8bJTOw
         pP8g==
X-Forwarded-Encrypted: i=1; AL+hErGm8/wlr5YP270THLKfVz/ldF+75AsKeiMH0wtJlDYaUsEri4dB4X9WlFYsoX9R6DaxrIj93XhIvbf7XJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BR4OR1FDvWcnoU1ovyE6kIXlg1GJuLy5FnsS3r6tf7zaGY9l+
	r7THKWlf5ozlvbiifik9gLcUb66/muzIJ33QzXqq9+ChsZ4aZgmAuqppMmr3FrOQoVoimcm6mfZ
	/KBpzjm+OM/qslHIB2+zF9uq4BP+xBu+5I/iZqz0w0A==
X-Gm-Gg: AZFdTZeCYK+Q4tT1+bsJidUOYPpQTZYOb8JFLNwrXrabpzVrMY4XQM9wYaP33klvJR7
	OVoYdRnKwLp6meWPHqhBu9NJD2oWuIQcC9D9urBy924LgGCCoEiGMRYuGDJN3xnPEgzwxvSrF4r
	OZBPldv41Yg2XcMOO4nYKaKcMPU4kK3VNbYTKnooOfKSIUryz0QLXNBgRzAZon8l2msQ5E36xIc
	LvyWa6HnzZs83TzMQZkfD0mlKVaAUahhZE7FRui+EfiyOISD/7WzQpdXGXHiahzcbOOFynOnA9U
	H6tcgSukgeaizP+whxPIJDqeYdQ8xzVdY0YDVIxm30QzWCaDg4dlQrafX5Zd6ajOoTJz8E3ISQw
	Btsb/8EnxHdnuzANEDTZVSgTiNTdHBekK8j1GRbmuErUEdBvS1QQAYsn0cFfUbs4jw0YDSTxBD0
	nKWcFHnjShL0kiqsBxAmE=
X-Received: by 2002:a05:620a:2b8f:b0:93f:365b:42bc with SMTP id
 af79cd13be357-94a82809139mr350989885a.52.1796399897218; Fri, 04 Dec 2026
 07:58:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204133116.22874-1-tanaselorena3@gmail.com>
In-Reply-To: <20261204133116.22874-1-tanaselorena3@gmail.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Fri, 4 Dec 2026 16:58:05 +0100
X-Gm-Features: Aa3M54o1fTYB8sTwoUSkHsnZWyWatqCl0JZA3jlPmtjr-Xc3J7nOfS8MPqEp8xs
Message-ID: <CAPsqS2SmDa4Ps5AqkMyJUZi8HYn-vrxUA93M50cYb3REq-1j=w@mail.gmail.com>
Subject: Re: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: bjorn.andersson@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com, 
	konrad.dybcio@oss.qualcomm.com, linusw@kernel.org, arnd@arndb.de, 
	luca.weiss@fairphone.com, ebiggers@kernel.org, michal.simek@amd.com, 
	sven@kernel.org, linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	Frank.li@nxp.com, daniel.baluta@nxp.com, linux-arm-kernel@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, dri-devel <dri-devel@lists.freedesktop.org>, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lorena,

[added i.MX and Ethos-U maintainers to CC]

On Fri, Dec 4, 2026 at 2:31=E2=80=AFPM Lorena Tanase <tanaselorena3@gmail.c=
om> wrote:
>
> Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
> as a module, used on the NXP i.MX93 board.

Guess you mean the FRDM i.MX 93 board? Please name it in the commit
message when you resend.

> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>

Thank you. I think you can drop the RFC tag.

This will make it easier to test the driver, especially in DRM CI and
Mesa CI, which use this defconfig.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

Regards,

Tomeu

> ---
>  arch/arm64/configs/defconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 331ff5827dd6..0565af5624e4 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=3Dm
>  CONFIG_LOGO=3Dy
>  # CONFIG_LOGO_LINUX_MONO is not set
>  # CONFIG_LOGO_LINUX_VGA16 is not set
> +CONFIG_DRM_ACCEL=3Dy
> +CONFIG_DRM_ACCEL_ARM_ETHOSU=3Dm
>  CONFIG_SOUND=3Dm
>  CONFIG_SND=3Dm
>  CONFIG_SND_ALOOP=3Dm
> --
> 2.43.0
>
