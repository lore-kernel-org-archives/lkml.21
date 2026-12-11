Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994245;
	b=lZYhGsDTpBtHDzbiDAj0gAMuAfCjd5csncvqq6P/7hZPHXLyCL5J2uHcwIkRaRtfXHex
	 wo+Hd8q+0vslqx9w+37dxG94LsTWZ3fvLcV9vmVvlOR7LDrFBtIfxh83jUZkYbElwaJB8
	 ZL4tC4jleITAh+54L3ajKyU25CESNmtoTSe3a09HODjh9O0SwQJfBI5Ab2l020D9gW1vQ
	 fALifIJJUKAoCQKb1jC8zD2g/5Gh3yMSvwRX2iTTUN0AzHrEKXIw/iCvArDSaslbXqrap
	 uoUcNJf+FpFPHmKX6K8ZSJhNs4XWuCMyUsAC4qD1n5nIeAbg8LJ21dWveeb3Xn7aXbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
	b=ZYlF+s8AjZCp9AGqtHznbT6a4O2ssKHR7toKtka1Yy0t+OE93zp/u+w8NfuKTfkxzsYb
	 kJpXMpc5MiVs29Q2ILLkcVfX+x4KRpaSocrte6ZqpyH/zTwavQROsZn1a+pdGexxS7Wrf
	 HsyUI0awYfA9MLi6Mj0qyo8lQ5C0v60Cn4fT8h8okim0nIREvwzkP2BD1tHrTBpObZhnk
	 mfMtH+LdUdY1xKoKjaadl3Znb+hgOty4NQ45WVCAN70pmWiPfejMvT4PfrX6VH2fkjDpY
	 PcsvnNQ1cyUvMISA3BuuAkwKOBCBhIYQIWIGOB8l0T2i+lB3GjddRnw2iwEfJdzNZmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdJt7BYN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E93C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E93C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdJt7BYN
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b03d37ab97so1312221fa.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:04:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994243; cv=none;
        d=google.com; s=arc-20260327;
        b=d0WeUPueYkBnKWM9/Y6+fTHTmwBSM3TED/IPRey0aMQHiRSlq594LiujTZoUM53XR2
         dCBFkBn5lf8Rfz4aGUoOLBuQOr4KbF6LEBskAQd8aj6r98dME5PBzl4opIyqzBdUsaN6
         s0V49v+b23zcqmAfhFTp68yqqkbF5AgF+G66S5AXDavvcbJOqSqpztZmR424yXJ547Do
         LWIxUzpsa7Fgr5mg7N9TOVMxwgH7jJcR2xWhTQCnmBCrWfJDA6a7yvGBVs1WBIS+Ng1e
         V3RgEVuyedRELbjdfpeYPocx2+FIDIXgx8Sp0uN48U30lJjT92nRiJkfwpYQ7OjIt5As
         m3Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
        fh=584TVqMqGJ7D4ghy17K8c3I1wOgXi8fD4X0hMHFHIcI=;
        b=bZUetbeQRz5MGGrvJGCfeIOkg710X6X3SPCZ0G725Anlz54Hxrg5/Bip0qYFNGtEkC
         wFDXPbbXgE7LkfNwAeCkhLARe/py22ler8gKb6vTkXCUMkm0NNJP4zLQsdfQqQUa+0A2
         +mIqY5W4atHJ5HZm4dN4ELsHk0aOhSkjbr1joYrJc+F+ZSxwBUCUv67hZh5EBNxzZfDt
         479B3HCiTf7KGS0upFIKEH0j3zV2v3J8reCB54DCME4BN69efmcomRewKeDVXje5u5jH
         //QwE9+CXlm1BaLU9b4gYRsWFcLKb8GcxZPSiKJXe+Tmy/PChgh/b5fwh4SRmfYnVciX
         rTJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994243; x=1797599043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
        b=IdJt7BYNnNC/jCQviTj4J+O3gZeSXHCD/bmGpjz3eGhaTzsftDdfNO1/5lz5qZBXbx
         lhNgan/l1q2qcIRsH9MwWswcICisU52EfB8QlnklnKhlitXr0ZmYDOeGKyt351bzWVWi
         AknDutjYwuvi0tFMVRdyZaFGNSosKSJjGL4DrH9kW6rtn8kcBpwbPNKEWyudQAd7AQ4j
         sYpdTvUl8amVCioAFudZAiwO45CmPywErqwUnm2NoYJr+oktdjvWxkCV5FPn1RmKZ2hg
         4PQ/By9WDFEBu6ZyezgpKznm+MfFgXSqjEZ9gyoHm6CQAju635uteCkBy9aUyZQ4+74x
         rFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994243; x=1797599043;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMXRkToFN5Wi2nz+AlCy/VGmflEO6QYmXT9csWrezHg=;
        b=U7dKVcK5PJeewJlSBSzvhEUFewETgnmfuZfSgUhbclv1K0K4Co2ckdh4hBzYE3OQiM
         YVh3WGUxKevCWB4ka2dmJkoCdNLVR5i79Rca8jhEFtNEf+6oy9vrsyN2xn//FfUKAdOz
         85aqQsG6HfmGCL2FkvxrLZmzNw8cUlZHzLwFE1kSZdak1yLdQz7GF23nTiy8egKm6eW7
         nDSXLeXJRQTm5EgswU6zjuwXIcchJSpscG1PWaZku7R8ARnb5Hq+J/fK+82TkLPF/nhb
         p7TagSY2K0pWTgkpKKByYHM4rWLmOZLaa+OCtoASQo2uwF3kkIXKNKwATJXvfmxEAG/2
         M9QA==
X-Forwarded-Encrypted: i=1; AL+hErFg/oJ98jfAEREyZh1coiOr23dp8JE+DTPJLYIlwQWZLJ38KAXuA3BOSXM8FVMPGOEx/Xr2pWy5e0x5AR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD7iKZPHHZ2JXswjudwAnD2S3kXEyXC0kZ6qYX+QlG56QQQa+T
	TDB/kusz6CW6LZrnPBlsdoHCua/aEU+pcAs6SzhOuYx9w1Zbs01tHuObyhKGXbcDoZdQKAsld/y
	nRP8VAyUTBMMBWenmvQIEshTc+s3frLA=
X-Gm-Gg: AZFdTZcdpbQmUh205cIOb/DNFDB0dj07ZQwZHV1uAmu3wUs6Vv5zDoGcxzPhnK3icE0
	K16NTdr8qGrRX9dYtAs0TtXnIDF0wcN2PZX9oX0KBqfF7yRfUmu9OVrjeV8b+L6XozQI5PlIFOH
	X5aI5yymG/wLm+Nm4lYnts2vjXmdTulcDW/iJZmsPP9kwAqhLZz8hbMGHnMmOkN6R966bn6Gy4Z
	ugX8RcqxgAILqd50L4VWVip1GzlGNDd//BoUR148UQrwkezdeTqQiCbXCOXxT7vTrzIRO2Mmoil
	82eZ6iwouxDOgXjv+vyV6LQ3m3I9/WIdu+TaHEuvjIvpaHvTi833BntQL1J3laC0usQtwBeamNw
	g+HGovhMTJbKVis0IpOkQILncrYXj3wBWs0PNPbKiRVTEBrelKJ0g+omDAFHNetr4Q3gadu3i+P
	0YZ23qSpO4EoH7Tm+vDtN8mKEtgk27/PdOle5De2iXDRabeD7w5+1wRo05z1U6kCHV4sCk5MfvJ
	HKstLxD4h9wSKX9qG1fJ/wsWUwUPaHqiIxBQ6itZBxVzZ65ERPjOXt/nEsy/5tn/YLtx9YmhQ==
X-Received: by 2002:a05:6512:671c:b0:5c5:1094:9139 with SMTP id
 2adb3069b0e04-5c5109493a3mr72561e87.0.1796994243331; Fri, 11 Dec 2026
 05:04:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261030-num-cpus-v4-1-6b59d5470da2@kernel.org>
In-Reply-To: <20261030-num-cpus-v4-1-6b59d5470da2@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 14:03:51 +0100
X-Gm-Features: Aa3M54qsV_ioGekQwqF6DgJJwGNCGHiooEQTmFTnzg5dvlP_wEqY_vLO05_y__k
Message-ID: <CANiq72nY0jXfbQUH5d1jTTxMSmavwB=nkG4P+h6PLZZwFV7tSA@mail.gmail.com>
Subject: Re: [PATCH v4] rust: add a wrapper for the `num_possible_cpus` C function
To: Andreas Hindborg <a.hindborg@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Yury Norov <yury.norov@gmail.com>, Dirk Behme <dirk.behme@de.bosch.com>, 
	Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 30, 2026 at 5:08=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> This function returns the maximum number of CPUs that can be online.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Assisted-by: LLM
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks everyone!

Viresh: I am not sure if you wanted me to pick this up given the
Acked-by (normally you commit these, I believe), but I thought perhaps
it was due to this coming from a bigger series in earlier versions (?)
-- please let me know if you prefer that I drop it, thanks!

Cheers,
Miguel
