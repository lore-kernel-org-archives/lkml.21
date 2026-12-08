Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724298;
	b=FLP2PajA2+27oJNdi+KnHCh2tJxvyKV4nm+27ULEq5+5p31Yy5mObvVgD6zzh2ZoMrDY
	 sLAo6u+plLFexhlCZG4RMTUBFRC5qGdFzbvyNEje6fYHqywxM2aFWTKIQdLz226PL9mLd
	 gLCaGXjcVFe0I3Dw+lfIUifP5RJD4nOdRIo9i3y/E7iIHMs4956LRRgbCjbXNWRkAifdz
	 Subbd4nS+m/yQMHmivDxbJhwrPbzphFaPSK7EYLC1BHE2nKFxan41MUw2vXCrCY0R+We7
	 x8L4tvs/Qr7hjSlItQcahAULQ1WFCXbeoOGRcy+KhEePyZAV/XtHcCT8tRLkQZ8QCdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
	b=OcaOxjb54WcvuEO0H55skGdY2fkXBwvvoZVBB1niGYSNwNcbyMtW/DCi9s/JSissmPfS
	 2Gl7p6xKEos1DjZz9eSszBZ53I1ea6iYS9lNC1KaJLkJQobzvDYnn6eXVtz2xU4/NQFaK
	 gadN/FkIvz4/pU5gUB1GED0+rrh6qsWARFqNpJe7ODEMrDmltKhmBYTjh6GKLOZ5d4u8W
	 9kl7ONH9pSqiwZZEv6h0u9sOc/qCl3x5lqiRsjpyn8BzwNzZ+7B3meoLwGB2+uH5V29N3
	 dXdiUzXfHgSqmXqcXXAg7Xku5fqENU5exWOnCtnfMP9bs8MaKdxW6V6t2f8W4aUfW8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLYCbEgw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A32D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A32D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLYCbEgw
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b023d545d6so17455691fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:04:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724296; cv=none;
        d=google.com; s=arc-20260327;
        b=M6Y13ndjhu1u/zncZTbER6zZdZ8+wH5AJmMIqhDP4LiF0dXtfBoXJdARZk83/xVc0W
         xjLog9rEDGEBAW1RAzrmAKszy5O0DK1Ry4PdKCQSxFlQivaSaXWA+eG6vPDi8w16MTbR
         HuyjCCpfb31SWsz31xG2aNWUqt+vRH7+5S8aaCVQaVwz3DTH0Shz9JtzqIY8dFmnpXTm
         B5UJZcq9CLBu7XmqvfdQc/grvfjAMSVQmGUK4ZP/KRfru6xa6pAycpAbaWuph3pD2jgD
         LnhJwgE1jJvDI61ev3gtmUOgm11U9Y2P6FpnJLWbclxhaWQe9eB6IWQ31QvRO8t5eZjL
         SSKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
        fh=Cl76KkQY4YtA07OdokIzvaaXFEOIwaeq4thm8OSENwU=;
        b=K//wOirLuSoZUxymWwZq6ETjg2N3EsNIq6waEvj48BW4jWlzW9wMpsfU3KV7eWuEap
         QD0TcNgdx44zX0WqSADR9w09cUU9JjFItD/l90kl7Sw0Rsxkxh27Q0JT7JxQa7js52uo
         FzmG6a+uUoywd1xRA6X/rarHq1mzGbClVn6t/Izmwz2eCRwmT5DOTtWHU9vhXiywUJo+
         elVowgNlvqyq9oxBA3Q+Ts4xIFzOgMDNOaIzvqy8RPXRoyzznXnwOGdNj8Ddc2HsZ2/P
         NCEIwynXFzMqo2WoRmFuHicEjMVdNPkU1xlKro99kvOyXqw3qDWMM1yBEyiW04ziJ9DW
         HQ0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724296; x=1797329096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
        b=zLYCbEgw1QkaAe5c/loDocG5fcUM51De//iFcY326VZlfighf1xws+jvEngiSBaka4
         ey6+8jlS1q3C33blm8nY2tl3nlACXiU3muoBhKnPVwwnwH+F0i4Fyr323+qDM5J/P5ga
         k9CWFztlf7J3o7zn4fAgfn90szWq2pO24EAg6T/fpVt57dcQb/NXZsi/qAk7HNxL2Qh+
         mfs8nR1EdcIqji21uiKqdTarLoYEiFV6jxxddgKmNorUS4S9s+xAt9tz5MDiqheqQS+G
         +EBzCe1c5QJVGZ8hjmLsWux+Ucipq38DNyXZWaJ3SIryiUdd3/GNf8sDD9GfMRuzYWNp
         eYTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724296; x=1797329096;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqdrAvppcjRAYOByfzdWROrKDA36oidk46VgqLobbc4=;
        b=wze5jFeA2WzbO70/RzWvsD89AyvVVWVTeEm9hNcU0Lu2yEVOGEWnGzxUXhmp2rZQOu
         Jwmk3xB6znM4+dAvHr2ARl5HEURGOf/bEPc7DjBAZNcnQ6FVyrFnNNMxl1tPYV/5KI5e
         epr7AKu+Nv7IufINbMZwJQ05abgbe4iGnti6cAAwLJirrsVZyjw1TiZfilbBO/oC5RHi
         0mgOUf1/ELWt5duMmzWSvWe/45NYS341r7oSzf5l7pP8AWJ5Uz1DMokwHPcsJfOtyF+D
         uFimUbOPxVKiLpmEk/Xg3rmXxPIStBfmEizZloBlnEYw7mFfZRHtLN1Asdbfqki2CoA1
         AC2Q==
X-Forwarded-Encrypted: i=1; AL+hErHMMEQUaOSu3QYmVWqxjqA8PAYFE2CYSXVSbHn5x+7Vyf0WNbqCdXfPYD2f2k7sR3uBAkuxZUzXe2H7PI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrB4YoNYORIA6Jat8DQEvFFxeFtiOZnLYb7MKsp89PSxEuFsuO
	PI9MyRmqOp5tFCHhjSVt07E0nAxtoqsWf80ogU7mzp8EG6tbkGzUfA8QJ3jhcC1g19+5b+h3qML
	L2U8CTax8euL7LeLIMCJv54DVfE6IML4=
X-Gm-Gg: AZFdTZfA2QG0dDFTjpVleaLdVJNXwde/7TbVeD8KLl9lSXExGqhnhoBJxJv1GyO2IQE
	WUZW441mUc3L59Umw1gffPisCFKNZyuRFU4SkdjO1kyLNQsvhzp6cBI/r1J94hJ/YzN+H80SL1n
	y+nrBs91/PpzsjKzanft8yfMLHxhkzkrIVGtmYJ8tL/YHoCOn6+aLB7DjxpoG/o94bgGh1ZmGYo
	j3wdQYTLt8qsDtozUeyesLlOn3ABZPZoCZZIJKLhVpINMYCVdICxNqooqWuPdgYe0Kf3ZtVTsT9
	rTI7Q3c24sqEP85f/ZHcrGTAhns2rl1yWb0kSJu0TjT1cjPNufurMQXlu2vk16W5Nc9UorCMVo1
	JtzqJqOFa2oJTdKMvGBuBXf2YxobIbY8lZZWbkiBsH7Wjg3TOpFI1wTgB15bCMGwH+7CVnzjuMH
	4Qpm2BrJDBMsmiwYG4QdTq9pT8jnpLg8DVzXEXbZYEOAFQyWpZzvaG4PM=
X-Received: by 2002:a05:6512:a96:b0:5c3:a60f:3632 with SMTP id
 2adb3069b0e04-5c3a60f383amr878731e87.51.1796724295335; Tue, 08 Dec 2026
 02:04:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev>
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:04:43 +0700
X-Gm-Features: Aa3M54qKTQdPsBveqxLzmlY-cBT0Jl_Ve7H1bPhLINDH1AwLUn4fZOqrBCoY9BY
Message-ID: <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
>
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.

Guess who predicted we would need this? ;)

https://lore.kernel.org/all/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdXusG_EtkDNY8=
cbLbGtAw@mail.gmail.com/

>
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
>
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.
> ---
>  mm/swapfile.c | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
