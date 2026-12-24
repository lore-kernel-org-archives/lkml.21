Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082606;
	b=ANTw6YEAXz+FyR55AqHez5zlplmwY84mnA1IJP/sn/SwTUJGqAukkAs4piyv8exiVDGr
	 ABXwnRUhIHp9zxxQx3LrwoPCvDzA8fj0L3cxKYqKbalkkAV+Z0zsT+CKY/1riykXopX9g
	 lWo+XXrpSnE8To4elwe64S9JcFyF/hOvn6cW+6hE94ypPrs3Pwwm7okXcmgukc6q734ee
	 VQ9YEqoho//FVIyAMsvVv6rhbWNKe07ds8oxUYFA4ASLYbnsi7f0Xe4PpQZcO2Tm4++J3
	 tpasJETE7j3EHc9zKuGt8jX9FlCLXqceJ1JjN+0IpUNO1hhcjsltqHitaOAYo3qCU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082606;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gBoKglTvkrhPKQ52VA+3kKppicRyWk6xky5+GChCEcs=;
	b=ft16E9WlMmU/Jmx4e+26gPla+c3hncWzGmb6V7t51p8b4TNUe55LglwHH9DVLhVQRJP7
	 DoUnceZQg0862NHXZeT8DkYtVwoK4yGGbW8nXc5eMQmG6HI5GVvqtKQqaOSizeskct75L
	 QzqDJfLcjo1F6w+ODso384GmQaFG73lEo+eeinY/hp7YXK2n/twCQB0y3RTBLbhRGVCzs
	 lPEwtEzsadeoqSjXawoinKl1/xQJXTMffD2qnRQGB2hoz+KDu8KxSK/3w7yKS85rVhkuI
	 0i9/ahj5HN5b8mX/IV1NswU/8GePVp1cXF7oLMLTbjBJu1VH802fmOqs9UZ7p8fcgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nqKvfPCA;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1036606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1036606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nqKvfPCA
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798082602; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=gBoKglTvkrhPKQ52VA+3kKppicRyWk6xky5+GChCEcs=;
	b=nqKvfPCAz1QtQjPwa9uVPsZ62YOpg1Ex1eZL/pUaVBUOS32GvnyAQtu4tdyM0fypq3m6W4LOzzlOOkssPiO796YJGACTsVMX4jQcWh2r/Gg250+7m/O1zeAYwXSkjJridwzsYYwhWVeFpqBH6pfkxJUU0R1jp7GU/gD1cN4ZQg0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XINb.aI_1798082600;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XINb.aI_1798082600 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 11:23:21 +0800
Date: Thu, 24 Dec 2026 11:23:19 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Qi Xi <xiqi5703@163.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Ben Niu <benniu@meta.com>, Jinjiang Tu <tujinjiang@huawei.com>,
	wangkefeng.wang@huawei.com, sunnanyong@huawei.com, xiqi2@huawei.com,
	ying.huang@linux.alibaba.com, hu.chen@linux.alibaba.com
Subject: Re: [PATCH v4 0/2] arm64: speed up __arch_copy_from_user() for large
 copies
Message-ID: <ayyQJzFLfjPBkWk3@U-V2QX163P-2032.local>
References: <20261116072512.1323883-1-xiqi5703@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116072512.1323883-1-xiqi5703@163.com>

On Mon, Nov 16, 2026 at 03:25:10PM +0800, Qi Xi wrote:
> From: Qi Xi <xiqi2@huawei.com>
> 
> Based on Ben Niu's "Faster Arm64 __arch_copy_from_user and
> __arch_copy_to_user" work [1], this series continues the optimization
> for __arch_copy_from_user() only, following Catalin's review of v3 [2].
> 
> For copies of 4096 bytes or more, __arch_copy_from_user() uses
> privileged LDP instead of LDTR and toggles PSTATE.PAN for the duration
> of the copy, together with an offset-addressed 64-byte loop added to
> copy_template.S.  Smaller copies keep the original code.
> 
> copy_to_user() is deliberately left alone.  Clearing PAN and using
> privileged STP there puts the PAN update in the middle of the user
> store stream, which breaks hardware write streaming; on Kunpeng 920
> the resulting regression outweighs the gain from paired stores.
> 
> Performance improvements measured on Kunpeng 920:
> 
> The ku_copy microbenchmark [3] (a kernel module that measures
> copy_from_user throughput across various sizes by copying 1GB of
> data in each test):
> copy_from_user throughput change (positive = improvement):
> 8B-2048B: ~0% (not covered by this optimization, no regression)
> 4KB: +2.0%   8KB: +19.1%  16KB: +29.8%  32KB: +36.5%
> 64KB: +38.0%  128KB: +57.9%  256KB: +71.2%
> 
> Real-world workloads:
> - iperf3 over virtio-net/tap in a two-level PVM stack
> (L1 send to KVM L2 guest):
> Throughput improved from 38.5 to 50.1 Gbps (+30%).
> copy_from_user hotspot in the QEMU main-loop thread reduced
> from 68% to 55%.
> - meshproxy:
> 256KB request latency reduced from 0.91 ms to 0.78 ms (-14%)
> at 16 connections / 16k QPS.
My collegue Hu found this patchset can benefit the firecracker
based sandbox snapshot. So we did following testing:
  - snapshot to ext4 file system: firecracker guest with 1G guest
    memory populated. The duration of write operation reduced 20%.
    This test was done on an ARM64 Neoverse-N2 system.
  - dd 2G size to ext4 file system. The duration of write operation
    reduced 38%. The duration of write + fsync operation reduced 10%.
    This test was done on an ARM64 Neoverse-V2 system.

So Tested-by: Yin Fengwei <fengwei_yin@linux.alibaba.com>

Regards
Yin, Fengwei

> 
> Changes since v3:
>  - No global PAN disabling.  PAN is toggled only around the
>    new fast path, so LDTR/STTR remain the default for every
>    other copy and keep protecting against user-controlled kernel
>    accesses, as Catalin pointed out.
>  - Fault semantics fixed: every load in the 64-byte loop has its own
>    exception table entry, and the fixup advances dst by the number of
>    16-byte blocks that were actually stored.  A fault in the middle of
>    the loop now returns the number of bytes really not copied instead.
>  - A 4096-byte threshold is added; from there on the new path is
>    used, since toggling PAN also has a cost.
>  - copy_to_user() is deliberately left alone.
> 
> [1] https://lore.kernel.org/all/20251018052237.1368504-2-benniu@meta.com/
> [2] https://lore.kernel.org/all/20260316123100.82932-1-xiqi2@huawei.com/
> [3] https://github.com/mcfi/benchmark/tree/main/ku_copy
> 
> Qi Xi (2):
>   arm64: copy_template: add an offset-addressed 64-byte loop
>   arm64: copy_from_user: use privileged LDP/STP for large copies
> 
>  arch/arm64/lib/Makefile             |   2 +-
>  arch/arm64/lib/copy_from_user.S     |   8 ++
>  arch/arm64/lib/copy_from_user_opt.S | 114 ++++++++++++++++++++++++++++
>  arch/arm64/lib/copy_template.S      |  35 +++++++++
>  4 files changed, 158 insertions(+), 1 deletion(-)
>  create mode 100644 arch/arm64/lib/copy_from_user_opt.S
> 
> -- 
> 2.53.0
> 
> 
