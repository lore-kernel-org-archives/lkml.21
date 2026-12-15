Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362058;
	b=1Adl6BxLTywoiL6kJttRC1NNrQZl337MFKE01JgapKPXLrs6wGSSu1/lTgFkSthfH0za
	 vLmRQR/Hl9SfRQ6GrNjNteRGGBNBcjb+yJOhzrNIrar+2kHTVa5T2c/IinXlDKokZhKpM
	 MQMpaE03VXPlH3fNg+RapSJ2e5lKJXETpWR4RyT7TadH/a8mtW3uywQZPQRAdI6Jp5+vR
	 8EEcJsr6+lkF2mZ/e9xl0efLG7qCssF5Y7NgKYFRrmTEuMoRie7oriXixe9UhE9yu1SqT
	 hfce7UYZXkFEb+LJnNHkdmzMsmKgSe9Ns2gkOgABq0o33Rd7te3VF4gKhLNLuqA2jNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362058;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CkrZ65T42od03TswiHILDpXiDqr9B0FsABB97CBjKsQ=;
	b=EHZbN6DPA+WcGGXKW/IcbBQUvABL+SISygZHyFkLcVXMIWoYY58mUV0zAsb7FyCVnP4K
	 MgOqoidbk7LRebAuMe/rjEo+0zvYfc7+pQPOpSeg0Guk/gAZwD8jAOr6cFLmHZ/YHxKg+
	 eUa3WSgsVBn3OpP+M5fEnxicjvrtVz2Fgc1ic5OW9aeyge8AdglPDC3asKBTFJLqdt4xI
	 vPW3mE5WyrIPhlv/yv0BRz2aUkgi4Tp0dhPpxqBLCil5L8zaOoS0UVu6REQCzN25ela8d
	 ZNZQJCCQfmHoURoDrIR5VoT3/CqdzMbWtPQc0Z711fz69QLo/mdu5ONFPR6p4uv0oNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdVXCCOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B657606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdVXCCOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7C01F00936;
	Tue, 15 Dec 2026 19:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362058;
	bh=CkrZ65T42od03TswiHILDpXiDqr9B0FsABB97CBjKsQ=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=hdVXCCOjoY0tQSH3cLKeCOx5A0Ygxw56Kpx/a7lknHeidoyHupTztJyRCRJ8UOseM
	 XSOfoGlcjHXnTzeTxi+ut66aQxyyrXyIWLgOayeZiKitQWasSbgVbJaZr7H+qSsS+H
	 BwU9YwN/xL2X7RIM+ddU2iKidy7npTbNHuqMwAM7N1zr4DzzuqVtufMjV71oat68Pz
	 i4w2QoCNHJiRNdNbR81P6+UZMxxSS42kBMWvVu2T4oEGR8rnnTi2HKvUgSNavDb4ay
	 /bP++iKfLxdaPsP1OBpEx0YimFFrwlNWvFuPxtnZqwkGpdBbyQn5ODOfWw3UkRJvFe
	 jzBCrCTk9e1ew==
Message-ID: <77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org>
Date: Tue, 15 Dec 2026 20:14:12 +0100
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
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Chris Mason <mason@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
 <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
 <d64c4812-145b-4c67-9fed-778056d8c267@kernel.org>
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
In-Reply-To: <d64c4812-145b-4c67-9fed-778056d8c267@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 20:11, David Hildenbrand (Arm) wrote:
> On 12/15/26 20:00, David Hildenbrand (Arm) wrote:
>> On 12/15/26 19:58, Zi Yan wrote:
>>>
>>>
>>> This freeze -> unfreeze -> folio_put() sequence still allows
>>> speculative-gets after unfreeze, right?
>>>
>>>
>>> Is it better to freeze here and use __folio_put() on the frozen folio
>>> directly? And we will need to handle MR_MEMORY_FAILURE differently.
>>
>> I was about to comment the same, the freeze -> unfreeze -> put is quite nasty.
>>
> 
> I was also wondering whether we can just handle that on the splitting side.
> Either by detecting+handling that no longer on the LRU, or just detecting this
> weird "we try to split something that's actually unused and splitting is
> completely useless".
> 
> Something as simple as the following: (folio_split_unmapped() keeps on working)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 5cc21030aa6c1..2e45b54e7bae8 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4507,6 +4507,12 @@ static int __folio_split(struct folio *folio, unsigned
> int new_order,
>                 goto out;
>         }
> 
> +       /* We hold the only reference: the folio is about to be freed. */
> +       if (folio_ref_count(folio) == 1) {
> +               ret = -EBUSY;
> +               goto out;
> +       }
> +
>         if (is_anon)
>                 ret = __folio_freeze_split_anon(folio, new_order, split_at,
>                                                 true, list, split_type);

(talking to myself) that would be racy ...

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c1..d16970e16191b 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -4218,6 +4218,13 @@ static int __folio_freeze_split_anon(struct folio *folio,
                ret = unmap_folio(folio);
                if (ret)
                        goto out_unlock;
+       } else if (do_lru && !folio_test_swapcache(folio)) {
+               return -EBUSY;
        }

        local_irq_disable();


Needs a proper thought, but maybe something into that direction where we just
detect that splitting what we want to split doesn't make any sense.

-- 
Cheers,

David
