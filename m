Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219045;
	b=xBadZ8OpGuiQ63JtIzvJQyuMRhcXEOJ7INO8r0stwaSmKUJI+GnDt8zs2AmiHuUrebk2
	 3NESSDkQjMlrBDFFwehryh3cBiuXG275WMRKkblXt+gysfi/kWUdHIXss7iCx88mZT5VT
	 Ra1p+1hyq9XzKsJh8s8WVbxJ2bG++Qx9NwzSDg1YElkd0XU8QI+Csze6WW15rkhZ6i/QI
	 EWo7v8n6865IlXFXIPgbrNkC0+AXUOL0xBy//nMs9MpJCG85g1lmh5btIYdY/6miFfPWQ
	 u+WJRqN1x2XxVCXK/x4wqR3asQrohHH1kraROYJSbMENGUEPttVl/MUkK8+meOCFriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
	b=gfWsCLEIheMRhOIxdOP07UhFYPpae4Iov6iYWV0auqqeeIU6slHprL14vfw5QANqzZiv
	 pWNARvSBXGtQoldaw49yxQeatB8zyZvWtaLcRkbSnmIB/jJoKOqOg6QHEgfhBZu44rWtd
	 v2fFFsUqUXupXYOfYdYH4cmCVGV3ZOAWpSf509awH8SHoIRhkpfH+RkNg/g3IsTv05Y/B
	 nKle+XtBifRGLQF3gSOs307gcmdnw+mP05x9PssFzO88DT2qJLWBtbfusNYgIZJCsnsKz
	 VRrBIs68M1D2BvS7Zbh9jeAwNDrci1u09swI/U7wf5Fh9pEysbcCeaQ9b/1UTHPGIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E60vUUc5;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54512606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54512606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E60vUUc5
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2295277c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219044; x=1797823844; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
        b=E60vUUc5vizFmmvYAMjVHZ8WvpdhLzuHqyoTqz0UVNcew+MMYFMvCKnFaiZTxE8w7Z
         KcAxFifm39sqBJdMvm9RINZZOFVQ9o4/XeRSHa4IYGJ8gCFdOgC6HdaQj9Y2OGvEatys
         N9bePTYZz8CMXIEM+EIiu9p+IGC48W7BnJ70kkW7EX0vZsDuERK9b4YmeqLQQyV/gI5I
         TldslyM6rwfHlELdZkZkljU5MEpZFLp8c7+kgU8Tk5YImIt/wClbtykU7Ct/bJ0XcNF7
         CAjCQctYufODLBDlAPzy98pXJZ3w+cq5CS/+YX155V+ALJKdp1mVtyzxssm+jwv2fGLj
         IvUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219044; x=1797823844;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MQf8G8zQcY0C5qR3F4wnJuAfc6YIsu55+l8anQNRGAk=;
        b=AmsKg9bgJ3Ion7996tsDkD7qXwMhaeWKQrfsvWiqES9+LrMnuPQGu939wJjEPXDl60
         yXcLDjNWvoXCbUvTNKDCk/AyaOXoGoPj0stefnCsutcUJjdfUX75xmqw568UXdjQi5mk
         F3xDWoQDfkiLBPyDVhjlbw+5KKdg/EYGWe4IOQIeybNbhAWjHCaxZq/EnWX/LY9sc2dy
         VHGEChVvsZJrebl+rKTJGeOgqfq1GZO3L1USRM8FW+bHU72bO9jYPhUZ1FdkbKURxw41
         he5FHcNCs6B1faibAnJhrv8ygHcn6haUPSS55XdAtnJZ7VP6KcDvyn4nI/UAxHPq8Iwz
         Pagg==
X-Forwarded-Encrypted: i=1; AL+hErEAyvtYQCjJTLQxkgiP/RymQhmWSYCeip5R7f2nByg+MTs8hdkGG1pkHZzbf+FkQXm7pZNQHcCXHFNiYKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hc770sTpHkU1C1gzQXxSIQ4D3Ve7smOkGYaynGOI+oXDZzABj
	MYuxcuFk04CCLIrmZF58QzGmqF0btlovpDumfEzpljjCesEUUHkapix7
X-Gm-Gg: AZFdTZeE8FDG39VVdbhktpQPWEuq/KSbyD1sbIY++IrVGKarBzC1CUdhAnwJCX1qbiX
	qL1OSvdbou8NGRGv6GW7cgHOp+XOy/igk7/bxMGou/6UfKaEJoUZgbUSoiwRc+O8iTgxls4mHAh
	aVQs0Av+LtBs7aQeu44IvyY3W/PMw2UpnOZaun1Nx8wCi0+ykpcQmeeC2Ax8kzy7Asf2RtrZIEb
	eNcmwOCMTdnzxCi2tFV6vS2IUmYeB2oo6SlONIXIjgLux3QM7L/kRGXOlzvLEVe/rV1OjEa7G6X
	EGvWwFNp/ll7ESCz+dsk35chrMhfPZDh6wQUbx3+xKMCn4TxmVDKgBGZG8OALnkrsqo35m3y2cD
	2Jz9jkAnAZX9TMfeSDzu0km+qGJ9Ys+cozJhI6Bq4BtyMXSf3Bi+7F4QE8ee9nBxzXrPtLVmCDJ
	P6qjCAcAUz9LGLx2hTe6tyNk3XeE3x2K1Tz1THnn8OLVIVS4rgmuuDgyVkrzPcdJ31T4ehyr4A5
	4RLngDfAq+/G8Estv3/hXNZDPxk3ilNeeRvSuRyzVbc3W68eX3rLyFYOT960qstmT4zLbImbSPR
	Bdd9pjNkcSddlyIbLQUpgrpGx2gt1HatH29ZwHpFX/2296MbRCOruxSKxg8xdN1nTTcG/cOB+ME
	gKamjo0JGDLxWrQ==
X-Received: by 2002:a05:701a:6983:10b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1b75df6a91amr1802018c88.13.1797219044354;
        Sun, 13 Dec 2026 19:30:44 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm11315957c88.11.2026.12.13.19.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:43 -0800 (PST)
Date: Sun, 13 Dec 2026 19:30:42 -0800
Message-ID: <33d63567ffec9a60d59e5a9585f43267@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Henri Ommer <henri@ommer.net>
Cc: job@noorman.info,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] input: himax_hx83112b: Make reset optional
In-Reply-To: <20261201195456.12571-2-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net> <20261201195456.12571-2-henri@ommer.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Henri,

On Tue, Dec 01, 2026 at 08:54:54PM +0100, Henri Ommer wrote:
> Some versions of Himax touchscreen chips do not have a reset GPIO. In the downstream driver these chips are only reset for firmware flashes.
> Since firmware flashes aren't implemented in this driver, resets can be skipped.

Please wrap commit descriptions at 72 columns (here and in patch 2).

>
> Signed-off-by: Henri Ommer <henri@ommer.net>
> ---
>  drivers/input/touchscreen/himax_hx83112b.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
> index 345ece27fe74..d9d57ebf5123 100644
> --- a/drivers/input/touchscreen/himax_hx83112b.c
> +++ b/drivers/input/touchscreen/himax_hx83112b.c
> @@ -132,6 +132,13 @@ static int himax_bus_read(struct himax_ts_data *ts, u32 address, void *dst,
>  
>  static void himax_reset(struct himax_ts_data *ts)
>  {
> +	/* 
> +	 * TODO: Replace with software reset when firmware updates are
> +	 * 		 implemented.
> +	 */

Let's drop this TODO comment, it is not needed.

Thanks.

-- 
Dmitry
