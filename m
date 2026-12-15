Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368645;
	b=Z2EFcYyLHCh+AZS2u8rkk+Uz/KLjlwYRIwkZCvcHG2LZdxFa3m51sTvmwXmqTsdrrxaK
	 kGvJ1C9rmkSdbcg1pxU3ZLEU43U6C36yx+l0yJqwODX/lxozmRlSBKbKvAGR3JATEdUxZ
	 LMtGy6DOIxVMucn2rIMDSbs8z4Iwf/tAiQ8mFqA9sqkeD+BxT2R0kw1gose/vUgXx9d1h
	 X6RX0L7boCAX4kTOaSmnNL3mPrZnjXfa8fnnRjr9wWu/99vQOq4SWkKCUZX2G2ULQMKoM
	 Q9fANwuWsZ0ZhtJvEe+NIDMsogUyZE59SIzWyyfAJDVbj5jFl9UIeLi2snoVQS1gmLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
	b=dKby/pAqn9f9eq31cxdz6RLV35N7pA2ei047pZ2zcSFy9mr6cTzTO25/jxuLXd2xj/pY
	 mrHPcQpPL3Xx/5RNxQmKn+UaBphhsRvrHtqyXyAE2qc998DCqZT4YRNxab2+rI6yLfziS
	 grhRnbhojXxSr4nLkCsCNAW2iDyvpm1poHEVjnRFHbT9j5Uuv38sckIzDYKMVon0wM48o
	 pJzrYHA7M9PW9sxWLxef4Hqovo/oTRyapKCrSyV1HFktc5FwIwVJsSvDyRlv29BUAgt2H
	 OsFQPO8oiSaq+bU1tGPkXqg+cpaTC329DeBqC8klGyluvCPK23CEaVqt/2kGfbHlhXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbt7+JMK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B509B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B509B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bbt7+JMK
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso1067462e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368643; cv=none;
        d=google.com; s=arc-20260327;
        b=ZIDembgV0xbVpNiqVKHkGY2GiXDbS5qjvI4ne41m91dGqN9HDbMXwtRfYlku4CJfp4
         YlXomfzFbjtAvIc1ayYxJwU5EewhRTFs0SeLBv1bHOiFTK59q1c6CnyXxWgtZ25T/Nls
         sghIOH+GLOpeulbL8wvveDxcchGixghC+Rl8LOLsheOJEXgQ4HfbuJRxEa4CcCpK5csW
         BMZemQxBkxka6o7uJM5wpe/sV8YndNIjGkvukPgZyncSs2fMpGNOUPYPblEji7Vvbc3l
         nBNUXo4h7rIAvVhxRSU1p0qxzYPO6yskL6P6SxuSL8hkup3xBDeL+LmvI7kANEJi1bwZ
         ES6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        fh=ykgV+4Rwsj1/kO9q1IiZPEF6d9SPZNTLKMsyTOYBX44=;
        b=ld30PCRFrFWJ2u56nlyCyxzSW2ZHaSc6i7Egv9kpAxB2oSjgt+RtUOr9I33gxxRsBp
         MVbUVWloJ2RaSQfIKA5ueUoVZWv0cEAg1Pwe1f4XmB4dL0qpESO9QP6JiHIcqa4G/XZn
         6ujHieFaIpKp+5/fB7thMfruz9z17jp0Fd/DCiGtS7lnupm/WHMJppVj//n7yMkX4uNY
         73bWPyhHuShHK4fln+ZfuOrK3AaPrlpuX00bbw4HNoJPOV3KYnxbwgTL0iXZKQuLWMhJ
         xEHtTy0rTidX5Qfx3sXrWFAmASrPmfCPassxtP2SeElUojo0+JI3gz/oEZhOCTUO6Lso
         bsMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368643; x=1797973443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        b=bbt7+JMK648SHln+CGbIg8luQF9fvTtUjkeKqZWqaAg2Zw9lfR/SCsJoYvVYIvOsJC
         bltHBLPkd7NZcE0XjDIvxzQhVjETZqH0tS3Zs1+Jh4dygSCW0YIjLCkC47wSTxfx4L49
         XYHL4CTtnLf9HjKo2YO1r4Uy747FFdL/WGM1SbsCDiVfiXzoEK7aNTbcAGDMcz1WAuyH
         ZXDm1QDUW3IxZ4C/2RnJRR8GY8eQMGBNipthSFWe8omn2b0nNTxicXojUG0WgoEAq3Ch
         9ZwB+kGdzh6H3qduY5Th63Xu7Q+Osyr9ElPfYQy7sxQjjTiW/0uOJy5D8bAMopbTDS3J
         MUBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368643; x=1797973443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        b=bLDLKcJaTlzYrHC1wLeFEjsEq+VlXkiMxcN/sUWa8jBC05CX7sI5YLGNIzC5LEDOD6
         W2UzCc4ZvtyJpBQjr2Pf+nvg9XA7fYJu+KJUlDGitKKPIqRvrCpTW8l3NHaIYipER8Ze
         Syd+xXlsFGyhCpacET20d254dWr+ujFXphXGFG8bHAhbflyDej0taRXsXIMs97E4Jpt7
         Lm6BVCXzlkw3FG153SyKEE8kQCy3G+Xy6dinZFjoWqTD6Jj8DMFrzlT1cdY297kpqMB5
         CMPiUxM4teX6P8/0/VKUSFZ8bZwrcZ4ypzpdBoEfl/TuzB+UDAsEKiqoGHEwx89eICWq
         6KQw==
X-Forwarded-Encrypted: i=1; AL+hErGBrDXvmB0z3nrytX4S1cxb9l6SwUd14scxim/MM22uSRt4WV+w9+Y40Oef9oxo/o/2p5zC4NOuEBtaEUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxIIz4+EHCV+1OXRtmZ/n6KIjXyriUYc6pOeCN4zdGz0GejYc8
	wLBsls4qhMDUnmZ1zSJR1ENw8gqRCDfayFnh9wZpIqEpEwzPyJA+Fx0lv7kVj+gX7Q+f0hfAb50
	F9iW7q6/0h/PTJtIh2B2wONhsuyPolt6eToURRIBm
X-Gm-Gg: AZFdTZd9uMrpiK+d0jXuztsbDrwra4tUuYZVxYAPIuRdQKC3EmvRxaSgZ72jApsHKgS
	6sfL6IXebypaNPI6IkoyYhUzlKQk8S4O2uYxHHMtfrRPUJhQhTH3ysBis6NzZEqKBpgs8ahhZgM
	YT2858wJdNLDaG7aiFwRAnOeVagKg1OC1GcTG2JcAAsQHy9vayyDN9o8LAJaQUcqx7wPUmlt2gq
	tn3RzVNPGGYGsGPR6BSeCYLs1T73LLcsd7eBrI7DAPmf+9325xb5UAUM27VDUm+HSCS6PZl3Ect
	mmraPg646Tjlh8N3SvioA+mwSe1KgfWgFeoXaYerj6RypN0fH0YORaLdhjIF2as78M5Wsz+NT8h
	KHODy+zEavd8jNZ2BLU0eZNmsLY+3F5URArsSCI8fr4gDv8VR15Djqlo=
X-Received: by 2002:ac2:4f09:0:b0:5c0:a65:ad2 with SMTP id 2adb3069b0e04-5c54bff6dc7mr114505e87.49.1797368642387;
 Tue, 15 Dec 2026 13:04:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211011419.3785272-1-yuzhao@google.com> <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
 <ayFnLzHvpB8I-nyc@arm.com>
In-Reply-To: <ayFnLzHvpB8I-nyc@arm.com>
From: Yu Zhao <yuzhao@google.com>
Date: Tue, 15 Dec 2026 14:03:25 -0700
X-Gm-Features: Aa3M54pakps7b5Eochw4xvlGK3sJNLQCW2etb93GAWyTsddnzLhABthVyj6gL00
Message-ID: <CAOUHufZ9Xi0G011GJ3qBZCRS5iNPYMS8W_Yw3fY8ogZoUhcQ3w@mail.gmail.com>
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Vladimir Murzin <vladimir.murzin@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	liulhong617 <liulhong617@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:13=E2=80=AFAM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> > On 12/11/26 01:14, Yu Zhao wrote:
> > > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-=
map
> > > reserved memory") rounds each memblock range inward to page boundarie=
s
> > > in map_mem(), so that a no-map reserved-memory region that isn't page
> > > aligned doesn't end up in the linear map.
> > >
> > > However, the sub-page fragments that this leaves unmapped at either e=
nd
> > > of a range are still free in memblock. An early memblock allocation c=
an
> > > then return memory that isn't in the linear map, and the kernel fault=
s
> > > on the first access to it. For example, a 128-byte no-map region at
> > > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > > unmapped but free, and the kernel crashed early in boot when it zeroe=
d
> > > memory that alloc_reserved_mem_array() got from there. The page
> > > allocator isn't affected, as memblock_free_all() only frees whole pag=
es.
> > >
> > > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > > allocate from them.
> > >
> > > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-=
map reserved memory")
> > > Cc: stable@vger.kernel.org # v7.3+
> > > Signed-off-by: Yu Zhao <yuzhao@google.com>
> >
> > There is another issue with sub-page NOMAP still remains [1] open.
> >
> > Ard, Mike,
> >
> > It seems that conversation on [1] ended up without any conclusion, or I=
've
> > missed something?
> >
> > [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vla=
dimir.murzin@arm.com/
>
> I'd rather go with Ard's suggestion of rounding outwards in
> memblock_mark_nomap(). IIUC it fixes both this crash and the
> pfn_is_map_memory() problem. With the rounding in place, I think we
> could also revert 7ace06a01efa.

SGTM.
