Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144991;
	b=r8nN/NNDAlehy0LKsOj2wQ8UqL4/eGT9bBLW+SW31hZfLUe6cb2ytz4IRCIC3xUvbMBW
	 Ie5kRUymhutofoXaYu1R0HfKvw9HwY0E6zBz1bNG1QH6EHj1jxUVyoJXcGkByxSa1kN5U
	 SM5pdf6uYlAkDLW6DDDk35CUW6P5zfo+M3QN34wCmbC2GYBi9TwHACP7a8bg6uCQ4tPiM
	 LAR3eP030B1prLSwSK2ebtCri6U86DIF0LYP0R5y4IXxi/1p73PFxJBN7lZKA3NnEdrN6
	 05Ilwxa4OgxVoxx/6JaiRzIDc4mGvJubh4jv8MNGUWuqL2XvJAZsgosKNMkLedGKmvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
	b=v5ke3s0edqEYBtnF/CbDBrhvkGGG/BgjrCfrWXb677tvXIZpiOsis34AMpoRdoEhAWKf
	 5AjNlN1gaPsE97g5ijh1i1e9B8DCawucGXzkaeP7DdRolSJFj8sq7fmWsu48DXAyn9GaT
	 6DAQikbkerLcl+40vcTvlvk2GWIJ4el0Ji+5pKYSrDpAxO0+clTBe5mGrsE+u2IBUHR0q
	 g9CdtpdNPaXq9sI2HeZzVKgTudIexy4V2sh8GbomTDyGrA+XEd1jp7DDTUo0jrOU0ByOb
	 aH4s9OdNQCuE3VFANcb2CeVu8rs0xxRu+a2Sl+JNMkwqWZ3e1zGln4vXPhek48hSedA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA73606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA73606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c335ff461aso2695147e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144989; cv=none;
        d=google.com; s=arc-20260327;
        b=OZsorRqB1CAcVOd9cfKd1qJw5knIwKg0dA4lkvwoFj5uL8KdpKN9shbLYRewlj1/Pc
         I13bGb9gEOL/bVdpv3Xn1KwL6m/FPaYAEndvUii1oQdOld/qa+vC66EBKuBG8Gvshjoe
         7R5fn0zR4fA1FRLKkNdjgzfxOBfM8g82e/JQbU7z38h8/HkRrLoLcc+a87GWPj2tYZfe
         SyaEo5IHMNzqbdpDmjwk96kEvy4BG4y1Hlp1lnC0PgOpKFnPQeqg1e6NqpQuQwIMkUYw
         fIZmvF37LHma8qVheNNTLsi/F3kqbPviEDD2Hlw9ZclYfNczCZS40aoqaprvDdsfPnpv
         rvzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        fh=egLsdB3e73JhaBUQKZr/bIqeqlIa3OJ1okDOIuz0nfw=;
        b=Za++hBB8vVSJLOMiczhqJfZAip9GaITHGlgABzJWXFdArBo7HQmGLmpizG9eu4ASqB
         oOKEgYnmAnZWBoCUN1ALkc5D/UI72/zRpiMREfvtOwbl5NlnISH2HlOjuSQQ62pztpAb
         zgQtBDsAW/cQ4xSwNSBmUKAksVXDfXo+QE8kywYiLwoG1fn4FV4WocHnTTf2lIEnxSw7
         aNWhqSUJ+oTIj9nLlmUME/4rU5OMFlC/iF0VRE0zR54toHd7BEftv2TR8okPXV2D3DJR
         2ezQEgWzlU+KGqi10U5QVM/gNY30c672OA/HMW4fCXuxzk3+GRQdA/OFRaixgBiq6mYL
         UEkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144989; x=1796749789; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=V2NoJ2blKFCgnidm1NAmp1qI9vC9ohy+sy8SzCov3aZ0eq44NpOnuclimRUEo/krnU
         oeGrkGIjHc9MRPPwEIsMdCfit/WTaTk8ryuO6Jquwn5scdYK14uWyt4SUecs8yU2NY2e
         yx3PV7fsPr9fyIPcL12XkvwQ07abNA9ppP+/xPli/eWQTShSEGmFewkbFyt7cMIGogtT
         Pc917o2piUoyqPtg5gc0BGPcNQ5xaRk7KVRVkjICHGffkMtmcnbW+p3K404Smqnj6XYM
         9MjW5AOE797f8mDusP99bZRkdGhNCiUS6JWHb7s+5i2GP35A3e8yAI19GUui/EXvT8xN
         ixJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144989; x=1796749789;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=Jf8dJRursUNQnrKEJ1erp9U8jLHRQ3Gn73bunTTSnseiY2TFnK8vTb3dxtcUwS2YJ9
         I9bOeW4w/2AKj6ZR6ZzUvuyj5RCwEPG1DQISSE3Kh0pDL5z6z7QcEwp/6J7Y3rTzBLCE
         /izZPMhaN3D2sdlQwgdaofkTDcuYKQSGK1tFh5R2cuFDmNa1hq00EgRlcGtXpUBRi6v7
         VtTRSi/a1deu0jGmaeZOdxU4cty1fBPhe4T5JhhIuqGuOWKqnHDzHewggorv7m0lDQZS
         BdrsfC+efKt2CBjgWaqF96VcqH8NgyHdy3yTqq8RFVFdm6MAYsp07ET1M2d8bRQY6ZuB
         x6ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHkIpQu15IrttruglEvZ7Y2eWKsT6ZCt1kI54J5JslXqxfo3W173kpE09242vYK2PA2nd9ZF6jpWqrxpJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rYdXMxWkVMDPJeJljdBHajJP+xLPughC+euD6DE1W5tSdL+1X
	9ScuYMSQnG/mPF5B1Pwn+aqA5hOY9Tp3iL5Go5MyIShsRr6/nWgIHTvqq0lB3/Y+tnQJQNetLAb
	DHRWGy5pHHMG3tr0/pT9IQW0ETdtkM2M=
X-Gm-Gg: AZFdTZfxWH7zZ2ThmET3sM7TEkLMoYp6yL+8jA2WhsqrySqGrFgylL9SAqUS2iVMLxh
	xRZAG5pFixl5eR77ks5bVoiU5XRxEQUpF7Vtki5ckntVfllaF22Y/sIjY6RGzJiOWA8x2qilzWy
	UMBmFo9QluW9iSVOONLPlhAWHa1n4OyzIR9IGrQxYcEPSW7LOetHG41cbYEtjxxcqQDe9mMgvK1
	pjy1e1PfcYMsaYZRXVhmqGYZt48xZTbnaW6elHy9wxTGbc+/fB5ASh5zR99SX8PJPvmWRJkbQQi
	65yzBEysUVmmb5TxZoVOJKwMzXn570gRGnxJM9oW8yZxT5pyqHfVnzBXr4kcyuXraprLEMfALAB
	oparlRSZv7ll1MpfDOlv3avechS9HSX4LM7B8
X-Received: by 2002:a05:6512:3054:b0:5c3:4bd9:3910 with SMTP id
 2adb3069b0e04-5c34bd939c7mr3191831e87.44.1796144988778; Tue, 01 Dec 2026
 09:09:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
In-Reply-To: <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Wed, 2 Dec 2026 00:09:36 +0700
X-Gm-Features: Aa3M54ou8Jekbr048mk-L1KbZkRTYM1R8WaIZBEMfwKN1Wzl1ieFrKImazr32ek
Message-ID: <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:
>
> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
> >  create mode 100644 drivers/iio/position/as5600.rs
> >  create mode 100644 rust/kernel/iio.rs
>
> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> Would be good for you to get Cc'd on Rust related stuff for IIO.

Hi Joshua,

That sounds interesting, and I am available to maintain the Rust IIO
abstractions and the AS5600 driver, though I am not sure where to add
them in MAINTAINERS.

What do the other IIO maintainers think? Maybe they could give some
guidance on whether these entries should go under the existing IIO entry
or a separate [RUST] section, and whether I should list myself as M: or
R:.

I've also Cc'd you on v8.

Thanks,
Coirul

> Kind regards,
> Joshua Crofts
>
