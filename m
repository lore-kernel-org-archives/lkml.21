Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979883;
	b=D+KUD7fY6/bqdR+NOTQ6c3/dWYdRWatcNw1cpLms96ukAOqbg+FaZ8ggzZEljlv9UPJ0
	 2qxNyVcBHQ6k9v5y4a+a2qmh2JZe5Tt7E1F+rOIjX7sKu3OlZK9RNHS3QlNMSNFV0c2X2
	 RRX0ymuIJn61aRqQItpV4hXnWobVwjOPF8qzqA93zi2E4nFB8tI6GejBKQIiwe2rmyBxC
	 8tfMltZxmcMM8uusxvJOlNEsjo56fuWv+fcNy/k8Z+v48uDleeG7x6ad5/aDJoBy9B5RF
	 W/P9TIp7eUCkJtIDT2xK/oKr74BPJaSxecQwBjXqQ7b6VXAgSILXl3uo8ZojGzdpj3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
	b=2SGp0iJeTtQKHKE1zgPnD7rnPf5MN1LZHeQpwN0ELOafn/8VLaQAN7mtCzzRtG18+fxa
	 QnPXGr1K6bdOibVbksmTOBV5848gEmml3yoTCicTz8/i6RVmWM4KpiCmcsYh+l8Ybg6Mc
	 mbYDNhtKYk/+vDjSJYamk7SYWJh6UOtexUKcBiYG9/GFOdntRRbAPf+Lyo5wYaWseeKSR
	 m87HgQEKN8pXxNza+iJYFCVOCXePZe7H/qlcd5VftjeDpfGyFZSD5zrsplw4wPBBgFgP8
	 bxjvJhsPWFhwue6PzgZos8N5SVKK/VTZel4u520tXOBib89RyTTMrJKey3hkp8Eu62w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljVk4ptT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDD2606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDD2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljVk4ptT
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so281533b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:04:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979882; cv=none;
        d=google.com; s=arc-20260327;
        b=OQSoMUVqPGfYYRzh/Jk8yo7FDOOgTlNzr/9oJEh8v0Q4+hNaue0T4eGYCCjd7snBfS
         0xKQR9MeEq9Xu7QsDVr/LDRlSCkfrGOHOZjfUZiIEqVUtbpFK6Uj7jrBSkYoNJrUgfnz
         mMguKe+0hrw00hLeXDekmRmOWNxzqFVJego9E21mLASblBZW8+yD9T5ljskN1RpnENwk
         E/E9fOPfldQCEdS+beWL494K0RsCbcofI3aKVTLywLxdLU3thhrCf9kzj3wstBLVCw+Z
         z8FyBJOgetwdimUJh08UZPFNqLax0+MdEaCbYOEEnkbcymmCNh3hrNI3WJG/4XWMUgU+
         9tNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        fh=wmpjAMh3rF9pfSHUXEepPAaeQgTjU7f6tO3y4+rKSrQ=;
        b=UOorkUWVAHXpDELS8jiiT4aIOA8xltJQfTTxfep+d2vFVZjLkeCrHA85BMJZ5wgjEn
         WAvTwDGuMb5ljyoA4yT65dSCK/0/I+JinjkizCPflsdxxyeaL/+H2Z4qKxM+y7EkNMRN
         s38Gs9qcgVwpfFKIGBs4S9Dam0ZV5KW58mrHf2mr5ineHz1xMekFKHmyTHLSxifOXcKr
         tRH4zbcssER9UWjHnpERNU6iq9CGOPygi7whlBYPTaQr8JKGiGyt90zzSoVYnUrnqalZ
         4PQnxQQ0zsczUGM29jN00D5Q0crc8c+hRO0DbtgTLw2GcoWZ9SeFm22GgXVE8XMfXXTr
         Yy1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979882; x=1797584682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        b=ljVk4ptTTuurZa+AH3RnoDG5Vxv7kh0A0ISrqKQLwRMwujLIsVoS8EJTyKmYZX1Fzh
         Wg/fFIgafGFGjjHXDSgFEt/eaviTkoC/i0qvx79pTBs4e+NWcskgw7PrFs4fWkYU3nid
         xeNV5iSbANfzNeY0ciyfXzFIW89NjNXc2YOiDGDWyI9Jv3vVj4a79ONiAcUfA0sdtpif
         C7q4MUxk14QjNGDtohZ60yYuEBznQr7AeZAru1Fq4CduiBfxUjEDzjySPsmDxo/4JIa5
         uPI9HQHty98H/68c+4yrS018Z2kCOhRNYH+5GoV19dkQVlguxykjC9Gq1cMptrllBrYB
         oKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979882; x=1797584682;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3aLCjEOZTEoekO9E4YK2xqtz6926t5qFa+XtcYL9V0=;
        b=dKe0jP9Dtik5WzDmDvlkahlUUAz881O+2eYfhthL7yxTn03Bz//J743QaDrtGWyj3E
         Agj3S9tU2mJC99JfcYwXaTuejTuLpT8CHotcch9WWxc8Ypqf5e9lndVXiO9rSToxv31h
         yBlLb+vqa3/5wfFNp0fX7rwPBtQrMTzraXCYMqXjhE6fujFg4lV4VZlKz+bQHzYPJBax
         ldEnRftZ8N5Dt+KSgLa9mAnaeWibWaCzdKbtB/C5DIEH1DCICNhgPhNFyTBVttPE77w1
         ro8+t0usSjjNumiBBmSox/b5zePK2NAzGSvHw1/mrj/RQ8cw1H4LcINnxmIj28BRvQZb
         bFGw==
X-Forwarded-Encrypted: i=1; AL+hErH303hVdjKDEimmk1o5XTz0N4BqFkVVyS/ln9hGt641DQ3sz4vPTvWa7n/QYl1OSzzY6l7WGFzYqo71/Yg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dMK1bztZlzYhVYkItId/UKE1Sj1xYxUvibuPqyhVrbyKZUUMt
	CkbqkSpwcR22BKKUr3wI2t6Gk307N5bz4yX011aRKB9v3UDLuo04/q4wXbbcj6FIInJoK7SXYJT
	up+a147zJ5Hff3P70oiUkvVMoCNV5cfk=
X-Gm-Gg: AZFdTZenXmM4iBgybtjrfkJHxyK2aatCjWCtCz+6121QgbAieRq4Ks6gWbtvSRqIwM7
	qXhCMOEHh8M25CsKmfPe0nFx6MUb0ZSb3mj1PfHYEJLazNg23rw48SUkHCCFPvvsoV9LyaNr3J6
	cs/6Ts+t5RoAGJCx72f8km0reno8gMroQhWlz6KrWPAtw8uZ3h7gncNLucf2Ou9K9DtDN8H4Vtu
	7yoPjtyGKE+2blgbJWAJ43tVIor7crcG751i+k+93c6KuQW1MSiYqGP63k4W4MJODc30s3iha0r
	x7hoJDMSgBf0cKxa5tO1Jz5sbuHNbyy1SOwF7VZdGsQw7TqwTTH72aHf1GO6iMJR5i3BK2G2INX
	fK+RL8/AWcT1pmfnnhIQOBDmmwRaMxbGK10eBk8f5GtVf6unP9WT0VgEOL5EqnAamuq2qCs1378
	SExWJppCd1UqEVBvQ6K+3wgiIy3ZY=
X-Received: by 2002:a05:6808:50ab:b0:564:5fe0:dd76 with SMTP id
 5614622812f47-57fc6284b72mr2163774b6e.18.1796979882187; Fri, 11 Dec 2026
 01:04:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
 <179697482851.480236.883600760611251350.b4-reply@b4>
In-Reply-To: <179697482851.480236.883600760611251350.b4-reply@b4>
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:04:30 +1100
X-Gm-Features: Aa3M54oqpMTqrXLWWe7c3vpsgY65-FQznn8MESswrREPAW3g6J5ndhAEazZNYoE
Message-ID: <CANOyQmEJyc3apGJZqaqRukjAKjPMUsUK0_EAM7SrkER2DWQkSg@mail.gmail.com>
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg attach
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Brian Geffon <bgeffon@google.com>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Oleksandr Natalenko <oleksandr@natalenko.name>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Xueyuan,

On Fri, Dec 11, 2026 at 6:40=E2=80=AFPM Xueyuan Chen <xueyuan.chen21@gmail.=
com> wrote:

> I have an idea to reduce the overhead of your patch. Since threads in the
> same thread group share the same mm, could we cache the last successfully
> processed thread group to avoid unnecessary task_lock() calls?

LGTM :) Will do in v2 later.

Thanks,
Aveline
