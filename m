Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277863;
	b=eLFdFm8SKCh04qHpGeKng4CUiieOqwdBzndxPubVkNF9arHWVCY9fNZKa/VvMfrUaJFU
	 XbSsmyjjsdNB2zEWTgBbO4xCAZeuP28F+8D6j2zSBm7VZnf2zgrpE5ar89jxSPPXcxZQA
	 PGyK8bZzWs9QhatASToEWmnln7NMZVUkIIqHDpe7PLA3eiOs8XvhWCRy/5mYiLj8AewAG
	 65TkDNezf7QLNdUuzqNp23TIXnCqV1CVUZ6BUdZelzaXqAnnVX0dwYkSNU62pxQsLrtzS
	 WNEInGnGfxxN9hHb8O3V9q1HXiEOjFz71Ff3klUImQXWSPm9C5I81A5LvJGIPZcuCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277863;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JRQeo2fAnVKdgy4mq9CFsx+mJy+QLFPYXJdMY12tn1Q=;
	b=AXF9F6AFQHtdXNW/yGgZSSUXSi3CRUsyGVnyHPvJwizvThY/twRqjonJ6qJ3Ig2bQhNN
	 KNlMfHhemTxI3gJdMR9KpTjAL2rbPxQJHHbZRhqDqpDe5Hr8sI40/y07hJL3cGyEe0aUi
	 9Ful+sA3mOvZjOyNU8GjaDPoSrGtpMvnaoWuBNzrMaIv0OvkxjYvDv2o9LLummpt/XjYd
	 7f5wIuPBJHHZhIQzqj94uzs7vixfn+SSzeNaNETxZ3m7FuWlG4v+y6oOdbhbcF9BDp21L
	 jMAAdFRrcSHX4BtbwRje5yWDjj61RFFV2Uk1PTtBD/fvNCIB1tLxRbzlZ8vnA+tE0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRh0lTOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7291F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRh0lTOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0EB1F0089B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796277863;
	bh=JRQeo2fAnVKdgy4mq9CFsx+mJy+QLFPYXJdMY12tn1Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LRh0lTOtQIwgfczyNwec+xht6cby8+b0ri2oB38airt4MtqeX/MgUeC3NJPEFCpEx
	 0yoxjD+HY431AYYEEweQ8HDOhmV7gdm/0A29qJTkbLG9+j95YKb0XjuzixXRRM2nE0
	 YAzht0VHYhsksuXWfco50th+mbVLO9EihglYLzqOVv5c60pXWspBvrLWgooYqx0aRS
	 uOgPRj/sWqgZJXn8jGP5qAmfmL9rIVhY12s5MSlRmZsc7fg6BeQjqiVz0b0E8iFAlQ
	 IyHcttSvTRBxSRoN+ZXudHt11dYJh5o4N+zAkDb8vllemrxzkH7yuz6ngadG19NMMQ
	 i5618HvHyukng==
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92134c4592dso118895356d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:04:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3BwwxzpIePc2cqLKV7gu6+/N2mt1pl/2Bqep8pElFkadLAdCr2BSOfaYS0y3beJcSRKSnNbpAq3QjmoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z81tLzd/GryUOqPgAXBVDaV6sy7KIjlxnH6S/yaab3E/QZcb3vG
	OdC80ISuyKmONktHC811R0gneyPo6r3bRTxcobdrjYBD0D7iS3rsUQpCEAU/zFpH2uBXccCBPUj
	8+G/ZmgV12ExkpsuIHjJUgDnmOPNh9u8=
X-Received: by 2002:a05:6214:84cf:b0:91c:74be:97ad with SMTP id
 6a1803df08f44-92134aa5b46mr712046166d6.44.1796277862448; Wed, 02 Dec 2026
 22:04:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202200056.3555477-1-elkin@google.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 14:04:10 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ykOo5KK0zHffUrRgXryOk3an3R8rA_ZKque4yqOOjs4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rkGnrSQeI0ka5_mrah6n6NYs5rNbi3sTpLjlthcSHgJeXNFanOKQvPr9Y
Message-ID: <CAGsJ_4ykOo5KK0zHffUrRgXryOk3an3R8rA_ZKque4yqOOjs4Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:01=E2=80=AFAM Elkin Cruz <elkin@google.com> wrote:
>
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
>
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <=3D vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <=3D vma->vm_end in insert_pud().
>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>
