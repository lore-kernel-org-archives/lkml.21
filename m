Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234262;
	b=DChdU22igO9opQM6VBbVg5lSFd2XCS24xmM5l5Gj2VM2m2q3Pmh6bR2aP7T6KzdTs+y0
	 ML/bVlz4ixFNTUnjjKABGyQ+Pzw4G9076LBgJVX7ibMepQsbL4zWcQKIsUwvvNLAMqToE
	 cV9+kVZLPZWWtZgZRuUqPU5w+NPxMq/aYEh174kaHRJoLKTo4SDHdp/S/4Z5Jd9OnJRg4
	 SemWxfy7G+vkKlwtYH/PDW0R5QOVrH33j14TwjByA4riaHKO1VvurzjUZDg6ka37Y2nwI
	 flAqd3WLoGGrWV+mNWV/k8h0PT3/2MPo+elyGaHvUGar3vZl2tBtyij5/2aOnlHHwYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
	b=D/fYL4F2wBUFxwfJuFzIXg1et9G5pORdO/PAL2VaEEFdTqAXtmNKtO/AlAR5U6limU8h
	 skB6NXMtqwPPqQjxQksb9cYu1DZkjd1jIrkhFqkGIqmd2xz0qEUmMMwF3sLXTnk9I43Ya
	 I94Vg0qq+vhOEDdV/51ZnrFigsfG357OMpWSw+rhoLvZXn+FHWXHb0qHgvaDspwAaFczQ
	 ZUe9dgcHp4GIKq9eQZO4ueBK+u2ppVkqRTMEfsIBBjvuYrC4QAQ0BPHpdQs/G3dLLR4iF
	 OhIMPsHRT06DSQGRfai7HO8ifYXp+1BILOq4EESD8EK8hyN/JQQJ72rnZG4oRaaUFjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+200tjy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3C9606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+200tjy
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4cc793704so109417497b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234261; cv=none;
        d=google.com; s=arc-20260327;
        b=jS10eZi2CJDtNekAsjmvrAIJXyoHlerGGiP6mGpUijQDhqbPQdeHdjUcUcAPO3RvX9
         VNrA4EPxHVSH1FxIDA1xefUgVLIdX04ow7vRDguiYXtc/CbgbHWO+lryZXYh9vs8+HTM
         MMf5cvGv+MJCIlWNYfryOABWlqE3DQNuqU8MLwF4PLcaZ7K4ax4rw0oEAxVHRTFHiA85
         Qu5Tbg3DZf1ybSuqWDYDJe8ne3P9h9dZPYp0HtiAVq7+UcBPrhPggsnHWe32N7Jsw43Q
         nmc6jaD1vsRaWDBxN7n5COLc354pMO3kfEzrwO/+EnjnEb1rutUTs1YRuYMKndh7Y6yT
         NzYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
        fh=LLstnCXXe71adEtaOWJa5uIK5eGq7qNUswlKk6Ap5aI=;
        b=rKhDKosAD1ObQUeTJwWYgKZfxqX1Lm12F0c8V0YvhzcT3le9GH5hbsU3xEAqYBVeQ1
         0FWP8HYEYYmfI1qLh2keeUYD28lzwf6lrpqBc9kNNzno9eVz5Li+XVEi6fSTlmkglhRp
         g+eREq4lgpXxY9lK4BCNXEQfcd4YizZgN9XSiAJPUYt5pEnfq5BJBMvtUSfR2K7cRzf+
         74g2nYSy1OCoXBtGjBIn70p6VM2UIZ+hkAxDDDstdt580Q7Dmpzi1AMNolB4GmhwplDI
         HBveRxaogKSpAsjVO4IOqhK5QgxcpoG3R0HEkfpayoLgvq1rGupCOrHZy+/HSpXjMFqJ
         HsrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234261; x=1796839061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
        b=d+200tjy54aArg8KRFgcbQsSiyKEopPmBS+T6EQiSFr9ljMJuTXEJ45WDomK0BKXu7
         IBZzk392ZbRHipYKuRBJP3roeHsfyb89q6UAOyKrdvSH3qA7gGMA1QaXcTbOIz1o8b0B
         Af6+3qtrtGjtXVgktljM22MdcW6YULG0d7EN6Qf9chh4rEidbJKAp/GmYQzKrxAjwu8X
         xL3FICKtDJ+BggNMYzt3AIIBuoPHyH1o8uyNTBKha57Tr8xkDIzBdlyBOX+4Qo/+peQ6
         zyrKe8sU8B2bl6EoosP6PwRaKb9V1CJpHwCXhK8ULP/QY7iTVe53mN9yXT3+4QkkcJZx
         t6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234261; x=1796839061;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
        b=2VW5Gu7dvBslZfpYRdYZAAXuC0/BK9vqHui7jBs316UsHHYRxjSB58LVIW/i09dLHB
         mYtYKucibHJoCFmAlZrwOxXzBoUAYfMDszhi5UFjiYkhFV1ma7sQYtHya+3mn2YdIn6R
         jO8heuYAB4epTjODUliH0XgezS+YYyWlHl1exZo9xdZ0ZNaVA6/yMCWB4tImMKbF5J2I
         mSM7yg8ECivX4Zn3AmQYcfWsE0/XfaDdHqBUXVxxf4p0QnEt/eB8u0W+Rj70dMwRis71
         /i4W5f/GedEUivmRFLe6hsEXorEB49hxWaNGHiJnaGB5a9pBQzD7lk5Ulw8fLj00VNIf
         0NZQ==
X-Forwarded-Encrypted: i=1; AL+hErElLfcdZygh+GHw6i0uGsKOWtVzJ7271f5+nDU1CXcSVqQKGznjUwlRspFoIKtRx815sq14RmXDqYfgIVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z84x0BkW4o/FTCeBPEY7fI/PFuob79qdnyf3EcJ3yoGLUS3LrxS
	iLvSd7TE7CZAw75C41R5AcOVgUFBnQYi63N9r41Whya/+FTEX4wQXIr5jn0I7G47YXR57rFq0T9
	w2JBQ9SuyIEBhbKgGf8EdFfj/epgRLjq2xwzH
X-Gm-Gg: AZFdTZdE3lzHv+oih2Trv4yt3kUig/u4kPXOcA58h6jv8cUZse9LxSHJ5zZHBRlvX6H
	WGX/OlkUPYLQw0R8kpgzBUODDgcSGY3cEtIFWKUziowvLhyIgHrqF4bfA7rIZJ0/yXfgVU6LNXE
	XuleTzJpKowRP4wkgdvHrFAibo9mai0wQoTaHEnKVH+aypt/QEyLlZeirGTcsmf6FlHCBkCIaK1
	r7U66YqbTkN3KWkRb1APBWfqikEdbjVsVZGygXMFiG2Yfnbz29uSKs7R6AdNutIwaNEUQCdGZcW
	5Lr9aPYfNvS189ZklLbNSbYqCgDIKvIU/TvOG84P30p6UAo71gQJZg+vafNZKzWILAJk2JHOMXR
	ff4aFtfPmRS/nOdSN3kSy0a3EULjtXzGVQa6G2w==
X-Received: by 2002:a05:690c:6986:b0:8b1:55ea:c6cf with SMTP id
 00721157ae682-8b5204eb99emr168026287b3.52.1796234261346; Wed, 02 Dec 2026
 09:57:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124095408.3842986-1-congnt264@gmail.com> <20261202140423.GC43081@kernel.org>
In-Reply-To: <20261202140423.GC43081@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Thu, 3 Dec 2026 00:57:30 +0700
X-Gm-Features: Aa3M54pSRH3IBe3w7n6Y7afZZlu8OHKEls9yFNDt3yefbONVhmCwuPxJ3CI6CxE
Message-ID: <CAJpJ=Gv7SPJyevNQWVnAss4BpmvOjutX2n926qxKAvPAYsq3SQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] leds: flash: qcom-flash: fix the v4l2 flash release loops
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:04=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Tue, 24 Nov 2026, Cong Nguyen wrote:
>
> > qcom_flash_v4l2_init() stores each LED's v4l2_flash in
> > v4l2_flash[leds_count], and probe increments leds_count after each LED.
> > So the valid entries are 0..leds_count - 1.
> >
> > The release loops in the probe error path and in remove() start one pas=
t
> > the last stored entry and never reach index 0:
> >
> >       while (v4l2_flash[leds_count] && leds_count)
> >               v4l2_flash_release(v4l2_flash[leds_count--]);
> >
> > After a successful probe of N LEDs, remove() reads index N of an array
> > with N entries. When probe fails, that entry is NULL, so nothing is
> > released.
> >
> > Release the entries from leds_count - 1 down to 0 instead.
> > v4l2_flash_release() ignores NULL.
> >
> > This issue was found by auditing the driver with an LLM coding assistan=
t.
> >
> > Fixes: 96a2e242a5dc ("leds: flash: Add driver to support flash LED modu=
le in QCOM PMICs")
> > Signed-off-by: Cong Nguyen <congnt264@gmail.com>
>
> Set does not apply - please rebase onto -next and submit a [RESEND].

Hi Lee, thanks. Both patches are already fixed in for-leds-next by
75565a889829 ("leds: flash:
leds-qcom-flash: Release all V4L2 flash devices"), so please drop the
series. Sorry for the noise.
>
> --
> Lee Jones
