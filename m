Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965093;
	b=jD2VCGkiXsJ7LcRVsbsNMq9GaIVcowkmAHy2rZvlE3AIBD1u3ERhiSihJO6bpcV6qv6G
	 5dRNwFmFB0w8OQHrn0jcI0ggElFo1M2/uKxIYRRJ8eiK/QOHPOQm3LSc7mjhotYvkYQYD
	 Cx0aymVeToJ4vb1FfLXJnk7OpCdimjtbeqQWpaM0Mz2oPh5NlwGOIbEwZAoQm9y1FELNi
	 YK8rZ/8hGeKCYevB/fu8enJoBi9os86DxoGyI/af0zocxLTD/SghB9RZ/+4IQsopJpKDW
	 ivwOsCJ7+Jc+Chm9AW5Yc2Z7toMdXaCvWbRFHs4Invg5yBE8k95t/38y27tIb2U+V0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
	b=1C6pUwFegQz7SNA2Db5Agn/dM+box6aFXqE1z8cUI0kxvupDu2ion8uvsWIgV6WmUwjn
	 m5YJ5zJADIHzBV3LyaB92R107rSos2vNKVewMYLGTEjMFoPLtAwDKaFOEOHjYjZM/siOQ
	 bLMq6KBsmrAr7avrg8aWUEcM1bCnzYPW4uxa8NfQds+Sx/LSDgbc1tg3+URf+AbVR9jW0
	 bLgOUanY+8JTpVeD9hCdp6LX8Lro4JJ/C8P+fU/vL4B0DHoD7qdgetbDgsD+nFHK+FgIq
	 1kTCGf4li+KNXLpCFKOEFYvpHYFl1rNMtGnVX7Llg6TjhxjZKBdIAXolII9uMkZ/r1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgOeRpit;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57502606A686
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57502606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgOeRpit
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so993672e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:11:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795965091; cv=none;
        d=google.com; s=arc-20260327;
        b=BDw11/8OvE/dSq1KPgs4AIwMcp/hjI/ckB7TGe4SzCTUL8UvEP1+PDQ8ipfMsIwpwv
         3oeGmByUMfxxQG3N3BukFNfplpOIWgKV2Mk5CJVCQ3Q0rTWjW3p2gv3EDQZ0MjoivDXG
         W97iY0tbTg1N3QlZChO5A8Xt3rH1dzcv2qWTBYTk1EjnYMg8IwlXBDP6j17tb0RY+zWN
         QLhv9Oa+rebgdpWxcUmFdQptaGV/IOdemfo+rfrRyas44U2xS3wdijJJ9tvE3+RFbcmj
         u6PcnVHjkUkG/cNfvnHZPFF5iaJZ1LkqmwKKv778UJYo4Y3Ve6xFYe4HTARCCw34BS8f
         7n2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
        fh=OLvrEFtm/uPCWjj6P1y+vtkgjRj+TkJUnyde13SE7Bc=;
        b=ql4zSVQqXN/i8zG1f47qVlmMFWn6m3RpqeTP4qXlFtrwkM4oG7cSnnpTgONgMmtOSA
         k9rrQPCcNJtJTrAAL9lUeSpo8tZQs1bclTq2n0Ek5d1CsBBULS1Z9ZSA5BQHhPEkDHk3
         XEub+5U368JbzT1eNsiNjN8B6z89xKdh141JBUJQ6sD44SiujgmTiz05XwOMsMfvF6PX
         3OKsjF01uvQbZSt0qA0I4YRK9mVUPgvhLeyioPlT1ujwluBBNcnxa76VQ8do+ev+fYQR
         V3b7tkPPUlIFf7beHyVC3lw6cnRO04qnhYM3XgPrucVWdF2qnrjU23KbyL0eHWyZoGvg
         K0gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795965091; x=1796569891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
        b=KgOeRpitlDqBKMKpL5v1+5nFbKQEO8Sl8umeVZciTCbuV3Ry5SeSalHOp1CKtqR2pJ
         EwjhwA4giQweo/hV8sTclGL6FP/7f8PwXjNEuVZQqeWDLDhtY3sF1sLsDFvvsR7JTiQY
         nbn8GASHkY4YwG4Z0/uC7UUlhJl/yICXs8tQDsCoMijbE7UC55+riPNZUMj64oKJnsE2
         uGS0IUluXRgSVPo2a9glc3/ae4+IPHwRoZ9grwmClavA3fsHG+Jb1Vce//54GEMkcKru
         FdwUu+HC/0ERHPESkcSN9pnRjU55XYPE3RetsizbKvGrr4APq8NutYLhQvYMIyKG8916
         YOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795965091; x=1796569891;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLlUloO9MYXENslLC20i197rzh5fTZmUtEH9AMH3wS4=;
        b=h+yYBG8vJW8xpFS6Kar9sBvD7VGLXL7HBmod3oQI1j8lFY4yBJgiSsefR/Azy+ZOqj
         l3xk9tvKyNADAf0VuP3KeU+IZ7P6zzoa0sBSEF2F/2DX4SqfILVpIILzHoVV67RWgoMN
         MP9mLaTV5ZEft8hp5L6KdvnWnhXi3JFxXbQaYcJXeeq2FIMKnydh0eiiwfxUnqnqziJo
         qkhZLpJt3RSNJleeX3BEBu6Ke9JiHLll3B5tSUIYvU9KAzdwrwhTK3L7oak20H4cBB8+
         HtbtSijlicYhti98TOs+dja7PM80QX24CHzi1yIW5iF15UvNWshYnVlIa9ieRMLalFNV
         H8/A==
X-Forwarded-Encrypted: i=1; AL+hErGqK841PtAiqxBIXZN/el7IFZsUCTLrpp5VF+t7h7i7o4np4M9hpikXOnQHKy616MRI1Zy+ShaWkXjyMc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tqwmPqQBFAzf/ZVP8I4u50go8Ava5eTepVv1ZWg6/wC52rYMC
	g3s/EMosnbfGk/i+tAB/KSw5ywTPGuUZwtK9pw3wP54H3LL6BTuoRBoOtSF3ONfp3hgn7tyzkz/
	BnWc6m+yNZEPgA/Eo52jE0SwU0ou/iNY=
X-Gm-Gg: AZFdTZfKBblnri6f+9sUnykkk27HbywTF7nCgVTW75r67N+83ohvWZdDa7uv3KbG5tl
	IBhNomCyFTofqTmIgzSghQsbPi1zPdqe1S9LVaSsIeC56FbABOVygzOx16wHlH8C4ozM0FWMGvs
	SFFXjh1d3LgUk9Lvh6ShI2pqEM/wPPzd1A9dkS6/3hm4wurxCatREsOQ0/zY2WNw7u0pEnN5ydc
	01EmUbyKHxdLIrlMlWwFIgeV1pSW4DQCcN1wQ+I0SOy4aGobuBiQYKqyrXdzDk7DNJD3zHX9Lwa
	7uWfcD+gqXwm9sB2jlXFt6zQQImaQ4+GHB0NPv+Vg0JDhH8C/D+yTxvGgM20iDP0EyEQlQni4de
	HFuVAQnPMXqiVfBVUYS0VLZ/lWmi8ipme6FtydTrRUJvuvaXvN+buQXyn412Zz10FElCQb8B1gM
	x1jqDFGzwHZ31o79WJ7BUJqPaXnpTNTd3xg8MAk7OpVyLY0esrBagrEFysCQqGwKiGGDGjsrBIU
	Eucn5Szbcl6Fi4Vzbc1UcRd6ziQZ9zfDZE05z5NyXwYykKsffYkeW4IyoQ3/YpJxFde4AupKA==
X-Received: by 2002:a05:6512:304a:b0:5c1:57b9:90d3 with SMTP id
 2adb3069b0e04-5c1bc6d29ffmr10137362e87.1.1795965091312; Sun, 29 Nov 2026
 07:11:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117233901.2212899-1-cmllamas@google.com>
In-Reply-To: <20261117233901.2212899-1-cmllamas@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 29 Nov 2026 16:11:18 +0100
X-Gm-Features: Aa3M54oV263Ppwb9hrUGJpz3fB5L4T4tffDAETs3bKBVm9wh1ZEtcDNCS5D4ghc
Message-ID: <CANiq72mrxLgz=7uARZOW6VApf3tKcYohkC=ZyWkVhG1caG0AGw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add rust-for-linux list to binder
To: Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <christian@brauner.io>
Cc: Miguel Ojeda <ojeda@kernel.org>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:39=E2=80=AFAM Carlos Llamas <cmllamas@google.com=
> wrote:
>
> Now that the legacy C binder driver has been dropped in commit
> fd2bc059ed46 ("binder: rm -f binder.c"), drivers/android/ consists
> of only the rust binder so add rust-for-linux@vger.kernel.org to the
> ANDROID DRIVERS entry.
>
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Sounds good, thanks!

This is under the Binder's entry, but it was addressed to me and you
are both maintainers there, so it should be OK -- I will pick it up
unless Greg does.

Cheers,
Miguel
