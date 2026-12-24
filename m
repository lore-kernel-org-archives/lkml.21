Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135030;
	b=eI5UvGnBSftWLXj7BiI0iFLmgY7t0LfmbZADUUNKdACieZka5+XyPI5DPktxCeW48wRS
	 tUPxj3baHAyP1hjFYPRUlfWlW0IzBh/zhQJIs97gljewJ2P0W6dY0wFaQUb2Jau6Jls6G
	 gAABNwb8T0MLHX4Y1b1cSnJcPfax1GwBDtzll7WOvaPS/KM34Oy2dQeE3hgkwbw3k4u1T
	 i4DYS/eyZwp7o++cWgK8DhFZd1qrnADZfwtAKlW9KnoEo+2PStl6RBArOaoDUS44w8idt
	 WB31JEiWFrDn0cSuTfCWJekmsCSO29RXQ8lqQkjVqhh3YiSg44fp+YL0nFEXRDMuywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GDl1wEFILWqPWgHK+YNjzVBR/MfV44QmG/i9ZtTOFOY=;
	b=VKBu2h1bGIX0W6ZGTRG7HOG3yOIKMJlRr/NIY8kLZRwdkw71ex58BT/UDN4vIm9Qf8Fa
	 +pkihnrS+/7eZEdwpLEeRWpgW3mUtk4mwZvb5in92lUf/fp0wgh47+2v6iLdThXjoU/sY
	 snwVoPOahW1WB08f12n65n35Ur/1jwWIOFIF42lYiJk9SGfKfTPpPkNZCCtPvQfEpc4k4
	 o+6hVardHH8bAvE7Oduk1Cu0aNtI8rOeCFx8m6T4uEMSoHudWdcaGL5B5oJ3cAXILv/OM
	 lmHJYRQJZTZebn1BDphKz469FFafcKPzlNBDQzXerlfd6YnbG0+Lhgf+rcmyuOypnOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGiNNjwP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AD0606A31A;
	Thu, 24 Dec 2026 17:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGiNNjwP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190AD1F000D9;
	Thu, 24 Dec 2026 17:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135030;
	bh=GDl1wEFILWqPWgHK+YNjzVBR/MfV44QmG/i9ZtTOFOY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VGiNNjwPYSSK1pFptRrXAxfISwDXHhh8ndsgq7r5DMpaeO94eyoGxho4F0eUk+ZiQ
	 GaeP7GV2GFL4rFNUoBE7Lw1DbeDWSd/knQmnukiw7QYcyED0MnDZ7H7uskyPxjc+2N
	 EIkjepxd6nI3OKIrUTrWpCj1RHjVyXySu5etmiY7yy1xg6iTYTw0kVy5POFAipG+oQ
	 iLLTwO7TFanXWKiJMp20RLV4rVmFeJYUgPp+ShqYV4PK+j58vPjbBEx0HVw3/y/Knh
	 MsOIBSN2pI4H6cpzS67TWEiN+y9+NVSIOsd4GrshAT+bNcPcEB+agNWcBtmrK3F7M7
	 GPDgF2M4g+IVw==
Subject:
 Re: [PATCH net v2] net/mlx5e: use test_bit_acquire() in __flow_flag_test()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: jianbol@nvidia.com, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leonro@nvidia.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 17:57:09 +0000
Message-ID: <179813502964.179043.7982509928557838108@kernel.org>
In-Reply-To: <179790806010.1290947.12869728784890870934@otcaix.iscas.ac.cn>
References: <179790806010.1290947.12869728784890870934@otcaix.iscas.ac.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message gives the wrong reason for the change.

--

net/mlx5e: use test_bit_acquire() in __flow_flag_test()

This patch replaces the test_bit() plus smp_mb__after_atomic() sequence in
__flow_flag_test() with test_bit_acquire(). The commit message says the
old sequence gave no ordering on arm64, riscv and powerpc. That would let
a reader see OFFLOADED while still holding a stale flow counter pointer.

> __flow_flag_test() pairs test_bit() with smp_mb__after_atomic(). Because
> test_bit() is not an atomic RMW operation, smp_mb__after_atomic() does
> not provide hardware ordering on weakly ordered architectures such as
> arm64, riscv, and powerpc (see Documentation/atomic_t.txt).
>
> For example, the writer initializes the flow counter before setting
> OFFLOADED, and mlx5e_tc_update_neigh_used_value() checks OFFLOADED
> before accessing the counter. Without acquire ordering on the reader, a
> CPU could observe OFFLOADED while still seeing a stale counter pointer.

[Severity: Medium]

Is this description accurate for the architectures it names? The code
change looks correct. However, the stated reason doesn't seem to match
what the old code compiled to on arm64, riscv and powerpc.

None of arm64, riscv or powerpc override __smp_mb__after_atomic(). They
all use the generic fallback:

include/asm-generic/barrier.h:
#ifndef __smp_mb__after_atomic
#define __smp_mb__after_atomic()	__smp_mb()
#endif

__smp_mb() is dmb(ish) on arm64, RISCV_FENCE(rw, rw) on riscv and __mb()
(sync) on powerpc. So on those architectures the old reader was in
practice:

	ret = test_bit(flag, &flow->flags);
	smp_mb();

That already orders the OFFLOADED load before later loads of the flow
counter. Can the race described above actually happen there?

On these three architectures, the patch also relaxes a full barrier to
acquire. The commit message doesn't mention this.

The configurations where the old code really had no read-to-read ordering
seem to be weakly ordered MIPS. In arch/mips/include/asm/barrier.h:

#define __smp_mb__after_atomic()	smp_llsc_mb()

smp_llsc_mb() is do { } while (0) unless CONFIG_WEAK_REORDERING_BEYOND_LLSC
is set. CPU_SB1, CPU_CAVIUM_OCTEON, CPU_BMIPS and MIPS_CPS select
WEAK_ORDERING but not WEAK_REORDERING_BEYOND_LLSC. MLX5_CORE only depends
on PCI, so it can be built for them.

Could the commit message describe this as aligning __flow_flag_test() with
Documentation/atomic_t.txt, since smp_mb__after_atomic() is only defined
for atomic RMW operations? It could also name those MIPS configurations as
the concrete affected case, and note the barrier relaxation on arm64,
riscv and powerpc.

The message also says "Cross-compiled the two affected arm64 objects".
However, flow_flag_test() is used from five .c files: en_tc.c,
en/tc_tun_encap.c, en/tc/act/mirred.c, en/tc/act/vlan.c and
en/tc/act_stats.c. Could that sentence be updated?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179790806010.1290947.12869728784890870934%40otcaix.iscas.ac.cn
