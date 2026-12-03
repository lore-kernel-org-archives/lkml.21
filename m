Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321813;
	b=XXt+pltE+j/hsOMIT/XtR3YmWCmzNDYWkAs8uXOHSw7yf3Ey8BIwRmIpaTQVyWTUjGi3
	 CQPfY82dIaNhM094a6VEtvAvjiZMkhsdptW+/6ssTC4hqURZtnykTBVyC+1TRIkni8Dvb
	 m0JsZEIqpOTf2v+/5hQ7kDfVCTYEnqMXQ5DHk4VRH9iOnaKC3jmkHZaISCbP4gipoRGHn
	 z1z4s6DUUTWVwn+b75YJxBuyE6PtQ3amihmgI0V4+QXDu13XfbJsvHkCOQ8/fZg7OjSCy
	 cWzNSzJNrVBBckYV46tKrFU6Ep2OTo5YB/E1ZP2y7nHnJ52uI2hr/RXuGJrn+IBFY9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
	b=2GNKua2TA2Ue95rLFwTOLUebGsN60oeMW27j7JQlSHJRlLucAP5OOnVXswtYKgZupwo5
	 0g4NKEwUAEIgrs5yc427s0LsVUz7nSgbNYuo24HbvA21qrSrtPHllmYb+NQowAZx/00Tk
	 HeDaDo0PFGahnWbG4fEJRjsdOr5tPXVvJhv9GP1UUavqOh5FQH4jzQ8YEtvOYbQhMAMja
	 jdb/T84u3/dt0ZxHHVGVlG57LZ58/UhvquVNmyO/XSG6U6W9V+/r5Y2osUq1oRzG4LMx5
	 7YIsGgJNNkdIMZye82fCROzJs8c0fdGwsKpKNzmx5p2RQAtFxtZzVie9OT1BbxeJ1VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mu5edYx4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094AB606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094AB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mu5edYx4
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so381735e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321811; cv=none;
        d=google.com; s=arc-20260327;
        b=s6gW0KjKuVD9v6XWC6k/jwVsMRCuLE04nud+C4zdS4ymfwvIj0M0whCDQrz+zv73JO
         708SUFpmBcNMb7//d2DlWQOpPkLPFC0snZiPwC03dEvLJhVjcF1QaOCzluKOve2bK+Wl
         09aO+gNmIUprI4nQEmsyrLtykl2FHhDCQa/4mpwGmYthoBsCmI1m6KkubJWdWFC+4ek9
         7pMXfsUL2wi7jHw1Vrtw2qDC1a5TWzpM50V/9+kKvWmwikbIlDVMuEp/LOjrr+Pq714W
         BE/3pyGAHzyRr2BbfZoS8zrOIdeBaTcj93o8SBv6PA6rRpyCMXfqgkYCdjRP0MvOuh/Z
         nWbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        fh=/JuX11CgRzEjt6C7eQefp7G+6SI7ViR0coA9Cw3r8K0=;
        b=qoUf3lAxWtPhsQXw+euvz+/HRwZCi2ypLsi8ZV4DRdWnbaQN0ZFbkUoPg9T/Su5ryR
         kEGifX1CU5HHFOLCfMLEckdJwesTeEotDJT5Iq6tK4D9Yu2/jo/baIS0a6y7X1oe0FEc
         3x+5JYtkADGWLou/YzqbZ6DnrbpxdUyPwWwGRbscR7fY+GFfQ3crgA/16k83SJAXWRAN
         2glFlORiUVCb7Li/gecNxYCHtHWx+8N92n83NN4jJ+VBDqL0f39SiudmBk4Ith8IGQrg
         uHnJOrfHLwDEs0nRd2yAPKAtZGVqSVxMvMEFgj4se0hl1Y33J3NVEDVHsFS1C81NcRBV
         UUCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796321811; x=1796926611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=Mu5edYx4qTdXxMo1wg7b9xqG1rMd+8DGb3Yg7rZod5T6cUH//pMtCM2Z0zP0I5r44h
         Txo2CZk5Q6/gSVbQ7F/n2N/JmPuigYcaotnXmh18nR5nLz3+UIHipGeuEi6/h9a1kKHF
         vcEaMgvdwMwGG7bo0BO2vK0LqQnNwM+gohwesvLs0ZlDZJIXDx+xlsEnFt+rb+YZY5RI
         zn1q8x2hCQohm+cgTNgETuuMNvnyZY+iLMYfALqz+mFBeN3/mJQcTbh3h9dwwcYeQxKr
         UylzEN6Z9qyQMhHOwjikXbOA8OQBnA3vqaQHX2Cwtio45wnB5y1OR7iyGlLLkdw6OBRC
         vA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321811; x=1796926611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrrHt8Bg6AJIT93S0Y0wjkSfGkPNTg9erL0BnTRwoQA=;
        b=pq80/mc/VqKeb2ZVRBcpSjYT39FionS+G7K0Imo3m1xPRm+xHaRfixJQcolO153a8j
         f9jtTQhd9Zc/DEylnAyOfqQusbuf4093jkTuW8XejhPLLArNW0xEB0E/4gfS62nElSrU
         cXXTJ9DHA+ybtY2LlA/wSQbqiTKZnL9id6iZ3by8RYcZvkO2d2rFivHjmWF4mKjU3/7f
         lzKalh3ky3u3Chfy8gDwMFv/DBc6b/bfVBj2y8wJ5P1jb5T2YpLmjS1Pv7sCm5fhl71f
         vZs3SNpBVl6QQbUNP37fTY0Bf+LJ6FquHIeylD8NUnnPDyJpU1BxeMPAhfBPSvxYiktX
         pJBg==
X-Forwarded-Encrypted: i=1; AL+hErG4R+lrLch9jVTmF8MhRQ0Onpwtd25j01Y8dean8jDll9EEm4zlQJt2xt2c9xCleeK9+diSfwZdD5PlxUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i83qF7+8j/qsFQtVy86JUZISznr295DmLkDlJsOTTFq0C4zlV
	6hj++6vAEEfjBmAL7Jo9QXMTYJxM90C3C52tES6a7NO/MlouqHUMSsawxqbxDCqX55TbQJSK+xJ
	UY5CirJ74pKamZLsC/seSdtKxF7KWG0mTWeMO1l4L
X-Gm-Gg: AZFdTZd2Q0LqSbzNw6Q9Nmnk19xtVU9QYoByiniDasVkyjR8mibziHenbVIKIi/O9EI
	ivxOUlWKzCHVLUy/7ejPqNJ+z79wcZxjQJ0dpvKDkZ7XvUW7oZlt30yIQYv/838ElvYkBb2D5M+
	cc/K87tfN3NzYXo4yfteSCCawJNDWwKBXsZNFHoZ67VFeQVUHSrjBr908+0EwaS6VeCf44QbZpQ
	JtjsSChSS7I9SkpAzrp3HrXMie6ovqji8qmPKLUhUOEDYPJsZ9vjWOpCOE5JV5PDiaVDZHGjJxB
	HjPsPsocl7wFDiKmDDbRrPK3VuM8tY+ubwJC7P65D6EkmGw1y2K9y+WQcCyP9aHqf6HQExqSnm6
	YYplk2JfG1+vSVaDDnLg9ZlrmHcPMwkW1wxYkPFV7Nk2fKXxBA8WUOP9SqQ==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr815258585e9.26.1796321810875; Thu, 03 Dec 2026
 10:16:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
In-Reply-To: <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:16:39 -0800
X-Gm-Features: Aa3M54o1wFFzoMXia1Cp20jzW-G29nvSCaxuMgXFrqee97T8DlgFtI5IdpJJfDo
Message-ID: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>
> In v3 we agreed on a production ready policy that users can enable
> without clang and kernel sources. Roman agreed in for v4:
> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
> but this v4 still doesn't have it.

Ah, my apologies, I missed the commitment to the policy being ready to
load without clang or src. If the systemd-oomd example is acceptable
for that purpose, I will figure out how to make it easily loadable.

Otherwise, the first application of the policy we have at Google is
proactively terminating processes at a global free memory watermark,
above the OOM threshold. We use this to prevent low priority batch
jobs from affecting other jobs. If that would be preferable, I can
include that instead of the systemd-oomd implementation and make it
auto-loadable.

Please let me know which you prefer and, if you prefer systemd oomd,
any feedback on it.

>
> On bpf infra side we added support for struct-ops in lskel.
> So there are no blockers to have builtin bpf_oom policy in vmlinux binary
> that just works out of the box.
> The user should be able to load a different one, of course. Ideally signe=
d bpf.
>
> pw-bot: cr
