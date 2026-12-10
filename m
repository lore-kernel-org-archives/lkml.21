Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881554;
	b=ArTu3vsHKyrscDwhZOYYYLIQoNQcNsDqq3Ic1fytaykleKQLXzPfKwSDLD/kcg5R/xRp
	 YDgLTg9cE+t62XKuZoQXAq29Lj5IirgfnQxbsz1BD9Rxzmt/PjfVVbXA5eDzn6802N4rM
	 MqVRwZ6rCK8nQBQyjOkdLNswMHqRqJF8SJ4kSiBdSz7BtLdOCSXPjU2UCp3avr0p4/4wG
	 pLF0JqJysdS+bsqya7rcCsoFcP2JyxHquImZbEbkw0AyXVk3RPB1UqZFhvFmPpnBu6HxP
	 cvLkrA3pzopDvVehbJuPzfKg56yH6o9u8ogP8sAteeoc90AHPZkwKaq1fAM9uH0NBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881554;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uHDagD+TJmSvvjYgGZcl8atyl3EzoTb4s4mJmvRxT7k=;
	b=YxEWSJN8ub4W8mfG3FvXZApf5UcI+4TXPgSBVtnH1AyZ/GY5hGqatRW8LW3f1RmezKW2
	 ptGjkfAjKGW7XI2kzaTIHuLpVg1RNEKZ1ZUlT2fPhF4uAymIlImrNAKqdjTk9BYsXy+qK
	 wy7EPgbakl1P6KVT3/XrFhcI9mbHeNJx65SVHxW1KXbGlZCB2QCRHWGQqT1H3v3JbHc2L
	 DFKC2fytfnt73Az/TkDy0t3fJJLIBwipjrip7RNLWVFTX0e8Ww43p2tihgkUNrhoj1Rn6
	 7psnq2EGBsmszQHlRi1bwds474hJ/EvPPG2JulBuLiRzctA6n2vzKhTJ/4ty6MXuCbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QZdkBCiF;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF251606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF251606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QZdkBCiF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=uHDagD+TJmSvvjYgGZcl8atyl3EzoTb4s4mJmvRxT7k=;
	b=QZdkBCiFuVfwjhixKDtay7m8sFhJdKFBxpxIRw/LxN1WNnO6v/kVt+IqxdmPCG
	fThs/iaAxiO9zH7fIzzlStu6OLvxBkutCPwHLYDmEAM28ozimhRNJUxwkg1AlTXC
	a+n2Mfc1zRwivsG5/bSUYAOqPr12tppUhJpaXq6A0Ah3Q=
Message-ID: <667a7174-8df3-4177-a5ff-0c6dd6bfc889@163.com>
Date: Thu, 10 Dec 2026 13:44:56 +0800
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
Subject: Re: [PATCH] mm/mincore: batch page-cache lookups for page-table holes
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, liam@infradead.org, vbabka@kernel.org,
 jannh@google.com, pfalcato@suse.de, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
References: <20261209121128.2132438-1-wangxuewen_ky@163.com>
 <axlIyZQO2zdJH_A2@gremlin>
From: Xuewen Wang <wangxuewen_ky@163.com>
In-Reply-To: <axlIyZQO2zdJH_A2@gremlin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgBnNC1YPBprHf1hLA--.29502S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF48Gr1rAFWkGF17ZrykuFg_yoWxGw17pF
	Z5G3Z8tF48GFy7Kr13ZrnFqF1S9395Gr45JFW7Wa4xAas0vFna9r4Skw15ur4xAF1kCF1I
	vay5t34Dua4jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UYXd8UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC7xuGb2saPFvGSAAA3F



在 2026/12/9 20:31, Lorenzo Stoakes (ARM) 写道:
> On Wed, Dec 09, 2026 at 08:11:28PM +0800, Xuewen Wang wrote:
>> From: Xuewen Wang <wangxuewen@kylinos.cn>
>>
>> Page-table holes currently query the page cache one index at a time,
>> repeating lookups and reference operations within large folios.
>>
>> Use find_get_entries() to batch these lookups and fill each folio span
>> once. For shmem swap entries, continue batching adjacent indices. If a
>> gap may cover a multi-index swap entry, release the batch and use scalar
>> lookups for the remaining range. Release referenced folios through
>> folios_put() without draining per-CPU LRU queues.
>>
> 
> A commit message should say why you're doing something, this doesn't.
> 
>> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> You've not said why this matters what workload actually motivated, user-visible
> effects, really anything.
> 
> In any case, we're not really accepting this kind of change [0], esp not in
> -rc6.
> 
> And the code is really horrible, not upstreamable at all.
> 
> [0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/
> 
>> ---
>> 64 MiB KVM queries on Xeon 6766E and Kunpeng 920:
>> CPU time change versus the unpatched baseline (negative is faster).
>>
>>                                        Xeon     Kunpeng
>>    Resident large folios, tmpfs        -98.55%    -98.91%
>>    Resident large folios, ext4         -90.48%    -93.01%
>>    Order-0, cold swap                  -15.53%    -30.25%
>>    Large-folio prep, cold swap          +0.38%    -58.63%
>>    Order-0, swap cache retained         -9.65%     +0.55%
>>    Large-folio prep, cache retained     +0.42%     +0.01%
> 
> What are you actually measuring here?
> 
>>
>> Resident-file results query page-table holes. Large-folio preparation
>> means >90% compound pages before swap-out; reclaim may split them.
>> Warm swap retains swap-cache pages; cold swap evicts them with guest
>> memory pressure and verifies zero residency bits during measurement.
> 
> I can't parse this sentence at all.
> 
>>
>> Medians of boot medians, 11 samples of 128 calls after three warmups.
>> Regular and warm-swap cases: eight and four boots per variant,
>> respectively; cold swap: sixteen on Xeon and eight on Kunpeng.
>>
>> Functional, folio-split and concurrent swap/truncate/punch/regrow checks
>> passed on both platforms. Separate x86 Generic KASAN and helper
>> ASan/UBSan checks passed. x86/arm64 builds were warning-free and
>> i386 mincore.o compiled.
> 
> What actual workload motivated this?
> 
> This whole thing feels like you asked an LLM to be succinct :)
> 
>>
>>   mm/mincore.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++--
>>   1 file changed, 73 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/mincore.c b/mm/mincore.c
>> index 3ed3ce06adf2..41b0fa69fd63 100644
>> --- a/mm/mincore.c
>> +++ b/mm/mincore.c
>> @@ -9,6 +9,7 @@
>>    * The mincore() system call.
>>    */
>>   #include <linux/pagemap.h>
>> +#include <linux/folio_batch.h>
>>   #include <linux/gfp.h>
>>   #include <linux/pagewalk.h>
>>   #include <linux/mman.h>
>> @@ -136,12 +137,82 @@ static int __mincore_unmapped_range(unsigned long addr, unsigned long end,
>>   	return nr;
>>   }
>>
>> +/* Only used for page-table holes; single-page PTE lookups stay scalar. */
> 
> A single AI-sounding comment...
> 
>> +static noinline_for_stack unsigned long
> 
> noinline_for_stack?...
> 
>> +mincore_file_range(struct address_space *mapping, pgoff_t first,
>> +		   unsigned long nr, unsigned char *vec)
>> +{
>> +	struct folio_batch fbatch;
>> +	pgoff_t indices[FOLIO_BATCH_SIZE];
>> +	pgoff_t index = first, last = first + nr - 1;
>> +
>> +	memset(vec, 0, nr);
>> +	folio_batch_init(&fbatch);
>> +	while (index <= last) {
>> +		pgoff_t batch_start = index;
>> +		unsigned int i;
>> +		unsigned long done = nr;
>> +
>> +		if (!find_get_entries(mapping, &index, last, &fbatch, indices))
>> +			break;
>> +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
>> +			struct folio *folio = fbatch.folios[i];
>> +			unsigned long offset = indices[i] - first;
>> +			unsigned long pages, count;
>> +			unsigned char present;
>> +
>> +			if (xa_is_value(folio)) {
>> +				if (!shmem_mapping(mapping))
>> +					continue;
>> +				vec[offset] = mincore_swap(radix_to_swp_entry(folio), true);
>> +				/* A gap may belong to a multi-index swap entry. */
>> +				if (i + 1 < folio_batch_count(&fbatch)) {
>> +					if (indices[i + 1] == indices[i] + 1)
>> +						continue;
>> +				} else if (index == indices[i] + 1) {
>> +					continue;
>> +				}
>> +				done = offset + 1;
>> +				break;
>> +			}
>> +			pages = folio_nr_pages(folio);
>> +			count = min(nr - offset, pages - (indices[i] & (pages - 1)));
>> +			present = folio_test_uptodate(folio);
>> +			if (count == 1)
>> +				vec[offset] = present;
>> +			else
>> +				memset(vec + offset, present, count);
>> +		}
>> +		folio_batch_remove_exceptionals(&fbatch);
>> +		folios_put(&fbatch);
>> +		/* Swap entries can cover multiple indices: retain scalar lookup. */
>> +		if (done != nr)
>> +			return done;
>> +		/* A folio ending at ULONG_MAX wraps the next index to zero. */
>> +		if (index <= batch_start)
>> +			break;
>> +	}
>> +	return nr;
>> +}
> 
> This code is utterly horrible. No thanks.
> 
>> +
>>   static int mincore_unmapped_range(unsigned long addr, unsigned long end,
>>   				   __always_unused int depth,
>>   				   struct mm_walk *walk)
>>   {
>> -	walk->private += __mincore_unmapped_range(addr, end,
>> -						  walk->vma, walk->private);
>> +	struct vm_area_struct *vma = walk->vma;
>> +	unsigned long nr = (end - addr) >> PAGE_SHIFT;
>> +
>> +	if (vma->vm_file && nr > 1) {
>> +		unsigned long done;
>> +
>> +		done = mincore_file_range(vma->vm_file->f_mapping,
>> +					  linear_page_index(vma, addr), nr, walk->private);
>> +		walk->private += done;
>> +		addr += done << PAGE_SHIFT;
>> +	}
>> +	if (addr < end)
>> +		walk->private += __mincore_unmapped_range(addr, end,
>> +							  vma, walk->private);
>>   	return 0;
>>   }
>>
>> --
>> 2.25.1
>>
> 
> --
> Cheers, Lorenzo
Hi Lorenzo,

Thanks for your review and feedback. I ran mincore() microbenchmarks,
but did not clearly explain the motivation in terms of an actual
application workload or describe the measurements well enough.

I also understand that this kind of optimization is not appropriate
at rc6. I'm very sorry for submitting it at this stage. I'll hold off
on resubmitting it.

Sorry for taking up your review time.

Regards,
Xuewen

