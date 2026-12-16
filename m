Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440733;
	b=4XlN4+FKiBz86zkIix8dYn9S6B9q5OeYpGnEmou5Fk4FPBPBeU2CmtUjL0WneTDrCxcC
	 8nnqmk8pZk7hoLBOEnYqxo8yDJm38MHVzaRn0jzPGs9Etvo5ujKNizLvfRFTFkYS4vcKQ
	 Xvz6OjWAwEzyCS9Yyx6QnLQ6iaWWq5Kb1+4KnfILr7/f+4awE6jEdfntkPc6Tcf9KR1wQ
	 7UhIQQhSSwkfRdRlc7YjLg8oxHbxTwpJkbFzMLRIX5e6XQJdaUgwIDnqX/zNEeD5Jjnmd
	 6vd0GwNc04fE2fivj7cYOvV1MLQ722CQ9CxVefBAdDnuFw6u+eTPULk0q5WcSXroUOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440733;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	b=QZaWXHknHgMV2uZOKPQiLhxGwyo5cYg/CEP4Jf1k0nngMr7MFO3PnVcIvlVuKNuDRlHy
	 LRJPXDm7eBmb7rMskgpG3kb/4uIsDkdY7TOIBgm02lXpJvlzUZkPAuFcJE4AppqYSJWGI
	 Eax9rjLiT/oFKIxIc6F7u2J4o19xFWgLidw7LVWmoxJJ+6wLUUNV6blXZKwEXSLDUWgpZ
	 oKXbHuZG2B486G8yYF3QRHXhWtfs8Ob+sd193ypoPar4ufABH4JckWHod2qMoCJp1hnB1
	 fQwCTg57kvobf1hQ0zoxGES8PYoAWBYqaUuhE8in9/rzQfcU/ksg30E3mOcqER9ZqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039D1606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33521F01576
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440732;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=flkTZqO3LlBIkAWbchrQLskKzXerWT56b9EAHPesU0dt2HteMJaKaBlhNzhQg7xsL
	 dXsI6sSDRofrr1VSIkmMCVa+Vie6J1ijDTgPGtt14UjnTTxoLs+LE9eXCJYTeB7KOt
	 qxBxKR4mbjBMnKhT5SZ/sL3oe4H8dzGjx5obttSw3gyOhGkLF7xHJhzaCKqjymz7/I
	 nI/p/37SDNLmmQbRzrCC5YiUclf1znq2fkFDjmdH20/wsQFY2WuNPWl/UGrHdZUfgh
	 b6Qkeetu3lG69dPPqVWGZ4xmRLqEtj1lZB6EY5VYpmPnwwYQTi42LMoySvdj0us3zN
	 ww7yUXiHZ6x3g==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2581316a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:05:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFeWRwTRI85VPaVJidw6ciSQ04pu/H7Sok4jglWCpqNQdd7XKBt8BN9Hy5Fw29jP8gx3uVL2O5StcaIac=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvOYZ0IrnYa6LHbwj4A2WKO1o2tjp7XCakqjZSiQDIkBQCBGkj
	zeJ0viICAmx2OvpgVvuE6lapIm8/oBfuvQyX2FIecfpflKLyl420vQfo09DF+E5vTr0xe7ME44Q
	0atS3OAVRPEehf0S9I1P80t3cJDLDDqM=
X-Received: by 2002:a17:907:7290:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c5675187cc7mr237574566b.24.1797440731570; Wed, 16 Dec 2026
 09:05:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com> <ayLEDoS37zHr3qJ6@linux.dev>
In-Reply-To: <ayLEDoS37zHr3qJ6@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 09:05:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOEGUYt-StE43ej6zdA4Gvrwm1RF2QxrkZwOWi2pcKSIl3JpjhTXyNv_E
Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> > while locking the swap cluster.
>
> Yes, shmem_replace_folio don't need IRQ disabling and even
> __folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
> this cleanup after 7.5-rc1.

Thanks for checking. I agree this should be done after 7.5-rc1.
