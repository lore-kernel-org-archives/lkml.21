Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915234;
	b=iYaygL7BxshykH0IL46Buhia9SkES3M5fxh8agbYsNBFTv0ViE01WygHECbMmGoGKXbL
	 Lt55/YdvCoIIvXdnihqCruy4B++YVAHDixxvZADeFTx/ETNmq0cIhU+dvJHbliQRBvgka
	 UQ05Ux1vKIWgx4jusA1fImiWB9V5/JKwVw4A1RvD8TxFfjUolA6oTXz9NDmfZ/AzfcuGi
	 cB29F40kVI7oJWfTM/N5rZEj9GgkL32pe8125bZeku4WFHLh4a+taqq36uRVP/Q5TtamM
	 8NUOb6nXjIhaWrCdxjIS8XlgpAiI+iER/73qq7xz/TRTo/FkAItAmvGUJaqMB/NqABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
	b=EzEIsoVF8dQ9lSj64Ec/CeLVtQ3vWH7q1NVzd2CDOrhzUTzkIDdGTSCLWJQ/WaMlT4D/
	 tfcsg1FRRFVakRiUeRwOUw55PblNkf+PP4/ssh/aJtpWuRXFJuPTUtyVXHVyOTQde7Air
	 Zubaro6wbpxN7a5wk2Br1NmR24XYh1Bnnso8kfwqbu/fs2WyOK0tq//pXSXOw4qrx+v28
	 UUYKIfC6oGK9F5tuGEIJCPsh7Us0YeUmMQ3TxCf9qD5SpP0w/1b2A9RIrws+eiiHPcvYp
	 TTuVzJzzvF7VJ0KSWcnyQWhllJsvowJNUcN7oMS7Rrvjcp4aS8UevVn1cnLFByait6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dyu6C1Sp;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF5C606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF5C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dyu6C1Sp
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso2106752f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796915232; x=1797520032; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=dyu6C1Spk7NjUJ6Oug4xEqQG71H6Gz2S9f3lmBy7zy9yip/wttLgggBNFBTN7fBbvQ
         L42p9D+x1zbjac02lyVIVawsIyUnzW5ImWeBAwsjB3mv+kxueDo1luDhZFYnZy9XBn1W
         SohWfk6FxMBZhTENxSecRvwyZZjXUN58a7TmIjK7ga9MmPo1N/AXRyBX3BolAvo8DzXh
         rB7L2E35iA/aAeRdYydecPQvAJU/RlqnJG7ua/SE8Z/YvLStLPyCeDFFLa00dIELyfq5
         cIy68OIXaBVQ4friudLMGgjF3TEGJXtLam3yu6FmU+M8s7Rlz65okHF/3m8HqCHqEq9e
         VfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915232; x=1797520032;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=WVVZ++NoOFZa2OWRkc1ov38/1lePgHk2STH1/0kDvGE6otsMFncNBS1XDLv86NPoYL
         bRq4zSGkZs8IOYdEXtFLfSNOMjguBkkQKGvfEM5LQ7jcfXsYbSLN2278blhb/Js3K6Ir
         BZzN0dyEhxQ3rkwBX6zMdL0WPyRYcu7KqLy7mbTK9YpnPw+qpg5rfMrlYcgS+/o/Lt0P
         rw4W4OrMoPEbHRBCAhzipM5gUCoFJ7XWJoNCIYPa6j1EJcdg0xFE1Nr40NIXBUFAKlwQ
         wRkT6tvemivUVVn3VnaR0t4S5ycaYYiwkyZrYkJVvoWBBRdWTKq+VxPpnTA+bEL2Qj90
         +haw==
X-Forwarded-Encrypted: i=1; AL+hErGgOrrblvQrjf2cJDUCDysjyUoejqvPoOjr3wFBpLucxkOWwkZHA1Nj8AdjtYidjiZI4LqNqO4Hu+OiL14=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2kDvQjLi61n8eZ74tEiZ9+xZuP0ItCfBTeHom4tNkxr7vqbDs
	lkcQ2ZOVeaTxQGwJJQUlqAK78PS1FhvAbNIzKWbbcWEC2oJRvfOXA1mBGdlNfYVCV60=
X-Gm-Gg: AZFdTZdZOwJj/1205p5Vlb5BrHNzSnRrcicuNlAZ7g9QGjM9pYuWtFMiYJa+z29cYgo
	vEjNHMCqXZJsmwE+vc2IDJ9cHz3L+IZJ5ujYukjYllWbpTiiut2sOc8BRghZa8IM0aybdnv37fY
	OtaQMa9SMauyvDxetbFuBK2XX69keV/s/4tcCXIyCPrOBH53KvBIK+asVfACK00TC78Ds0dSy8K
	DilVR7RgKjwRoxRj8hSamLWcwHH9a6CW1nSPKo/wYG15L/GIQPpuRVSokb7lItgREd13sppEooR
	TqkHsP+hSdTKBz3TSOp5hwizuKSKpVU7gPWC+CqOb2sOA/MVhnpdxa3b3jbzRBp2Ji9pFFlddvb
	3YBvxsEuAU/7wnCqXx+uCNfmi9JzMuFD4Jh9jnrnmIorqkkn4rp/LImf3KH3+SUw5vqL0kBI8dD
	QXrQljeUOHQpvJ6a9S2jGkV2YuSzNEz/Mpryztf/MMtfl/WkkbkbfT0tJe83BgSprBbaeJrtIFd
	B1MT/z+Ta/DnGVr41HSdV7wcH4EJgb+2dwrUpMnGN1JjFjqXOrJKNyM68SPhblz0wQgu0Zw4Q2N
	rzYGOaOGwQm7oqobjmOZOyDnaXpygK3nzEL4pf+SFXezdo7pZE85OPId66k5I1017EcL8hyU
X-Received: by 2002:a5d:5d10:0:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4e04c3f587fmr10394801f8f.42.1796915226497;
        Thu, 10 Dec 2026 07:07:06 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b27704a2sm2233440f8f.47.2026.12.10.07.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:07:04 +0100
Message-Id: <DNH5AA7PV7KN.2SMIU4H9UJ314@linbit.com>
Cc: <stable@vger.kernel.org>
Subject: Re: [PATCH v2] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>, <drbd-dev@lists.linux.dev>,
 <linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>
In-Reply-To: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>

On Tue Oct 6, 2026 at 4:15 PM CEST, Yehyeong Lee wrote:
> recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
> accumulates the bit position s across the runs.  The bound was only
> applied where bits are actually set: a clear run advanced s with no check
> at all, so a peer could leave c->bit_offset past the end of the bitmap
> once the bitstream ran out mid-sequence.  receive_bitmap() then carries
> that offset into the next packet, where the plain-bitmap path computes
> c->bm_words - c->word_offset, underflows it, and hands the result to
> drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
> before reaching bm_word_to_page_idx() and its BUG_ON().
>
> Check each run against the remaining bitmap before advancing s.  A single
> VLI code decodes to a run length of up to about 2^56, so checking after
> the loop would leave s free to move far out of range (and in principle to
> wrap) in the middle of the sequence; bounding every run instead keeps
> s <=3D c->bm_bits as an invariant, which also means c->bm_bits - s cannot
> underflow.  The set-run bound becomes redundant once that holds --
> e >=3D c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather tha=
n
> leave a check that can no longer fire.
>
> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
> Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

Looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
