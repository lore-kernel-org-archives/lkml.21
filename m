Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913309;
	b=hu/fAy3mWkvkOcQTeYmRCxVfMhScS+QguoS4cwrA5G55B/C00OfY1Cm0U+7yUO5ajter
	 B72sm5j14bZK2rKs3s1uh/d/N+uLXW3oHgZep8qtkAS1pEXNnAhQ6oUWUN8KDAFie0Ag+
	 y8X6dmRBcFUyurWWDBS9BIzRdTt13CxrirnWJfH3hoa4xsFKL2VBtfel1y5GfNSoiIsw/
	 xmQfBQ0cTzkIDQnsGIqBu+NrDUpsco+TP7sY+3WTfVZvRLanO4gTKgtQZ9zh+ZCFjrzcf
	 SKVDiu3hvNWalGLM/nFheM1O76O+eigpST61ptyx3Uib27bLlvJ4qtpSsG05DmzKrKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
	b=AF+4h0ms9+JGEK2xb3C+5sGnIcjhAqvKP7ylss66i1EwTWBIe4Pl7OIem4jJ6ctMIoQn
	 mWDlTDXwsZHeY8RPrpDt5enBjQeXh8HCvjxVw/c+MswVjo2fV9bo3ZBC+OZCDzhQbtPFk
	 8iDCClaO9sbbLYc5v4JZg5xRJZk9DbPiaZyWOswB3rHpDRXROaDOiVo2tYS3b4pqIpRMq
	 WrZmJf/OeKQ/SN8VTEG2IjmXDAwB4toWnjg2azeRi41+jyGX8eGl2Z/Cq1+1qcPwi5cGq
	 jkYmS3BnNeuiJJk/i1fJiJ3VUT7JcI7jsyFpMhqSCVlUYAGAlvssNIHTq/QUZyfqw4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYcObxC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196BF606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196BF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYcObxC5
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c390d79b32so97808e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:35:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913307; cv=none;
        d=google.com; s=arc-20260327;
        b=p0LYC5j0TtSFAynJe5pLXPSiZm7YL5uOIa5bqLVlUsfIapRCtzg5xDpslp1mX1xbKg
         oNupKe+XPtPuCjy8eZL4CM8OiF0HRyaeQNIEcwkjMfiszRtgevBzO4SeSQHISOlO1YCv
         4piVwNyg9WjgbxX1fXzJ01G12nliDESoHhX9uPA0/spj0IPLpkr0/HIQmX++TELE79ZP
         o6e207VQnccFi7Da6vl4i2abS2EpiuLPcAtSjNOKdmuew4W59Stfkw4H1WyrHYMaOLQQ
         GoAl9YMGTqxZtgsl99o7tkHJvLm9EXEHwvfc47VQXtoDYpjnF3FHcDwCdD0bwJCWed1u
         zcPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        fh=s7CrGyKMGA+57fuMh/xLqnwGhY2WW5eep/A5GvC1Yos=;
        b=prjBWg4zYdeq+wZuQyreXl5VpkPwVSpoqINlql7ZKPGMPURCwpNMZN4UUnIQNLz3et
         QU7dNv/C1hSTGS3zCrGKvR8glLCbov2BVJrfyXPx2nlZ+6iMfCt5VtydjDQvucyDT9pW
         k7E3i0IQqQLrwyrcm0qI5/s0Blp2E4+kfPgbX7gvo/J3lr0GtTXu4jqP17juoIY133j+
         9z46IU+l+blsDOAXibkbOOY9hKnfUj3f+wWNawLs1eHelGpWKyU5ouU/LmmF6Y6VPlw4
         UDRMYpM5CG/pq+RvQ4VnQ4D4lMIadVVwpeIarT4TUeVR8lLNstvtXgoOW/IPBawre67/
         PHlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913307; x=1797518107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=ZYcObxC59CWEL1OMliMPG64Gup6Cih9GbpFhxQ/iN8UaJZg2C8KHloNiVOVrnaVX6f
         fIJkJPnx86YpCy5HylsD8U+fIjMuQbNcTDOEa64UOXIF+PR23VGcY8hkquWd6NCPyAbW
         AqELL2XJ4GS/uxoZSTWOOYQ7M/86t+R6OeAau4QBZbJTDUoI0I9RoHfLKAoFyqzAgUcF
         o3f++RaUg4wERhsJCfLO5tr772FCYIpku5nJoUpu3TelRHngPrNw0659q+lDz/u4vXWg
         L+Joie6RaOZt9HeU2bo9KoOb3esSODChQoTOJR1/5R9UVhtGwD6csuKxOPbkHNGckhgH
         a+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913307; x=1797518107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=aH3xMDlb36Oq/ZjQkpk6qUFkfTtPbGEjYz2G5otFbmoOjWtb0Hloztw1p9E0niawCZ
         cKacWyAD8Gc9fVbuwW7eI+YnzsW6Wu2jLuIRSK90aEimJwRmxKhU113gEI8t55YftNhv
         oa3lVWbF1c3JFYPlB9V7MfQocatuL16wIbuh39SrHZOdnG0QCgViiWtcZoARwH/qarFO
         ljaEcQ6TllVRu0hCMMDMFDEKcvFd2ZZ0A8RzFlGRyyS2+yvnBRHrf6frkm941CHhA0wu
         /zYWFUaCp/yEp+Mz0dMqiubxSJe5rTagSPm4DaXjNN83Q0cme/uOYYG5l6nUieeSzbSk
         aptA==
X-Forwarded-Encrypted: i=1; AL+hErF2Y+hKPVygEuw1psgOAiieG3UZTP2tGbKd0QHYZnRRe9Xq2HNke2XI4290HXa27FRhFuQXuoU+MeQ6Zhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj6uob0yyMUQnpHK3tV43qH/ITiX+s45xa2VwEcZIVv6d40u1u
	qaNzuwbRZVXb6CQSxGayeJ5wlNba04acnI9HNLWepfgPDAfOvbPKY4RPvCj0njOytPcBRvqsvJF
	oIn2WU681edGYa6zr7FQr0GxSM8/s6IM=
X-Gm-Gg: AZFdTZdMifyp3TEhePaYJRoHvezlCXCQ5fAWVMO+sFNzUxLhlof4U7MdbvfP37kLDOY
	4B8t3TyE0TkoKhIErJUQ+8T5wbt69sxb/kepR/7rHSA9a4nsdZvrm9Mm//ytfx24MFZcRqoQnT2
	IVgy6N/bcJnzXsp1SqK1eKJoB/6LjFqWV6RsgBckAbSbuxsdLgYE5YfwLwSnHv3SUwjCdVAA8h7
	yjXrFrabFzrM48YNomfHXlj87w5mrhqaERV/R9+kBgzbRlX3d5pKDwRh4nibHC9droP6zqXl9w1
	dqGrxJe6fyc6RSw9Lhn2JknoLjozaQlI+W8oB/hb/TeipqYQ5kQy+y8+MYclu1YM8JJjj7z1wbS
	iu2fjATzGa6gxOU837+M+ylTxahOfbklQ6qo56gnerBVHhOGvPTUt1yj2Xas4m9h3ayNiY++2Ly
	q32E0tFJFhRyfPigiGINmLAXb/BBLEKKC49Id/qBd7i6GIPw4CpF0Uearffj69d2CSRUvh5Erqh
	jANhLbd/zHwiSLcpr2kslH3lwKEyxWsTqkh4qTooS/pfurSofUAA48GPcdthcEQ0jKSV9+xHQ==
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr1415699e87.6.1796913307189; Thu, 10 Dec 2026
 06:35:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 15:34:55 +0100
X-Gm-Features: Aa3M54pvPRfovM44scXWA36Dn-9cp894R5eX247cFNNPJXkjE9NvhSFmhO7NDAc
Message-ID: <CANiq72=Yn=owcyTGm9bZtW1ZMW_fggsRu2dGH8oRZRAdzyiukw@mail.gmail.com>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:30=E2=80=AFPM Alice Ryhl <aliceryhl@google.com> w=
rote:
>
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().

Sounds good to me, thanks!

Cheers,
Miguel
