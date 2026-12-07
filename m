Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653512;
	b=aXJWFBndBcaOF+XYuqEEVd/Qwt3wlsD251GSuym1ZPLPjz2qNxVvEu9gbAdneAdJht4P
	 9jPVaq0iu5MIerDCjcW215ueyxiSiPQ3vQrsstVGtLZjfbbzpWya+Qn/hqxV54mwB57WY
	 tfllTY01im/9zPkdOY2sTnvzzUFgxG8ebYQz8q98ceqt2SPN5ap/jdjRo7HdyEkG4GjQz
	 0VtYS+h/EuiQdktkFGiSABeGEFYyv1ZsiR53bf2y5tE/YaXVaf+ez/FnUqVhfo+Jip79v
	 PpUeaRoUnZo541C3/PY5mTLj8fe/Qdab5n5kz7IR+l013Bs5agpVk06FZX9yZHjtePg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
	b=YpYbvHgvD52sjBO+0LVcXnNF9EyWSCOM+qMb+aIf8pZ39Q+dBaZkS4INt9YPbMYVgDmN
	 z/X2cW5ws8z0GJ4ZXOYZ+vzVZ3HZk9qs5QW0v+05mpCVAqVC+ANewiSNcsMr/EulvMtAg
	 vj0uKjlSeI4dKXM0fAx13Wh/sf50ZBj/9p/Lv2cHcmRYSByE6rTg5784vQ3K9TYCo4wfW
	 C+Pk4FEPOzFHoVrX+rN61e/kvIuQyX2la75aaZkZfIGvVm6bEPVTvwVJYHJxiK7zX+B8O
	 eU4zVYblHZZuKTljhFc/qxTeWIA0sQC3ivhiuUMgQ/Y5lRE8bkLPdoUTxfowfUCw7TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQjwbLC+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31889606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31889606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQjwbLC+
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so29694207b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653511; cv=none;
        d=google.com; s=arc-20260327;
        b=W8eOdfREA4oNb6uZS+37igrUThx7I7Xz/yJ5jrJOlRWBTaMtnd47v1/mDyxGeO+1Xr
         rsZ63HRJIe8Ujx0W+uNHTPV9e0VDP4A28J7ZD+N8XzNZB457UHVWcdWaC/Lr4Xft9BaZ
         1dFzQ7yKVl8qjac9xHWAh63sHAI2h6bl6aBzTt7psUeyuCNxEiDRj1/iHzxf+vpOqJmG
         hTstZoI7X7zI2d306tZWItvk66v7YPf9UKxlwvNp4OiEI3KYxexe0Vg8BZVVeeztBmq6
         2s3k1Qe3HbqGVMw1l2SIJAOtX8UlwWZ/3uWBfmKnsyo/KZtIPgFkROZiBdRgfOV/Dhot
         mfeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
        fh=7abwDp35S2IZxMu9tWnRPTUksykAy/e2eBkjg78ts7g=;
        b=IX19vdZZ4Y39LvAc65uTHOUP9WHndD2M7lRHGkUCjqzZ0Cpha84EQjiFSWkZOILp/+
         OaFz15JcCvPf4CDqycHj8ureF9g3AoKZfq1AbJ+3R4m0qAguuSTpA0P0SLfOeFnnpuSN
         m/J07gs7V2wWUwlu8iJCMo/gTCsJq6VhWTWa+KFr9ob9NIdTvQRe/8YMe00pIj1RAzyD
         /4LEfyL9htOev8QMeqmO3OJEyqsfjB/bvQeiDVONFXy6E3iSJOGrhkSRqjogqduVpBkw
         1JqlTEiQRyYyIzBudKxq81K7s+lleACzlAwmeJxra8yPwCKv0PSG78JLaVL9aayM/3hJ
         gldg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653511; x=1797258311; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
        b=lQjwbLC+jNhxs/s0wzh8FNyX6mbH/zavLPRehlWFd3WtKyFKAf7UdVUG8+txW/tOxC
         +R0MX+6zRT/scyfJWwPCTap53/FoupupQVxkcDdT3ahWXr/sCC4e8OukWN2g7X4g0X7y
         9L7/a5GexbL64p8VFgZ2M8Rn9QXcNtoR7h8dpSUiqxurmenh2yaIGeppM8cGxZ/c5xY/
         0XO+eMObxMwC25MM+nPp7QzJV2t163bx6kElZ27h3VW3sT6S7bkfONThKa29oqm9bEIZ
         GKcUJECk7ZLnKGnPDaEPkCfh37E+oJ0IGQDzoAD7ulU9wYjYXZNvfbEEuEOk52wcUjb7
         TQvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653511; x=1797258311;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
        b=LovxuvKPO8NG9Hle8MAILH8pp9RzJOMuGd3gRqdUdtotYBT7MQpeMrAZOaXdqkgCYF
         /4b/GSx+DnYnw8/r67eu0Cebi+3CQMeT4urVWp3lmCmmbW08TxJcv4yDvjYcqbXj75fQ
         MInuoaWfILTRBqJTj/NTAgxn/4GFlSHkwclR678o2SXEsfWSOpBhO5hZukqyq84bCIL8
         uzfh8PCEzFIS3eu61exBhDHeER6wQCgsirK7I+8/A3501niNPXtHJzMWI5nTOWQS7Te2
         51awnkUzBBw26GWUcYdTMP4W02vqY3wZEFxnAR5/B+iAqr5X0gVdcOQke/ISyV0gZhtS
         Jp2A==
X-Gm-Message-State: AB4q+uEPq3WTEYGN1LSbrQMB6sYsu0EwXakLD/cv50KugnwPeoIHiKJk
	zLM8L1zZaILskVG4XzNi8EXwFycKJnAHFSjTarc5yhMvLgHBlhO00Aqw97rqQOT1H0e6R+msEwe
	V734ir3UZCbUXRKcgoHDsoWZYUUEmp64=
X-Gm-Gg: AZFdTZfjom+I6f3LNZklYqddMf+ugkd33FIExZvFH0yzPaABHU2/pOWhFtXwv0uyVwk
	wu8YwZYHzFYj+Dko0lAzfbZHncAzvh+8RJcAUcSh1ZB8Ap08okNtZrDaN0Uq7PsY7uNDSaE1o1b
	HSopvakO3Hy0gbwV/PQgsFivIspGZaLbuKR2Wp3vPiKxx7NHS76Fv+LS0OjSctA1J1M26XzQr/9
	LZyiwkVDkEy1bCAUCzLbV5N7aqG+zBh1dO0Cb2ziJDtt/sOnhQma8XkI8/3j/+HJm+nrE7NJssn
	GJvGZbmmTC49COTz6zCFUU8CIzFN/iPwToia0uRRZmDcoI4aNWJ61AWKMe3l4Htxc7hQaHf3Rh8
	nihHLAzgInaQyod4L4peT5+0n0q4FGtGfuQHI
X-Received: by 2002:a05:690c:6813:b0:8b4:d584:6165 with SMTP id
 00721157ae682-8b660636c4emr51405307b3.21.1796653511239; Mon, 07 Dec 2026
 06:25:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com> <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
 <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com> <2026120720-lend-circus-22be@gregkh>
In-Reply-To: <2026120720-lend-circus-22be@gregkh>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Mon, 7 Dec 2026 16:24:53 +0200
X-Gm-Features: Aa3M54oPBbRInAcekSvpzh12LcKPAvSIxw1Xa5Y2KTUHvXfGkUoa4kdS8qekgW8
Message-ID: <CAE5KA-MocHaNSRiaoQytC_6uW0SJZLw-45asObYmkERJ_vo8Pg@mail.gmail.com>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev, 
	parthiban.veerasooran@microchip.com, christian.gromm@microchip.com, 
	Dan Carpenter <dan.carpenter@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 14:26 +0200, Greg Kroah-Hartman wrote:
> Didn't Dan have comments on this? Why not address those?

On Thu, 5 Nov 2026 08:11:25 +0300, Dan Carpenter wrote:
> These line lengths are too long.
>
> Normally we would just say 0 on success and negative error codes on
> failure. Spelling them all out like this will be hard to keep in sync
> with the code.

Yes. Dan said the lines were too long and hard to keep in sync with
the code, so in v2 I shortened them to "0 on success, negative on
failure." where I had listed error codes.

v2: https://lore.kernel.org/linux-staging/20261105202110.1081296-1-albu.victor.m@gmail.com/

thanks,
Albu Victor-Marian
