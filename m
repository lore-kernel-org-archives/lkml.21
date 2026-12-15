Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358835;
	b=2t1wt38eap1bn3wyb8+0/qltksT6iNXer9qmPxdEivL5DfV80/hBuTSaEwVSXxvMlSep
	 ylzxIPufFmKTynpPOK1o0pCzzC4nTxaZxS6jxIBJ5BTV9JwPh0Lz9rEkTPw3kSdQNKxp4
	 Ux5LuZk6m6HaP7gwYk90hZt3rWbGuvzwoTOAWzn5Uj/2DYVtLDrRnsI2u1THG0nBscwjM
	 j4gJwoxMrFtDT5FJbpzVa34E/ZDrudOG1Xs40WztOjGl7gaewxsoGrIwLIxgOOHD+R4/H
	 Is4u3MDnhhrEgDcY2PLzP5xDX8zkZEkrvg71eAwHjx/sHxfO5KMUJReWxfNDakM1jxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
	b=UYhFbVeu/otcXRCy3lavuSzH9hT59+fmRdpGvq1tXXmYNpmLv+if2R5l0S34Uzdy+AOR
	 Ri7m7v6qVyJ4O7eWDDr5LlMCSRkA40hC9cKIfftgLuyF/Itpkb/uiQ+pvppuIJqYG0S0w
	 i5ZoMs+TFa3f38guhpHRSrFlj8aO7lJe+rwxiUOAM43PdVBMXHtbFoobqmcrpFKb4yp1s
	 939WxLjeY7nHPiJcLLO4fcayOQKcL5Vn3Gf1FbEozXm8qEVnCkl9r82EHh0AvRWizebvg
	 tVI2xdcCXQm9u7emULnwa2LJ1rY88uSbtxOJsIfYyw2Jegt8VFW7YzCSzK1ZSLfZMWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoSAsZgR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA035606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA035606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoSAsZgR
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso681906b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:20:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358834; cv=none;
        d=google.com; s=arc-20260327;
        b=ogBHaDWeI9TiLQuz+sch5q47arsCht+CRqR6rtudItYwlwAwXTVYzAqplG7xjN75Qk
         TGMOkNIZhnHcqOD/CFMDOEeKJPNcm+bXkbONp3G8GGS0q5x5EEhF87gJ5MFF1LMTTohF
         8/BOs0gRvGNXkKEqjwSMyOk/ZzpoZArzztWNubbMAgPUcZEXESNT+V4e1tEwbO1WJ+9e
         b6PWFWeP8Gvq/iLUttbFFaAm94g+b2Clse/2afQoNrIp7+nxXMT3b8OKpmOY23AhkC2x
         VdI4OUr8BUDllBTodjfgIj1pj+r+AnzFoO5+tGlN8C6MXUIj8MzHHh7aHpRk7fySSj/2
         UpEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
        fh=qd2+Ts/KfrmCg6kJrjAS5pq9WDC4PHdtwIsUDhj5ylM=;
        b=E5KnefRu19KKWnDLT7P1qbweMb/0EGKsJQzMK8D51QjFQ+2Un3eX93tqn7QwkSKPfX
         hJxipuKt2IuL8QaROPGILXo/E7aLFN+MYzkxYtr/Pv8091kGdjlmjC/dwP0Tu7+S0reI
         f2b8dV1ldnf/jE6Ftcff3uixWJMylGpKK8nMwPNjdMxbrUWnUxOF5MPsqWy1uUcYlhGx
         7Qtcss9WrwDFuni3LhmYRC940DZ/9EEzZUyZZ8+DmLfB/nXJQK0A5n60mbRhkji0fyIK
         qXo1La0JTzm7ni1Q6uGof7arXccNu9YhQpv9L9j/tRGD2q4PEdYPl84sxQrrqaChs2j+
         F8aA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358834; x=1797963634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
        b=MoSAsZgR3d9Lol1ylxWn09w0syAP1ktTClB6NYQ5f7SBCWenVSGYCE/W1iq0pK9cF7
         zS2eMwSYHt53KaYO7KzQz6OwA3cPhcHqL1o4JYNVyZjir4MVv/cUYykIDovo+BotvYnu
         8emKfg4Cnw45GDNbzE3tw0+jgOD0Mm74zHm9HpypgQHxjEQk18If89fJDG0UmLzKY/q4
         E3DwcvIWNwEwHnNuvXwpFNe6qZnbEU+RZNe6oflBIaseYiOPHS55kxxJwBT7xogzWxkV
         IcD/dPRWGzzZBD/tcw9R2zDx+rSOy5tXs+yAbH1XB3lv1Te+HEq6/o58fYkZgi5FC584
         XfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358834; x=1797963634;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VC0ppAkUokFUjHpDSUTR6zrsAcf9Mg5RTfSp6tC8hg0=;
        b=FRvZMulG3bWMpXL9zGrjfzPe4Vp7Hu+FaNKe8WNpwsGbxERJC5RCFSTTA6ysxkD6DT
         bQo9taLqOgQLdTaeyHXOGaGj9hnC0vb52obWkd0C5X/sPDZJJ7gt7P0QzkBT1/Se0Rn7
         fZxAMV/JDUgj6qAeTnXZYMTb9XK0izw3ZSkOcmzV37/uJtOtTpkIAKXrh44x/Y0mZeV2
         TzglTZk8K3PTQC9Me584u2xbb7mhb/zi74snSdlKVAdbgJd7h7xAronX8yThtjRTnyc6
         jRnGHDpIHe4c10aSm9Rheahg8tVOMTJpGIteCJeAlUCL8ZymoLfISPEJbk7d3whQK1x0
         Okbw==
X-Forwarded-Encrypted: i=1; AL+hErFgMGDDgP9CyE0hcEw6hBLgGsCslAxY+2pMepfmaR6KKZYgYqChfBAFiWvEtSgRAQv14orcD26oqlbXiXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd/T+GvGwOPU7+1OJ4ZuztqZAJM1V45rYo5bJozq69UTdameTm
	xqhJmEXVrOizZa9RMoZjYrL4w784HGkDAga8cFHjjlA2P8C6of7zk1Ej22VMfFataxoDbYdAS73
	7zHBSM/auItmK1E1Fcg386DqfutrgabA=
X-Gm-Gg: AZFdTZc+AymPVzxcHVil3ign2Ix2hPt/tAtSjqIdKjX4tjTy+Db4VhG55PT86ki+03B
	sh7ivaoxVj2AieNx11Rwy66hzX3XhD8tR2Xw72b9v4cutXC+Xzc8s0JA5AEGMTEOKC/XcHxhFJ2
	Acl+LVrNw82OdwxX27I2mG8wGNxROU0wc2A5xc40AEVdepB7G9GhJMpYYbepZBsAXOQqNK5nNZ0
	JimX1EuZQ1G4AflHNrdoM2fBwx1DBH/XWdd5UMSzGaXmoT+B2XWnCkjpdnop+kaVTJhRX6WI7nH
	ac/7+VGiHT6pdWqwM4dA65DbBU1kjJn4DTA/Q9+1iLgZzEpuw/yAbnrfvEdsnn2IGh7B/4O6Cns
	3W9wkanaCwur9ODn9jkAZpknjcBx1Yt2tztd7tmQhfwYVPOD+ot5qzUceX0CQpVCWmCGzFA==
X-Received: by 2002:a05:6a00:3e0a:b0:8e1:3ccf:bc3f with SMTP id
 d2e1a72fcca58-8e9e6de670bmr8301015b3a.1.1797358833906; Tue, 15 Dec 2026
 10:20:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141555.1093608-1-alex@ghiti.fr> <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org> <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
In-Reply-To: <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 16 Dec 2026 02:19:53 +0800
X-Gm-Features: Aa3M54oOXtHuYE7uAYh58zY7je7ij6ml28hn79ATyIet72oruanBbgiePpoxFm4
Message-ID: <CAMgjq7Df+VP39HdY4Eo=cGOdY4cPNP93Vq3PEviqvM0wLEHToA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:59=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.com=
> wrote:
>
> On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > >
> > On 12/11/26 15:15, Alexandre Ghiti wrote:
> > > A zswap writeback buffer displaces the swap slot's workingset shadow,=
 and
> > > a new shadow is minted when the buffer is freed, at writeback complet=
ion,
> > > or by reclaim if the completion could not free it. The slot then look=
s
> > > recently evicted while it holds cold data, which is why it was writte=
n
> > > back.
> > >
> > > Keep the displaced shadow in the buffer's folio->index field, which
> > > nothing uses while the folio sits in the swap cache unmapped: it has =
no
> > > ->mapping, and its swap entry lives in ->swap. When the folio leaves =
the
> > > swap cache, give that shadow back to the slot instead of minting a ne=
w
> > > one.
> > >
> > > But folio->index of an unmapped swap cache folio is not always free: =
a
> > > folio shmem swapped out keeps its file offset there. So use a tag on
> > > bit 63 of folio->index, which a shmem file offset cannot reach on
> > > 64-bit. To make room for the tag without reserving a bit of the shado=
w,
> > > i.e. without requiring that its bit 63 is never set, store the shadow
> > > shifted right by one: as an xarray value, its bit 0 is always set, so
> > > dropping it loses nothing.
> >
> > Yuck, abusing ->index this way is really disgusting.

Which is also why I did post this years ago :P

> Ok so what's your take on this issue:
>
> - should I find another way to use ->index?
> - should I use the zswap tree to store the shadow (cf previous versions)?
> - should I wait for vswap (but even there, after discussion with Nhat,
> the issue is not easily solved)?
> - should I give up the shadow of a written back folio? I mean instead
> of minting a new shadow when the folio is freed (as is currently
> done), just leave the slot without a shadow, so that the refault of a
> written back folio is still counted but never activates it.
> - any other solution?

Just a idea, can we give folio->index a real value when it belongs to
swap cache mapping? We call them mappingless now, and we have
folio_mapping -> swap_address_space, make total sense to me that they
have a real offset pointing to where they are within that mapping
(swap mapping here), just like what we are doing with folios in actual
VMA mapping / File mapping. And no more magic bits, actually we don't
need magic bit to begin with, when the folio is actually installed, it
will have to reset the offset, right?
