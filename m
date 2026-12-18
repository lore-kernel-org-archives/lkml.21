Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593795;
	b=V5Zn/EWknpXYZ1Vd5jjViNvRz02mwWYhmVjvkNYbfvdtk8qM5xlrM7Ac4FmKr8KHGHuU
	 oOCcj2Xw5OUvztPKuOYIqZ80VaNl49PlTHg08Zn7gPDWBbzKUDkyVSqBVsocfrPFWCaVE
	 kCjhcQ2+ua86XYYeWGWSKX4pwYKf6oKcPuvP96Fdi0cciEZRotuIvpdPwhpLxpU6r2sQ2
	 II92qxFUGBRRWUM1zXpxD+CE0WMWt+uzFD9d2QgVMu/kYP9eSfP2lzA0TmKSa3AHWR5/E
	 O04j3ZS+63ignDAGWM8fEXj7fxeALf9uZNM+vr0UYshfyYdOp5nUcyvtlx8KRhUWulQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
	b=SR9thZ/b2Quj1Z78e3iaN+4LUhiCI4WCWABNWd9avwGhL+ezTDAv7hNxTaNQCJh4V8H4
	 nMcBtjINxhXtCD0N+8lalUsNJR5szR68oL0v5Rvnbx/l85p/HyWiJV6lv2niWGYKe07G7
	 84D1gzVTrUaJ2SDu2tUZQjpgTe+FWPSuYVuJQvmAyztMSzan5h1qhIZHhAE4d5g5JM/UZ
	 UufQtxVUkDIiudbNPyr0vK/UHlMuevQn47j3456z+Pt4j7HXXmqh0QpyG3dVmAavK7oXh
	 a8nC/ZWqBaKVRtktCl2UtDL5NxBsEahWGI4bvyixAZz8CrNtkmvnZzpsN3P2UGW2Y1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrb5vgYH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B72606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrb5vgYH
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be4716d76fso187019e87.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593794; cv=none;
        d=google.com; s=arc-20260327;
        b=RE6iza/z3BRVFZxWCSqTF+s2xc3lYl77mjjLUHhxsRIQKZc6JTSXSk6cIlLG+/WINp
         Uaf7BC0Qy8YXe7qIt2JqfulFRwFYC7fqQy5PGzUvBTXWhzpmP3MWAmShE4vCR8jY5OBc
         YwsdLuDL3YU5yOKCELvWXdB0TfLlTTZX4ceNfoZVlmpTy5VsnfrGOwfj/QpF8r9WYn3I
         ajkLqms1183mBtv6W/1WoxVuQPCVcIIhVyQy9eOESR7DcB7dp9nBYp3/nbDWjpeqWO+b
         QOo8MhxyIkTXndWSgRadJHIwDRihNuBcBAK1esDqpSyUc30hnKd3qUHLSERKu+i0Shhd
         bgtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
        fh=KoyrqMS+KEByQP5dbgH98dTGpnZGBAAYXE1VUqOEQ/s=;
        b=UalzaVQJXBdWAlq29ZHxeIjBL3AdLlLMhgcZIRIplk8fwvPbRkOm/wrI3msW3cB7iV
         2WB5qAF0GFRNh8T4iHsS8yg40nnBiH6Gphsn1FY6tTj8ICVs7E4khv6DAg62TQ+s621s
         mKaumr8FPvxTjB5rm8UiuxINnpmx0Xf2IMkPzYq20bSSAP/Y5ZfVLg36zzOUTWt2kfAa
         V+Bi824N+9Cx4nDNgl/4/46dTUxlDAjpqrFG3ra/vgsMg9fllvPlwQhV7GrRdNYaCRho
         laTkHmVBvPyMkqdJvks9v5nmoeke1OnKu5rgLkLFSRFAxJIAOgb+E3Bv3T03bWQXycCb
         uYdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593794; x=1798198594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
        b=hrb5vgYHK94qolb09POT8TtvFr12bwb6+Zx7EC1waq0m7R7mDJmcg2DEo7EAbOfy+W
         F6qL+7w9XawTxRShPzOhiWVFQWZS8O3xnvF3gqokPRbyimhngxUEBIrpnXyNmuWSLEiD
         qd7I0UB0AWkMcN2WBADghj3VqOZFhmGLTD+QpUA9IfJ+FhVVHiXuRqWm1tUtUHX58ElY
         y5RxM5638sY2QzfnmLmORCgk3OL4GdZ4saatzjgVlK2PcTUtlnFrrCCY09+mLGIzzPha
         GZ6B4bF2UA1qdXbOBSn+cfHX+LO2q1qlzBEI1MXRDH0sZnY0IkkA8lbxK+sSngL6qw3C
         8spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593794; x=1798198594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1ASwFcAuA6mjp8JzPcxO+L62098ZqH2NpBCEei8flY=;
        b=bN4W9pfdx6vjL6ljFQqLnldgl3qKd5OOyB1sdgFOvlGmHrN/N4fAEre652XLtdM7iv
         bZjQwG3cdvyKfc5MoHTa1FvX74qttL/+Ixs/O5SJSvq7kCluL4JDYYlrL0s6AQZCvJJy
         MarKcuGG1VnUn8rn/zQDGr+kOqynTuQ77EKI1Btt+AJn6OhDxlexFwnqKXnMi2+41BGs
         2am6e5Qh4RBLQ/PV5Wr/9EOLu8QgnXP5lh/HvqL2bDefv5J/qRfJhq05kfLH6fTypE8m
         fLkRJa2onlPIEDG90gQsdAcDI8htXCl+9wsZmbUmgd7Y2is6+gEsN0mW/DGxdIneBHT3
         d41Q==
X-Forwarded-Encrypted: i=1; AL+hErFFRcw2ujwYi0MeqX41NeVC/ofH7xzWPTtEeVImU3lKlqQ06Dtw5jNsoOwnichhL1ULYQUyMpExJbChwAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXp4JDP8Z1aQ7Y9BFnQgeFv2lL5xyF9rEKcrkIRGMKQ+VUuVnv
	xGpELB0cvYQdM0ihx4Z33w32uJuueY4N1cTZoNt9cT6bOhINTH5c5zQ/FfWWWZFxPblXZEDlDp/
	3LlksJLzFsv0DPxd4ogM3x8Ku0nH3QyA=
X-Gm-Gg: AZFdTZc1PudhYAkcKftmINU53H0ikjuEEmv1mNw3K/V5iFlzE42Nq6/Amq9Djb+vA8V
	kOUGr+VzKEEbimOSkL5vdETbr5AZxcCJ9kHkhbPh4Jd+NiPAtywPXL47pTIgrSQ6xP4UbEVx5cG
	nOJI9bRIYSo14OtHEWjIeZm92qpzi1QDRrQfV6TqVdYHI7qIKGlsI0tgWU4e4yr7PFM6d6trxYS
	imSA2jc949zmurAmklt4dIPN6cYubyVnadcvDspA17mWasAhuuCgEEzohl8L3ji9TugTdVdEBs1
	BvAwnLln2ANsCWTDOVZPA+I7b7aLflYVqNh29o1kAB07tPTwmSBXX2DInkvOyGhq647qAG0o1bp
	6K9tfwquewiUbQeWztaqCdxEGGGH673OF7c1hVEl6akXkDU3rF+tytCXocH82At8nUJ0UUYhWKM
	8kOlioG3Gy15fTqrP4q3PTBnmvaEzektO3prQXEzWh4EJS6fCDB5MD6SvXSQnLrd6GShSo76l89
	ygu/O92jJuONYmbmpaei/b2h010xqsLHXutH7P91K1OaSBHkorHqblFzZ0BzwA58pfAlb4VFQNB
	RrE8xT/cFtf54V+u18U=
X-Received: by 2002:a05:6512:10c8:b0:5c5:4aa0:da1 with SMTP id
 2adb3069b0e04-5c55aea6a22mr1795737e87.6.1797593793416; Fri, 18 Dec 2026
 03:36:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218112604.73974-1-kylesonfon@gmail.com>
In-Reply-To: <20261218112604.73974-1-kylesonfon@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 18 Dec 2026 12:36:21 +0100
X-Gm-Features: Aa3M54rU6Nw_EDHUGBqjrwmSyTPSgSMNsaFTQuFchoSM1SwQ7Y8s4yu4pMwmezE
Message-ID: <CANiq72mz2zqc+EtrXd47J8b2LdJCEaBhs6f8OVPGCxmHrisC3w@mail.gmail.com>
Subject: Re: [PATCH] rust: sync: refcount: add documentation examples
To: Kyle Stanfield <kylesonfon@gmail.com>
Cc: Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Boqun Feng <boqun@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org, 
	Mark Rutland <mark.rutland@arm.com>, Gary Guo <gary@garyguo.net>, Lyude Paul <lyude@redhat.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:26=E2=80=AFPM Kyle Stanfield <kylesonfon@gmail.c=
om> wrote:
>
> Refcount had no examples; add doctests covering all 6 public
> methods: new, inc, dec, dec_and_test, as_atomic, and set.
>
> Verified all 3 doctests pass with CONFIG_RUST_KERNEL_DOCTESTS=3Dy,
> CLIPPY=3D1, and rustdoc.
>
> Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>

For future patches, please put this under the `---` line. It is
expected that patches are tested before being submitted. Please see,
for instance:

  https://rust-for-linux.com/contributing#submit-checklist-addendum

Sometimes there is important testing or data to mention in the commit,
of course, i.e. there are exceptions.

Thanks!

Cheers,
Miguel
