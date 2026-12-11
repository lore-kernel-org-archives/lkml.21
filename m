Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960552;
	b=OFTZ/QZU2tDGTr1Nm3knT/lYgqmfE5go5odaXjHKSLRkpyyyC4MI73Wm9dm/B7QS0Luh
	 9DjHBw1Fmd7t3JSRbHyj1z7QtyT8N4d0ACEDk9lK1Ubgg66VyJii9Tj+NcJY0m6SDm/2u
	 dynxgcJB80Avjvi/uHVALSXaUORcSEUB04/NysbA9T47XsmVLKLlKy9+rxuZ7RoWuOxF5
	 WOmo/ZEmEPAwyjuapwZQ51Rqjg41bfZBkh1Mhm2opuEchmdf8lSOFEX/v4dVdfhNXhwgp
	 3Ccz+ufTqGH/9Ks9rOUIaFjEWse3PCTBAqgKkz/5k2thQt1dyIvaM9QRy0nD1m0rzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960552;
	h=DMARC-Filter:DKIM-Signature:Message-Id:In-Reply-To:User-Agent:To:
	 From:Date:Mime-Version:References:Subject:Content-Transfer-Encoding:
	 X-Original-From:Content-Type:Cc:X-Lms-Return-Path;
	bh=TTqSNRKpLkGL902ZVSXsWt8bGDErFD2Wgjz5bBJtRL0=;
	b=EROqLe/AK6kNkdA0bnp56UDPKZpKZTfcKH0/W4xixkZVizBWk0VE2X82bZMGt0kZJEc0
	 Olv51PJpLud8wUWP18kOBc+lX1ID1pom4Vd3zoPcgOCQEDkFrxMYmYZ3+z8HhkjoPSfx0
	 x01AESj24dJKjL2vmnQJ7GpZ7713M3Qxf5LR4PyVPMM2Ra528HPvpWs4Y1RBBlUyZ4Ohx
	 lAfSvEWnTiHeJfHSpsLFDZwlyutTnuZO23+q4VYvvOujttxDZzidJ8iGVTVWiW9Ww6XG3
	 9pLx/fSSc9NGc0QWkQHNHdu8IhVi1/zCpymwr6eSyDP8wi1bNsfYZ+zHnCS+sPxqgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AZawKVek;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E878C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E878C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AZawKVek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796960547; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=TTqSNRKpLkGL902ZVSXsWt8bGDErFD2Wgjz5bBJtRL0=;
 b=AZawKVek0X2Btbv8wRT6ze2+rXOc7u4L0f4S28VdbV8cvSI96Z0aFvPbbL3ANjb7JORncC
 /5zdgYUX2UafL7gPtO+zTSwzUfWrXkk/YhrslSXdKNxlGfpzeSAnJS/7VEmvo5DHJQUmFj
 LoVihv+p1rsVExjPkqhVMde1DdMCEZCYWRRjC3hCZVuN1IPkyV5DhgUr8j9qgNSuPQCTQX
 0oFDcvpDx46IcO6jMh6om/Lo3r2wozIF7KY4nlQZd0OCVFSjN1soZRm1C2NMaFZpEnMAfP
 JCw6P+4INzxaU7/f26+6GqhD277Mqsg+dwgiNFaBQgR8C+1E+FptaibGRSdTMA==
Message-Id: <bbcf379f-74de-4c79-8dff-b42d0b60c07a@bytedance.com>
In-Reply-To: <20261211033238.3256975-1-zhouchuyi@bytedance.com>
User-Agent: Mozilla Thunderbird
To: <stable@vger.kernel.org>, <vincent.guittot@linaro.org>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Date: Fri, 11 Dec 2026 11:42:09 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211033238.3256975-1-zhouchuyi@bytedance.com>
Subject: Re: [PATCH 6.1.y] sched/fair: Fix vruntime placement of new group entities
Content-Transfer-Encoding: 7bit
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <peterz@infradead.org>, <mingo@redhat.com>, <dietmar.eggemann@arm.com>, 
	<linux-kernel@vger.kernel.org>, <gregkh@linuxfoundation.org>, 
	<sashal@kernel.org>, <zhangqiao22@huawei.com>
X-Lms-Return-Path: <lba+26b1b7121+96e79a+vger.kernel.org+zhouchuyi@bytedance.com>

On 2026-12-11 11:32 a.m., Chuyi Zhou wrote:
> CFS allocates a group entity for each CPU with both vruntime and
> exec_start set to zero. When the first task in the group becomes
> runnable on that CPU, enqueue_task_fair() enqueues the group entity
> with ENQUEUE_WAKEUP.
> 
> With exec_start equal to zero, entity_is_long_sleeper() returns false.
> If the wakeup placement base is at least half the u64 range ahead of
> zero, the signed comparison in max_vruntime() retains the group's zero
> vruntime. When the group runs alone, update_min_vruntime() can then
> move cfs_rq->min_vruntime back near zero. A task that slept across
> that jump can wake with a vruntime far ahead of its peers and starve.
> 
> Place a group entity with zero exec_start directly at the wakeup base.
> A group entity stays on its CPU. A task can have zero exec_start after
> migration or inherit a valid vruntime at fork, so keep the existing
> comparison for tasks.
> 

We saw cgroup teardown stall on a production KVM host running a
5.10.200-based kernel after about 657 days of uptime. On CPU 29 the
per-CPU worker kworker/29:1 had woken up and was runnable, but the
vCPU group kept getting the CPU. Teardown was waiting for the worker
to make progress.

Two per-CPU group entities on CPU 29 helped us reconstruct what had
happened. These are the values from the crash analysis, with times
relative to the snapshot and se->vruntime in virtual nanoseconds:

     Group                  Last ran             se->vruntime
     scanner cgroup         41.34 days earlier         34,370
     init.scope             28.75 days earlier       2.784e17

The low-weight vCPU group advanced its vruntime by about 256 ns per ns
of execution. At that rate the 12.59 days between the two last-run
times account for 2.785e17 virtual ns. This fits rq->cfs.min_vruntime moving
from around 9.8e18 to near zero when the scanner group first became
runnable on CPU 29, then advancing again. The transition itself is
inferred from the saved entity values.

kworker/29:1 still had p->se.vruntime around 9.8202e18. With the root
cfs_rq->min_vruntime around 8.5e17, that put the worker about 8.97e18
virtual ns ahead of the vCPU group. The difference fits in a positive
s64, so CFS kept the worker's old vruntime and preferred the vCPU
group. The estimated interval since the worker last ran was about
38 days, below the 104-day long-sleeper cutoff. With continuous vCPU
demand at that weight, closing the gap would take about 406 days.

We found entities more than 7e18 virtual ns ahead despite intervals
shorter than the cutoff on 36 CPUs on this host and 25 on a second
host. In a separate function-level test on unpatched v6.1.194,
place_entity() retained zero for a new group when the wakeup placement
base reached 2^63.
The proposed change prevents that first group placement from moving
rq->cfs.min_vruntime back near zero.

Thanks,
Chuyi
