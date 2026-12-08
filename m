Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698347;
	b=ndHkXY94w9DLNy/MxDh9Uv6gFfvcpp/Z7j25f2QWQD4/3M/QLpsO41EzUz93m0fa66SD
	 lmE0/VfoDbrEIk+rxJWanTp2Ax3wsIu8XEL70ALT1g7+Oe1siitJuTepdV8Va9YNdyTQ/
	 uOi9G5GYkRXj6g+tUMfKmWIR3caqr+lM36ktdD5zZ2TlfJkBinM3QX/MB13XZYiq0aCYn
	 HNxqYE4zoFGss9tr+Ssl6ZsDpGsmgOlay0oyFs7MBkjPjhEdjmeXgkWXIBDXTlAfvxeEj
	 jMs1KyIM32rfBcpRYgcYYhmy98aBJfTivuyAClHo+/8p0AhVI78KHdl2SYf1nakTdnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
	b=3es3vyHz2662BwDrgOubcQHj2AeFWLp0ANblmd5moRPViJ/YRh1euMxldD3AWfZBAVi1
	 XDjrOr4kBxm0dLcBzzWFvZbwVy3pcFGByksD1837AW4ftbKTjo8YYRiLGm5RV6Kaf3rRW
	 YoaPwAX++HGZ0QaVaTz+5aAM6aD2Wx9n7JbCiDOS1gBNgaKAjxs3fr8Tgi6WECG/P8xfv
	 y7gB40G/+f1P94fUw3xLv9yEU5VTuhCtU53k4Na9Vag9mTMXvIAdPiNfFcioudbgePbuQ
	 9zSxu3sHF+CEwg3La2Ipm3gawQdf1wR6Jprgqa9hahCwXaSCMTzw0SzXM9IpGDqTyAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8STr12L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A661606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A661606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8STr12L
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso32127121fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:52:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698346; cv=none;
        d=google.com; s=arc-20260327;
        b=Bcg4a5RAy237mkszTy1j3KrJ2K/EMrpziUIkQay0I9xcV+vO3gJgBRt9/JzQdH3lgY
         lUvFSJt9cIWyPEIe74QpVpWbeEtwuLeI8aY7OuL/46005BUEkcu3XPKgD+uqvi2kba4N
         1JDxWe5220nYJii7OKuKXrY8+qo45r/q2JY0yi4B4IH1KAuPZ5qvuZ06jMk+YG7paMP6
         KQEBJP0KRfv3IxZU477OjN7r5dgWmyhjVq2kZ5l3Yb1RV2Aqb/GR/nYMbRzO84hkrwvd
         7vGxcZu7EcOIXJo8rObN0ocqJ6Xiw99Bq7EpbU/PRh0IhCBOC7K+IAqWgne/rfy89GL/
         dU9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
        fh=8+8b40IRhU2Lmxjc+upZ4IU3QX8vpZPlLiLwLmKyrdI=;
        b=Xg1UCPNSkGZMHlzJzzzzDi54gxbTPReXxLxmmNhV6PXjU13Nu8Qh6kKafl8JQgm5X/
         6SMzJqnaqZOUncXS35J4Fs3Bnz6BvUfSbepj+ba81tFdSwg67mf9AdXSTqAj06yWCcNz
         ZdvZo0+/X3bV+P1L0qPVe6Hr2J0/ZC93Frb+1NySmh8k+y9oJyayOkFRghMjd36ek1JC
         GypHv+Ym+yYdq0s/TktkaOqsRWVg5mozCi2jAat8oU0Uhe/h7Qbb4+mMbtBmM2oYYEJm
         pf/Dqd9HUJas6nr5DlYX35gRkCpJG42QvhCuIPuia4qSqjoQGc7IneWgEnDpJhzS4EeX
         Wa9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698346; x=1797303146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
        b=i8STr12LtUv3TNRsPp8ohNzWFAVQ8P9pXVLeUK7DZertgl9JE5C8NoaOL8KAq9KPKn
         bUx7/ZPKKiOBtIaB9Mnu7cjYe1nhvBA5Jj/OXAjZ/ges4RiXq0zoiJ7Qh9+ov9INR64/
         TCtLBFLD9sUXnQJh6wrsycZARK6T3TztqkZMUfLlc2182Z8yXRZgFXR2RlRlnQl+eaom
         qU0rcRXSmXkM3sVLHvZGJeJAEYC2S/+QJOF1iUC/1smtY+DlEu/6hE98slQ+DCos90kr
         EGNy3ZfiiZX8ezrBc25/dCEKO4j0yzIZlImXYOCnmfgEd6tIhIRtUpXS5/4eLTIcxCVm
         zEOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698346; x=1797303146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl5BCiGWnotSBQnMm+hVPu5MGGzSvLtgzTlz89TEWW4=;
        b=g4KZMoKZ4JtUH6yWgcI/AbLXwC2Byx2qnoEXhsFrGEVt1zLeunI4v7lkiw+A9hQx3I
         34wqprUQ8GAgAE0TfEX7x6ExDUpeVS36olKQhZWkHCMnferf4AfPVv00iAn4lagcmWYa
         8VxYjZU6KLxJJVCqxAapcoy9SR4nn7Pxe9kloU9rvsv+drve5zNSZQzZ0UmaBcKsp8+C
         JTihgOUYHmroG9jSxDFpcOOYLtrQq7feWqm1zYuEqRKTQlUtIBM6qbqfPsjTtkS9cV6c
         Y8IxFJHbtWs18EPFcz6LUMwbmfdmmgf+PFczknRVVmchFcyvHY2qebyiOPKOOF3f6+c2
         329g==
X-Forwarded-Encrypted: i=1; AL+hErGyxiBgsF/PFw8fdAc6pDvtIed3xhKnQwg8/9/OTFKMAmFfc5YzxPd4dF+JcXca86VEqfB0uvzdC6F6Rag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWRE3+rFoycS7CldrdCt/nwDaQMPm1U0DPByKjD3bAAKBR3rFy
	WVF9/Al0ZqYgsmC10GaSd7JfCtugKg6dXvC3BtB+6kePUiSSjcuQwgjRymYpe3WwF7Nn+Hzh8V6
	Y3MvpQukWKHu4Tby4bwJsTd0q7zZW910=
X-Gm-Gg: AZFdTZeOONGfE6Lu1OxAgxJ3ljn5ACuFXMJEgMQKvnea/UnkKND77tHooqdRuRyFLk1
	EubTJlB5WpNmjfx6oJSeonSNcmCvUYc71MFSQVqA1QPyGl0jhuLUuPrkegclk5OMpe/F0QdIep0
	yktTSTrc6DHPBLXAwJPutEIQXHbDcWDrane0OroM1EgPzPvt1Ri+ELjWC3+t+KjiHqPaXVBq1Tg
	G0e5EzFZ0UbS7/GskPq7nL2wlQwCCu+Y5WCQiLnMIR1S6U67hDYbpFHVYoKLV1VrsDyJzoQ5VlY
	b/uhRajLVG/sJCdGpU76PFD2DKGxOtKUyCPugpN531uwRYOKXolo0t6RZAEDGfgrGlzvj8yGFMT
	fecuBbyOdEk7/FI8FX8SGJ9r7jqLE3dyb+LfVeJJeIpT+Vks2J+Y4MdahRBZ353iVIn+JOdh6ly
	fmTOE5lPd1X8Z/LlHPztGKcYX0TXwbt0cUbht/tEpsJ/faFrBmNnkdluixHWGVUzB/bvePu0pmE
	I3I4PxOi+Zd
X-Received: by 2002:a05:6512:3087:b0:5c3:abc3:305f with SMTP id
 2adb3069b0e04-5c3abc33373mr125392e87.9.1796698345522; Mon, 07 Dec 2026
 18:52:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127165626.1352471-1-linmag7@gmail.com>
In-Reply-To: <20261127165626.1352471-1-linmag7@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 7 Dec 2026 21:52:12 -0500
X-Gm-Features: Aa3M54p7TB60EZtvsMVjeMfGVew_WcZ-9ZNKEMMP_LoOm70BiuaJyy7rOpFbMTA
Message-ID: <CAEdQ38FmoG2iqqi0DK4Ci602WJutjgH+wU=SMDxeveAJscGiWQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] alpha: enable DMA CMA support
To: Magnus Lindholm <linmag7@gmail.com>
Cc: richard.henderson@linaro.org, linux-kernel@vger.kernel.org, 
	linux-alpha@vger.kernel.org, m.szyprowski@samsung.com, kuba@kernel.org, 
	u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:57=E2=80=AFAM Magnus Lindholm <linmag7@gmail.com=
> wrote:
> This series enables CMA for Alpha coherent DMA allocations and parses
> early parameters before reserving the CMA area.

Tested on an ES47 (Marvel, 2 CPUs, 8 GiB), both on the
dma_alloc_coherent_node_api tag and on for-next with CONFIG_JUMP_LABEL=3Dy.

The default area ends up at 0x3f000000, just below Marvel's 1 GiB
direct-map window. I hacked up a module that calls dma_alloc_coherent()
on the tg3 for sizes from 1 byte to 12 MiB, on each CPU. Everything
bigger than a page came out of CMA, zeroed, with a direct-map address,
and the alloc/release counters in /sys/kernel/mm/cma matched. cma=3D64M
and cma=3D0 did what you'd expect, and cma=3D16M@0x40000000 (above the
window) fell back to SG mappings.

On for-next, sysctl.vm.mem_profiling=3D1 enables its static keys from the
new parse_early_param() call without complaint.

Tested-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Matt Turner <mattst88@gmail.com>
