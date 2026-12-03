Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302802;
	b=Paxr1gYNirWXZPLusD/GyiECOuSIVeKWTgw/KPyyMCsQCwPTMn1HVP1ScRCEbUL+J8rK
	 c56Ys0bGZ4bTSgWS66BE2BF8ZAgQbkS9Qs6fspL85UAfBqBeI0j5i/d0QcKUoD/AjdML5
	 UQkmkR3YQzmuXGjRJjg2ZQyIvFhMDTsyYbPJ9qHsnqhgGRcxI4TWJou7cSVsXXO3OzqQx
	 U5ryprMt6DsbUKKCEdmUmTZn3gmdc0gckLEIy4UpJVcrOTATuuj8MVa/6I/038ajhl65k
	 JyaKpbfmdkt4g3M1l/rOUPO3d1H2Vbg49vNoSmsWcc8SjweOMgirT8CY72pIN5ZUiRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=y76DtkQU87RW5Jm0rtuSdsXudhZc62fvADer6XJZK3A=;
	b=v/E8z/p4MANqwS5dgQzBtOeHwDoTWt+Vubga7cPUqHs/DI471AscZrhu+DKyJR4IfeCn
	 3aHPPD1frXTD34Outjr3safvg2SQWmATQTOkfbpTWROPyeZndR53DHGWAcd1u0PPM4dkb
	 KyJKG6IBSsc0B/CnLoMmN7V4ZwFeY8CH3KJCDPT4NFMplbqipqABJ2q9T/h9ISmmO1jut
	 8aMgvgV/ccBbH6iiNhuz24Lb7CyiIkW49J76frLiV4gi8S2aiIolxojPF/spvibnQqK15
	 tlWfzQZIVL5zgq+R8Vd/U6QAqq8FVZ+b8tGfBQMbjF1EAKuxCqNLMY//Cen3Ud68UyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WW4LzWR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DC6606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WW4LzWR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2794A1F000C1;
	Thu,  3 Dec 2026 12:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302801;
	bh=y76DtkQU87RW5Jm0rtuSdsXudhZc62fvADer6XJZK3A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WW4LzWR/MAsUbvZAaJD9RFqSZ9D72Y/buRMdAq1DsxvTKF1ZAtk7E+7i76AfSGViu
	 2k21Q/moHa5aqTblw2oj5zrAjaHr9d9OVSMd98Er9BxT9yJIaEBu6TLGKbz4SAn3Bx
	 ZqT1YUNLTyPUQvQBksMyPCeW/i8FKlAGzhjbQS66Jsg6piJ+JoaHJAXzCgK+Y6Jkhx
	 NSpPSp1JR0v5P3Eq4s24y9tWt2DiB5U/ejxEuqoslLcNB4WYCS/1VbAKqJHMiVjeTF
	 w9juN9wtKwiwceGbON2KkquZ7H2iuwIK4BdS6epJ+EBe4gaWFsBdIceEc/vfxF6Cju
	 vh1K7jDzF/9fQ==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Samiullah Khawaja <skhawaja@google.com>,  Pratyush Yadav
 <pratyush@kernel.org>,  Tarun Sahu <tarunsahu@google.com>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Mike Rapoport <rppt@kernel.org>,  Alexander
 Graf <graf@amazon.com>,  "Andersen, Tycho" <Tycho.Andersen@amd.com>,
  Anthony Yznaga <anthony.yznaga@oracle.com>,  Baolu Lu
 <baolu.lu@linux.intel.com>,  David Hildenbrand <david@kernel.org>,  David
 Matlack <dmatlack@google.com>,  "Heyne, Maximillian" <mheyne@amazon.de>,
  James Gowans <jgowans@amazon.com>,  Jason Gunthorpe <jgg@nvidia.com>,
  Pankaj Gupta <pankaj.gupta.linux@gmail.com>,  Praveen Kumar
 <kpraveen.lkml@gmail.com>,  Sagi Shahar <sagis@google.com>,  Vipin Sharma
 <vipinsh@google.com>,  Vishal Annapurve <vannapurve@google.com>,
  "Woodhouse, David" <dwmw@amazon.co.uk>,  Luca Boccassi
 <luca.boccassi@gmail.com>,  Jork Loeser <jloeser@linux.microsoft.com>,
  Chenghao Duan <duanchenghao@kylinos.cn>,  Zhu Yanjun
 <yanjun.zhu@linux.dev>,  Sourabh Jain <sourabhjain@linux.ibm.com>,
  linux-mm@kvack.org,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <axB_E-nx98Y57s8q@chrisdown.name> (Chris Down's message of "Wed,
	02 Dec 2026 12:26:59 -0800")
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name>
Date: Thu, 03 Dec 2026 12:59:53 +0000
Message-ID: <2vxzmrqmtt86.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Chris,

On Wed, Dec 02 2026, Chris Down wrote:

> Hi Samiullah, Pratyush, Tarun,
>
> At Meta, the size of the bootmem reservation is currently the main thing
> stopping us from enabling KHO more widely, so I'd like to spend some time

Why? What exactly breaks due to bootmem size? Did you try with Mike's
sizing fixes?

> on reducing it. Before I start, I want to make sure that I don't duplicate
> or get in the way of what's already planned or in motion.
>
> Here is my understanding of the situation as it is right now. Please let me
> know if I have anything muddled!
>
> - On 21 Sep [0] there was discussion about dropping the pre-reserved
>   areas and relying on dynamically extended bootmem instead, perhaps with
>   a small bootstrap region. Samiullah wrote up the initial ideas.
> - On 19 Oct [1] there was discussion about the report about CMA pinning,
>   and Tarun's work with David on migrating movable pages into CMA.
> - Mike's sizing fixes are now in the liveupdate tree, and the notes in
>   this thread say that the bootmem layout is still expected to change.
>
> I have a few questions:
>
> 1. Samiullah, is the design doc public, or could you share it? I couldn't
>    find a link to it on the list. I also saw there's a mention of a Google
>    Doc attached to the calendar invite, but I didn't find a link to that,
>    only to the Meet link itself.

I don't know if the design doc is public, but I can share a brain dump
of the ideas we discussed.

The main idea is to use kho_discover_noprsrv() as the primary source of
early boot memory. So we probably keep a very small bootmem size to
bootstrap, and then try to discover unpreserved blocks of memory at
boot.

The algorithm currently works with 1G blocks of memory since the main
user is hugetlb 1G pages. But the 1G is a pure hueristic and we can tune
it to something that works better, or perhaps even search at a smaller
block size if larger blocks don't provide enough memory.

I think it is a promising idea, but the main concern I have with this
approach is reliability. The number of blocks the discovery algorithm
can find depends on the placement of preservations. If the preservations
are fragmented enough, you might not end up with enough memory to boot
at all. You are unlikely to run into these situations in testing. In
production, I am worried that a few machines in a large fleet will fail
live update, and it will be quite annoying operationally.

You could further optimize things by computing these unpreserved blocks
from the previous kernel. This also lets you make sure there is enough
memory for the next kernel to actually boot. It is slightly better than
failing the live update _after_ kexec.

If we can solve the reliability problem, I think it is the way to go.

I explored another option that is much simpler but has some big
tradeoffs. We could simply turn off bootmem-only mode right after
memblock is allowed to resize. The cost you pay is that now all
preservations are in memblock so all reservations need to do more work.
You also run into the risk of memblock array not being able to fit in
available bootmem.

If you only do large preservations primarily, like 1G, this idea isn't
too bad. With a large number of 4k allocations though, the performance
really starts to drop.

For the VM use case we have today, I think that is fine because most of
the memory is in 1G pages anyway. But other use cases that need 4k pages
might suffer.

>
> 2. Is anyone working on an implementation at the moment? If not, I'm
>    happy to take this on.

Not that I'm aware of.

>
> 3. Is the main open problem still how to guarantee that the next kernel
>    can boot when the preserved memory is badly fragmented, or has the
>    thinking moved on since LPC?

Yes, that is the main problem in my mind.

>
> 4. Would smaller reductions to the current scheme be welcome in the
>    meantime? I haven't measured anything yet, so please tell me if I'm
>    missing something. :-)

Yes, if the changes are simple enough.

Here's one thing to try. Currently there is a single global bootmem
allocation. This means on NUMA systems, one unlucky node gets the
allocation. This node has more CMA memory than others, and is more
likely to run into memory pressure. We could spread the global bootmem
evenly across nodes to reduce this a bit.

I haven't ever looked at the actual numbers, so I suppose the first
thing would be to measure if it is even worth doing.

>
> Either way, I can measure on top of Mike's fixes and test with our
> workloads, and I'm glad to pick up whichever pieces are useful.

I think you should try Mike's fixes. They reduce bootmem size a lot. You
can also tune down bootmem_scale, but that's a heuristic because you
have to guess how much memory future kernels would need.

>
> I'd also like to propose that as a topic for the next call if that sounds
> good? Is that scheduled yet, by the way?
>
> Thanks,
>
> Chris
>
> [0]: https://lore.kernel.org/r/20260925143000.2729890-1-pasha.tatashin@soleen.com
> [1]: https://lore.kernel.org/r/20261025143601.2564170-1-pasha.tatashin@soleen.com

-- 
Regards,
Pratyush Yadav
