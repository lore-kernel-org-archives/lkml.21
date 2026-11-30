Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010860;
	b=j/Z68MXBZdks2QdL3ep7S0xmZ0907+vDmQ3/2bbaKkghRF0Hlfuc+cSQY9JUxYIzWiGV
	 NngY+vm8UP1qItarewmCp1rr+BO99NBWBq8QRaTmVgYyFhqgXNt91/h1LADJqhPlzuW+i
	 QBD4VNPlxSaELP89A2YqOU39VilRvXNA7jTg2d4cdyi5fQN4iOdonJiApdbXNrKsr8ZbM
	 fHcfDVniNDZBf+vcseUTV+82+WggQenfDt458JlzVszsyTIoQV+IUB3FuGEj4EiIudiQn
	 eDS5lUZlYqo5cnW68LRhrAUKc0z6JCkdlL557xUhAqVNWeq7HpWQibxv7kRfUOW7tMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
	b=V7G9FPESdSKBQJjQdKW26b/RPtfUiTvYt6uMya3pWwfQynNzWvgsfx7kNniCGizAS1io
	 bjiCeu06cWLzP/X00azGXCoPvduCshsHMRcTAvWpNlfWU4DvFVcR3m+FmJQtb2FMhv9Qr
	 HxeV5XOkDEKr1cHRVrHoKr5JiraVwDscdcsoXc/aA/dg0YaQV2aw3ez3/ZqBurcJZ12dg
	 fYLzAmxu8xrNw3JWSPEw4ZdVfxrkwTudPez3magCP54SscMaPGyMcaIQn6+9G9U/n6/xI
	 TVuP2DbLVqXVdmRRa4/lBn6gmqYXvfyHCd/lQqvD5vEf7HYglXXzvdEhL0wgO1k8Seg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWJ3SicZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF64F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF64F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWJ3SicZ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso741663366b.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796010858; cv=none;
        d=google.com; s=arc-20260327;
        b=iadWgQsu94l/mlmuXBkkipkC54TaiF4bN/HM6ovHb5glHgoR9s1IGtsx1ZIcwJ6uL2
         Q4u4BG+NWTNTWVqu0vlDI3D9597XtkTLGZkka5BMX8KEIgBfSjpbtxk6Ne5o5ZNV4DNm
         dGfbw7MEwhAvCrNa03KbZ0zxsK7LN3sd0KdKgyWARs723B5CCYmEwPj6loYVugeYVIII
         F7Q8Alc009qBkrQRGC8iXzFylQMB04Rta7DcvmkwXS3KndsYDCtIHzbu8tUjxHb0XB8O
         wPm2M73EU5BZxkZWTNCFm5TU2OsAVzAjW7OY1i/tLxo7Zh1uWqxDNktsTC+mXqsXfBdP
         qyEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
        fh=AdavhBDQ8ytrsG/IgQCc0aGbwlu/UUodssWjCY4ITgA=;
        b=Kku908weaoWKd6PvSIcbdBPxY7MyCxR32odVZSvjxo2bAaFypfrxuwb0X5hVEnO9gv
         B/EZWooTQYIahxbst7v+xCOAqmx5S8Xw2Mn6FLySgkKPG9Dl8sUwoGZqP6DlrZFTw8Jp
         mp21nAMZ82yv+WYPthBJUV/1e9ZfaoQ3uyuCdocPohx0pt5ktL0USng77Yg36Ro6JS42
         3fPhtudbr3d3+d0CxJWZLQeOvQycN6jLhAPOsfrti/ldrxgUeFHJxilYJor5cqtMeV+x
         T2pw94FD2gOCh5VPVtmjIZ0TXMaLSP22iHVILXu43XiTasUT3wkHjzUsJEvr1GXgw6cS
         YJ0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010858; x=1796615658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
        b=BWJ3SicZFnDX7sWe8nHEIxgKW/IdSMlZ1FDmwRflMmrdWHg3H6klg/Aiu7/tFYGJ1p
         9hRj2wdqYt6ntVSiUwNzEUzKr0tutbaQX/ADVRVOFsz9iWMSk8iBr+Iw51a2gP7YiGAs
         Rlhk2AU/QLXSBrNSxfGrKcYLPuy32sqM5Gs4gsrHoDn8nBGu6rJU5EThlcPzOYG8YxQy
         4Pc0jbR/xSflPOQMVwozaNSYlgQ/JAs8cu/tn/wIZr/ZlQqZoOKg7EeqXIZ4QdgtSwaf
         07rguU2UvzDitXKpUupoedTcRv7JUqov711F8QIlIrENA+zBgj1QGXQpvZu62PTECVw6
         QEYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010858; x=1796615658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ccRdfYKVVf/LhAi8PI5BTmqdIjeXT9PK1vtdM6pdS6g=;
        b=wbuuno8ZZyeo0VBpZJmpq/VhFjoyEM2YUCSFulL9YUXJy6ab+4N5yGzcF0YHD+Vci1
         cAQGV4h+xFPJ9fQ8DxStUYvkGY/ibiHW4a59cgv95tu6WjlBffllHcVE6rgqiuxz7Vo+
         GRFyUnWpLrcW9e0QMreMVnQq/YjZ/tdJalIDOL9vHhPd3GZiCILnbo2anYxrKBCSF7tg
         /3gb16McCE8S7LbjfWkoWUWHr1KOXrKfUVMJy9kncxE+obzWYphUrFfKCklIcdt1ndUS
         9YqG3PzsewDfJ6V8v2gbP+Wj+IjO55XU6RjBbsC0cnqrbO6/5DU0jryy5Z42WCkKr2BU
         kXzg==
X-Forwarded-Encrypted: i=1; AL+hErE6xePqrIThb8S9tg1Ig96+6lRE4wfARBpu5HLjXjIDsiv2KMScMdtsX3suWSaF53QgiXbdgwDbSzZZFc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XjzdNSXMiB8ZPJlAbYxyqg/zjWTKYxcP/HNsbhVEAenFQpQFM
	ALjETfbPiWWLwj+gOxdafChx1u1Y+YdYbCjMF9aCzm4rFY2nQCeAbeMP2Pf8/01Qr7KKvoAOMXy
	ZMdXZ9czzg127NJ27XqwYOxTGVjvUdmU=
X-Gm-Gg: AZFdTZeyc1NRzK/WhRFJGbmXcNJJErzExo0cAjY0PlXhVNBwj7noa6s8E0VsJOPZWJP
	/Dh/fiYK7weBNveKnIzQYo3ooVOFDOHRfBksR6q3z9eBq6NcD2/nUhO+Qi6HxN1pIkDmIs5uIdO
	x6Lah76Eu/Hgjh2VPgSYEnrNI8FiJEqTtj0u08o4ycnwuwGKSeLf5JdvAhnWXDuenfcJHiN//Zl
	2nbn5/wcOTo0zc5tYeixWTCesQcGGwRm2oKOrwu61j0EfTU3GRQ2wOGL3HDLrQopi3/Q5xzhlx+
	a9cZfJ553qSZWb05ZEcr6qgLzLXszWemfVtWSCbHN+GCiINmKY0ii9Mx/XK4kVWfvV1V6KomfHH
	6ehndwDdk6yLD21R702ZJo5K1KODnrLQfngDSh8iiIOeDGxuQJhEbkrUq5Cgc4OxPKk/KZQ==
X-Received: by 2002:a17:907:e98a:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c519ab1d4ccmr1246381966b.47.1796010858117; Sun, 29 Nov 2026
 19:54:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129143759.96221-1-baohua@kernel.org>
In-Reply-To: <20261129143759.96221-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 11:53:41 +0800
X-Gm-Features: Aa3M54pwG8J59MHNwJyf0ZzVixFghgDMBTfcYL-1qEbRV-hNU5twTCeBjP_W4v0
Message-ID: <CAMgjq7B9LAmAc5j2x-uAvws9StmT9LjiMbNi=sx1_VfZRXzD4g@mail.gmail.com>
Subject: Re: [PATCH 0/3] mm/mglru: fix a few reclaim issues
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, hannes@cmpxchg.org, mhocko@kernel.org, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, 
	yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev, 
	baolin.wang@linux.alibaba.com, mason@kernel.org, david@kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, ridong.chen@linux.dev, 
	yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:38=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel=
.org> wrote:
>
> This series contains three MGLRU fixes originally proposed by Chris
> Mason and passed on to us by David Hildenbrand.
>
> The issues addressed are:
>
> 1. Reparented folios becoming unreclaimable due to generation accounting
>    falling outside the parent's [min_seq, max_seq] range.
> 2. A potential deadlock between reclaim and compaction when isolating
>    folios.
> 3. Missing vmpressure notifications for global reclaim on cgroup v1.
>
> Kairui and I have reviewed the fixes and made minor adjustments where
> necessary.
>
> The series is based on mm-new.
>
> Chris Mason (3):
>   mm/mglru: count all generations as evictable
>   mm/mglru: test PG_lru before taking a folio reference
>   mm/mglru: report root reclaim to memory.pressure_level
>
>  mm/vmscan.c | 24 +++++++++++++++++++++---
>  1 file changed, 21 insertions(+), 3 deletions(-)

Thanks Barry!

These commits are valid bugfixes and in good shape, so:

Acked-by: Kairui Song <kasong@tencent.com>
