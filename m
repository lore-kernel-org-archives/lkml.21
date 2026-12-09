Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848975;
	b=DAKfCvOex9tEDDufTUQ25dKrgqmFYRyAxQ+WFg4g3qE7f6kGuh91XBn0C2+c8P4z4jWF
	 JXjW5kfbszpvQb2sdg/YdQnER2fyOhS0Bw/3/0N8RdTZL4TwiN8sepkLRNpNu6voxr7ZB
	 Gn8HHSpNk44uEktD7AfTedtxW7j8bZRIOtFgJwXIRmXiQ8opREaesehzVqwBZFGh8Vrqy
	 bzkxtc1t74q7N6kaeUHQ2NZAYC0uLUMv0szB3gnsikHsJiVm7Dpil1yMJGjtvMOu8ZfNe
	 ZpWtkL+cKJlwnc8RgSpf2fxe1wo4PmmiLJPgSFVQF3o9fh3n8Bs/kHCq8P0sKRaAH3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
	b=PYBOGpMZcGKa+gtonxfEYgfzKyjsnk0iCMFlOEj0leAhZN9uDrwM1mww3dB+ckhkh9OG
	 SZ4c5/KiSkt3ZUn1ms1m6OGPFRWF/peBmkbagl2h/1tAi4+fisS51j7XHRBZipzFkP8FD
	 rI3DfbyXV5hU6bLfIN895y5hYJ6ol/3zLkDXjr3+qxuwMxCBxEOUof4+IacO3xMi4Ps3M
	 7KjigdEdXvXoSvJEkv9ffe0deaa87tVL/SCZB7F2Qw5LThcGtfEiwzjZop0u/nmR+HetJ
	 DfR0eQzUGjN7s5mXTYXue7tXFtq6eCOlnGQMZTg4nyQoRyn46om1giMyLXLxiLniRTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9ttLFmL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F91606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9ttLFmL
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c524ceb14ddso16226466b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848974; cv=none;
        d=google.com; s=arc-20260327;
        b=LdhMpdj3k9j+OzMmVhJ1l+y54feIassqgbE8oWRFRa3yQdh3kCOwCWNjxhxXXvFKC+
         LDt+zfUAjdj1WP8joJfRokDbg/akLj5qkcqTxAYK0hbmES2fffBpCOYaK26TPFCmu3o1
         /VTcPZsMDoTxHp+6DfZrXIVzY+RrV5vIY3x9Gc/pLMIUKp4g/2vsoahudNyfb77oTxHi
         M2JDtOvBu8gzLDXzVTyN7UFIB9yd51PUGBZjnP5ROlDKSQEdlLRO91CJL4vutr3CMhTO
         t5Lrb3MwNmWlq6bRaaKfnteDHsnh1YWpoDjXX2ZyeNHKNZO4zYAe3jSolFqagj1lb6Or
         SfUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        fh=toa6exOTL58q7jqYZPhN46tlBmQqx5N8bpAUq6X3r7w=;
        b=WpA8ubBAeXbcku2MZCF2oQD0x67DLzSLpFXBRZcxOBgoW2bdao7gt0s/PF0i1FhER/
         vpwjsE2zb7pyY3dENE3Kn7YhISB0qwAeTDOV40tGEwED5gPGPKn/vsDCmOC77Qrgby6+
         ICcCYkuhIKWkpPXE4aahAv3UM63nRHZtPAIpg6QmxX3VSBaW4CK56m4vVl2YxpZh3ayA
         KZzyMBh7nvZI9jN8ntoxJt9SGU5qIRx2ghjARjYlbYLDSAAm3VtxtfanLK5E/p9FIONp
         WM1v/GP4aLEFT1wZpIfOlXk7IhZ8Qr1pIudKhpdoYUz6sGuQn7tPhC5+qcUpozLupu8T
         rHqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848974; x=1797453774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        b=R9ttLFmLoai7wBeJtdm5ej25On6i4HkgG5mJYU5cr7ItfxVkM7EKV2xKIhG/JTa3gJ
         TE01eNnWI1Z78nqmzOBoG97RhPwIYt46anQF0J0S++QkFj091ZeVWewpHzeWA2t2zQss
         Cb/NEeKGathbyMvAs/8Y6BTgmrXj5vFvmkzhPYcRC9QI/gyKgDxvMcI8ckWqvZi5vJQv
         9yxKnP7ssj6gbfZO3RpCy/95tN6SSTHkZsl3HwL5oK/wNQ48ZkhmhTaSHeCFCUmpBGo/
         /Njhz4hn3DYsvxkf36LqfTe066NJNuFDuY2ElK1a5/BviMCKNuaaxWvrNqbDrOODPX8y
         OyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848974; x=1797453774;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sC/3venxQPm2w6ZGWLQ0aRsIt5Q8bH/0F+HvRZJW6CY=;
        b=me8rM3FYyveRvT0eOX8MoTTIEd2Z2+B8szJ9WnjRq4nhGtSFillGxjL9hdwvBZIkWx
         XIPF1g96Vi5Sps/MJW40qP16VIoP1WFp5eXctHGzGVcddHP4bBAOmTyrYoD9sW2UCWMb
         J28q4LOemdyejZSJBI2rNtGBGbXBJqld+4FzRqIbKVH1Hwpta6UngqQPyOuYwrat0inF
         9IwGb1AfXiRjqn17omIMeHV227wWnTZXrnPn/TJWoyO0DhWCcccnkdxfS9xxNLodRax+
         bVQ1W+ipmj5zf5NBK/qGP3XnDmPBup2GZFfgvMJsnOeHws43DV4K1IZ30T4/m9uYzrWU
         HkRg==
X-Forwarded-Encrypted: i=1; AL+hErF5y4PPmMlabpRvhj9AcYNMeUq1nzSTfVE4HIAl9VYr9qLUCKDzE/2MGRCLNUGT+sawEkFBulNCWC31ygs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TVSQhTWnwixhAQcRnhvFxgEy4lLsXgype2ZtGTA9oOuFn/6dk
	eP1zQcyh22WaPssf4O2Oy+kTD4uftM+cpMjWuS/hWY+XNlHlgydMJbyw2Hskoh9Ep8Bt/eWNye5
	+4/3gfQyk75VlDIaoet1V3T6VQ28Zv4GnMtAw
X-Gm-Gg: AZFdTZceHvCsyhDO/QZhz4L1Rw/68M+QsK/0RCHiAqazV6E2xcTja0gtaQ+1XurTJi4
	YE+B/HKH2TfbcbHY5e4kdlniKEDE5ICDov41rWPb7OCD2gxYmdIUEsWiQpK+cVtwTbL+u37xIpN
	VIng3iTDkrGCYa1f/Rf+Uz2eYHHGtgezrcOEyqJ3Bv3+TwB4rFOrL6HvE6Vv2rpTwAOW+XxMVmd
	ods5p1L38lsploWCwdY1mMAg9Ci5DhqmOq+8O4MUgWE9nD0YKo/reoaCGENk1/2Qfe03fBpPHaX
	x7UMdz7dquSxCVfgfcIrJRVjHIKpe5Nvw4pE4IrFEdSaHZwFx5Qzaoto0CzhJBqrCwunN8Tva1j
	I4HUT89gDajxDfXf56htzrqRmVijmgyir4GfePgL1I8IAK29FgyjSOdXH0rsL4QVicezoCmM=
X-Received: by 2002:a17:906:f856:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c5596c632f4mr269800866b.1.1796848973604; Wed, 09 Dec 2026
 12:42:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-ti-keystone-rproc-v2-1-7fac1d72f4b3@gmail.com> <179449169755.340135.1858110679427620923.robh@kernel.org>
In-Reply-To: <179449169755.340135.1858110679427620923.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:12:42 +0530
X-Gm-Features: Aa3M54qSNNyi0UoYAX8-3GMCctADttQ-Awwxul1LC8GPrsYQpSuelXcKyz7I-PM
Message-ID: <CAOWyW_6RNmsF5=-WosGB=dUKRpmwn0pKOLgFzJkYUXQwRODWtQ@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: ti,keystone-rproc: Convert to
 DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: devicetree@vger.kernel.org, m-chawdhry@ti.com, 
	linux-remoteproc@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, simona.toaca@nxp.com, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Suman Anna <s-anna@ti.com>, daniel.baluta@gmail.com, goledhruva@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 7:25=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Thu, 29 Oct 2026 04:47:18 +0530, Bhargav Joshi wrote:
> > Convert TI Keystone DSP remoteproc binding from legacy text format to D=
T
> > schema. No functional changes are introduced during conversion.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> > Changes in v2:
> > - Removed unnecessary refferences.
> > - Rebased to latest mainline.
> > - Link to v1: https://lore.kernel.org/r/20261006-ti-keystone-rproc-v1-1=
-41f7f078b44e@gmail.com
> > ---
> >  .../bindings/remoteproc/ti,keystone-rproc.txt      | 182 -------------=
--------
> >  .../bindings/remoteproc/ti,keystone-rproc.yaml     | 126 +++++++++++++=
+
> >  2 files changed, 126 insertions(+), 182 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
Hi,
Gentle ping on this patch, Rob has already reviewed the patch. I just wante=
d to
check if this is good to merge.

thanks,
bhargav
