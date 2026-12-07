Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665392;
	b=3kY0+wS3vrbTF8TF2iz1Ww04YZOyPX34BAEyYAO3sNgbekPvKEoIY4tnyx+Yr1mJePe5
	 rs7AYvNUDoxWaALqfyUoBYahReby0ulCl0fzDxbq1jxA0KmnmpYwcL+4Jyq3QA52T7vwk
	 q2KNKc4uDt/W5U1tmeUo7EN58S+xKsyAzE8iMisWkpyQqxQYPdWh8Hp5Yvu72IcKtHTT9
	 KWegUvgbrUmPNMoGgSm5yio4Ca0cZsg3e2YwsiOG6ElNyvUIW3c27SlLaQmpfU/wY3Qm5
	 5oC5BpiNueM7CM9YVtLMtEbvqeNZaNtYcB6ArJMXDxNGa17AjudKJULdYIN2JUIg5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665392;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MQMct79talKFMLT80j5/cLTeAM+kAlevUXtf6DulrEs=;
	b=lGBINFI72HIKmLF9DSW+crdiZxQ9s6q4rg5hD0A92Ak1NWo2ywd80YKDTDZE+U/A57bP
	 x2SEB3I7LQTZQ/LjseLvMTUd0okC5oXo7QJxakDzBTfuLLSA4fe8D4Bx9nE0sw0VyMLm/
	 qGz/I/VAMk8t0b2kezDW5YbkSfGFrv57DG1JVA/7UJJKPa322lZESpEUixP4c1Gb5GWWz
	 MV0mQLCQnSvogFmWV2JR0HTz2NGO1VRqo3SNMH10Hc18QOkjZqxJ+NnAN6o6lueyr2HL0
	 TNqJP5RpKqmXxNjbmLNilxjA6gIwKE0siSOUuJhJgsN2bmxDVQ7oVA9z3XB1UD2tP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEDjlZsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB5D606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEDjlZsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4FF1F00936;
	Mon,  7 Dec 2026 17:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665392;
	bh=MQMct79talKFMLT80j5/cLTeAM+kAlevUXtf6DulrEs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=nEDjlZsdSh1a0ScQVlvbyLxDfwQdJ06z2ai0yHY/8lqWL1+FKrpZJD9A9N6sY5MbE
	 bvjLHkI2z1d4PTNkb0bcxcizYAknCCtCdG2edzsIaUVvwV9LX0Fa5C/VNtyOIfyXCw
	 qXq3AJ5gY28YEzuyl8VZ5RQ9hlxmv0NjJ1neEUilxlJ7tms+rhOAqWR61GEJdBzyWJ
	 YCF81at/hZixe83EShUh21eaENcxa8/eGSfQjpcmTqSWA98jCQS96aoA1HDy0Pt7+V
	 x8SgCDwGRrTvjHewTTieT+yu+yPo25gDOrX7s5giaXAQ3eV7fd8XiL3N1PgX0Bz+A9
	 jbhPttGH91Tkw==
Message-ID: <7a4de3a3-dc0b-440e-aba3-a0a341de395a@kernel.org>
Date: Mon, 7 Dec 2026 18:43:06 +0100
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
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated
 git tree
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Michal Hocko <mhocko@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <guroan@gmail.com>
Cc: linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <axElxOlX-36DW-nn@tiehlicka>
 <20261207140755.25489-1-mhocko@kernel.org>
 <242cd5e2-259a-4b91-8493-a2160969f6f1@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <242cd5e2-259a-4b91-8493-a2160969f6f1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 15:31, David Hildenbrand (Arm) wrote:
> On 12/7/26 15:07, Michal Hocko wrote:
>> From: Michal Hocko <mhocko@suse.com>
>>
>> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
>> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
>> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
>> tree. PRs will then be routed through David's mm tree.
>>
>> This is effective since 7.4 release cycle concludes.
>>
>> Signed-off-by: Michal Hocko <mhocko@suse.com>
>> ---
>>  MAINTAINERS | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 9b112419e48b..87fd8c40cad4 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>>  R:	Harry Yoo <harry@kernel.org>
>>  L:	cgroups@vger.kernel.org
>>  L:	linux-mm@kvack.org
>> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
>>  S:	Maintained
>>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
>>  F:	include/linux/memcontrol.h
> 
> 
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I shall pick this and send it to Linus later this week.
> 

There is a minor conflict with "MAINTAINERS: add Harry as reviewer for memcg"
staged by Andrew, so it's best if Andrew just queues this one as well.

-- 
Cheers,

David
