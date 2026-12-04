Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396174;
	b=dlu8aXBR+kxTuDnfkpjq5EQN3QGcmaBD6R16XWJh3JsWnSse5Tyb/lwOADHKPMpz8//h
	 9ZvFVCei6XgagB1KZIf/U9fGfJFcDGIDP5mBZqxk5cnzWBwsxgc+16iQ1JJm6h+LQ4ICc
	 78q1ILuncNROzTy41TD9SDvo/mrSQH8spTodXmngxgZtlrQBPWwLd5CnhGVVJ60sm4dm1
	 GccqKwG5fTc8vqAqaZofQJKtog1sswwkcZXXlTGqKvqRITm0kwDyGiuMLi0Iz5IcuM1Az
	 YSn6DuFnZS02Y0D+qKxlDrtH9g8FxtufyS12rksozKoWGsM2L64tO7pMbzdMGYgopwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
	b=ozppK02yLlQVv8TNX8tCVUfU4bNSvPobGzt5L4TwDG3r5Qc3JDQ+MNz1+KjnhAlIeAUf
	 3sMekh2Anx6GdEsIf+JcaV28uIwo9R+JREnW+K+zTjKNDmBpxnVEjiHleEyF00Ht0vgu0
	 So0QPdhfAIEQyuKvNefnAzmycsaqc77IHKaJXa8pKsjpT3e9Ni7GNCgiOhJP1JEZHDz39
	 1MVxTaMCp/AvEr1CoMqxZE+GnBTt8yzgrh13BgMBUQGuzIYLxfwcssnbJPFc41TTKXkba
	 g7ik0DkS15FlGx8VUQ5Y+uATRq1CR7SIZrjdKgayGdmVbh8oOpekBA+gmkLFOfegBAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="G/BnayBp";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A58606A6AA
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A58606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G/BnayBp
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9066305e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796396171; x=1797000971; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=G/BnayBpYKsP7vIFiDwex9lcVP6dt8PEslQn+M0Ii/EnSZ+8gsACVciIv0cLkTTGzn
         5tAtGvUYrGoOKh2sP3XyaGXnwpcNeyERjI3G5el8Oy8KzFtqu6jzOtnEHjqJ/fXvoofk
         Ve+EqL+JLgGUPxQTvtj0/pW7XgHBjvdRV87T9oCjuZ/37Qv5Nd0ousl+LzJ0ixzALfRF
         CXvG6ZUTDvrwQxn8mpqUKS6eD1WF/JCWqFqRsEus1ejcx9KuANxhuGarbWQh6CCfGxy+
         U/K9q/zLpTmQWag6AQKJpdYfRHqNxwFrvqQNQArT7VprXXTGLT1oW7jN80myzVU3bJCM
         Xu7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396171; x=1797000971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCFTvxnDKdsN7IqSsgzL02AVCE2ZQ8Ab/17APIxCINY=;
        b=R2OiaStAybUabr5RJJYoFJ7UaFhOsribQDyrhtZ4oLjUnkhsHLPtfzWhk1EAhRNEZ3
         sRN2xTi4Bdw7p7zd5cqjSNnxIp6YkcetwlgXSknggDfC7xedPjMUqB8OC6OPmjmT3+lp
         w0y332qdK0wkmcabeNcgxakXDtwHdEH+v1nLj7Oqr7oHztIU7wd3W7P5GOi47M03wY15
         8RJ4Hl9XaC9UjVtfCA0N2VO7xgDlYRl2VRWArZiOpx0YyVMAzwk83aMwqLhE3gc/Uqj0
         jZB+5hxgKv6F9Zxuec1XRFzdEf2NngzpQA54VHWGD5d90xejDElXMGw0zXPYTh1jagDD
         Fvsg==
X-Forwarded-Encrypted: i=1; AL+hErEKlYThjMHq+rgbJ9Fazi1WPh3FYgmPjxV6mbZ9UrdeD3paRZP3WMWgbMBCo8pZ72CO5NdU/j3ydcPq648=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OMvNkDDgj3xbtK1bmq0Il2Fu09b5tHpkUPMP0wkfvKc0kf/Y6
	q4lZn6F0fWBNiwwZoYFxbXCkJXb0SGSkxL1LrvaZROswA09BzDuTtHaO/LKxNIKlDUxc+eae5yg
	RqLPSoeo=
X-Gm-Gg: AZFdTZdV6ddvrTJxit7misC+k4zuLgxIIVQz6JI/DalCWujk5qlZZZYlbSEaUyM7qFu
	4i1TZEA8KH1xMVkZuzGRyRcTN5L8BHC/zmFp0m+KlcHdYNrMXBq2iD7pxTkOW/JIn9ZzRFmj/op
	GcULXOSDtNnBVmGRWd565VNTsTVUuYaWkA8NjdzQUd4T53sdizGGgCJ4nJ9zgaqGUmCcTWLSsIQ
	KGDDq6fjitxXauStQ3M9z3HhH7tAt5J65cl7Z3ZDNk/9IxTipPo8ZGoig3bDsPIDNMbqH1KzpM2
	BxSxo14k3mePHiaOcHVdfYeaAzyIMBKPW8u/v+tO9XD52yTHBo/1rsSonQqvNMAezg8WIdMhFx1
	J/XxAmCzG7oTTCHMwfvG4a6QoA/kzd1QDRi+sj0dcF2tYTXBbioSf3LnO1QMVxPrkRjYi5LuKIf
	ZqfTqEvLyQGtezuf7uvJwi+sD9dd2bl78dKTrq6V2H/HorAXvQFR8+C7TiDXb022e73eDJNy4JT
	HlquR+W2v0QDUowxNo7mGYY62aZXTHJyxi2qOALlOS5zcx+jZFm5AQCkbM1ICx2PJsZZhhX2NcA
	XjEXJsNpiFn4SHpAlFKZ+vwEoyr0C1f9a+pJ+gzLtDPGH01fP8kXoRlwV90BcozwO59kuip+dl5
	jMArX/cTa1pkJqaLy0njnOVYuQ/ykfPcPo7j3
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr46150975e9.27.1796396171586;
        Fri, 04 Dec 2026 06:56:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeeef5176sm26952705e9.0.2026.12.04.06.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:10 -0800 (PST)
Date: Fri, 4 Dec 2026 15:56:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
Message-ID: <axLT1tUkIwtwx4W7@monoceros>
References: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ix4uzfxd66drmf5n"
Content-Disposition: inline
In-Reply-To: <20261104-build-speedup-v5-0-0f6018be8dae@kernel.org>


--ix4uzfxd66drmf5n
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 00/11] kbuild: significantly speed up kernel builds
MIME-Version: 1.0

On Wed, Nov 04, 2026 at 06:20:18PM +0000, Lorenzo Stoakes (ARM) wrote:
> A typical kernel build consists of a frustratingly large amount of time
> spent stuck in single-threaded bottlenecks.
>=20
> It turns out that there's a lot we can do about this and doing so
> significantly impacts kernel build times.
>=20
> This series makes allmodconfig builds up to 36% faster, incremental builds
> up to ~70% faster, and noop builds up to ~90% faster.

On top of next-20261130 a build test with ARCH=3Dm68k of mine experienced:

	cp vmlinux vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	gzip -9c vmlinux.tmp >vmlinux.gz
	cp vmlinux vmlinux.tmp
	gzip: vmlinux.tmp: file size changed while zipping
	rm vmlinux.tmp
	m68k-linux-gnu-strip vmlinux.tmp
	m68k-linux-gnu-strip: 'vmlinux.tmp': No such file
	make[3]: Leaving directory '/home/uwe/work/kbuild/m68k'
	make[3]: *** [/home/uwe/gsrc/linux/arch/m68k/Makefile:107: vmlinux.gz] Err=
or 1

It built fine on retrying (which I guess isn't a big surprise).

I didn't try to bisect, but it seems to fit the other errors reported
here, so I just throw in my error, too.

Best regards
Uwe

--ix4uzfxd66drmf5n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsS1IQACgkQj4D7WH0S
/k4pVQf9GaknatzHtEUZLl4OcA0dZad5ZhSE0DcQGKQjU1atSYzwbnkhKNNTWYnV
QDDyHPl5FOSQO1BFWWkoscGCVJ87EvIoNisfqOXlXaZpAtl1gVNFIupPnq9NqH+I
WCosWrGBwRvZ6PN2pNppvrC1B94T8IibjcPZ0/bkFJUIybx9C/1/1Q6P16yYjxZp
yUGzTCQjauKkwdxPVfuwj/gRsTPrOF+rDS4PeVgiCDTwEaX/JVH7Zk9zA1NEVunm
DPC+J+kT8nmTSTHuizukjq4sLi+/I6MS7fYTdvJb8rQVGkjw3NZiEg5Yp8RZ1NBK
0Gs+BJa4HyMF4sdfz95cMgv314gLqw==
=BbP1
-----END PGP SIGNATURE-----

--ix4uzfxd66drmf5n--
