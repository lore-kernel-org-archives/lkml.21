Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079453;
	b=IGEPB1ySGXOPrTPtC+mL7rVNukgJKvoc1+lRSqxzlRb+KR+yU7RwKLmQnf/tJLqc3EPs
	 DG+vMCUnZ5tis05u2yI/LVQWmrd1AKyvWjpZwL3VJsCskEiYe3E3wA6fWexobs/e0Bpss
	 kIXAwjoJQpbicbwCpNzoNBcteMG2VyDeOrL97cB6IANF8ZMWqS/FUrNwR1PVPaOeuijq/
	 bjoD0PFNQLPXSo3euW0W7ekVsgBmyq07XJQWN6cM0EsSrQGReuTdQtsnaRH6OEo/gXgsa
	 PItlATT2Cayy82T1S7ebJHyOdtLv05EM73AVx1jgKbTv5JdGVV6zNBjKHi8vZoSBprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079453;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=X1VhND56Ze7f8zvtXtQfdD4PHMNvlsjbXrRmjj0ZJe8=;
	b=ct3YuseFvsTtPVFSw+SM46I7eHUb2DBwOB7wvqzsALh+9gyDRg5F2ORDiYHVcnoBxo6t
	 oOweNHbJQD9NPYEtznbgVmqmg7dQFlDj7D3/0r2dKaaC+h0JgNL1yYLVtC1TzfOmqN1fO
	 DLnbeg+fCX5wR4Gc2TNzxgcB2Q7TObpOaq54WxJb+RHrWOcO7iwyfe+xdKgVDjAqTEsmL
	 S4h9YSGO1AjYHJOxS5m6FPA9ecTEHX7f8hVA9C2FZCof4mYyl/v/lGm9QbT1goP6Yxb83
	 vRD1rITHLBiqwGNJo8q7NgLH2wtYzMWGS/xuNbmnzg3OJrkBdsf1hxCYeXA+Vp2VCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lx6xfkSC;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AED8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AED8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lx6xfkSC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=X1VhND56Ze7f8zvtXtQfdD4PHMNvlsjbXrRmjj0ZJe8=;
	b=Lx6xfkSCNLrr7Jfd6YqhG68iRl7EAULcfkGBjtjfOIoFGQ9zVPF/GRX+RyXiH4cpS6emDdEpE
	5TRWh2qgtznu+lRp16ck1711cyjjYOK7FV76/hp4b2IJ9DvRiXFGK7pGv751LSfsTW2Cm+QKTwC
	m3Z+1649a5Ab1ZdC2ZoGno0=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvt904Dyvz1K97w;
	Thu, 24 Dec 2026 10:29:08 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id AB71240586;
	Thu, 24 Dec 2026 10:30:45 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 10:30:45 +0800
Message-ID: <8ade52e7-b045-492d-8653-c9d162a71013@huawei.com>
Date: Thu, 24 Dec 2026 10:30:44 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to
 mm/lru_gen.c
To: Barry Song <baohua@kernel.org>
CC: <akpm@linux-foundation.org>, <hannes@cmpxchg.org>, <mhocko@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <kasong@tencent.com>,
	<axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
References: <20261223085442.2106710-1-ruanjinjie@huawei.com>
 <20261223085442.2106710-3-ruanjinjie@huawei.com>
 <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Hi Barry Song,

在 2026/12/23 17:43, Barry Song 写道:
> On Wed, Dec 23, 2026 at 4:54 PM Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
> [...]
>> --- /dev/null
>> +++ b/mm/lru_gen.c
>> @@ -0,0 +1,3818 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Multi-gen LRU (MGLRU) implementation.
>> + */
>> +
>> +#include <linux/mm.h>
>> +#include <linux/sched/mm.h>
>> +#include <linux/module.h>
>> +#include <linux/gfp.h>
>> +#include <linux/kernel_stat.h>
>> +#include <linux/swap.h>
>> +#include <linux/pagemap.h>
>> +#include <linux/init.h>
>> +#include <linux/highmem.h>
>> +#include <linux/vmpressure.h>
>> +#include <linux/vmstat.h>
>> +#include <linux/file.h>
>> +#include <linux/writeback.h>
>> +#include <linux/blk_plug.h>
>> +#include <linux/buffer_head.h>
>> +#include <linux/mm_inline.h>
>> +#include <linux/backing-dev.h>
>> +#include <linux/rmap.h>
>> +#include <linux/topology.h>
>> +#include <linux/cpu.h>
>> +#include <linux/cpuset.h>
>> +#include <linux/compaction.h>
>> +#include <linux/notifier.h>
>> +#include <linux/delay.h>
>> +#include <linux/kthread.h>
>> +#include <linux/freezer.h>
>> +#include <linux/memcontrol.h>
>> +#include <linux/migrate.h>
>> +#include <linux/delayacct.h>
>> +#include <linux/sysctl.h>
>> +#include <linux/memory-tiers.h>
>> +#include <linux/oom.h>
>> +#include <linux/folio_batch.h>
>> +#include <linux/prefetch.h>
>> +#include <linux/printk.h>
>> +#include <linux/dax.h>
>> +#include <linux/psi.h>
>> +#include <linux/pagewalk.h>
>> +#include <linux/shmem_fs.h>
>> +#include <linux/ctype.h>
>> +#include <linux/debugfs.h>
>> +#include <linux/khugepaged.h>
>> +#include <linux/rculist_nulls.h>
>> +#include <linux/random.h>
>> +#include <linux/mmu_notifier.h>
>> +#include <linux/parser.h>
>> +#include <linux/swap_ops.h>
>> +
>> +#include <asm/tlbflush.h>
>> +#include <asm/div64.h>
>> +
>> +#include <linux/swapops.h>
>> +#include <linux/sched/sysctl.h>
>> +
>> +#include "internal.h"
>> +#include "memory-failure.h"
>> +#include "page_alloc.h"
>> +#include "swap.h"
>> +#include "vmscan.h"
>> +#include "trace_vmscan.h"
> 
> It looks like the entire list of includes has simply been copied from
> vmscan.c. Do we really need all of them in lru_gen.c?

I don't think so.

> 
> Could you please clean up the unnecessary includes in both
> lru_gen.c and vmscan.c as part of the split?

I'm fine to do the header clean up.

Thanks,
Jinjie

> 
> Thanks,
> Barry

