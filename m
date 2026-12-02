Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204751;
	b=0d3DpOwXC0A2BlLLc3TLx/wdt7aDf1wWfY58QqJ7J0W8l7S/a+jZF0IjvoTwo9ravPvi
	 7ITCTP/GI/tVKkqU7AQk0EKEUECnE4EZWmbZZ5pEcOBv0vA2lwJXwyjQsGYoOikN361LQ
	 yz8HLqEPSEKRCfvl7Ova7ceypmghogvDArRhHTEpH8byMzgy/z6V1uTnME/9inuj05tD3
	 9UYqzMcoLWAYyh5BQ0QCFE7/bJEU+yZYI7jB4f+qjrpwAvKYMZlSAlmpv4zQfSzgqcBgf
	 lshnYbC45GWwNLhREc7dQSzyzfmvwmwuIllXwgBnHDeTHwM8gP8Zc6/lgor9VvFH3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204751;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	b=sygfJ6558OOI+xv5O+Jg/KQKdy8nVecofdtaGBJ8tlpjO79AHsdYRHuK4b7TIIer65/c
	 wF8tLFpVdl5v/hjo6ue+vTbjjzaCYZCXihbQSlL6GY03uqpcBXV+zeC7Y9VnSeztNK1Ac
	 16yJPGDphFlnURbW3ecpsZGV0IQOXb7izWQRbIXfHDJ36hiaT5XUGgy7FZlXu6HLkOYJ0
	 VIkH97w66M8UqfTadPAnlg8zXnVC0deXi8UhJGHGHM+3KB6tP4MR4O8ZRCm9e7ZY4AxAt
	 BMqLoQDM4rd+cHqsAnvRKGXH0lZsGlC66SlG2w7RjfYB0rwXfAssgrriP793ybw8suA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B8C606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264D81F008A0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204751;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gc5X5HGMTooOjVfPDkLN8TrsY4i/nhdhit2fsNJr+lEx3nomNSjkON75KtO1lECkQ
	 Vxdrurhw+13t/uR7BuSnaiuQ3o6z1w4EWTB0/55Tht+BchPkrRtYAvVU/zW5rDrV22
	 jI3WHd5yrpXm93vfKnF6ZsElE84CqYt3SEo4K/DEJmhMw3XIfTwPfOduJf/WLCy/k7
	 QtNRXGfB95cat4p/2igRKtbVxB9Yt+gCR2k8DoJ6nggUsZ6bQHR5fc30544dAudsPW
	 VBzxHXGZ+SMUlY7ifKQWOmHQ+caEFu1JJ6rsYnlpsUxAbTaC9fOWg+Fz6GKCQooCTN
	 u4Pf56+eoJB/Q==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f3c616c84so974358685a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:45:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFni42WxAh6Y1XCQBTJqOKmcGftBz/IlPULTYzl3lmiR4lGNuvUmNxfSNsMynIUXhu+vmD4lKF2N4pHzGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JMvvNYio2+X0c9nojFB65cSCfNJmddPGIdOtEmkQwiaxC1ia7
	PEjGtqYC+s1RGHFKSXc6Qj+R6LwMFh8LoFnJaoXXuYR7cO4vsc1+TDXBw0Ft3g0iS9NJ8wzY0kj
	e0/XwInTqMev0KGiWW12Y3SQRRhDdbes=
X-Received: by 2002:a05:620a:46a8:b0:949:6476:91da with SMTP id
 af79cd13be357-949ba99481amr7406336185a.31.1796204750388; Wed, 02 Dec 2026
 01:45:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com> <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
In-Reply-To: <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 17:45:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
X-Gm-Features: Aa3M54pMkx5kpWHVjteZdGggumNKDeNAA3gOZAGZD89G_XaFvvxx6Gab1aSkpvE
Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>, akpm@linux-foundation.org, 
	catalin.marinas@arm.com, will@kernel.org, urezki@gmail.com, 
	linux-mm@kvack.org, dev.jain@arm.com, ryan.roberts@arm.com, 
	anshuman.khandual@arm.com, rppt@kernel.org, leo.yan@arm.com, 
	xueyuan.chen21@gmail.com, chleroy@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
[...]

> >
> > Hi David,
> >
> > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > area until the mapping is complete, so show_busy_info() skips it the
> > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > the stores to area->pages and area->nr_pages before the flag is
> > cleared. So this race is covered as well.
>
> Is this patch already upstream or could we still add Fixes and decide on =
stable?

It's still in mm-new/mm-unstable, so I think it's perfectly fine to
add a Fixes tag?
