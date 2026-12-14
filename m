Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249327;
	b=roX0r0Xk2XOALdcs6ufSeh1rWxtKLZXumMGmU7sqZOI3GT+ExLNVkn9kyBrtAfkqO6au
	 Quiy4s84gaGaj1kaLkcN1UDGAYPFktN3NyliFkGs4SqDcbWxQaMIA+8pqQmVDRPDAi6Vx
	 rqRxY5YR9aXmCCveAEXYbtJ+pjfNj6Mbvf+qIoAkR1hkphcQRWWSJIUcynwkkrlGTuEyO
	 +AdtDjXwKvoiQOwp6+V3xqthbeJFZS846BjqMRuTOI1nHAiyUyK66VPjlQ4tjVrno2frP
	 J2de7zdCwfQaMY0sENyh5W23f3WYfO12OPbSS6qQ19AdQO01w711Gu2NiCDEUXgxuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249327;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ILcYe14l5yyBzaYqgXcz5oNi8DJ9LSlHuKzuImhvgfA=;
	b=Gju3grS+inEJXVxI45m6zVCXDOwi0QRCslHS0LeS/ieTBTpEmXtzDjohwipCc1694tCQ
	 FSypv1+n8lmxcOEaNb6KM4iWOxTRJMW2TQnIHXe45ry/YyzjV7oXxJVWJtvd1hImPwqQB
	 Jm5/AGZxx+wlD45bj1/PSWR0XtoSWTDQj8f+r785P8ZJNh7mDf7TydD3jIdenTwwspPNN
	 HEOXBxrf1CuWy3d5wjw3rOMR+IiLN3jSMB2qR9UG8YilE8lA7oJJwCLWe7q0SQYgtjPuw
	 j6X8mUgqBemIKRhmA/5BXbHkVGoNjOgzl/vSVg51/XNQu8JeJomdsb+y5WS/Z9DTlNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="ioK/5fld";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8157D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8157D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ioK/5fld
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F12A1143D;
	Mon, 14 Dec 2026 03:55:22 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D73323F632;
	Mon, 14 Dec 2026 03:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797249325; bh=blEMxjt2p70qJ2d7EZM9gwcmzncDDJGI16foOQAgmkc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ioK/5fld6H7NW08Nf/fKg2VtKQmGukZEC9Tf4Vlgndn3auAyHicnp2W0Ia77P8m7T
	 VMBwH44YKeBd8pFpim7MKc68BxdA9xPPkRGKgKmjFvdJ+kupEPqDGmfcCY71TTLKxA
	 Don4M18QFSX19Nxai7CE2alBjilLkx6yMtfggaVo=
Message-ID: <7370fe25-b780-4468-996c-d5ba7aa2c5a5@arm.com>
Date: Mon, 14 Dec 2026 11:55:21 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: arm_mpam: memory-side bandwidth QoS questions
To: leeonion.muyu@gmail.com, James Morse <james.morse@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
 Fenghua Yu <fenghuay@nvidia.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261209113209.2440430-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261209113209.2440430-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping,

On 09/12/2026 11:32, leeonion.muyu@gmail.com wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> Hi Ben, Hi James,
> 
> Four questions about resctrl's memory bandwidth interfaces and
> tooling, from a platform we are bringing up with five DSU clusters
> (each with its own L3) and ten DDR-side QoS MSCs (memory-side).
> The real DRAM bandwidth is around 600GB/s; each DDR MSC sits on an
> interconnect port whose theoretical maximum is 512GB/s, and traffic
> spreads roughly evenly across the ten ports.
> 
> 1. MBA granularity through resctrl
> 
> MPAM's MBW_MAX is a 16-bit fraction of the bandwidth at the MSC's
> location, but resctrl's MBA schema is a percentage, so the finest
> step userspace can express is 1%. On our platform this is coarse in
> absolute terms: one schemata step fans out to all ten MSCs and
> represents 1% of each port's theoretical maximum, i.e.
> 512GB/s * 1% * 10 = 51.2GB/s - about a twelfth of the real
> bandwidth budget.
> 
> We understand the percentage ABI is x86 heritage, and on x86 mba_sc
> gives userspace an absolute MB/s target by steering the same
> percentage knob underneath - the driver does not enable it for MPAM
> today. Is finer granularity, or an absolute bandwidth target, for
> memory-side resources something that has been discussed or planned?

Finer granularity, yes. Reinette's Generic Schemata Changes[1] introduce a native control mode where the precision is
that of the hardware. For MPAM the native MB_L3_MAX control will be a more precise version of MB.

For absolute bandwidth there's a series[2] but not sure if this is useful enough to justify inclusion yet. Please let me
know if you have view.

> 
> 2. The MBM overflow worker period
> 
> Our monitors are 44-bit. A 31-bit monitor at 10GB/s wraps well
> within the 1s period, so the worker is clearly needed there. For
> 44-bit the wrap interval depends on the traffic rate: about 29
> minutes at 10GB/s, but only ~34s at the 512GB/s port maximum, so
> the largest safe period has to be derived from the worst case
> rather than the expected rate - for our hardware that would be
> ~10s, a 10x improvement rather than 30 minutes. For 63-bit
> counters, 2^63 bytes is about 200 days even at the port maximum,
> so the overflow worker cannot serve any purpose. Since the sticky
> OFLOW_STATUS bit only reports "at least one overflow since the last
> clear", whatever period is chosen has to stay a safe fraction of
> the worst-case wrap interval for the counter width.
> 
> Is making the overflow worker's period depend on the counter width
> something you would consider - a longer period for 44-bit monitors,
> and no worker at all for 63-bit ones?

Hmmm, I'd certainly consider having them off for 63bit monitors. I'm not keen on an automatic lengthening on the period
for 44-bit monitors although maybe some way of having the user configure the period would be ok. I'm also happy to have
support for overflow interrupts in the driver with the overflow handler off.

> 
> 3. User-space tooling
> 
> On x86, intel-cmt-cat's pqos provides a friendly interface over
> resctrl: monitoring views per core and per process, and allocation
> control. 

What's stopping this work on arm64?

On arm64 we are not aware of an equivalent - today we
> read the mon_data files with scripts. The kernel's resctrl
> selftests have grown some architecture guards but still assume
> CLFLUSH and CPUID in places, so they do not run on arm64 as-is
> either. 

Richard has been doing some work to stop requiring the CLFLUSH and CPUID e.g [3].

Are there plans for user-space tooling for MPAM systems,
> whether porting the existing tests and tools or something new?

I'm not aware of any non-test tooling plans. It would be good to improve the testing. I intend to do some work in that
direction but mainly on the kunittest side. There's a lot to do so any help is appreciated. One particular gap in the
resctrl selftests is testing for the mbm assignment interface.

> 
> 4. Multiple DSUs and multiple DDR MSCs
> 
> We currently run a single-DSU, single-DDR-MSC bring-up
> configuration, which works. From reading the code, as far as we
> can tell the full topology is not supported today:
> topology_matches_l3() requires each of a class's components to
> have the same CPU mask as the corresponding L3, and
> traffic_matches_l3() requires exactly one L3 for a
> MPAM_CLASS_MEMORY ("There is more than one L3"). Neither
> mpam_resctrl_pick_mba() nor mpam_resctrl_pick_counters() then
> selects the DDR class, so neither the bandwidth limits nor the
> monitoring would be exposed. We plan to verify this on hardware.
> 
> Is a multi-L3 system with memory-side MSCs within the intended
> scope of MPAM's resctrl support?

Yes but not quite yet. This will come from Fenghua's numa node support [4] which relies on Reinette's generic schemata
changes[1].


[1] https://lore.kernel.org/all/b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com/
[2] https://lore.kernel.org/all/20261130032447.3400694-1-ruanjinjie@huawei.com/
[3] https://lore.kernel.org/all/20261114140108.36954-1-icheng@nvidia.com/
[4] https://lore.kernel.org/all/20261109212427.1409204-1-fenghuay@nvidia.com/

Thanks,

Ben

> 
> Our understanding of MPAM and resctrl here is still incomplete - if
> there are holes in the above, please point them out.
> 
> Thanks,
> Ping

