Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012202;
	b=5XrP4JN2iirECKoYXVEQWZCZijf0HXRkfDiAcPrC5c2SWHXfuFOF87Vj4j5LSysf1NOL
	 8eoTWmIWQ8bj6Cpn8U62Sgx6yVBCq2lSfwDJ8S6DNtDM0GivJT2ca01CnAywa1hLvWKQZ
	 VVlWh2GJoBFUdGzNCXbs0oZIqstaKCuRUXly7C+XKdFoT46XzsrWokHcPNfQCDwNJzAvw
	 xH3pSjsdwBhuIABICEgSKIQ1jP7anZ3PIbHSureEkNN0OONK+ewwKuTGyrxxh/fqNbOkB
	 UXa734LaM438edzghZvrvZFw2Wxk9MPfgynmijujz1pmb9FisnBVFI1OezBkpdZwbNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
	b=YitTHoq6iaud4/i/aaR9/wp/cGEt0ZEm7dQ0uCtEz7lwCWKgvSE1RAMfQlRcv5+3DpWO
	 XrDwLmEawpb/gdSoGCe35bFf4+7veVx7thAg2+tCgcLhEvXMpxL1xpQts719ATDHMSlUz
	 pSaJX6w0CebQzS6NyXYMyIV6jaxU1DYfy34NOQzWQN6CHjdTAOk0QfhhrJkaMHo6NxeWO
	 xkkwx0ZwH28wIQg5bGshPnfxLLsY5tRpbPPfP+YNWa0KCxkq691CuUDtLXXQF/1jqV6Za
	 6U9WXw2hIWhniGX5B5flPSTBe1bUqRP/H/5/mMU4XutuUc3bHBiRFqjvgWoglHnaaMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2CNZSRX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24412606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24412606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2CNZSRX
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso8559305e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:03:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012200; cv=none;
        d=google.com; s=arc-20260327;
        b=k4jIMyuFMCDc92/JAr5FOrJr+Ru1/bmxjwPe3gFzsZ76EKeex8x8o3qJqyh5uXi+rQ
         kpa9t9VUuHtwLrgmbpVPJ9TrNwZ85jLMwD6/F0l+/l3MDB6EZqSeZJCUZLj0SOHGXw6E
         pwXVlhEAvVWkP0jfAzTriRNwAh/jWHUvHYUuKYMFXWQWC7j8KbkgwcCcPnbLQa8oxS0Q
         Q1vKEstzMw87SX9un5VsDDLS4phRjw6LQ8aQ4NBwxbrBO+y8FStMp4zYDjZvR/TGgIXF
         k6u6TjFTbPR/dMqebYFzDRaHtYMKzCwsWJltyfYPs65KEwSNebby8LL+mV1iX4cz/+LB
         QLRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        fh=ymh/gHfpGE9uBufEdbJmJGldDEaCTwyQ+2yZ395kPcA=;
        b=Ep4ruRieEAKhn7Sl3bg/XYyT25kOm0kkpfIl8dwh8Z0QrXuFBy5gjnlomDpxwPkjC4
         s/TKWZBpQgLAlT5U/MnJpj10ues3NDyGUxXNl1pZkPTHJ9dy4EODypt4YY3qjqe5zJ2D
         zGQVWk/tgH5xuw/qKgu5WCc0rI4CtUMqGGNT+kbUIWT34nOPs2ZS/YZiVEl9i0FXpOkG
         zTxkYXluBSrzK0tjp+b7ptUq+x2iNOW/j8bD/s46jnVK6MMBFqsj2HBQxZmRONP1YY+c
         App7TkcAZgF75dxIXecU/p3cPWmJmLVZKJUQNhC9a88F59Dje7zWQKdSL02oLk8uymX2
         LqvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012200; x=1797617000; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=g2CNZSRX1Ca/0i4qxYG/+EoapfFTt/gchSY/lT3l3rmY0uzgPl+9ruo8mk9Q8takKS
         E5RM7ziJtrebBxSIq69bPo45hqOBZGI1tRc469nzo5Qrc9zqwNO3ARXJZqu3Wjp3desx
         WDxTxooFP3ARJ+5BjN8GeVtdkZ8Bo5TAy9dd4UT3pocTNzmi4Gl1ZANdyIe9u5dcPzna
         XK8Cm8RMIsU2rkuRgt4T2nAD1JIEebyDOTl2AQQ6GDQK4Qn6IFLSTfYhsgZfB4pmI5D3
         wyB5QrFbq+wjfqK6tqs/QnOgFxnqMOqWhXwxy6q+e7AGzpmUmbzY/4t1ptjvSkQ/EziL
         mawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012200; x=1797617000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=XjkdUFANuCOMPSgU9Xm8Oxg3HtWQYUYeTSWjzbVhZOrMV+wL6ghQhQxW++qemWyCg3
         1a1uqt4Ch+OP8GUiv0KNiBnLumcARfq1w0k0oKnU0RpIn4EVaiQnpmdF8XfPaNf/73Xr
         PL/izZB81gZ7Gtw8i8aXr5OkFQNW9/yAEIdmu65rtCPk0jiWa9jgJ/Or6jkRWvkF0kWI
         0thytPgw4T0z5f0jyRZgh0sV2W/uLeMXBv2GVupQLyAQDflVAKFYdGsbFFk15nhi4lRt
         /jXieS3GjDPUV2ww/VZDeXY1i2Fy2idF2RixRZPogv8/gsm3ze4/NbfGYu/rX+rdpnUm
         t6wA==
X-Forwarded-Encrypted: i=1; AL+hErHFJ4GQ3Ep6l5O7lpoGp5EsUUANDxyFCJe0agCZ9IulnYNRaSHiVTKhhmWwAhRbVTs0iKMMmwy6XO6YOPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wrzfVzX1YSL9Ud7Tilji2rN8SXuneheYaUNnDUylHhFCJHjkK
	k4oIMdgbs8SFleNVhbP4lVmiBN6G9GcT7TgcMX6y2xeYZskhNAQUJTxrTbTO4NWBSTQws9eA5/B
	lMVP3CTS15WLkuzqZWEAhNEeaOHhmNfE=
X-Gm-Gg: AZFdTZemxgYTULEbOe/gq6u93kqVFSp5zBp2Kg7LmSZWw5xfKx49kQDxr2ui8gPCWKt
	87+NtKuU+jX8QA3+RaW7uxuC7OjGA8d1lqndoV+WM6rsM69rd0qFh/hcKcj1ry3plgN1++9Thcc
	X3pVhHKm4ST78H+P+ZIMJyukTB0ciLIToI4kpseo7l/cSrTEg0i5M8yiTc7ZbaTh8HiC+JvzsKY
	h1QKhN/3wUHcCPeNsKFLotSmCgWBdmzzs4LWDse+JWskECKHLvM6pxivwBJKhDNfxYe7OZb8WSQ
	B2DHAxnnhd3eLqfYB2lN1a6qS+wD19JNa5FF/s2yN4ppEozWaHRyq2838Z+eLzjtrRgZL2S5Ge2
	LJx9zd6PInNNZJMmBri8/5tCVbQnPaB9Xo1Ukkre2YHfyxSGTeXp+PXU7HGtw+IoSDOdVj8k=
X-Received: by 2002:a05:600c:614:b0:4bb:60b3:7ea9 with SMTP id
 5b1f17b1804b1-4bc31841591mr3984765e9.0.1797012200194; Fri, 11 Dec 2026
 10:03:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
 <2026121152-glamour-hunger-82ae@gregkh> <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
 <2026121102-deserve-employer-210f@gregkh>
In-Reply-To: <2026121102-deserve-employer-210f@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Sat, 12 Dec 2026 02:03:08 +0800
X-Gm-Features: Aa3M54oabI74gExVFkwI6KsVVAXFiyv_k-d1uoNH0-FkccIiNDyL2nBVHSLSNiA
Message-ID: <CAGdLfDc72F3YbxM+MNtncfw6zO8JNaHKX42Q7z=b_r3hpUcijw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Please take the time to read our documentation and get some experience
> submitting "simple" patches before attempting to do real stuff with lots
> of different commits.

Understood. I'll first organize and submit the smaller changes from
this batch and get more familiar with the submission process before
working on the more complex parts.

thanks,
ShengQiang "StupidQ" Zeng
