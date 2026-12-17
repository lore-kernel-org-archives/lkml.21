Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475540;
	b=RZbWm+j5pvhLzqVhF5wxxysGg3CJGOcCqnOYhVPd4G07Ww65XBk9aA7fSpScBvH/su9i
	 OWCyJPMPCG4QV9riRh9Q6Wn6ZUYw2x+ccVJ0OXPHW931+swOOLdsjCAiOQZhrNav8iipZ
	 /Vn1q0zNFQpinUiBTXEySAUJx5hlk9R7nRv2manOG2Pruxin2IW8E8pzXGExR6rijQ3GS
	 B8L6c5suwz3gw3/t5ycluAeww5neodkYeycCdF+AQRvcyxMs2VozLlztQXUDIOB3p9fP+
	 HyPU/VHGo6fANVeRxuUTTIDJbRC4wIXNuDX5U9nHCAHn1MCqnLKAYxt9sBaWP1t5OGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
	b=bg6H/af4NJeZd75xLa9X8NZhnKyqDsyLrsofflNK4EfsGRd2LlgdmLMehdEYD9IrpVlD
	 m2m4HneUh3S9mgndUDUguwDLPwB2z9+m2EFyG85IncekpNVS4IMnZc8+HTewff00Wq2Fp
	 fujwhP8nCn2gq4WqYNm6Vd0ZtrGz8S1sv68c5h5q5ZRxlpyDCmTi1nWT6fE3PZiu7ZoF/
	 A0QnBNl0e2MHT7afTZpvrSUgbg7s3KQvqBerPWlQwiSVojyUyY2UezPpxqhFuRj09mO+s
	 j0PYWYS0KJ/KHTvDsJM8Kgb3ISDeh2qGyKdQBmvTSONC4rBG6Si78TiHX0SNSARU3Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW4hKuSC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE3F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW4hKuSC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so2009365e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:45:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475539; cv=none;
        d=google.com; s=arc-20260327;
        b=KHh8cPwSckEYcxrChBJodrNxcliJgjOcTJnwq7OWnItZHbY4sfQUn3/+uqvZpM6yKf
         LrCajrERUDSorJLhLl0mUEwjmn86d6kea4DjdCkCiL7RjXAeNbVWEa8AUGQEyD6fasYA
         89OIKWG24pZ7GyG4dsrd8P/tH+nDVPHM4haofLSgMkL4PuZE3AiMZ4Q9sTe8xQZJhSPG
         ntQ1aMhNa9HUcDn3dZJHeodgTRLTKOiEEG6g07hZ+JvIhMk6IJ1kr8Xez4gdNyqlf6Kt
         yCWTTkvgC71bqZzq7b5et7GgR7RlMMgmBQ/C6x7XdE7N6+kkF1KwRgBY9GmUunuZWJ0E
         e//g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
        fh=WvJtpdW11bUIVZ1AvFbkmIzoKDyz6zGOpoJ0RNOGJx8=;
        b=aShBn2ZfqXT2L4TN2AYJaPAR34aKxdqU+PHg2IRuZaiZOzVSbICnZphB2zoWnRt75r
         ATzPjZL6CTrqcL+iWE8zQ5qIy4YWbmiADh89NHxWZIWjxGH6SuRUMgvQH7ktyKf1lHh/
         eB4qWopQvIy5AWZJ2WyHM79nCZwz50XzdYpAXcEeQ4igsC1FphTU+MbIpxLztFIerMcs
         EYefXx4ILSxNjAS3oq9ybfpA/vxG1gx7ISyAv9TFk4wi11UWNMzEufUB4vYn/t+Cgp6L
         9GzMmFpJkUNK0A82dNXZ+riMpsmjRxmjSqfj6hPKaFhPkyHiL4BoK80MI/EXq4DuX47Z
         4u1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475539; x=1798080339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
        b=lW4hKuSC4sJ/p67rRbJxWn4xyE7C0ktQ4Sq3KndhD7DIljA7xd2bAdC09fV7cAu+ep
         AtmeAhQ2qT6n1rx074hngV7V/nPrLJy38RpaUVW00Bw2tSBCNLl6d8Ka3nb+BUCzx8+Y
         v2118yioYNuBfElyflht2foU5st/njFNi8zSxLspASyWvPnXcfXrIlqULLCQJT64lQFI
         xFMPhIn1yL4tv/glLYz5jVaGydwV6t+mBmY+WJhEqap/IBupZ+dTds4SCK/z4emUdRl+
         aJf54taTsi27TFM6guUVTOJjZaQ0OkZRK4TvzHPqEUaS0NPHFDv7nbg43Y03JI+/XZbs
         6D/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475539; x=1798080339;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
        b=0qjtH59Z1MzVq8d+uW+PXE6YFhhG+8mAVI6CeO5OEITKt233kQ9doWMxJUVb/k6rah
         zFbyBCAHwdErgt58roMTEtuNdHu1u+8LslPmFYK+9wa5qop4U1DTeJAJHvaHyh7k1xMK
         AvtslaP1bBMRnhpAY7nybXzp/+NBwsUGnO58Tqgf8miEwt3qljlr3rpobIMtzGZYUzoJ
         N8mtxd2D74i/fsWXZzoS3Wfh8c7P46YVTqdkk2fGjU9gp6dycUjAFYBjsjfxE3g8KVGB
         hgjGFCjYzDmqggROUc8GhjkkFX31KRSwavLLf2ZYEuZdYxfqg5jlS0yUTOzBeyFGeAwh
         DmHQ==
X-Forwarded-Encrypted: i=1; AL+hErG/PSLb7aSBit2jFGuYtwr+owMBU1KKgj/9omq/+yr1rpjmwFngwJ3POuvUA0U7Eay53dkquaMEwxoE0IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpRSOoK0sPVkl+pXWjpSnQrNk3gfDsCC0wOn2Nwu6/muIOo5xR
	yITlWOtummRsVVv/fYMSEjW7aT5jtwHz3v6N8feXkH1BHkGhyi3ID6vp1iZxfd31hZ81JR8TGuY
	1gM4MGJL3rIDYQ4yqnduS7Ex53cunZD8=
X-Gm-Gg: AZFdTZd7VNglJtuf9aHVwe0UGSGZjRgByI5DIboxgppl5+AGrc5n5vYBp0H+0RxFe81
	OKKLBNpQcVTxUil2Mt9r/OEHDhqMoA6ubBQocAN5+YR6mnLiM31RDanFJ8x/AILuOIQygRR3jjs
	BbxMrUlNU4QJp9wBoT9n4PI+0UOSIbZMtqlYl9hNc/EmnbiYg6zmpM7i+2st1hK39FULhdfQtuI
	SRMHET3MKYZC5boU5tf0z/SQjZkORZYB1U/+OkGbhmhFyyTTTzZL8tbx1gl0hBYkfvCo0Df4HkQ
	rLvvBQe8nsYkaDtzCD9bYQ0jqVB5wkr1lU0BCWNtBR3jWR0pv6Aa6huLm5cbBoTP3ycDOKrfKI6
	upJip3zXJlddeZ6JSJRK+SJMjYBasrkgh4jwXPf5Jai/X9cBrC+g39+j+bbUhsSLDYxcL8T7t9w
	uZruip/FxmglacEMO87sQ/0cBr7V7Rgy088n5jgN+KJgvRoUTQljmHkzFfAqunVwAboozlgMRVF
	co=
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id
 5b1f17b1804b1-4bd9e12966amr6946825e9.15.1797475538946; Wed, 16 Dec 2026
 18:45:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com> <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
In-Reply-To: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:45:27 +0700
X-Gm-Features: Aa3M54r_WtPp6RDCqICcUfxq-Ah-QbKVVButVblpfF46-yAEno92IDeq4u5crwo
Message-ID: <CAKEwX=MHXUj0ffd9Yn2cuiCYHnS+VkyNuBDD2Veizjb7a0HUag@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable
 for defrag_mode
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:34=E2=80=AFPM Joshua Hahn <joshua.hahnjy@gmail.co=
m> wrote:
>
> Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
> non-reclaimable allocations"), allocations under vm.defrag_mode=3D1
> that can't reclaim can only fall back to other migratetypes if they pass
> __GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
> flag in its atomic attempt, it just fails whenever there are no free
> unmovable pages and no free pageblock to claim, even when there is
> plenty of free memory that can serve the allocation request.
>
> Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
> wakes kswapd and can fall back to other migratetypes under defrag_mode.
> Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.
>
> In a VM with vm.defrag_mode=3D1, atomic attempt failure rate across 6M
> attempts was 99.7% without this patch, and was 0.005% across 20k
> attempts with this patch.
>
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>


Thanks for the fix, Joshua!

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
