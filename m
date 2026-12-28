Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448766;
	b=Fm9a3PqC7iVkjjSGZLC7Eds+bIKIbAbl/mIGpkCfIC7Ekn7TriupWtYYikkmerB1ls7c
	 HUa3LHFeypyHifzi/nSQ1Jwnn4U6vf9G07LM07nmT1RvnZVEM0Syn0k86PGqG77zK9jjY
	 Z3Ffweyy66fn+P5TsOQsFqayfqc7iM8Ct+/j0uo13vMtaw4tapBGUcl6/bt2RiC2l1+zj
	 DXy42t3IcDLQn5a4FRufAS+tpjco5GKKwyENcAFuZBKPTZy0UFnkMjrCeFHvijC2YFTV4
	 fW26LNxZ85m52Y59VjP9OJK5RsvAWeeSwCQbN8C5oXrnHG/AwvYxm2t0l7eoWLBH/vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
	b=bRq25XmXn9bw3lT/YCwE+tghdxRByohNn0BS7EMlkwjWuBwT6KzNPViKZqaxEr3GcU6z
	 W5inZetEc9p3zoZBPT+FC6ZhRzAYM/tFui5qm7hOix8GApQ2Vdc/WIUQ/InPyCLvXSTOG
	 1A0c+aAO12WB9QApOTRDvyWjwdpvu/3CktDDKh0WA2w6KwVLdtKZO0SApyv4PUOWObkJc
	 9DJeytjKGbgyIS9l+d2zGLzVAluPJPRVPRbCowiXDpVntQRPIFlEv1At7soLXRG80rua/
	 yBe/Ntutd9cD9OLVfBAMfPMnJjMVIm1QCxONKyv0KQ9dHNUied2jwD0lsz5gnN6meyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uMr0/r6p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9469D606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9469D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMr0/r6p
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b90f99dfb4so46315707b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448765; cv=none;
        d=google.com; s=arc-20260327;
        b=QFDfK9NDr/bQfNImLv+wUhN8sHCfh7MXjl4+eN1eAyxSRoChSGhF8JJs/jqiQzyyXX
         5uxqfeuGvWI242zweTTyeQ7c4WYh0ySt+Fz1X5sFVux9Abf81QA+EUiEP+4Jw6AvVlFr
         GjNKiLw287hVwVFfAT+sczsS/oRVc4IMSkKLL32qlNRo5nbFmiEyr6iiY3IxE1EsKDqa
         50MyPedmyZ6U7cL6Jt3iCywCEPgQvUNQ/jCmiD+mRBMXyIZ3G2t0BpLcwbJcfy+cpVlt
         RW4dktL7lU4p/S3BZtIK9Iw8BDnYyZ/dOnroVXd1EiRzGYc7sGVEWY2oRPH6kZNNLTWa
         63xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        fh=FBnfYBcNND5StYDS5wVyJSzaFNEuzXuoMTeU517noCs=;
        b=CmyWDfdQpJbSeqBCcsRzX1y8SmQ7H+PN9yme64G93RsjeF6Rps7JYxBD7TfK9x+l9K
         Yav9DlG/iiqosxEDKD24S2Pm75Rk2ii5Fud5DHBcEsAf7a6ZHQlb7F+IZbIO+XKx/2FR
         NgUGuJZJI/oUADyaD8wtuphXIY6sTGpOWb5OKPuUGMLhmeqcjMr8BuFWUwMI1Hel77Vy
         OmHq1p7RQXeeP/adVGtYpT4LXOqmEjtkxfkb4rC5/xEmw4jOczLGW4JQJgUM4A0EKTkG
         J0uptmgZGkER1mXw3qxwFAxYBaLE7C2mxodVg0rRQj5XQRD/8KS2YKmKzBAGAcxGyqGY
         7Jxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448765; x=1799053565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        b=uMr0/r6pWW9R1XioUQcEFew6HNlYxrNeaiA84jg4KwhfErt7s9pZ9hQyDM+oTYiQLf
         hAbI7N/hwsuk03HM/hLIZY2ydVPQPGfNGKSO7b1VBovkAVTM7Sasf+TaPxcnS2OY7Nfp
         wuygQfTPnS3EY4rhRnp4kkMsOzow9e6PTXFAc0sVH+5hMyIH96sAp/adOYr1xPT3XoAZ
         Zt14SUgqrVPwBLb1SOZkO9aOZMkeTyPadjHI2RWjTjUEi00yTD2dItnvuHBhJqNJkJxt
         Gej6U+Rqtmaa1FK0MrNyJ6Jxx3XSsTNAX4gouzbsV2nFfI0qq5OzhD3PPMOOmrgvdqsm
         8ksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448765; x=1799053565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        b=slDHOY+mBndX1NdsqsKqta/MnMioqm0CpmR3J7ZKmdyNbtE86CNNj1RpxmbvAG4CFC
         iajSQsHXNAYtndMrzzLdOi73AvwBAMXI6sbvzcbW+/TrpP9lv5dRHrwd7+fz0eRxku5O
         yjazlgoSI+Ntu6i7N7y1MX60KyJyNjUeXRGfsXDsCLnFx0tSHozY7abud61V1z71a9bc
         zFR85z4KTmd8WUb6xmo7yOh1IAqmSmbBLGNJBcI0qTQ7F3jvf6MlzN0dic83TNYUy1ji
         /MLbzZ9cVAvRQl2cUKxN+X1TkBQghZxDngnFO9NCstTjtrEkypXEw+mB97UNngFm/Mbs
         8yZg==
X-Forwarded-Encrypted: i=1; AL+hErHTB8uxro7LBB2ITlu/3FtbxjoHk0Z7y5mpzbab5oW10kVC3wYzbpTHHHyxpEv9lJN6CBaMr3JC7+k/ykc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvlAixdN2UqhOd6wo7gSzrrCE5BwWTgrJzx+gAhT7kAOWmqkqQ
	v2CYZ+QBnvCBL/kIq7tVVned1GBc9ZYZH5HbxapppbHxJvG381RDtm7VCsus32HrNs6fogQU6u0
	FnmD1bFedPx7dLASa97soeCCbBUckMGA=
X-Gm-Gg: AZFdTZchA96Pj7ByhI/D2dDdSp+m4G/1MxSFuS2jCPtrdBzUfKb2gT+eIxeD9Iz0OSy
	pp8OcP16ZFxA0Rpg0y0jRS6Aq6lZIw6Z22oUUZAC5GLDEMGjLU4tUlWFbV35hb24DidqOA1M6Ug
	zQutkOTR2DkMMbkZvKkzyE3grsAwd8J/OEDmqHHleSwxSlX+C0gxdcwf3BvY3khoQbTL4+iOvfc
	1mURh3r0rAEbjTMTZVnuTekahf4airTCyr9Q0p9RaOBEg+hS6wbiOFlNI1nOg6wXY0CtHKn0fbD
	88oh/qVVWuZPfCm76wuZFz5n3tz+LeofGjBVUrN2W4/s5e+yyJcEEyedFnal2ljLWLnFfFozsbO
	Huwz4N0FjL59FQKK8umTbZyHYz4BL+KEmdbfJDgk0fCHOawXoqbzAAw18dOc1/MdS6X0LE+7xGn
	LuMf0idePEW8dZhchmUNX+MgzRhtAYT29ZTgqP6uMkCO4BgDnbhD+obnP8Ma8oGKad3K7P7tAnb
	BhBsLE4+QsDHdyCVLJ/lFcb1vwRD8g9m/+qJqQeI7zSrRUVlAPWKdnQrm8ObAWR9ZZwEy6W/yrz
	6ooLlV5bOIvh8PIItA==
X-Received: by 2002:a05:690e:138f:b0:682:1ff3:3888 with SMTP id
 956f58d0204a3-6821ff33bd3mr3466392d50.42.1798448765623; Mon, 28 Dec 2026
 01:06:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
In-Reply-To: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:05:29 +0200
X-Gm-Features: Aa3M54pBzztHPYNCTCvQU6L9fVx05vJoZhKTIx8k8hTWNAsTbexvomHguOC3fTU
Message-ID: <CAHp75Vd70fCe2h4_MsFHmyBc=nNg_4-Ly+5i85bCg9FNOuALjw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] EDITME: cover title for kernel-fix-atomisp-remove-redumdamt-return
To: thedirtypanda001@gmail.com
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 4:28=E2=80=AFPM Jessica H=C3=B6ck via B4 Relay
<devnull+thedirtypanda001.gmail.com@kernel.org> wrote:
>

Obviously something went wrong with the cover letter (see Subject and
missing cover letter text).

> Signed-off-by: Jessica H=C3=B6ck <thedirtypanda001@gmail.com>

The below is fine to be put before the SoB tag as it is a cover letter.

> ---
> Changes in v2:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v1: https://patch.msgid.link/20261221-kernel-fix-atomisp-remove=
-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com
>
> To: Andy Shevchenko <andy@kernel.org>
> To: Hans de Goede <hansg@kernel.org>
> To: Mauro Carvalho Chehab <mchehab@kernel.org>
> To: Sakari Ailus <sakari.ailus@linux.intel.com>
> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: linux-media@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-staging@lists.linux.dev

--=20
With Best Regards,
Andy Shevchenko
