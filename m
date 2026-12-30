Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640355;
	b=IgedSP5XpKjtm56rqDoUIBQv7jmB6UGNFl8UwsvFMUHECVGANQkHK1mXBnhaR+9wPIo4
	 tagOXxYhu/lpi5OIHyuPWywY//FrB0s2ZBCK1is8RaZLdycMSOp4narVBS5sx/RyMxFdU
	 81Pmf2S8BvOGsBC750HbzPg7HeNWposTXtnlnSeSVFORnUq3lvW4ttpHtizw7D3Joq6Z4
	 4XIgiGXAJL3RBrHqLMeLTRDExKHd/P+0zfoOAnsVsEiGvR9l2EYqqmLyLLa2M3VIK9yQe
	 MRG1qgjC3xdW/GD9H/pX1kGam+2wBrdMTnjl3gSue25Y/UI+KgLxXySOOyYnaDn+jkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640355;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=doclMJBFqVrTydMARbsGy2SJwBy81dSgL3zxay3YH9o=;
	b=jQyHqYoOJAgBdSKT/ANkBv07LDDi8CWHSMzC/qeXxsyqmrc/nm5Xq1j5135hr0dPlt+a
	 zgpf2ZVac9YuWKExiSH8CGWUryUEcenXYBdpoUW5INPwicNw2KmwBTWOl+DSd5v+6Ok47
	 vURl9bkyp24AZn7VnB+OmrmZR2hcSzhlStt4ZCZOI1B5RBbJK4UPa3GBiPwg6lUG1KoPf
	 iF1/7MBUiiNPxxNq4h0T0QECWzzOFk2qYIal/d2emxtHbFIQQc/iwpuEckPBY4q6yMF2R
	 77poSKcwXzbwKs2tijXeLX0CgjO8HD6npluc/ebjUfeCpvH3repFt6E2aaLO3HGgKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ym5Ca4kt;
	arc=none smtp.remote-ip=91.218.175.97
Received: from out-97.mta0.migadu.com (out-97.mta0.migadu.com [91.218.175.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212EA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 212EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ym5Ca4kt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qevbkrujmuYM33c8zNVReH/+rf69GFS4PfCsKP77IP8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798640352; v=1; x=1799245152;
 b=Ym5Ca4ktOYsZ5GPJonKcQRodKJpKP+PXoGiHVEz1QWmk9V2ELwbeNkLBAsA0QluMKn51DFaV
 u9pQIuYUb+OMpt2YCObNdhuLPeN1oFJJGaLfX28b81plnyRX3UZGH43VDzXpCGKmH5X/9yjZ/Er
 trGKtjvb6zEzSm5BAoTmNP5c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c7bd9333615fdc46;
	Wed, 30 Dec 2026 14:19:12 +0000
X-Mizu-Trace-ID: c7bd9333615fdc46
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
Date: Wed, 30 Dec 2026 22:18:54 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 alex@ghiti.fr,
 anup@brainfault.org,
 aou@eecs.berkeley.edu,
 cuiyunhui@bytedance.com,
 David Hildenbrand <david@kernel.org>,
 guoren@kernel.org,
 jszhang@kernel.org,
 kvm-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org,
 linux-riscv@lists.infradead.org,
 palmer@dabbelt.com,
 pjw@kernel.org,
 Mike Rapoport <rppt@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <39FDC55D-E63C-4FF0-B212-591C283C835A@linux.dev>
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
 <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)



> On Dec 30, 2026, at 21:34, Fangyu Yu (XuanTie) =
<fangyu.yu@linux.alibaba.com> wrote:
>=20
> Thanks for your feedback.
>=20
>> Do you have any performance data to support this? As a distribution
>> vendor, it's hard to decide whether to enable a build-time config
>> tied to specific hardware behavior, since it breaks the generic =
nature
>> of a distro kernel.
>>=20
>=20
> I don't have performance data from real hardware yet. I hope to get
> access to suitable hardware in the future to evaluate the potential
> performance gains from this optimization.

As a performance optimization that applies by default, we really need
actual benchmark data to justify moving this forward=E2=80=94both to =
prove
the expected gains on page table walks and to ensure there are no
regressions. Happy to revisit this once you're able to test it on real
hardware.

>=20
>> If the worst case on unsupported hardware is simply no benefit (no
>> regression or functional issues), why not just enable it by default?
>> Otherwise, if it can hurt certain implementations, handling it =
dynamically
>> at runtime (e.g., via an extension or errata) would be much better
>> than adding a default-off Kconfig.
>>=20
>=20
> Regarding the Kconfig option, the RISC-V Privileged Architecture,
> Section 11.1.3.1, Addressing and Memory Protection [1], states that:
>=20
>  "For non-leaf PTEs, the global setting implies that all mappings
>  in the subsequent levels of the page table are global. Note that
>  failing to mark a global mapping as global merely reduces =
performance"
>=20
> Setting the G bit in a non-leaf PTE is already defined by the
> architecture and does not require an additional ISA extension.
>=20
> For implementations that do not take advantage of the G bit in
> non-leaf PTEs to reuse cached page table entries across ASIDs, I
> would expect this change to have no functional impact or performance
> penalty.

Theoretically, there should be a performance improvement. We'd better
have data support.

Thanks.

>=20
> Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
> this optimization unconditionally for the selected shared kernel
> mappings on RV64 with an MMU.
>=20
> I'd also like to hear what others think about this approach.
>=20
> [1] =
https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#transl=
ation
>=20
> Thanks,
> Fangyu
>=20
>> Thanks,
>> Muchun

