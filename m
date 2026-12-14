Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276288;
	b=2kG8hnXp+jrC5JmpLejCO+l5hdWBM5NDi58mN6Ra28fsCrD16ZDVdm5ltQMr4HsDm5AL
	 Dtc2o9fzwZpgwJuCb+HZSLH5M7K/EOC8ILsxLIv4hPI7M1UjATbVDywFo1Rs1nJku5TH7
	 nA1yLJ4DyRcQjfa3SvURw6SxLpl5KLInKkclnOnvaiu62L0IAU1vm7PrkyjZdBBlnQ2Tz
	 2Csen/7o+oxfv2NlAwfnM9mzLR5Y9HINqRQx3zzYbnZXIdsWeTX6XroMxfy4VwcbE+sfh
	 qzjXgdjRKDbBVZwIYa7+PVBHIBXt2nETP3k6wnf8h6vJNORP4yY5x6A/wYSVNEyTy9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276288;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+xrLsP65gzsuUmcnv6zGlC/lRbG0bEQ4wfRQqs0E98c=;
	b=2yGK4ZcFwhYQagdcTDH2q6M/Ck6OgwUWac8vLVb7QfHsEkqaBUXxZdAfZB7md5pIQasz
	 7GlKuTS+tsOKFov0Gc3sW813VpIOLSlNDoccWkYYuhlmajatL1x7DhdYeLfmOvzos3FgB
	 yLzLGGwBn4rRvXlC0GKWftRPa8dyyYNSh9uMZ+oSIEqivvc5c3DjJcTB6I4LH93ZuQzpT
	 mTmEckEZvRbofvOUYIQX6+NkEKAyGWCN46jA4gxtR5vtDVKt6/yLi453rbX/sc35IBYEV
	 1PBWyM4JGew/s5H5bImWxtZgLsvYvOOheUYGFixd/SBmH+fHEL8TzZI1u7wdnTtxk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0lJKj2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68485606A31D;
	Mon, 14 Dec 2026 19:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0lJKj2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12DC1F00936;
	Mon, 14 Dec 2026 19:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276287;
	bh=+xrLsP65gzsuUmcnv6zGlC/lRbG0bEQ4wfRQqs0E98c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Y0lJKj2NLNuQ84srBwYs/tJdSgkAq8igaKZP393EGLhjvauiA2guRlcAdGt2G5rZx
	 CopncfPzc45DOE2jaRfnxSQBCR7waPtS7upGx1qyWmn8R+YpfRNVRZQ9tw4j4w07o+
	 LDbsfOQqnkzIgxswLsMrHwOQR6UlvF1XxxOi/hO0aznXaTIwRYqZpOFI1neZuUB9Wj
	 VcfK0w8bPZalvhgOptRkez9dyOvSjK7EI/v5MWq+MkowIYlrsA5FzrB3j++l+EPds3
	 metKn16f+R/pHGPWp1Kbq3vw9eqK6DhaC+YQNqQrXYvMfYx4BHdjI4hYRhnWEXnUuN
	 7QuYVjbHBGu5A==
Message-ID: <3c5b199c-38fa-4460-909c-8cf0b7b17435@kernel.org>
Date: Mon, 14 Dec 2026 20:24:39 +0100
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
Subject: Re: linux-next: manual merge of the cgroup tree with the mm tree
To: Andrew Morton <akpm@linux-foundation.org>, Mark Brown <broonie@kernel.org>
Cc: Tejun Heo <tj@kernel.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
 Wilson Felipe Pereira <wfelipe@google.com>
References: <ayAoMsUpNdgoESEg@sirena.org.uk>
 <20261214095059.bcbdb7160cbcb23f7fb652f3@linux-foundation.org>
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
In-Reply-To: <20261214095059.bcbdb7160cbcb23f7fb652f3@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 18:50, Andrew Morton wrote:
> On Mon, 14 Dec 2026 17:32:34 +0000 Mark Brown <broonie@kernel.org> wrote:
> 
>> Today's linux-next merge of the cgroup tree got a conflict in:
>>
>>   tools/testing/selftests/cgroup/test_memcontrol.c
>>
>> between commits:
>>
>>   0e9c67f65e61a ("selftests: cgroup: fix unsigned comparison in the 50M charge checks")
>>   e7d46072537e9 ("selftests: cgroup: check the initial memory.current read in tcp_client()")
>>
>> from the mm tree and commit:
>>
>>   79922ba71c838 ("selftests/cgroup: convert cg_read_*long*() helpers to s64")
>>
>> from the cgroup tree.
> 
> oops, sorry.  I figured that test_memcontrol.c was a memcg thing but I
> was wrong about that.
> > David, I suggest dropping
> 
> 7e88edffe8d5 selftests: cgroup: don't report success when socket() fails in tcp_client()
> e7d46072537e selftests: cgroup: check the initial memory.current read in tcp_client()
> 3a928f4c5b05 selftests: cgroup: stop sending uninitialized stack memory in tcp_server()
> 0e9c67f65e61 selftests: cgroup: fix unsigned comparison in the 50M charge checks
> 

Hm, that means dropping them from your PR that I already pulled earlier today. I
can do that, as these are the topmost commits it would not affect other stable
commit ids, but it would modify your PR, including the description ...

I'd like to avoid that.

Given that this was exposed to -next just today through the cgoup tree, Tejun
can you maybe defer that one to the next cycle?

-- 
Cheers,

David
