Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797215636;
	b=tRxn7qqs4UNkSDLv+B0bvV9CVKl8Ac2Q/5wegalsxFU9uRT5QO3QRD5d5+hbpgWJwzVl
	 iRL3RwcmLsjTUgJRYlpCrE3F+SL9ayuinC8tA4kGwlCDYR+bGoGCrfk3cFBkmj9znrTCy
	 8IiFgSRYdwr4K4vHl+ajXj9JEdrZyYAGa0tmsDU8gqvaSS5XlROCOO5VdllTV1FdtgLEj
	 P7S7gPkkeSGUQfqB+cdux+Ekkv49GYZfsJq27mphRSTuyvXwcJuZPiW7wlHhmGSUY4Cp1
	 HJN1OLg4Zo8UlMOKttRtSP0HWZXyCFQgxfhh/IBHIcOKFvkqq/5GgZAKKgXgFca6+5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
	b=MnA3WYJFXm9yfaZQhAaIJ86uYuJc5Yr/d9k7rc1JWEGrRnqB2MRjaC1+C//DUKQTd1QP
	 SJl0vYadh2rRf+cIrud1fGQ7Yw9ryMiWhJ81jF8JEbyJfoND9vB7qPNpiZdEgJRuhLmx8
	 GneijiGNbaoRuDkjdA9iTyb9gHNe2SsoUYYaoKNzWeJIutTvCIzeEpXeoi8pDk0g0NPPK
	 TeasC7iB5mqa2LshN5nXUffQnmdaJ8xLZIDBTqMJuQlk8YsAvnUyXhGVKHKQvoZbyp75Y
	 98KbzGDDx1UqD2hzS3K3brZ+yIQ6uwK/5/E7dBFlLo+kyCAPPJIw6+GVNOjcmc2rBfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lmktt2Xp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A3F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lmktt2Xp
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so186961e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:33:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215634; cv=none;
        d=google.com; s=arc-20260327;
        b=XsOTFm8ZQx10eHcFoUo1c46rjsGF/2U9rP9YlZ8+UkCO7vzt7IJt6UdguVvWgzX2jK
         REmXUu3nVg4zXxTpJzndsZRAzPkHhU8hAT6V5aHWfdvEvi1xfx/i/IH/KNTyRA1s2NFd
         WGSOnOT17Oq64ZG6bk3JaqyMwwjxBCYr/ObThawJoBu7nE2DOXRZeFq9Og99H6qfrZwv
         lcc5dvKQwUvvL+HnqRuhlOnA67dvux45tlIBok37qi40YWdBQLDcUD8NSlfXakSpvfRB
         J0UQSfEFyjALC2LOR5pSTx/7MSFpndx9C3FXNlWxqJzGyhb4aiKY5Csui9PGijD1PxeX
         GHPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        fh=oJfOmiVQGf5FppYzMEYtx5/+X2Fo/NWbRR4G/buxSi8=;
        b=Wjqq9qRtDtC5L5IeopSZZLkUeWjG8UYItMrdxWgsbM08WzAqQkIP3bNIYBQTfiblSy
         WC3oNd7jn1eT7IuxQhVYqzlbJSGpN39+Q6VFipMMxik4gZTuuNBshw5ns6H8r/QNeU6e
         XuHedq/YBb5BNv2/f4NGUkEmYNR6NA3tVFH4h6yDyMU9oQz/7J4WEnf2rgLguhaD9mAG
         GOU51Ncz9xHNZ6QPoo/SoNHJ2BqLB34PSj4iO6/dvVVSH31DVXnOSIDjIJ4HJUVKdz/6
         m5yrDYTKKyQDuhEnsRwmC2mEYvr0q/wNUcCgr+E1A4JyQOaUCWEDEqyVV8Rf/h0lx5lJ
         cgmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215634; x=1797820434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        b=Lmktt2XpnYjbnSa+KeVU9VcEGgIZT2Ldnrz69Y9uExVTj9/ndloyWezsHUj52bNkN4
         lPahgecSOb6HICmmUaJCqVwnEp+uGdWeNRIncpqfsnW+GS4RmYc26on+7XjmubRGsBeg
         +5sScMpKX4gpArD+SKoTgHJvLC1S0egj9wgwj2U5JUHNCwbyQyb7oIoAQyaOUkFjN/Zw
         tVPd1gIwz5a35oEUxuu3cjXbq6O0xhnf16yg+xUQUFS/NgSybvp8q/NQ+oQKu8hVJsuN
         v48OO3AsE0JeZE33xzY74Q9I8xk1pWRFBE4yhNWMisNB12C+SGWiIsuQ9uzyQ+YMKwYW
         w7FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215634; x=1797820434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TyfIg4H/6/0/sTxtqBubH4K6Ij4sodYKLCyqcKXvQM=;
        b=S57DbHsxNwcpI+QMQljIKXxFGYr2ToReJ9yqMKn/6HOTK+L3/60q6MAY9y2GUnxw0f
         BX6J0ug4mycIe7pAp/M8VlamocJ5tn7E+tLAKlqMQdLoV1wLbuNBp4bAiuYQ9XU+V7SQ
         nD81pe2mEny6bMuGqcxy9D+SnPl9+JjGpWdC5si2R4+Yg9Bw012XBak825QFmzUW9Y4/
         XWb1dwkASs69w7robID/v6BemwiZR9ecY4wdzaNsd006KOW3ivWe+U5r+OoHdxd36qaA
         9xjsNe6lkuIZguk5wrPjy86zlUCBdkjz6M9TWf5LXbsBvo00/hyfH0L/ucc1dQk8/mZL
         Cujg==
X-Forwarded-Encrypted: i=1; AL+hErHBdYhE+ZSjQsNKWd/mONddjt6wnM01dFlDrbsYcpuQTdMIwZsDdFdirA/8IzY0UIa9CR0Fr6ntsrgUL8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8W6lYa2m/hJGHfTQFNR3bjbEKqrasDRHNqhr5NpqYQvo6p1e/
	AVNr5ZuySPaR4bGO+ulshAA+4sNii8R2+IYFdum8tnD/IFf3szCLhJ1ddmmRu+POeDKLGZPt1nK
	tt/uHbunsYP0+Mp7qks/A+9734vyC93A=
X-Gm-Gg: AZFdTZfmx9t8YOkc3jkSLgjswoJ2VWrYw7nTjEwdVfjKNyh7U7vPJBrVxjoP+grBle5
	LY8jEkFpFZxzizMninKiOuV2RndD49h+KjI7h9KeR1qEtYEc9Z22zwnpt9rWY01LdKzujZbaNow
	dCXrrHuuXwpVlJIoSRz8fREUuIRzI/pku+hpaEeEbdawIQyP3NXDyvXWYfRFT7xpI2U9o5FF+HL
	ZFXI5NF+8fGyMYI5CKG87P0nGhJTCByqR9WrOJEKZNLUFOr9owNKcp/Mpdf/XDnJfJZ1LAgQuSU
	2e146LX5wyH+qpPG0gOh0YkiqkIE2TooPZqMpUxY8XSEt3rCNhLBqBFhc2oNaD/Y4xDxHObnALY
	qacWr7hvxUxPfoT4CV9XO0De/YHdfOR1ioVeQzA==
X-Received: by 2002:a05:6512:31cf:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c5120068d0mr1640352e87.0.1797215633928; Sun, 13 Dec 2026
 18:33:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
 <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com> <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
In-Reply-To: <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 14 Dec 2026 10:33:42 +0800
X-Gm-Features: Aa3M54rkekpE5zNlQy1q9J-T0J5p3kN3FyUz3ebC0mfo-P9cCuXpkom9Ao39mbI
Message-ID: <CAD0eUrbiU6JV8=VG1OsoxSQYUr0oT7wPMy6PUyw6b23tNAtmDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Suren Baghdasaryan <surenb@google.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:24=E2=80=AFAM Suren Baghdasaryan <surenb@google.=
com> wrote:
>
> On Mon, Dec 7, 2026 at 10:14=E2=80=AFPM chuanhua han <hanchuanhua802@gmai=
l.com> wrote:
> >
> > On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@goog=
le.com> wrote:
> > >
> > > Hi Chuanhua,
> > > This is very much in line with my planned refactoring but there are a
> > > couple of changes I want to get in first, which I think should make
> > > these later changes cleaner. I started the refactoring over the
> > > weekend and I think they've come out quite nicely. Let me clean them
> > > up this week and I'll post the first version either late this week or
> > > early next week. It will include try_lock_next_vma() function which I
> > > think you will be able to use as is.
> >
> > Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
> > for your series, and I'm happy to review and test it :)
>
> Hi Chuanhua,
> I posted the cleanup at
> https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/
> Please take a look. I think you can use trylock_next_vma() as is.

Thanks a lot, Suren, that's great! I'll take a look.

--=20
Thanks,
Chuanhua
