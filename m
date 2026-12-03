Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297467;
	b=v21lTc/3zFOCibOagWw+OawjcPiowsJSfvdoAjr9A1iPcqWPfFREr7QLyuF0/xpi/OPl
	 WotejI9Ljjey/zYG2fJo/Y21eJW/qG4k5A9CReylc49XnBUTzf6DEfseArxaldbd4Wg+v
	 ND9P74yhnq04Kioq1wvEGoGJhgvbVM424PsrGsTFG65l08D9y1Y0ZFmGjDCncArq2VuY6
	 q+8JutN0wys077/RhKlGG/sS/HANg+iMn08HpQEUqggfn/1lhhciHaA5eN6yWMAmCJRxg
	 LFs45YLyXLR8j/vFT/HLiGcZrvZs7bWtoDzd65ivMYPH0wd7B6PZaCjxltJPDlL0yQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
	b=TRi8ddcrJbauEcfQkag+ToDZoHc3t1MnXJJqvbIA9ioTp9Fw12FUGSXEXZPBA3B3JyFM
	 7+2XyFvYjILmGfvxh4fk6/LmgPRaQTgiaS2EMtcf4lkYZ/1s692S0q2pPygVo/yEiTHj7
	 eoK7Bm6dsg4lRcM4+KfWqS+XXR/vs5YLoLe+JHSwOldMzDs9ybaEAke15ev4Ht5872YzU
	 BDHE9wUZyHVIFbgZjQTp5itOhStLmg5XsJAlhVKRS8nAbSyE5JI5PLuyHk9Cmk52MqrZG
	 leJ6Jdj0Cgsae0fOL/l2W9bNg/Dz058CYgYdMFySxs3n3MG5ZB9veagRacrCoIbFezQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSLThROl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7FA606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7FA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSLThROl
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso4382453a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297466; cv=none;
        d=google.com; s=arc-20260327;
        b=lW4SpCa/efWz+2axbpw5AZV7zMIvaFoT3qjiu7dhsNiEi7gp1i9a9oTNrts0YInzq2
         LFsujZBpNZgT2CLQuaD7fJGGkFWOmsmC+985BhvgqttGJ1QojXIIhJzmCtZcyTWMLmW4
         TDlAE8CYKiLmAwN8oCxY5xAoLbNf3TZWj7VCwfXaWfO7YEqhaXljtur9cmjSrlQMu6Gc
         3jmyQL4sJ/swwzFRZh5x6WC8cC/qA3cuUg16QAhCw8fq6cTaZimjETkkff7qiHFE66m5
         44H0dOZeCp3g8aCwFlXSpYbqqwCNlWEGyMKhFkfmKI9rOiFdATZxXIY6YNfhSGfphz0m
         LR9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        fh=6mkUdgz2sjS9ly+7bv3I6WKug1dw86t1/K78z2eJQ8A=;
        b=XvYL/doLZcuinsMSiDlgfFCK7fwYCgS9FHiVYlG65DAU7uGR7LQ11+Vv4Y0JRC66EK
         3f2U2U8x58PrklXA4Cf7eigxDRJJkXxGKtk8h2GW+VopRdK/ahDBotD5o6V3nhy1LXeN
         tV0ozwcnj9ABPe1zNA6Y8H6tHYp5GCddScMuP/K6bSytjj0Xl+q9EYU6BMC/yvTvE6Ih
         jkIv9JtPhKwZHMvvIpAQC5WKrFgeaTZy9Xwp2q8NEh0zRUyy3jz/7VOgygtWm7qQPYBB
         OoRTYP/x5KC/Z/CgMOc04kEBquea9WB9WEOqCtMfnoYLrm4siEERGyLRM/5D6ydq1Q7O
         gxow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297466; x=1796902266; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=FSLThROlmoStUs/5A8Bsx8UiRCqQb53PegCpWzo4CbtjAeW4fn2KWstNfPAqYnvQ0K
         ojCxawkwplZuCVUxiv8c9Mv6mfZXRlALMFCvBGFsePKLaEMgNOyOxKB+waZZK3xWIB+H
         MAyfq3jztaB+ge8HiJgWowNqeWDfOZ4eB2MJy0Pnytd/bi2p2OZkoHiYjxBLyjN8iPiy
         P+jkOIdz0GvkfGIuhwmU8G++t+uLVyME9Qsl2HwyjeGqfcVFmL0qtsI+gHA/v83oBygv
         Qftim+SBRLd1w1HnZXZLymBqB/yBbSPNQkjAR8jMwBJt/j6ylXFiYIG6V+cMYPo9YiH6
         TYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297466; x=1796902266;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=nZ59cNV4Cz9oYTMWKDA+uAQG7gyy/BC3eynGiZ95guUX4awoC2ci8ZAJ3dW6J9z+To
         AYKc8wsOdFlo9aIaQmITUkvWlK7eF+0Tm5SwUNCulmwNuOgQOTmaTEJsNoaH7GdGd/8J
         YKivCwL20EkTc/0ZdoUcw01UNXk5OLW02n+h3ecqu7i/ABpjuqTnsHNT/SclrsXzBBQb
         eUdCtE+z5RnOVh32/M3YQAnXNZu4TrOROQGUkDr1aAX7lmPKVlLlh2m8cGhUANwx5uLf
         Qg358bXx4ak7P5nhkZvkCnQ9aHVnPnmpFWu0YXbkkbfOwsB5/w0SCJH5sO+GUF6Z1/Yf
         TJaQ==
X-Forwarded-Encrypted: i=1; AL+hErE8JbfhnzKf+CVQAabqxAEsOA3EF7e7Z4jETJP27Hj/28XsDdd0MdLr1ovMYe+zN5osC7Zg7fM/IJEu16A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AaOWJWTedXIzTygPq4NdQnvk05ZfSBdaBiM90IiK5s6YyG3qM
	d4RpH30MdXkVzF28jIPSpf65ZTWfg5b6xuglvzFmkN0Uch05VRlMbVtXrAwXDZOR31gGf63/WE5
	UVKT5wVHoFyhOy5XvTPkZ3ZRtguhqFJM=
X-Gm-Gg: AZFdTZc0dPVTTFoTk7U789jaz1bXPRMpXJ8OybFHAqg4AQb5y6hkLvXmcMSF0llfUpu
	X6t5jJfsAgcgc860FTZlsjsYE+LG8iilgd4lpPV7lH6GNX3/9F4wBpNEB+eP7auLXesh3NOo8bn
	0V5pxMfCZNWlda6qHFy7jd2wP1SNFSMudHiV1SsL9WUV72ucuXAycrsF8kzfmL3EYruepi65z8O
	ZV9Av36jZs8HN+m7h7NIjb6Q0Z6RG2EnDfF2/Tj6oYHzN+LVx8yfq6XJO/AI4EQJTeIWeQI1YFg
	u7+Awja70tGmhK9/gENbeeG87WEZg9evyM0XVumCHnsozmEsmPKlPn+YinGw5Z36FFHJY30Kdsa
	vPYBDX4tHVGV4Qf+UG5+b/g/1BH0WAi2LmEvHyWAZatLd1g0Sv/AMPp6JJpXYrNOgP2wedUwsdE
	cyt24Qxb1/2L+Q153JlglytuUuXiM=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr24203802eaf.63.1796297465656; Thu, 03 Dec 2026
 03:31:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 03:31:04 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 03:31:04 -0800
X-Gm-Features: Aa3M54pmsA4LxVhVA-ZlL74xBnpbgN8PEO_c6OvE5QKcngsvX2FgoTBgxvTN1_M
Message-ID: <CANOyQmH6LX+JXdv5urXpNMF1pa-RRiMYqGedUvE_AWeo31Zvgg@mail.gmail.com>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
To: kasong@tencent.com
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
	muchun.song@linux.dev, qi.zheng@linux.dev, ying.huang@linux.alibaba.com, 
	chrisl@kernel.org, baoquan.he@linux.dev, nico.pache@linux.dev, 
	usama.arif@linux.dev, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	baohua@kernel.org, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, vbabka@kernel.org, surenb@google.com, nphamcs@gmail.com, 
	youngjun.park@lge.com, ziy@nvidia.com, gourry@gourry.net, willy@infradead.org, 
	baolin.wang@linux.alibaba.com, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, hughd@google.com, sj@kernel.org, rientjes@google.com, 
	yuzhao@google.com, vernon2gm@gmail.com, wangzicheng@honor.com, 
	tz2294@columbia.edu, ryncsn@gmail.com, liuxiang.277@bytedance.com, 
	ehab.ababneh@intel.com, zhaozhengzhuo@uniontech.com, lianux.mm@gmail.com, 
	joannelkoong@gmail.com, kunwu.chan@gmail.com, hui.zhu@linux.dev, 
	maxmuzaf@gmail.com, hi@tychen.cc, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	ridong.chen@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Kairui,

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song wrote:
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
> From: Kairui Song <kasong@tencent.com>
>
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
>
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.
>
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
> mm/damon/paddr.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index b9d83e64a588..4104b8eb76f6 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> else
> *sz_filter_passed += folio_size(folio) / addr_unit;
>
> - folio_clear_referenced(folio);
> - folio_test_clear_young(folio);
> + /* The region is cold, better drop the hotness info. */
> + folio_clear_lru_refs(folio);
> if (!folio_isolate_lru(folio))
> goto put_folio;
> if (folio_test_unevictable(folio))
>
> --
> 2.56.1
