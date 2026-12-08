Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750435;
	b=xbhyOUGCQFpIQ4QMt6gDobZQZ1IGxsxhP39JtsljYO4iQGLoVrr98Ja9WMAbKJu/fZOd
	 gZ3sID26JICLR/R4m0SlaDZM5U/xf0JNnlr2ZScQ+V2tQ8fykVQNF2UQ0PuVAgYxhDEFg
	 cb2+V7Ip9vGW2AeXQlbRLURVbIa57TCkJ3ARO6sTz9pGjYRpaKmDC2ZB+hfDm6xIcXX7+
	 VXC4T9cTj1QhJfEdsWCN6W3HXB6OWAJV4o0KFLsCG/hIojo9aq0B/PkQM9Glfe0r16sxI
	 EsRpdv0FuPNp8AD6ygfHNdUA1TJTEY5fQkRfybmqrCz/Jl5/CQC+HXCPtCmZ1o0cQOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750435;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cOskwa0Mi1drQEs7KWgUAkUWtmy/3CD9OAN1yI82hzw=;
	b=vV9yA4ZRu3bWp8/JUBYqNCBRHSCcC3utv6pZRnzkuR3w1cLdSzlp/fKEYKc6Ihhvbv6l
	 1C/6yrJ4MzGrVEEcB49nKHaTZUklrQFkbH3qd3WKI2w52Fmp46VSObzgdr+OYSygSpuCj
	 1eFgmJ49Jh/qCqlyELz4H7JQd/ILjM9xU2JCncVZDL4zE2qje3i7LMEUWDwaPUvv7N+ET
	 soriq6rQ/kHZuAw+lu3jUEPtwtmFKS+xPSJUve65tM2y6A9lci1SfGKI5QPrrSj4qoJbu
	 xtpmtBOEw8HD9N+tYESTE8Tdl1a0yY1p6I6hlw/tZZR7AlwTcLyor0Z47C+ix4GzF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BrG8j86/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB29606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrG8j86/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B085B1F0092B;
	Tue,  8 Dec 2026 17:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750435;
	bh=cOskwa0Mi1drQEs7KWgUAkUWtmy/3CD9OAN1yI82hzw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BrG8j86/80Zd0y68ucze7OnOu+733rDa3QKINUo8/29BaoyhgqgGJGWVMQ2wt/3cb
	 K6WDHoEk34NkMPg/krItMIYnSXHGosNZXmk1Q925oVHUdaJlpJRwZrH5gnIZ/4kHlg
	 IAEEHGGE89TNqjKUHLkqxN4Z6WFbnjH+GdOH/WM8Pd4mjKgfBhjxWFQWwu75Uc+45y
	 75s1Ofta/49yd9tZ7FDZuMuGrh/6R2y+wePZbHfqqojyvRCzrJ71BjGxRTK4JLnZqa
	 LIWz6X3bT3DiCBJGOhlq7Uz0w13QTRjt+v0iAOZOEaTbl0Eg+/+jqA1BhdcDm+dWP7
	 PVeQPwGK61hZg==
Message-ID: <f277085d-30b1-4e72-8ed4-6c6a59c74249@kernel.org>
Date: Tue, 8 Dec 2026 18:20:27 +0100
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
Subject: Re: [PATCH v8] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>,
 Xin Hao <xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>,
 Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>,
 Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 04:48, Zhiteng Qiu wrote:
> NUMA balancing migrates one folio at a time. Since commit 7e12beb8ca2a
> ("migrate_pages: batch flushing TLB"), asynchronous migration has used
> TTU_BATCH_FLUSH even for these single-folio migrations. Deferring the
> flush can leave the mm with a pending batched unmap. The next
> change_pte_range() call in the NUMA scanner can then flush the whole mm
> through flush_tlb_batched_pending(). Concurrent migrations can set the
> pending state again as the scanner walks the page tables.
> 
> Repeated full-mm flushes can prolong the scan, leaving
> mm->tlb_flush_pending raised for longer. On x86, pte_accessible() then
> treats PROT_NONE PTEs as accessible, so migration must flush those PTEs
> too. On the test system, which lacks INVLPGB, arch_tlbbatch_flush() does
> a full TLB flush.
> 
> Choose the unmap flags in migrate_pages_batch(). For asynchronous
> migration, retain TTU_BATCH_FLUSH if the current task already has a
> batch to flush, even if it covers another mm. Query that state with
> try_to_unmap_flush_pending(). If no flush is pending and only one small
> folio remains, omit TTU_BATCH_FLUSH when folio_maybe_mapped_shared()
> is false. This lets try_to_migrate_one() flush a present PTE directly.
> Keep batching when more than one folio remains or the folio is large
> or possibly shared.
> 
> The bare-metal results below compare the baseline with v5 on a two-socket
> Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
> same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
> topology fixes.  The benchmark combined pointer chasing and allocations
> across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
> pages.  For each seed, both kernels ran for 180 seconds with NUMA
> balancing on and 180 seconds with it off.
> 
>              Throughput (million operations/s)       TLB IRQs/migrated page
>              balancing on       balancing off           balancing on
>   seed       base        v5      base        v5          base        v5
>   1013      17.41     27.88     26.85     26.98         207.5      29.8
>   1019      18.46     29.12     26.60     27.08         199.7      26.1
>   1021      25.57     28.33     27.08     26.85         181.0      29.1
> 
> With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> across the three seeds.  With balancing off, the changes were +0.5%,
> +1.8% and -0.8%.  The last two columns divide the system-wide increase
> in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> in numa_pages_migrated in /proc/vmstat over the same run.
> 
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> ---
> Changes in v8:
> - Rebase onto mm/core for-next-fixes at 23762a6174f7. As David
>   suggested, use try_to_unmap_flush_pending() in place of reading
>   current->tlb_ubc.flush_required directly. The helper provides the
>   disabled-config stub, so drop the local #ifdef.
> 
> Built the x86-64 kernel and modules with batched unmap flushing enabled,
> and eight UML objects, including mm/migrate.o and mm/rmap.o, with it
> disabled. In a two-node KVM guest, the uninstrumented kernel migrated
> a single page to node 1 with its contents intact. Traces from the same
> guest configuration showed:
> 
> - Writeback: in the initial async batch, the first folio returned -EBUSY
>   without queuing a flush. The second page's PTE was flushed directly.
>   The page reached node 1 intact and no flush was pending at batch end.
>   The verdict uses the initial batch because move_pages() can retry
>   the first folio synchronously.
> - Eight-page batch: an earlier folio queued a flush. The eighth page's
>   PTE flush was deferred, and the pending state cleared at batch end.
>   All eight pages reached node 1 with their contents intact.
> 
> In a separate 192-vCPU KVM benchmark with a 60 GiB working set, v5
> throughput with NUMA balancing enabled changed by -6.6%, -0.1% and
> +5.5% across the same three seeds.
> 
> David's review: https://lore.kernel.org/r/67d6514f-13c0-4dab-82b2-58fb2c04d71e@kernel.org
> v7: https://lore.kernel.org/r/20261205103115.2552729-1-qiuzhiteng@hygon.cn
> v2-v6 changelog: https://lore.kernel.org/r/20261205062847.2517357-1-qiuzhiteng@hygon.cn
> 

I'll likely pick this after the next merge window.

-- 
Cheers,

David
