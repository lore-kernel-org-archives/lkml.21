Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580965;
	b=3Sx0Vi0ynkgCzWxQTVgD/57D8z1Wb+Mv8tte374TB+OHNeQcUC54UUvMdRvcxRlCeppC
	 eosXbtBNOAcgAuB75nIJEaErYcWz1GedrBXBRZIr8aC+FT5LgR+l/NcUTh1aMwGXyZaEW
	 HECRr2Gli6av9fylbv8i8wdtdtrjVwI073vdRHSm7mbLk74w+aCUNsw+7XRzK3YE9Avx7
	 h3SvU7uOHYJ9Ln2HEIKy53Y8JCBXWSkDXHJMh1O4lVbOpvKm9bTXHPT62TvwO6k9KTCBV
	 L111OwFJYq/+26igMlEIH8pEFq4nlZ5vz3G3XpGN2rZvK1yu4f78xAxHnf5iV6vMmog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
	b=Acns4b/4nXna3h19XmvCDciaA0pZQznSWofMwE07dVRfwknBNl8wbFCIo38AGd/V8Ajc
	 mzPsc8jtpSG45G76aSNe/EjvF/XZbGQlN2hfxmFF0+VA5ipRt2/cbjP214ISWvyoFs8+S
	 tBEfw6yF70X8/vrNa0qE4iNCnFy5m5as4acBlQI3mi1MOTaNSoniD+V5fVf07wgcbugFW
	 0fuReCpbSsYSOVvFQm+Jn0NXutRoClZnTrHPZq9lF58UKHGjkXnsTgIcr57uBqYn4nukQ
	 KMxT4C6Ad9GZBgdeiJo6Fl3ctnQ8Eb7zuT3VdlN8Ra6Y/ly/MtGR56kX3xkFPQBHTrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YavJU2Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD72606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD72606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YavJU2Os
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1239618e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:02:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580963; cv=none;
        d=google.com; s=arc-20260327;
        b=FLxyaZlP18OFJP4Vz8ocoz484+MK8BSupZP+w4azBoLhiLsJQ1RI0H6GB1hyzLiuxt
         sHQdedNs7qXWW7ZDr6ZXOdCp7WNpoJ1a9Idwg92UkouydwlHBOCK2UQPFE9K2l5CjU+w
         5ItnoYvU77eP+JpdchbOcZwMp5dWys8P+GciQk2PHY4q7qSdlJgsI6SZhT3OcPseRkCo
         6iinNTIgHm5cZ982jISLHm+0q5AaWsz15V+UThPVZ8xV0eTVGQem95VXIwpga1I04Ut0
         lP5KrPocUgCCVGlVgYrqyLxnFsWXEcTa7OG+wyr+hAGfQwFFWGT7yFmgPIVcv65m30bY
         gjbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        fh=nxee+KI7oRRmcNjUqzZ700cCD5GYVfQj6zUKohRfLpY=;
        b=fYKPQNixGzu56t04WJcSmt3LuAiwuMkTOCSnAfuked3x62n6C6xtkfh5o2MUhmsmyI
         fhvPUeIaena8Rfy0LnB0jGMsxnupJZibLQusw4SpBC2oSCnm/a5HX+/3LaG9ATdzHdSQ
         TGM1U2dw0X4uRJn/TWlC6hvz8qDQ/KhzA7irKDHeo3PmfaxPYPP1UTs+X05MxZhhRjKt
         nkgHYcF5jnNsExD8yNd5yZ+keYxtdv7eG/OeBbj+yXbu+cS9SnAUUrZGqeTPldT+MTl8
         owOHk8oBgfxMv66CcikwAPBnYSzEL8SJjdBr+FBUTzUCCd5SEXOb9nQCvsJrBQUITfNj
         jpoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580963; x=1798185763; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        b=YavJU2OsRw8MfipaB4b35DP60TrypmTeTacMhDtJWweH5L7Z0y55MpTdOQZtppzx3I
         2Z1HPKZ3nLwnyDKAThCxZwmf6gPd7lcokzZw0LVhOdFzOXXR0oVfeSY3qg3wWfLZqT0v
         NyhjgC9odZ5jf4OqZC1LUNX7xI6uacg1nT+vvAAvvNvUOZlUZWLTxu73+ASFzrRn4s2C
         3TEGarNGnvtvLi1gNxFRSjeHH+eUhkx5AT8RdA+khINh5pL2ksqMmmb7T9skH31BNAXe
         IL1EKnu1TGOAsN1evWPIb+h8XTPM8SZXoMN9Vpa5IWRJiyimRljLHPoMPoqhPAGrRIlF
         9XRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580963; x=1798185763;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        b=quH7FvodZ2bT9l1NDWuJvAUomZoTCRifP5ybaWOgKT+SYKAIhWzU7vatGgwStc4uRl
         wMK2U4q3yc8azAld2NTQNXlcI2RGhdKcSSpWZfT2KcLKStRF8VbpKQnbeKHOK0Vhvg86
         tFPd7ph+9MheBu2QshbTypwTiD+ilXrQ/gH+LLEZy2Ks4q06yhw/aeGp4qqBADufC8Zk
         HWBncELoPdAjiqCAB6x4MHLMoBNj5D0DwepDgg0L5SIxzoyu/0UE3KtgJxQDIAgHyQly
         VcZHu74GFc3LRZ7twShcecx9TIaFdOfY2MYxe4564Ar82/7CdsUXRRyXeP68i8JK3q4S
         wf4A==
X-Forwarded-Encrypted: i=1; AL+hErHZG2nho7XQBoNzrjlXiPNMI12s+7LrlM9LhhnKkYNrzmftwewfCLjEAZVZzh2tf0tHjYWMZZGZLFwaAHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXFMLw1lTSERi3lIFjRVjx9+ZrvZ66TD2m3UhUtt1bgDJUN1SA
	wBUCfcRyDIQCcQoj1JJoCCySsbZKW9B337tP7mcuTmplfyisjuUvUfk9+uzBka7pHs8LyWG8CSL
	IG4kMj7Vc0Pv2Z4UDtcC6CUWegCDJyhE=
X-Gm-Gg: AZFdTZcSg/+Rt4pocVTl8UEiRFcjaR1ZGcZC3kvgzCaE2gLEyLWlmmpOVp6oo6fGHm5
	JxI05fOxYTWgTzjxv567yULvZ0HTwnnXNKLvKNCgv0CNac868lytMn7OSpQrkNdwD54abfyC7lk
	Zp0kZJLnHbOgxb4Vlwv2U7tWZL7TfOwyD3LxFq80iUmi1JrXVFo5Akj8X8J+3sb23APoHkKp3oF
	pWCfyJL2lQMwG4aPcb/XHjsiOnRxzKBfL57wExhGpddad3sJI5m9xvf1LANPpr9+ALAvUzHN0z4
	/h+07YuwBftx8EVEfnH5NMDa2Z1u7npfpRwnckZbCfSweZfjPsI5/cYJWlXnRHDJEF+goevGKSA
	huErRl4W+lTuULp2Hk761NmCxE4Ftt3nlGMZyrT3paLhxDfnFmrn1EuNDrdBa7tzQL+ExTGOHcm
	I4itlUG1P5QxEKzNhrsOdxZyhcHy9QEUm+a81LNg==
X-Received: by 2002:a05:6512:3e1d:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c55af13b52mr1475075e87.37.1797580963109; Fri, 18 Dec 2026
 00:02:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com> <2026121856-landed-rubbing-0f34@gregkh> <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
In-Reply-To: <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 16:02:20 +0800
X-Gm-Features: Aa3M54q2gHpFdv5M5qRLrUpsUzQ6pWKVo-c7SB4JzWMqe42OTddyOr2lzyZ8tJw
Message-ID: <CAGdLfDdN6Pv3minZ4=xJ3gzGsBqvs+nD4xBan=JLC=hwqMiuQw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 07:49:08AM +0100, Greg KH wrote:
> Clean respin please.

I agree with Carlos that EFAULT is the right error for failed user
copies. I'll drop patch 2 and send the other three as v3 with his
Acked-by.

Thanks,
Shengqiang Zeng
