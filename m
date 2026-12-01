Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143611;
	b=QVaJGgCKDP9QsN13j+QaqghYfznvn7OPmHhghU8MItQ/bSHSdCZLjWAQenQw8mAa1Mo1
	 CU/j0xU8A/TCjMVP0PepK8p+WEBWbyqEJ9Nn2UCMCNyrVzoHwsQ3omf1fUndEDbOlf2dF
	 GZ1WkkwtvfTP8YHTiPXCLX33ATv6xBf8l4YMpI7jfNn+Ctiq312EALZ69uxBxfyOU7L9N
	 pWPOVcHRyf1qnBGRijR050nievtUMwLa9pteXHfGcVhw9xOgYo+ezxWmX4JFfLSbwMtC7
	 tA0g91uUSqy2dwavjIfxM8BzXXGvceNrukZJvMlhEoHtsEF9a3Z8RjWcdwsCy0j3Hag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
	b=ZXdokymzu0Aw8zjjjWU3/ApPDH4icnsZ4LAOh3QOMkTNBd4B6Ocnn+aeciJoS0tIkt8f
	 Z4ib1OMTUlN6WJC74lw8SbdXv89JupgnJu+hht7BuicEKgCDA1SFdhxTnY9/WhXKNCP//
	 CAOP2f5MyjbV8MLma28cVByKpuqhTR2VT+dy3p54el/dzqx0nGbi6jmgGcuqwVadWOPep
	 Dos7jFx15UbXvwe7iUscree8ocJCyCkfzDj3NHzSg01ew/ql/rgmvGz+9eeyFmO4G7bN8
	 Cy9oGEYLvyEBy0fWRYlf9MmspNKLg/MWDF+Ji2h4YnnGFTwq7YtDMRh+HUwLfpcL5JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DFG/2SiQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13D0606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFG/2SiQ
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c00c727a21so1002204e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:46:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143609; cv=none;
        d=google.com; s=arc-20260327;
        b=Fxo+QQtKcqyplwq1SPxQx2Ok6yFdWBgCNMl9BuW86isZynId+QvEOftqalYkNsSm/6
         3rEvtvhXxa7bq6sxinrU07gQGmHCPRYNCQqmyoVvuWpLN0DkQMLG4hQcxYhWOFnhPKxc
         cvrbJdh9PI68pPSnCXKhtYYZnqW5RBTShZZde3g3XpvtcsYnf1egOOKcbiLgwou6Elmg
         7AkCqpe7ZOJ09x2j/fZ59XP5V3KgFabp5Gg6IT3ATK9NOdThjn+L1I8MUuyBOMl/xDT+
         HcAmGJMiZ06QxwiRZqvOuUtVUavqL7j253ZbLPBO6waTK1f1if8Wgm3LPSVJnL6cMg+w
         UTwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        fh=ydAmfWj5dwz55e1kdcWLh6r8IudUBLDt5dmkRLSqbvw=;
        b=ZrW5SeKVUMljRRHL1mRmUNKgGgYTxwEkkhGQute+V/126hc2EIoRqOltfJF/EHSRqC
         axR8Ra7u8KTmA3oYFaOemVHKzFCWP1E3wGd09LeYMna6Dylj7sLDc+5z3o+XHQZTJMHO
         Q8SiJjzchV9Eh85pPl0xDQGEdWzfem1uTnDU4EfeGC38WhzsGtKbrioQwxhrduz3FH8d
         FBPljvTviZnIvdyzX3cFa/EHZzn9JC7sAO09OwjahEFzuBvSpHsN5naXUKox9RyjA3Ba
         J90XDam6rsjeRW9P0kFXWF9jZ9lpupAket8I/weAKD9RtWaRPC/+npXNK+iCMJ1bmlDR
         YBUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143609; x=1796748409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=DFG/2SiQ4gxjICqtQHbtt5RgV6XkdX9NdD3s3tvpX88l9GGSxlObgtlwQvQH5APCl0
         Uhfq6MY0aqFrYm5hi616FQcOvstvOJOjRbBHZRVg87EiPXm8U5m5Ko+IDyYcm+YUxIWm
         VgN9jSxZ8R3g86i5jdeUeNjQ6se2/5kIXF8scGQW/dUSJhVPtcm3rJNU1do7aTJ0ieff
         FWfVt37pUW3MmWeKkA6XSlWYPKDaCo3OXx3anFMg3o4J+M+YmKTwMos6IULZpPuoWBEk
         exo6fe0miGNULhqoRiInyaADI2NhUKodIiLEjhoHX2m7MJ15YHuvlfIJFzeOnQHCDaHj
         WeaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143609; x=1796748409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+MrhW6o9UagtvVcCw2DvXsc+Q6Y/B5NrqzIJzSNNwNE=;
        b=yMpQH38rtP6qIqFrJ/w7RKMmjMA2H7dzKEdxXcOB+Zv+hclIF5Ntx7mXVBagRFHcdH
         pcf14O1mXxDO2QAmi8KRxUYgsS8351O278haUoM/FjeKcLdjtwsMOx8Qrhj7ctu8XSo9
         pX4a+ZtankbblgzcoO0oK93yoZKhyX+FGCv46sbUnkA7ETaB8N43M8Q6II0ahIF9Pywg
         DtnGDGnzN714cExYu1L4Q+ehW50dD7ucMoMFedcifw1tUYGz2l6nFa++oE2tdvNF2lcV
         HACJxrJcMnEdTGROu2zd6/tDz5fhRYZA3yuBlQTb9K+JqYa5zueZVWOuS4wfPCsRcZas
         tnpA==
X-Forwarded-Encrypted: i=1; AL+hErH80PpnefimhQHNesvD0H8uoRF9rtpxhn+oJ2iF+OEFYK0q9fgI8JvzK7Ai48mVJDuQeO7LtzkmAF++G2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2wEYeh9xqyrxnWnaA+YOvW2n+3RjqIoZ/SsEwV+GbHiNApJhv
	wkGmNLg7t0WryWCB3+JupcT6VsaMEu1gNZ3MvkdzPIxYrKQ4+4FUYWs7XpBvw3Q0bU4X9FbvNVm
	MO2xCI1ji8KaZr+wqCjiuksRoZ3QbDiw=
X-Gm-Gg: AZFdTZdS2mWMasOexRGblQ6jdCGkkOdNd6QDnc1Gggqph+uvDWXFpHZWgGg99pYbc8x
	DWZ6T47JktDW+P8IUAF3XqHyLJpc3G3Iqi0Yt6nym0zCvvPP16XEQIffeAANMEaAhRhZ6TnJgGt
	tvCLiMuLe49jPNazYdDziW7J6qEhaFw74wKikbzuZ8OdEgVN3VpULW2VyH2NZfdCZD91F2e/xwX
	crs1IT1+5t3uBSdhddCwnIJXCfisBPpmkN7CnPgQxxJYQeGCVC82U66lrqlRhq1Bgar4NYVOnqM
	w9nKcrtSTM5VMUfjor0gvJtufg+FBa37uMNhnTuMX5vrnTe2/O/rFGlfxB7tNhrdwyRzudOrH1j
	7HXyFTWYUnrxHE2A+3uc9f5J/Gcfsh74ANUN1iffs1kQ+meOn0+GYpEh++6I+xEVp2DVB+dumBJ
	gyQgJVIROogmCiUDmXnAIf73V+tSCxjq+i5L7BsgGAN3c2r52z0GvGNn6xv4/PnRihYKGBYOlaw
	+bNUVYR7xurqEJ6JChQRzYTPn/h46RToCbBDhXFgAWbEtwJkajRbmISNSaXyPkecsAHC4Xk
X-Received: by 2002:a05:6512:2381:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c1bc69bf21mr13477490e87.1.1796143609151; Tue, 01 Dec 2026
 08:46:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
In-Reply-To: <20261119-fix-rust-build-error-modversions-v2-1-1c2271cbcab5@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:46:37 +0100
X-Gm-Features: Aa3M54pcNWRbmz8FBiULx-gALZ8K5fLNt-1awAB3CpY2xrjGjYuUcNOOX-wLKEk
Message-ID: <CANiq72n8uwO5ST7Rw3ihFnpw5F5-=D_Akm=YERQHbmw2A1syJQ@mail.gmail.com>
Subject: Re: [PATCH v2] rust: kbuild: generate a symbol version for rust_build_error
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Matthew Maurer <mmaurer@google.com>, 
	Masahiro Yamada <masahiroy@kernel.org>, Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 11:19=E2=80=AFAM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> CONFIG_RUST_BUILD_ASSERT_ALLOW exports rust_build_error to modules.
> When CONFIG_MODVERSIONS is also enabled, modpost warns that the export
> has no symbol version and records a zero CRC because the build_error.o
> rule skips gendwarfksyms.
>
> Let the existing Rust library rule run gendwarfksyms for build_error.o
> so modpost gets a version calculated from the Rust definition.
>
> Fixes: ac61506bf2d1 ("rust: Use gendwarfksyms + extended modversions for =
CONFIG_MODVERSIONS")
> Reported-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1201
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied to `rust-next` -- thanks everyone!

    [ For reference, the warning looks like:

        WARNING: modpost: vmlinux: EXPORT symbol 'rust_build_error'
version generation failed, symbol will not be versioned.
        Is 'rust_build_error' prototyped in <asm/asm-prototypes.h>?

          - Miguel ]

Cheers,
Miguel
