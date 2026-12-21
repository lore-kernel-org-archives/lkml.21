Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877658;
	b=LXzAFD7g3CEINYMsB2eWvvWz1IlXy2caXrqFBqhwP9OWiBb422lMGLO87r3NF9AA6/VH
	 KWPBngfZ6/bAgh0nnx0ik0Hfv6IA77xYxkjAfrzCA4cjBze+pYpbdJ5eXYJvKilUcXu1i
	 uRzJAkcRmIWT/kEZUGpsj000TYWm9attWPaooE4MovwieKguCGsGWceibg04SU+FT9Izf
	 mEZTVnDQy9f14BG/+px2J7oOuUE/GItcdm+9oxZb3TCgNaU6+2aE6e2OSuUIV+Zpv3rAt
	 oeWlWuO+jEYio9MGiUQgVg0UcoFra/HyVwZ2oByvdqOfavDi6/+YVfT+C46tZuguSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877658;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=U4M60LBXmvC5wbeIiDjQNyjI9U2ID3RCK0sjuKdrxr8=;
	b=c1zv4JJp0R0pa+J378OCjIUpnVvEnjsqKDO9opTocc6Ti6yyRKs/x8QDVZqxiHl1kkUe
	 JLZViG+K0IatLomqEw9ic3+Le/YuCqP96UuJbPjaYrlvwvmZ1EBBTPSzUOrUoE8xs3BfR
	 yLR16WlHMmPTrhD+4Y5M0r2LfcRrKqpMvf5WSNv507XdbmJOVQYasXof1hOXh3HT1JZFI
	 rzXuYhbLwhtrlGkDcFwKUf2HzlTS1Y617TwUNS5XCP8bCzCKQLTruKdyBNq29nZHrb5Yl
	 cIj+c4htNTAHrhCtX/fxeT23OrzdoGsyBSg+xbLS9Uo39cg6uztZ0v1C+b20MDdU0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR25V4XZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC9D606A69D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR25V4XZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480B91F000D9;
	Mon, 21 Dec 2026 18:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877657;
	bh=U4M60LBXmvC5wbeIiDjQNyjI9U2ID3RCK0sjuKdrxr8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZR25V4XZY1Xhdc8oDyy041PxVwx9PRB5nFdUpDj8Dl5jer23fo14J/OW7vlga/D2t
	 tFbnceuwGNfCWvbThyl5PGjgM++/qoDCZ+tSj2SHgixeRYIO/wOmVLtfV/HXpQHGHz
	 89QD4bmD9NPlhllnaLET3Zq+owx/Eyzkq5LylrQXXFrStKsJLPgdZHqJ7opyGIaEpS
	 hqQ3z/kTtLgctbCzhzqZ4vnlXFrDIn7TdcQyvEJrFy0AsgvshnZ372FuPb6etcc2vt
	 5rj9mXfNLUVdX7r8pek9cI5Z97pjrogyY58s4L0pdm3WM7O28tj5BMa//H6ZYPfZfw
	 VLFcsCHwSfvbA==
Message-ID: <e4539b3c-bd18-4b8b-ad3a-0df5783aee58@kernel.org>
Date: Mon, 21 Dec 2026 19:27:30 +0100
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
Subject: Re: [PATCH] mm: migrate: avoid blocking on folio_lock() for writeback
 in MIGRATE_SYNC_LIGHT
To: Julian Sun <sunjunchao@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220131526.3409794-1-sunjunchao@bytedance.com>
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
In-Reply-To: <20261220131526.3409794-1-sunjunchao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/20/26 14:15, Julian Sun wrote:
> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
> MIGRATE_SYNC_LIGHT") stopped MIGRATE_SYNC_LIGHT from blocking in
> folio_lock(src) on !uptodate folios during read I/O, but it does not
> check folio_test_writeback(src).
> 
> In migrate_folio_unmap(), when folio_trylock(src) fails in
> MIGRATE_SYNC_LIGHT mode, the caller can still block in folio_lock(src)
> on a folio undergoing writeback, only to immediately return -EBUSY a few
> lines later once the lock is acquired because MIGRATE_SYNC_LIGHT does
> not wait for writeback.
> 
> Check folio_test_writeback(src) before calling folio_lock(src) in
> MIGRATE_SYNC_LIGHT mode and return -EBUSY right away.

This is clearly something for after the holiday season [1].

[1] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

-- 
Cheers,

David
