Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993069;
	b=LZXJgQC49RDppqPSU8vG6aFS10wDMj9A90xiVS/Scr4NdrZtx9/atvFuXSltrsx6nxtW
	 S2Gjj8F4oyO03u2/9ZMfB4YtvRaY8OLEoU+Af5TJA1tCcDl0sLdVWkd9f15C7Ol3ZtACi
	 hfoAK5t8Us3lIEvmw9/TMfpu1rR/dpeZayN1UkSvP7Pi7ry8M6YsoKyBMPxT6hvyaS7tA
	 HQlDjU9KeSCfdyF9+Ljl6eVUcBT7EN00vzCL+tFQATCWXNR6eLl/9lO3C3doAh36FiQBD
	 vHt8oYKebZDeVqPnGDHfeo3u6+V2cez4UaHOSKeSLlLzy8FcqVjoyrH+d9lxMZJ9pSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
	b=pgI0VMExvBOIzfeHUkflR8SPQkyMbuOrDIxp+qjk+pvraUD0g8MYaHs/WI+THr29h/1z
	 RhLlmf+mLuOQAMABjNfPj2CDx/l8YbuoCxf8N3LpPL47D4FQxgEUHCebYhSAvRQAP2gTG
	 L0+Pt+FSP9AcLT+xwOqWlfW6MxCau3qHoCJKPV0q4WU9PqJX0drcTzd+QUUNn+sbQ/x3N
	 83dQ0ooaH36ZAQP4M2lssUNJNZYlhEYU0TAPRnflDOz3/jMdO+v9KGoijxcfyb450cJvE
	 bec2dyeI6+bPeH87po/DVfQ9uijII/OQuSjTA6vDBxpBK7R+No/o221BEBpS6LeGxHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4cMtfMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FF9606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FF9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4cMtfMx
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso1060821fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:44:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993067; cv=none;
        d=google.com; s=arc-20260327;
        b=r/d5Srgb0LvlSkq8ZpiQEMTlgW6wNFYn9KIkbcDuMnZ5xkuwaZytFKfDwMoBuyJNNP
         GoufGkrx3pam5rXsqYv2dBKmmDkIMDOZLOSkJNEdO/6ZPlw8usE2thosK6sj9BcLiZ2h
         aQX7aR5JtSlQpVMsAaUPTfHwArk53YXvAmJzEg6u+dCX5NDsgNr/3w+tM8hZcjUIxp+A
         9dzTEefc/A7rIMKApWIRScuYkzukQP/EezWELWVHjdlTa6vsybTi1xgSnyvFXyAJVlg1
         X075olgAk7rDF4JrbE5pURLeeiXvhRLV5M3gy+Zdc7b4ldfU85TKxd3BJzr/fJCiCfYV
         GF/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
        fh=2NSkO0sXq+FFKx7Zoqut8Zu+o2Gh386G70YCTOvD7xE=;
        b=gMHyHPUchUf8U4AViO+86w/XSts8WSZzwg4nohH1/ogLP3hg3/c2O0Iq3sj8SZC0bo
         I70tpQVV1EJce3YepXuw+g3KBTsRgV52tplmijDhJI2+BkgU0OuJB1rHF8csR9CkOKvC
         8kdpzSib4BSQ4QBkIiYCcU5k9k9/JawnaQd2Y7NBDhahqCua2pvzKBB6m7tpABS/BLeL
         TnGFqx/muDxAJmSGzJs9mUyUo60Me4XaJAm6oYJ3kLa3m1IUcL7t/z2KLz//6Cj+b2N6
         QAexnAdqzRAIEN8B/gWiG7I6D/GzEqDIUBrRHcY2V3ERus0ThONtTI4aO8OBZQhO3bvC
         4Y/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993067; x=1797597867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
        b=m4cMtfMx6sHpU6bqFx6g7IC2pMYM4it2TxVtwZglFLMW8DUr1U6WhtiCBXFxEisuDg
         BJMDw+c9DZntWt10AqfVnifbNIgxvS07zEzOunlaSyeA4CamNgI5tCZ8GHffFb1oVg5u
         c9ZTyxNytbqBZed8gPptKEJAY4hTLOaF7MBrxjpB7IfokOb7f8v6VhRX2Rkz8BVihJm7
         Q/TUijylXkTqNCZT2+QC/JaPcRGND5cmMBl6+F6IJjH7f7EO4+9bljVpORAXBzG5NnuH
         UzKbATWKnJM9ctdQog5i0yR877NSrxRCBMekyWb0YlpftVWkFWcTozQQe0Fvxrk2mHRW
         l8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993067; x=1797597867;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWmNb0yCZG/KHoj5iXpTZI29oK5MmvE89WkJ4wYyoN0=;
        b=WdQlwiZP4F9EsflPRzlrqn1wmHxFvKGoetpZfdL2F3gEfMZSul7hJRmS6uRt+lVwyp
         dPHc3KniAxE3aQ6qb4M2HHp5uz580PYs+ocmLxoKidPbupY6+zyQij+V6/vnUEtt6mIz
         8t1bn/EaZWX60x+a1TtfsJgkbv4Vc2beK1yZT8jnNsh0ulJKw7G6wcti0iWKn6NgENwf
         31MadwCRo4hOnAtY6vjy+6+0Q6fcmvRXsJwpVUirfOCXGXSMA02H9NR0k0A4bY/a37Rq
         fPz5bdjoSQ8h7aA/G+qGYV95jUBoLt9m2kTnaBapOhv19W7Ea75zfp4YJ9I76EK9ppo/
         wPuw==
X-Forwarded-Encrypted: i=1; AL+hErGxy98chzTtDgOjq/cSHFX0yRF3zbUtHaWQyVGwhLuNmyjOVmyoVNF5ApxdVKaWvAnqYMm6IK0Vt+6qu/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4FQUiY3pGd+mFtbuwhXcAEsKUCfaT1zaQNYpSFPWsS2M9kcyq
	d2Xo0B6B98Mw36IcC0WOy9ZCy5tJhBQok2um/9xjtlFKuzOFVz6BEjdFkviqmfLp8B1vLflJsHG
	dzVjutwBXs5fvS1YgYowPqBdVKNExC4I=
X-Gm-Gg: AZFdTZd7L1VgspWsFiCZHW2nYvrGMYP67oPUUe+L6xsrChXSvguF9G3Ja8pdr1EUlA3
	3LPf8Icv5TgMylie8TG5Ma91RaSAkRsEr2s5a91PB8iiNFcU0UAkISTTmzv06LyjlrjzwCUwrVS
	jd7vSb2nJS+g+97Cr66klMHpcLaImlAqHbU1mzx0msiF5lLY1iY58N77R60e8jBFo81kIDg/50/
	I6xdMAJredeE6HUPF0ZD7M5FlvLsEjU3OiHmWOi2tvDHwsIIb+BkDKKagyWEmkKZUZVf2hoofSH
	QW/B6ov+EN+gKwvdU3FMaYm4rHFGNaQa1UWHEJ36hqegWM+9tZHDM8sFxBp1s0BOGvzQNoW5Mfy
	one6UH9L6LGdHa/OYhWMcTS30K7xPY8GcAXWEbLrxswLHIwPbfAfTbxs1KZVkS72M7i4Bs4tT+N
	6K7cq2n5yKXueirIBSaNlFzgZGBk3EF1r88qIkpc0e6njTXSmagxeAI2bd4EYLD0kkwzzM4lug8
	eDgVPm1bWRRw7MoMOfQDObYsOoNr+jGTz5BNoRH2YzCo+mD0b05X08OntS42/vZwEwx7V4b
X-Received: by 2002:ac2:4e09:0:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c505556cc5mr763338e87.6.1796993066409; Fri, 11 Dec 2026
 04:44:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261025114304.16730-1-sagartaunk@proton.me>
In-Reply-To: <20261025114304.16730-1-sagartaunk@proton.me>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 13:44:15 +0100
X-Gm-Features: Aa3M54pCwYsHcBJF8STmkYZ5n0AT_r4KdRmYRu2wQaaVOgBqMJU9RAeCCBQ91wE
Message-ID: <CANiq72=oPe_S+Z1Lab+fqkzXn2J6LnzNu5UteSg3mOEXJ9uYNA@mail.gmail.com>
Subject: Re: [PATCH v3] rust: workqueue: fix SAFETY comment incorrectly
 referencing `Arc`
To: Sagar Taunk <sagartaunk@proton.me>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Martin Rodriguez Reboredo <yakoyoku@gmail.com>, Tejun Heo <tj@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Oct 25, 2026 at 12:43=E2=80=AFPM Sagar Taunk <sagartaunk@proton.me>=
 wrote:
>
> The `WorkItemPointer` implementation for `Pin<KBox<T>>` incorrectly
> references `Arc::into_raw` when `KBox::into_raw` has been used.
>
> Fixes: 47f0dbe8fdc2 ("rust: workqueue: implement `WorkItemPointer` for po=
inter types")
> Reported-by: Onur =C3=96zkan <work@onurozkan.dev>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1233
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Sagar Taunk <sagartaunk@proton.me>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
