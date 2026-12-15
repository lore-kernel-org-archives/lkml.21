Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369338;
	b=4Bn5ykJqRHzl4R7GKR2gah/cycgyEtHLeYZNpPcTVdUmo4eNoGKm1N+7XiKXwagDlfor
	 KHZncNd+rjtNCi0rXSAqvYzddbzOg5UBxgjgyAzjOv6URlxFUJHGJohN5xcQ08WY34gZE
	 UlnXvI/Fi2mpDoSbDocGurZENXhcPwXIoafmDvgOk1Bll4y9TRjU4Pip4LlbH6Tzh8t8Z
	 +QsynIgPhfe0cg53BCuf3O7+6M2HAOH4ZzmS+y/rTLd6uAz56+Q5sTVeEVXdhuxR96fmn
	 IFFL4hm9y0JyKOxfuRYJzurKRBsZrNwqymQPmTdzSN+VXj+Q+G/HjJsKa6quwp95fPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369338;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VseUlVlNy/U2bi2VT1BmI0middtAinYDTLHCTh7+zb0=;
	b=1wiXB65W8pNFCTILkqhU8tbKnVw/jp3mOeXUmo1FqwB/z9s8ehIaZB0SE6DUYEq6ir/c
	 SzqlSoFCf6ob8f014vNOIH8cHShK72swYnMSpSbj84gGco4MdOLPMyy5JkiSehX66MMYd
	 nqP9f0jCI12CbfcRo8hY6j6YEammq6khPUcchZd0N0HxVOBnangQwM8yhN32b6BrxAOWd
	 6lsZ9yMMjgIqYC33FZmlAFbsnixielaP51OR7HBqlwdT6PpNpwV0wfYvI6xlOwsCdoVq9
	 yrDSTKCPZqk4EvSz7vwygVlFYXQiH1xiIscu/Z6DvcTmSqdnXX/JroujwWwelr7Nfjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZXFDc7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C799606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZXFDc7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCEC1F00936;
	Tue, 15 Dec 2026 21:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369337;
	bh=VseUlVlNy/U2bi2VT1BmI0middtAinYDTLHCTh7+zb0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FZXFDc7tGxSRWBC5Af1Bw05AnHnxt8++wLGFXVJyj5dKbV7PY9OgA193yxZwyrV7N
	 M5xJvXtmDKGT1qS+kowjgsNMNwMbg/Cx11wPHRL/2a0oO7UKAThBleuRin8zSe75DM
	 6trn4Jt13hgx+ZetvsVBNkI+b10pecxLjuGcTg93KNvgSVVhHMSZ3APaarl7CRyzMC
	 D399SKQFvPuUDIeopEQXCSbIl4qi2TGDiyc9VfaMTc0Q8OQ2bV6C1BR4O2TelkjNq/
	 +C8OBQDtho5tfG6fD02tyR0BCTXDVR/8CrlHDn1ODZfnMBH43BnlCg+/wENqsgUl2d
	 c5Mfg8g12ePbg==
Message-ID: <6db35bca-ee4a-442a-8870-f25066391f93@kernel.org>
Date: Tue, 15 Dec 2026 22:15:31 +0100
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
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
 <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 22:04, Linus Torvalds wrote:
> On Tue, 15 Dec 2026 at 12:34, David Hildenbrand (Arm) <david@kernel.org> wrote:
>>
>> I tend to prefer my simpler fix (don't split something that is getting freed
>> already, doesn't make any sense to split in that case):
>>
>> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org
> 
> Well, that certainly looks smaller and simpler.
> 
>> As an alternative, the reworked original fix by Zi:
>>
>> https://lore.kernel.org/r/DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com
> 
> Well, I like your simpler one, but have no huge preferences. Please do
> send it over...

Ack, I'll send it out later and hope that you can just pick it directly :)

(id you want a last minute PR, please shout)

-- 
Cheers,

David
