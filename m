Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226012;
	b=OVsoaugVlNPRg4YPTgfvCU83uAdZuRNpRcWczyNJmEJxGMOawTOCKdOwyMtG2kpF89LO
	 bPxL4OX0lypknUSodin7HqU7D+SwSAyIh8m8tf/YQ9EuEi4VkMxCbtAjYcJjrVydumvSG
	 tKpy6/80IrE4NcsLhu2+phoCNiqTockw5HRVrihEpOO3wo0ezIz7c5CBmjeqJVA74+Ybu
	 D2hY4SHT7UsWetm/yBY24V6gE4+EVhfIk/dTrA/RMhU0hEI6IWEBojDeLS5Qe4I8UCdWZ
	 hMQPNJ1tv/K7ko+S2Dj92YJCVKAptoxtGH0L7C8WYPddcL4FYifzCXyzEk/pkhOu2ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226012;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8sC3fVjLHo/C0Iebbmvivu10QHhwOsDATm1ojNDacDI=;
	b=a2PemgnMInF4sv95lWsP6QMzJST7wy1nm/jQ3SDVAAzm4uPz7eIih0dnrIjhbOMoUOc7
	 JP3ScC0Zneji7UM/K6DxWK5YYSoKVHFwibmIOleX/YzLE/m/JEVjy8+mqxY9aae8aUw7g
	 I1TvQh/yTmpinuiC7mkeXTcp8k0/Wc0eeYTR4DlnvPxhiQqxeIDLfrJCl9xOoX8nqfjfH
	 WK7rVhMfjKRSBg4FsWxoF3KHK+QNxYqnaHG/g8NQiRSfLucemmEgKIAc97wQNbJ77LEk5
	 bzysqpAC7RY7PLzAPwxz+CSSxk8zxcq9dWJyxV5bQRMa+i2RV5aJT4DsGy7FE0s0N2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9+Q0IP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940E9606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9+Q0IP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 204B61F00896;
	Wed,  2 Dec 2026 15:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226012;
	bh=8sC3fVjLHo/C0Iebbmvivu10QHhwOsDATm1ojNDacDI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=R9+Q0IP7meS+fxIU3c7ImIYGNmSxD2p1/PN12AU9gabSMnN0GQbJTzHS97kXpoflV
	 z2Ko2uEmj+infDXTNXYh6ptZuzcCWqoyTGX1wlE4X+N/7/Dtcaq+S+CpJ5hNndMmpc
	 7GulEnz86Vh1s2hU+H8W3cV4CyLhfrRo1cNDvpg/2emISSKWwO/4TgOiaQV/3gMOS9
	 ppTk6jl5q8XlmRQmM2CQe3nH+ApYDqqwuJ7yqGQDE+TQDtQjHGPXnmzAWI25C3sqlr
	 GBCU9x/oEKEAYKuqcBofLn6FDHls4zDDCpQBSJuTvQtNUV8hEbk1BxpynCRNMci1m+
	 6l6iD36QIfLEA==
Message-ID: <d749c281-9494-4cb3-9cfd-2f75ec1e37fb@kernel.org>
Date: Wed, 2 Dec 2026 16:39:59 +0100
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
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
To: "Garg, Shivank" <shivankg@amd.com>, "rppt@kernel.org" <rppt@kernel.org>,
 "byungchul@sk.com" <byungchul@sk.com>, "rakie.kim@sk.com"
 <rakie.kim@sk.com>, "vbabka@kernel.org" <vbabka@kernel.org>,
 "harry@kernel.org" <harry@kernel.org>,
 "ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
 "riel@surriel.com" <riel@surriel.com>,
 "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
 "matthew.brost@intel.com" <matthew.brost@intel.com>,
 "surenb@google.com" <surenb@google.com>,
 "gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
 "liam@infradead.org" <liam@infradead.org>,
 "jannh@google.com" <jannh@google.com>,
 "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
 "mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
 "lance.yang@linux.dev" <lance.yang@linux.dev>,
 "joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>,
 "apopple@nvidia.com" <apopple@nvidia.com>
Cc: "Rao, Bharata Bhasker" <bharata@amd.com>,
 "kinseyho@google.com" <kinseyho@google.com>,
 "weixugc@google.com" <weixugc@google.com>,
 "linmiaohe@huawei.com" <linmiaohe@huawei.com>,
 "dev.jain@arm.com" <dev.jain@arm.com>, "fvdl@google.com" <fvdl@google.com>,
 "usama.arif@linux.dev" <usama.arif@linux.dev>,
 "kmanaouil.dev@gmail.com" <kmanaouil.dev@gmail.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "rientjes@google.com" <rientjes@google.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
 <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
 <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
 <7c566a3d793dee253be6c17ec01c9b732d5b3a9a.camel@amd.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <7c566a3d793dee253be6c17ec01c9b732d5b3a9a.camel@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 16:28, Garg, Shivank wrote:
> On Wed, 2026-12-02 at 16:18 +0100, David Hildenbrand (Arm) wrote:
>> On 12/2/26 15:17, Garg, Shivank wrote:
>>>
>>> Agreed. So I can directly use folio_page(folio, 0) or &folio->page.
>>>
>>> try_to_unmap_poisoned_hugetlb_one() covers both case with this
>>> 	VM_WARN_ON_ONCE(!pte_present(pteval));
>>> 	VM_WARN_ON_ONCE(pte_pfn(pteval) != folio_pfn(folio));
>>>
>>> yes, makes sense. I'll do this in V4.
>>> Thanks for suggestion.
>>
>> If there are ways to have two functions but have them reuse more code, that
>> would also work. But likely there is no easy way to get that done.
> 
> I'm thinking of something like having:
> 
> try_to_unmap_hugetlb_one(..., bool is_migration) {
>         // all duplicate code
> 	if (migration) {
> 		// migration related stuff
> 	} else {
> 
> 	}
> }
> then just call them like:
> 
> try_to_migrate_hugetlb_one() {
> 	try_to_unmap_hugetlb_one(is_migration=true)
> } 
> 
> try_to_unmap_poisoned_hugetlb_one {
> 	try_to_unmap_hugetlb_one(is_migration=false)
> }
> 
> This would remove the duplicate code and also easy.

Right, I was rather thinking of ways that don't require us passing booleans.
Maybe a function pointer to give us the new pte or sth like that ... not sure. :)

-- 
Cheers,

David
