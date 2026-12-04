Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796396651;
	b=RcdW6EmCjjjWOd/CrqD85KPltU+OadUVfbMZnudkBkzc+HiGOeiX6yrEc2P/MwWWyAIg
	 td+HdGZUsbBA6OfnaZhbccrj5vuZtXYb3xDhgxE2wYiOxANq6mDKgPIJdHXAqaoSMUpSc
	 f0aCNqpMW+tUN22gT4P+dcCIXA+6YcCCpvSaEAFkQC8YJFk6CTJ5UyuFhyw3bRkQ3Vpfa
	 9eJFu8Ima0saOx45eKs6htzfOv7dbZQVc7pSGZ2dReGzzTU09F37RSyYq6BpQbu0SPWT0
	 Q0tSijBM60mGC0UQpu9QdQH5D9swJbvpp8UtbEdD3fwuoHWfJBgggdaksXJDxElmGcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
	b=lUU3nPbnZAGQgh7lwG+MnsSS0Z/VMUfyzJ/OeJ6LY5FEk2sHyFEltGFMoiPyysHglMl+
	 ARoLD783ji0B6/1ngIaErLT6xDBQ332+9nCJWmvttLQHQkiVzTrTC0KhKNoy/9Ary8hcI
	 t8hCOsZzDQFzq7HRSHMs8GTiCM6eDnpI5WX3Kac9DL0WE1FfLaSDIPiZg70ZM2n4Va18i
	 Lw/yba3Vd4dMGgWwNY5iU6oDHeAnnaA8yG47Lk2WG3G8aTVNC49iu0oyrweShrJ1eOCnG
	 kL/Za5AKE8beuWhPFrxk8LCeg3tddZi4QtUfpMXwXnU8ezb3UxzQlCeKhxHzPG8FA4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6oQ+ON2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B79606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6oQ+ON2
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso579311fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396649; cv=none;
        d=google.com; s=arc-20260327;
        b=ir2Kaw8Egf68xDaawusPuUDwY4PvFCyYBvrJfYH9eGvLH+ytas5BdXMYRXMS9swj74
         kJUnhsYvygyeUtixd0Z/DQa8yc+cSUzUtBd3TPWcou6C6YLZ05bvJlOa+yxi8HaJw689
         nMUmlwllGoKqDM6dhuyT2UKrumX0rBA0zx7FT+2XQB/Miq88HJEw+aEq098EBCclnLmx
         M5jYirWAx2d7HNykR847HFFPAtM3pS9rIpL1PNxWS5AK5XoYkDzr1dKTF3IeGy72RInS
         ZCHOe7Yc1UYWHFpy046D6YeR48vqdRYY3Eucv71LdvK9GlZ9p+BdKrZd2T/QNhC7bn2C
         UKdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        fh=2+vfY90QG1/V60GYVgeSxXCAM/5X4QvzMtyxoXocbtY=;
        b=o0NAtcpgcyi0Kpw1vLcYqtgYq1fVJscHrWwluOcDJDN44vSs4R+BKfS9GYY/Piszd2
         KTPY/ZhuxoJzU1Jr6F3ViyTlUI1OrSVD7kOfAzavE87O3yWsey1pxJQ02lfvjxlU9xcp
         fR+fECJmjFzVu3BVYST+l90A7NKKHH9fYShiBc6ym/QADyR5tICAtfbrF7bSCXhVEuX5
         IDOPTif1SauXxYnih0qLWt0vR9rmy6cpGm7jPqzjuaVJlmWeI7x7iWCZE89KbyIKFBwa
         UayLjsYw2TrotOwyCCuf3B/DHkqnrvbfKuyeFlWX56RY417XdsLTmr4Pf3IXGSHzdYyU
         NZVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396649; x=1797001449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        b=m6oQ+ON2ZtOo8+tqB64sKVVXfjp/rMdDaqnG7cVhhQ7XTFxo/5Bb/bbZqvs1hFzLpg
         muf5Zz4nrIFyuB2UvZ/vCe7HErdEUuKpLjV0qLvSPTP/QnjgpGmQHtAlKwmU822FOqTz
         MsTuzpMEqdwNcLb758b+x44Eg6sDJawe4CY73iTIU2nrprhuOembLu4IO62uWW0wQzul
         yB9xdfTnFTELL2/5w851+s0INFMq3/PJh2EwSF0CxOb00ktYVlX2MiMgIvSzj76q1P4z
         xWT4hRpSzdswImaf92QsFKaH7DlBBG82BNndu8UepCE/6OHlUx1+ufXtxU+IzCnIQXkk
         IuPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396649; x=1797001449;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0FfQYLni78Nid5Ve1usUlI5ptqkJFh6/Q4dlbqRshSc=;
        b=ZVcOhYwbcxaVFZftQ/9o2M5zMG0D2F4XAZIxJBwRYkvKDx76mqc6T1BP3jQ7iJ2tT6
         zJ3cmsch2DwCbumCjYoGQuZIKaZQYsmlwd45HiTs2w3mMBQiUo6R3fxG7qNdNnvOThJq
         wgBaPK7NpveA0Cw4j/yZLjWDgjME4FwY0HKWXlQuAovo3F3P2SGHHvU3do4I0G1L8wyd
         ZWvPrbHkoxKtUEJXRt4Nn8uAz8NfLO5SkSMNFtq6+JosdKdSTWIbciYXRIVZMFHWcY/q
         0AG4XHpAZio/kWhfgLWK+kxhaS5woq1hMnloBaEjlXsDNrTRrvFDpOFNsnMtrYezPFxl
         AlQA==
X-Forwarded-Encrypted: i=1; AL+hErH8CG+pVCWBDvw6TVHx7qLyX62iLnx2NtZBbbpDiWijl4vuHRpySRVq4Gxx989soY55qBAOR6GczxOMNnQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z98RE5xh9vo0VqpnLmrJ+8Vfn3UekqVT3gFDzYtNoMMETUVskmX
	QwpsRCqL5C3asBsqaGehdqoLSvulU1InwGhdsRUszOaXLM5ejOl4WmoVALFhn/LYc1JH4xsFkYD
	6OogcuQrloxK4hbyclkCiAA48WwV3wVc=
X-Gm-Gg: AZFdTZcYbmbEP8kbzYFw7N1xljl76UsiCAei74PfE/Ep4psy5DKiwVauc79dGK1zEJ7
	hpDKitUZUsz0fPj5BIxUduEB9I1s8kLGlQ9dnFMv6hJChrqqXVrNz0oHKYM3hf1MPEUu5tQ0zaz
	stCKUAVqejY1CkD0dKW5jB5kr3Hz0STWPC7iTmJrRiunFlCflzFygLyxfdeDz34rQlWJ8hth+hJ
	bi9hc6/zNkzHhlIuruLMK3xEssCD69FPqGGXoW8vl7psFOsuNVn/gGBr8rgHBqiW15jfwPFkg6u
	Obj5K8CHa8xm+xGbokX+1+blrUSrgyZI6itL7jT3lAvHjl7Rcy45kOY7ufrJY2qchyKN1U1KyfI
	cu2bQOSmuG6C/ZUhVWxukqt32sO8uz6ZndWhmSEae1WGhoc+h8ZYEYKOh5GSPu4hxMSH+v/i2Iz
	Ps6wJUq3400k3zSOKh+aZakRlQE5grJ0m+6uVpKgdHPVBiSpzRT21VxwtdudtOVek65AMkV8BMg
	jcrl7eOjJI675vv0CZGp1JD3rY+LkJjxgXaWjdhdjacMH/i4TSty5AaxXgwzA5vXgPcvx+q
X-Received: by 2002:a05:6512:260a:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3861f41famr579115e87.6.1796396648784; Fri, 04 Dec 2026
 07:04:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204104434.234417-1-vitaly.wool@konsulko.se>
In-Reply-To: <20261204104434.234417-1-vitaly.wool@konsulko.se>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 4 Dec 2026 16:03:56 +0100
X-Gm-Features: Aa3M54qOVgQClqBsQGsyJLOX9Qvx7Zu03A9RPYUnzrA9tAyOxmxw_mMNqN-PDKg
Message-ID: <CANiq72m84NqLhM_d0q+ZtZycCVN-3cq7++pT1V25_nMVayCyVQ@mail.gmail.com>
Subject: Re: [PATCH] rnull: do not zero past the backing page
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Jens Axboe <axboe@kernel.dk>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, 
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>, 
	linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:45=E2=80=AFAM Vitaly Wool <vitaly.wool@konsulko.s=
e> wrote:
>
> Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>

This tag is not expected anymore. Instead, please explain the tools
used in the cover letter.

Cheers,
Miguel
