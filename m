Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849221;
	b=kjA+6UKO1us7xZ9TSZWf8PmHGaeSd+3QolnWWKNUtHuNlkFx9BJy0+8vYwrxhMVNOfj7
	 tMVS0sxoqN5HGtl7pg79Dxloj/xBa14nrKSh6Tf6ispcqfhN0yoP7TU/zhRaouWcQnjTy
	 f25wR9wemHI5x1HpaU24GNDJfj6XbVnoyWVAzCV4EJyOr+8G+3qweuEovB6xjxDO7pxR4
	 PnbZ5jvH35N6wLpw6X2osMsEqh1k0V4d2QZOcDq0EVIwHBQbQtfIZJFGuyjIY+UKZU6cJ
	 znuzZ1P+VUZw2HbTe+L6DOARZUctHm7MHJ5dZBQwvmz4yNB1IHVNdt3xVMbDS+si9fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
	b=sP8MG4Cq0urFtJAAdur/XGnd4iaKqTVB8uV7DwbLA+eMCBVqn5JvKegMdq0NRfkH2JWg
	 p6W6PRoyvlUVapptsqf0wwNYmVK6Zcw4rf69LFNUPbGAQtFYJDiB2JjkWlIHlakuX0m21
	 FPYeoAuje0AQgiOapiTUjCqf8CJ+wDyHQ6BkMhfgw8WtJyb7fqwpy0ZRzhfHKksCbQKRz
	 4lpWwj8Atdb/5ez9fPCoGXkNscH4i3meruKWYVglwJ6hdAx0ZwZkbPMUdHwbfHSNzWxf1
	 YrjkHGw8GOLzfufRg/LH+0D+4nl8sZTGlKHRXXm5pAbHgnSywiEBy7NjZdaJR8BOSHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx78GrbT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFB6606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFB6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sx78GrbT
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b54c019db4so210953a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849217; cv=none;
        d=google.com; s=arc-20260327;
        b=EG0kenoA2ayu4XNU+w8bw9xyfK28cM56SeRFuseCH1Kkl1MGgpfKEwQ+M9xojzgvNp
         FztuKekGRy0U1tl9FhRGCnhAFF+WssHELCDzmDVinlO/s0lVFHtAQkicGZPi+bZCGHq/
         hSmlZ3gfVjWAqbE40rNfgKrqa7gyOFERi7LVSaBbumD8EjP0M/bTE4G9iQCDFJFInGn5
         x48rAaFyaICHGWFEAhGH2o5sesHrSbGBz+PQ8l0omCfdnnT4Q3W9aiB0b4eQgOtpVko0
         qy7VQtup8fT8sW113r710FnuWjXTIBgV2pOkHOPqocysrw03y7jBxzMd8PF6T2TTWjHv
         EBWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
        fh=08BkozNIzFO6Xejq0LNWz3EijP3HyOZx+tuPiriAqtc=;
        b=kqyMLpOb+zukPb4dX5WPKJ6TkbRlyCSxeglSbFmfQmpWrk0M39oq8l3SFktSJNMSRx
         JCLgmP0YgaMCA35HHpUC6kFf73zkXZ67UNtC+XT7VkOGE32p26cpqpDO9ym5hUHQ7+9V
         kvNtRVqL1L0lQluxdRiAjXviXLhMoY6hnOTL6HS0P+hTYggiBS79UzofMXP8ik2FmZiF
         xvWMshQybQZsGXV+GdIcQ6GnXL9VXwlq5kNr93XTzBWbuONv48wYK1n5jcm8e93hOS6c
         kmyPAmQXIi8g6tHERz6qSEzER8QlH/q9RtReDQqUvMSqD2Fr9V0qaeFmzJAj3EZqumv9
         2IXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849217; x=1797454017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
        b=sx78GrbTJRXMNVoFetgtBdbMzeKXDOVd1mgxhyYiagVe5TRmRTJT1QhU8RerUEyqYW
         QcU5vtHH7QZqCdR6oqSNhVsZssnZ2hl1GERYkhcnwlGdRmD3FiuCCLuUK/QL/ybcHA4+
         x+td9l94ZuCR1p4kVXX1NvOSHAaMGp0Sd3APxY4eSPM22UDbeH5+F1H5I3pHkDAdFGeN
         283JoN70iFLr83KIDLR6NdoU5KQO2KCDz3xAB+PEbNa4LIl/+ITM5TBo6nNqZ0gqixMR
         1NxeL6bZUMuQ3u9hqsFIdaHV/u/Hi+O3rGmgR1MZ+/A0x6LhzuqLe0jOD821phQ9pW47
         Narw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849217; x=1797454017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H8WyOjCpzhGgNYcmXmdjXIdx/KWibYxuzoiXp8FCTiA=;
        b=aUYkpm1ekS6O/YbPuPZEmoVpj+NkWfpOfDaHNsEMY6sD6E7Vs42xPzLyS9aLI+8YBy
         4yIcpJPvbsWvwCKczRMxvscLevmJWtj7GruwGuOk2jdB3bfWjucKPxXcWFgcEkfQPDV6
         fb5Y0HmT5Yw1xrtSeLA13CGi6+/9H7WondqSi6Mq7e1iJSYRAPGgSKJSQtcLyI2futR9
         r90t6O/e0NtUNbtCrW9YNghUg5UuLhtd4qktuOdlzfU8FAIJmAiIiLLneO00YX7Ca0xd
         v3IAAttQx5NxfcmCpu07zCPokh2TSMjf46bdVlCZaIKk2F1Az1qnPYuTx0fdu5XdSe8n
         wx7w==
X-Forwarded-Encrypted: i=1; AL+hErF0mk+nao8AfEA2JDw5S3vXTKYmVlaGJwYKgFdbuiCbN9athlUGQLGwFUB1qt26nvbr4QR4Q2qmwR07pck=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQFTY9RnF4lDuEGwSg8O/zr0vpMEvy0n/NSkBZK0exmc4GTOt4
	biokv62lECEKZPpLX670kcZ/EUOE5DAI0c+mL1j8xTNzznyeQPLF1sqHGImQoRk3wDWBgmjwEGi
	7juBZJh0i3EN1bSgaVah0kj1CnRWZS+w=
X-Gm-Gg: AZFdTZdhuO5paeNlI5YNNrvBJxrD30CAJnTjKBoRLTgb6A5MpLMQZM+Rf+GBupC2OS9
	/TWw0FHE26smK5mDXP7p51sQi8U3nFGrCExT9iCrkwJKLZ0j0K2oh4Za5T1vxS6R+Kv+4egSpAq
	PQAgesIfqOVK9xYaI5nR29v8NSpbhCsxJXrAokn84xzGYriPPP9LDL8sGRulhEwnDyda2uEZYcg
	kRunC+yozyOBPszlA9drz94nO1pdhjsU7BhAPpFIt6HSQQhAciuAo0imBw15cnq4E4firb+4RtJ
	4kvCRZ26zsn5+EemzTFgFcPZRTDB9YxTn5lGKHgIwfuR3Sg6CkD6u/QgUc+55qfWrzVFGyNvTfv
	wmfKEyM5wf7cPfYhq3afI5debXwvCS2uk8bsmD0eFy0N+NqFoexVrwz/kNPf86CSvoX3f1lQ=
X-Received: by 2002:a17:906:e218:b0:c55:738e:ef08 with SMTP id
 a640c23a62f3a-c559e9de82emr203607666b.0.1796849217090; Wed, 09 Dec 2026
 12:46:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260721-ti-extcon-palmas-v1-1-cd4071f0b9d9@gmail.com> <178464282938.3584237.7639159420132002251.robh@kernel.org>
In-Reply-To: <178464282938.3584237.7639159420132002251.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:16:44 +0530
X-Gm-Features: Aa3M54o_JXdfbRBqRp6m1mGYJWZX3i13w38pQAi8nFELcWBsJ-G2aghBQLRK2kc
Message-ID: <CAOWyW_5BDYS98w7FdJ7UyYV1jPmN94Pe5rT6HDBf1mt-a8s3dA@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: extcon: ti,extcon-palmas: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, m-chawdhry@ti.com, devicetree@vger.kernel.org, 
	MyungJoo Ham <myungjoo.ham@samsung.com>, Conor Dooley <conor+dt@kernel.org>, 
	Roger Quadros <rogerq@ti.com>, linux-kernel@vger.kernel.org, daniel.baluta@gmail.com, 
	simona.toaca@nxp.com, goledhruva@gmail.com, 
	Chanwoo Choi <cw00.choi@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Jul 21, 2026 at 7:37=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Tue, 21 Jul 2026 01:51:39 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments Palmas USB Comparator from legacy text to DT
> > schema.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> >  .../devicetree/bindings/extcon/extcon-palmas.txt   | 22 -------
> >  .../bindings/extcon/ti,extcon-palmas.yaml          | 74 ++++++++++++++=
++++++++
> >  2 files changed, 74 insertions(+), 22 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

Thanks,
bhargav
