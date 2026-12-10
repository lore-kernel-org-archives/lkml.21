Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897996;
	b=L1hyJJ5km9b1HFoGLbaWiFJRiIOSfFrzmoXRZmQdgNYjOXtXPtReDKzO6uEF3wpKHmuh
	 w7PdFEbdz7NWbNzbDbgxsnV66rab0HXrAXa4/TToZ1Dkc4uP4B56lsV9QScSYFs3QQG7C
	 a42NbqR5TlpRrWgfbZNFgrkjhlyMgLZ4K3QQCxs8kyU7lnJA3F2wMy8TTKDGX6HgLYnqz
	 PvnUNaY5ehUMQYKTfZl9HSfQZPsnoD/2nUvbQxQkLlQpBaj9mMy8/JlZzTbUXDXzpQ8hz
	 Phep/wZYD5OFBDGSUpd+ldkQPu1cZRVua/ILrS+HKjQDiPMrqLc/r8R4Coxiex3LLuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
	b=0pY4uGEfJrs5WVKTvIT2eV3EmnzxXdpYmFwGTGoN0VPzAP02uDTt8R2WqfZQbgxRSUYh
	 ODWqthBMhIsvmxG6tN+AWM7YmmUJNxvHvy6SLnlHKDMnFhVuumz6osMCS/LN9M1ejOjM9
	 HW8dAjM8xWZc5j9W/KK41aZ3MPHjM3cGrxdefpXk4naHCHKE3ezq5/cYzXRsv7cq5XMTI
	 N2DEk0hLrXx21SXVRxMsilGuIrYyd76OdC4JtsSENKUWSxI68S8FKhW7gJJ/a76Bfnh8H
	 BDZNgvZIr6Y6IPpbcPz0TFvln0pdRgDWsoIlEk7guljJNrh7NEyQ6pdTHSV1wzhBvvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9432606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9432606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3B5um4B
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so166233e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:19:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897993; cv=none;
        d=google.com; s=arc-20260327;
        b=PtslwmK1eJsYr5ORexHZj/nKeSzN+aEifLuShKz/N9/fRqzJdmMVGb458TPQS5skpf
         bQzJC6H2dy9RET7urth0mFxhwGv9OPB6fC2Ten1MMEHXkFdF08RktB+zlZemO/3cwytn
         qzUa89xYxh4oQhe5P/U1ZdkTXXEAyq/Ehi6C02uK7b+rH7ViqZOGERAqpADN9lEHO8kg
         W9MG5Lp8I9Lmp0n5Jj5qIq1Ss39ptzi/FRMGryiBtJIfEdEa3pV+pXS/ZquFc+4vghxm
         CmWm15SFggXhcbZ1Sf9TrBBJDm8GA1nZJKfRdGAX/IE5OxmrRxWW6eZKPKP5jkWyR6rR
         KFsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        fh=iSoLxOUAtyux5tISZNXqZr5PrshHXMbeQNhwjRyNB8w=;
        b=cfOyAymEnC4jRnGtrdtmpL7QlcvJ/7WmtW5+paxsncij/GJ+PXVTYBaG3NU6W7brOo
         jpaSbEiGmWpOxYsM2eho4Gk0JU381gXNVYBEDpJw1kIYE3LiuLAg2GBLFP8o/wwvjOiB
         vrgIeCIHaDgOKfNgza/mgVtO1TmDleZbTgxGbil9ulZ848C+GVIV+WeDTtUpJHQFBlS9
         R/xn2S90wUh6rWalIvKh7vw0Vdyb3SytTff4Shb2ItnXpDgWYrd3//M/C43f1oQvj4IQ
         ocaBtwcmWha5FhUuG+RLU/q/H+SURhouiAmsC0BPQuVvbLmKvZL1rvPq9sX4JHOoV1kG
         RWqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897993; x=1797502793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=a3B5um4BqcS5P9nsGaicjkbMezNpRRPT+sxFmfD4Weombm1x9AcBQ2LBB0k93NR6ms
         eRUghbDyJPJkRn4H7k0lw0sOnCEcK1UdrM6e7Wkrn2/H2BQ+o0cNOWGP0QDDulqSl0Pl
         EDgAP847Pwpr67Pge3VlnwA0vOteb2fEzDAnEVh4f0xFpGciaXPEZ+smLJaPxb8YXrNS
         ufE4bQGAmwltW5HpBUiWKTTlmPix4616kqY//yPJiOeVQqlHgxD/fU8gorucYz2w3BHT
         QQ7/jxvDkn4lZoOQVG0XY6pHjgy6XDWKRXewzmm5kfP8lI3hM05ZOFk3acjfhbhlQsjG
         h5DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897993; x=1797502793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRG11DwKlX/nUqgJ56xiSBJC54SIADJOLcNcLxfT/w0=;
        b=OK3LaOpPfn7txfP3T06Wh2I2TnLrMPcridEsBkNTw599tj6ShvAb9u7iRYj3eVRPMd
         7O9oGTdTGylz6beJ8EuftzsIHC047pyYra4h+0qOHzVV9Trv+BRxWzoyb2Jni+xsfOdd
         CL/CPDHiqKpQadP4qv3KwzAnN6PYfOCC8CBRQACeXCnxSOA4wIloTEzpGxYAzO9yHj3L
         +cv1NXfbVXViPsD3tXYnpc+505IPvcz6StXNpPCDvHSLE2j7CrfHl3zp8+CDFS0QGfLT
         rimuRDTILDMuZdQGwPP5gmMZ58V/lQVkbiLmrJNbqIEghNaVbRLdoFHJ6IbnmKKJyxHS
         5zmQ==
X-Forwarded-Encrypted: i=1; AL+hErE+GJO88tNfemzXlh9TROgOll/5pW+C0av4O91cDdZo4RAauC+QqY9NvyfFgkiXV5OgzTx47ndOk7sxFTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Vu60PyoVHmh+2axp6fQ3wJligpVvNJZpicQBTZHSuMeZAUmm
	qbu/lJ2fE5Eb61sxSGZ/HiaBmf34On991+wags71NwYCCwme+OkA0dCe5WaBirv+fkHTHJWMQlU
	lZehpfQ1KdKclAoyu0oEgr0bCvFKh0ZY=
X-Gm-Gg: AZFdTZf01UGzJSclt+/b9diXs3lHB2iRh83frgGH7CBpu8Xs5KiaPO1nppCSGG3xvQu
	xOYpJ1lOgp1zjmA6pZcrUKP2sZkIgR0A6IzGv2zzurmbJni/G8RBTpcHRCgjJaFxJzQIiEUQZk2
	IdY7vrjs+G4LbwbMiAm7gX4Fl7FPnx6ajm6XsMZguTyxYFOKECGFPEO4X160u1pbvYwzMzQpE9S
	vAu2Kur/MkZHSuwLfR7PgLLyU2OkgU+ejFwgTMQelyXCRtgISc4j8szlaZ4nwcFG95cwH6O0TV1
	G2fQJMPS9wye2FvXKv+e8Zb8VGK7aaAmgH4IPrM+nbFTQJmmap45OhK4qQGgtJK+PV/UF7IsHNo
	dcSCoUnSf5k1Q9M68Yp4wq8+LYpTcXsU264h9aPVZvC+R6Ozfv5zSKt40C2j7pwwhVDEJ+IilOh
	nJE7lxw+fNsUa2I7JkrsTbH0bQu7cHyq2Jv0HTno08L6ZV1GGjtnbI7IF2WeeN/c9zEnGjv0sar
	gMn95JYHonmYcANUhrqN+66Dr2BeiNUyF16B9rX+mUCOA1TP2PmJbUkW2ZPWcOZsnQvJs73Djt6
	DMUSPFN5yqohTQei7Zk=
X-Received: by 2002:a05:6512:1095:b0:5c3:9e05:140 with SMTP id
 2adb3069b0e04-5c3b8577f7dmr1246676e87.3.1796897992690; Thu, 10 Dec 2026
 02:19:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-bindgen__counted_by_ptr_fix-v1-1-28c9b78d6773@jannau.net>
 <CAKwvOdkdfKomtSU-m_fbtAx=Cx2CsUJ1OTXoeyxffAKB0k9jyA@mail.gmail.com> <20261209205805.GA795583@ax162>
In-Reply-To: <20261209205805.GA795583@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 11:19:41 +0100
X-Gm-Features: Aa3M54ofvRIwf7oVpB0H632lMSYyDEZHYqAT752kf6_hiWbaO03tBVtElcNx-h8
Message-ID: <CANiq72kotKAMxXH7bMZpDvxerZXDw=jYFJ0=QF4sDVA7ViE2xw@mail.gmail.com>
Subject: Re: [PATCH] compiler_types: Disable __counted_by_ptr for bindgen
To: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, Janne Grunau <j@jannau.net>, Kees Cook <kees@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 9:58=E2=80=AFPM Nathan Chancellor <nathan@kernel.org=
> wrote:
>
> Yeah, it seems like bindgen would need to implement the equivalent of
> '-fexperimental-late-parse-attributes' to make this work?

I see Janne tried to pass it to `bindgen` and it seems to work, so that is =
nice.

I added the entry with a couple references to our `bindgen` list:

  https://github.com/Rust-for-Linux/linux/issues/353

Cheers,
Miguel
