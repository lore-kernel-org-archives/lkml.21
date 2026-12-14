Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797215047;
	b=g9RNybc0OBaqcBIjuC3iQjjZoDc8gtxjgWxhLy/GNFK93r54lt/egcOxa4lWpWqpCHWS
	 3wHav8eUS2MztolgfNonSLk3l39osHU62ESQtZcNMxoHw5oatzWSsaqye+NU2qrY38Qan
	 eKx5/9SQLI6RJ7OmFu1vTV/hO90ZegNS66uRHdDyjRNw0eBxFPv2xmlXZUIx1hLum8QQb
	 AfYUmYNnCBvU/+sFeCHUkPHuHoGD4OKa66s3GbS9nZC4ERUmnZWjivSzwRS6nz6tFJf5H
	 txgHnsMaV0mhjU5Fmss9wGmPgBe4ZD0q4yCa9xHImhCT1xMOzjEx0YauryE038iOi9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
	b=WEDUAy/FszZOlspjvh1UjEvOoyHQCZqDCdmKclua02WUYhO4dKRm5kyDmYPnRWe6gcta
	 LOByQ45IdN1OCXuj2knEaNSh1uKxbmGhFk+TIDowJkt9jPdwnqC40cWm/phM9Yw0iztrl
	 RAKFa0jJiP/b9u+RMJvtomSCF6EdsiWOHGdeUBOUOBzXJghQR0EDOw9GFRThBhLLm78r7
	 EWLIsXn/XnM2YsDdC4x9hbsP6tI2gTI6zkkyvp/WMWtit+1kjhHe4wJcSlda2g6tAjFR4
	 0gBxe7erNkL0Zi/bPsKc4s9boKfWaHuT3EqiWYIFhOYeBEbmbaFIXSMByN0lvm/ESdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuL8Enoq;
	arc=fail smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCAC606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kuL8Enoq
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56020306a65so45761cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:24:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215046; cv=none;
        d=google.com; s=arc-20260327;
        b=o/4qyvc5gjDfd6IuECLhSGYLWVvKJKk4ZOVpz00vwYuthJUpFTttDZvWmqgq8/ua7Y
         Yj++mW9+EGHeo3/inBt/yUqByljx8c0AzXu+WZ+gpPXYPLzp7IebfcOhUgHY717KcDqX
         9OUh7WOsIZTMvv8XsSZfif6337hxlJwhhOarB3ir9Sg+htqeH37VWaNiQ45YTA1IDdvY
         GHLFavgXR0QoGN0gA84XSLdyo7J/Gj5olMyZ5hFBSNryQuRqTc9jc1kzlCLGuTxfgqrY
         XqcXQMAEknDqEpOJfIluByp/M/qH8H0NLplcq8efxnXLdZo1ydEVfENu8U9tNO0u5oqC
         prcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        fh=XLi2X5T3trtgV3REPsWWCuoF2X+Jtcz9AXIEQME7QDk=;
        b=Ss9AmSsHnlFUCSka3+9iyBmLWAybUSZfZ4yKNjZHdXo24Z8UknLZoBunYIGYvM/ui9
         A3FN6yGVrpagtIh6myU83FGJecoIdb3V/2fMJCI7sJiAMFS6dyBzmgQd77hQ7HCmDpn3
         19i2C7WjyjAe9dniGCM69/GflmJ5saqNj8QMraF8k0dq8iSgcnPoE8imoSHV+HFa4Y0H
         8KqtEUWE/jz5kKjmcaxLIvH499hfwSyodhLFvZ2s3mQCnZLhvO5+SZLIuEPemkrAK5pI
         U2XsQfnNDnvuwuZHrVi6lre4qMU7+jMajJi9N1y/WIrWaZVJetUu022h6Y1o8LEM6QT2
         I0ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797215046; x=1797819846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        b=kuL8EnoqZl7WpKqWcR/+z2sRbtrgf5I4SkNJgDtiKIScn05XoS+1ujleeWujd3w507
         cWuoz0x2zdtbM2su8EmYU3LyjdbXfcAsMsd715hEWxZ2Q/506/ls5xacRYKPXdaw5bJF
         Su9Uih7+Y8OQtbzqMiH0F+s0LW5t4fLur2KGwrY7/IjD5suelZiNVf1QOv11UGYp843W
         el+QZ4qtLMOUzyDEXFmSmgj4yi19cLnatiXIHanmNIBP7whMAZC8uVWdR8wrWWli+ygJ
         Kgieeq8wAFFq29ejfW4Xpa4XaEKitoyEen9j2mPz61i/1guiGLOQH+kadlINeh15S4kk
         BOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215046; x=1797819846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        b=PVEvRA0HxcBJduRjrDMyVacCbMDyJMOCzs9XDAPmvx3XcqGFvdlMuzHU5TMa2DGWcy
         tEooXqZEiMZb2AjJXBonnsJY0Zvh+XTxh866mepG/N63NcLp3wu256pzWfMOcB7JHDwR
         RjKeWuPVLfK3NZacSKU64N6/FmVHkY4EQFIAcjIihv7h/1XTDzSfRXiiUS9aufox/1V6
         8Z8039k6A20stDbkptVw71ByAzaPuXyNM012LwMN/z7eirpgDFyLa7mtuoEnUkWGBAVV
         YzdqNmQOJab2R5q/Xwce9YAHgNtjv7PcR38gBOmJAbYB2FjLDbDofV8+DzQUwSQ9qTQm
         mWDA==
X-Forwarded-Encrypted: i=1; AL+hErHVD8Kj4MXFKe+rSrcKP6ciXaAKPC+jvdjevnUOiid4hnjENgDIOIzcNduuCiH/iPFkGcXTWujO57GzvQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zU2QJL9XE2Kay85+I+Kbpzrl8BRUzaJixmmc2kxX8DTTAGEMa
	+0ySgOdDA7JBaCCCQ+l7033NsZrARc9Qoh9d0aQFG4tu15O8au0/jPWyM9GYvPqLwpAzVK5/DkI
	CEmEBQirO/lsz1SCFPMlCwICtWq9J/z8OKj5R2y7I
X-Gm-Gg: AZFdTZdbzcFuHAUMlCfjFPKQ0z8ZOWz+TBlkfMq9EGWuoXGxlKNibYax6lrjimpzB3x
	JqRXvaEjeMSQqSXONIYmkC5gRk2hUsxq/svl/C17rC2AO3UbaZCfbX8cVbysElg1KkhIPmND5zB
	vqUbxAm2I6ysxQludYm2pkx3p6mQy0voSHb25MuYu+8LuN9Vi8q/Kn0zbvrfc8dVytMDRL2zwr5
	f7xWhapdya6VrVfAdMJeduwuXOrnN6lQm/r99eaEgC4obPzOb7zQfdgqkUODUcF3syP9NqpAfvo
	ZWu1vyedbpYK6UOU50D29e2MFfhZPxALqRXwQ3hnakCIuf6Xc1Apzv+Cq5GiOXoPIBP7PKjSlY7
	FKC0oL8y2ju6qHSh1s6UTgD2gvQ3n7EYLHOZvZd4cXVcfhEJVMB9HUbFmhRZS8Kt+7CZ4DM00Zg
	jiuPG2SEBvEEV+fTjF
X-Received: by 2002:ac8:614c:0:20b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55ea58b63d7mr14683591cf.8.1797215045363; Sun, 13 Dec 2026
 18:24:05 -0800 (PST)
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
 <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com> <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
In-Reply-To: <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Sun, 13 Dec 2026 18:23:53 -0800
X-Gm-Features: Aa3M54pPMCG9VIMUj9NlxSDjEXKWhLOt54xYK_9Gtqi5ssx1YPFTrp8SoTh3j58
Message-ID: <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: chuanhua han <hanchuanhua802@gmail.com>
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

On Mon, Dec 7, 2026 at 10:14=E2=80=AFPM chuanhua han <hanchuanhua802@gmail.=
com> wrote:
>
> On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > Hi Chuanhua,
> > This is very much in line with my planned refactoring but there are a
> > couple of changes I want to get in first, which I think should make
> > these later changes cleaner. I started the refactoring over the
> > weekend and I think they've come out quite nicely. Let me clean them
> > up this week and I'll post the first version either late this week or
> > early next week. It will include try_lock_next_vma() function which I
> > think you will be able to use as is.
>
> Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
> for your series, and I'm happy to review and test it :)

Hi Chuanhua,
I posted the cleanup at
https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/
Please take a look. I think you can use trylock_next_vma() as is.
Thanks,
Suren.

>
> --
> Thanks,
> Chuanhua
