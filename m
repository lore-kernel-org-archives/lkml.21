Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361215;
	b=pdwyHIyfpP53/5qgF05QGbfGaWt3UusG5jY/20e9poyKtGtmgiFi/lAWxvhrRYEGPg7e
	 xBWKZzNR/eNfcZf4p8SQTnv3x/tTd/wmd0MTL9wctlTPcMjtaZK1SVBWoFGJt0lmygXBw
	 ML3K7xq8UXyz5nmjU5Sov+8ot2m1noh9+hBfLGvNfsCLmfy7plazaparXL9WPi4ThtARI
	 A4XYrwZDU4u7ZOeADxtMVrMwP8dePTxNJc9LST/aYO1HNKWxlfB9Kk9XmuSPiqrtjWJWV
	 +0z1Y1+Dw0iskDhaqOm2N2f6ET2N7xnEzXDmQuC0UfxRiB1jJWC/tY5SufZe0nOfOSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361215;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jn6GHP3VXSJ/VdFVXo3eSc6Q9kKsrnhsUWWcUfXuQzM=;
	b=sotIuCsFOuBIeOOKxAfkfxuSTdpT9YckgOHQe++1Ys4gj9nBtBXCtKc0ZAhsV//wbC4n
	 vBHxBm6mErhWkTA2d5glhgwKNnZ17IU+ZgCyMnLrPrftI7rZnfrcxh4DJdWYE84MqT1l/
	 yoCX5/9OVpZjJw17VxrsNa+ut8PkjL0k4rQDNTCELXOOT58OoHL9j2+XK6Wjcj+2hBcAm
	 xw1KwCMA02ZFCFfuHCZq6i1ueJ0Q4Ccp+U++to8Ok8TFiA5NTpG5jpiQ9TK43KlFA7NWa
	 rEZveD+de7WoSJgZP8zvTnOA16bJxKKpAFtod0Bnk1cAhqURFKiik1mr00SbSkAaiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hravz4zb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676C3606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hravz4zb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 618AB1F00936;
	Tue, 15 Dec 2026 19:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361214;
	bh=Jn6GHP3VXSJ/VdFVXo3eSc6Q9kKsrnhsUWWcUfXuQzM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Hravz4zbpy1GBDnAi3HY4H0fQ9v54QpJPf6ia630JKFl1MQPJ9L1wn5gIH8KdbtNb
	 FNbCLM2GmvZZBGzMrb5VHlk5IXuN32lxzMtUKnvdMdK4VaJ8EHSKMh8HGrRjusZU2E
	 88A6KA3HmSGD1V1RTMLobbJajCaECvKc18DIav8IWXzP50/CuxXhSVhZJl7uB/ZwSF
	 IYRmBQzHxKK2ua+yK/TeXcS5hE1Hr6068vigNeLRoXzHqpOU2JAWzVm8GPWlpQBlv4
	 MTJQqMbeD+PmG0IsnRP6khZljbQfo79PYefOemQHPDXAaAhRDvIxe2wgkOC4qAhBeU
	 BgvZiT7qcEZlA==
Message-ID: <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
Date: Tue, 15 Dec 2026 20:00:07 +0100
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 19:58, Zi Yan wrote:
> On 15 Dec 2026, at 9:50, Chris Mason wrote:
> 
>> The deferred split shrinker oopses if it races with the migration of an
>> unmapped anonymous THP.
>>
>> A THP stays on the deferred split queue when it's isolated, unless
>> migration manages to split it. If the process races in with an unmap,
>> migration sees a refcount of 1, and drops the THP without putting it
>> back on the LRU. A shrinker that grabs the THP in between is left
>> with the last reference, and splits the THP as if it were on the LRU:
>>
>>   migrate_pages_batch()         deferred_split_scan()
>>     folio_ref_count() == 1
>>                                   folio_try_get()
>>     list_del(&folio->lru)
>>     migrate_folio_done()
>>       folio_put() // 2 -> 1
>>                                   split_folio()
>>                                     folio_ref_freeze() // succeeds
>>                                     lru_add_split_folio()
>>                                       // oops on poisoned folio->lru
>>
>> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
>> anon_vma handling into the anon split helper") allowed splitting an
>> unmapped anonymous THP.
>>
>> The fix used here is to test a large folio's refcount by freezing it,
>> and to take the folio off the deferred split queue while it is frozen.
>>
>> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> ---
>> This is an AI generated fix for a regression in v7.4-rc1.
>>
>> I do have a repro for this one, happy to send if needed.
>>
>>  mm/migrate.c | 22 +++++++++++++++++++++-
>>  1 file changed, 21 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/migrate.c b/mm/migrate.c
>> index 7841968dd1f52..7a6d2115b1c53 100644
>> --- a/mm/migrate.c
>> +++ b/mm/migrate.c
>> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct list_head *pending_folios,
>>  	list_splice(pending_folios, from);
>>  }
>>
>> +/*
>> + * Returns true if we hold the last reference to an isolated folio, and may
>> + * drop it without putting the folio back on the LRU.
>> + *
>> + * A large folio has to leave the deferred split queue for that. Otherwise
>> + * deferred_split_scan() could still take a reference, and split the folio as
>> + * if it were on the LRU.
>> + */
>> +static bool folio_unqueue_if_last_ref(struct folio *folio)
>> +{
>> +	if (!folio_test_large(folio))
>> +		return folio_ref_count(folio) == 1;
>> +
>> +	if (!folio_ref_freeze(folio, 1))
>> +		return false;
>> +	folio_unqueue_deferred_split(folio);
>> +	folio_ref_unfreeze(folio, 1);
> 
> This freeze -> unfreeze -> folio_put() sequence still allows
> speculative-gets after unfreeze, right?
> 
>> +	return true;
>> +}
>> +
>>  /*
>>   * migrate_pages_batch() first unmaps folios in the from list as many as
>>   * possible, then move the unmapped folios.
>> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *from,
>>  			 * was freed from under us, so just drop our reference.
>>  			 */
>>  			if (likely(!page_has_movable_ops(&folio->page)) &&
>> -			    folio_ref_count(folio) == 1) {
>> +			    folio_unqueue_if_last_ref(folio)) {
> 
> Is it better to freeze here and use __folio_put() on the frozen folio
> directly? And we will need to handle MR_MEMORY_FAILURE differently.

I was about to comment the same, the freeze -> unfreeze -> put is quite nasty.

-- 
Cheers,

David
