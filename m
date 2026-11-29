Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948513;
	b=CJ0ThluayGmkhUvV8lCXc7lBFGB91JJ+x8UrX/pHgrsvQAqJXF/dAe0QqADUAJAUnGEt
	 yagbmz5bSuNlBuh2YoKRoCR+bHak7hYPwiw/HVvFiqJj6/53bG1vP0G+C/tn7S0/7vk6h
	 OreUBabuLAoBwAMZS8TL+ktFFWPAnGN/aAD6bg2shQZOfbmYOUso7SKKixhlW9K/yPRgP
	 cp7GT3Fk8G6PtIEkzC144Qff61jaZSKNLA2820Dqdp/XR57Y3ozN2uR7OzVbKGpf7irr7
	 LQtySP9QhLu/b6SsZSyuIXKGoevBhCNDy1yqJ2+FtMZ71Jzfw8tojEbcBxBWZPLDZCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948513;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8hjfPDjf1adraZOJtUuTmtk37++17aQC3SOrhiT+U5k=;
	b=EV/D+lEj4GCjYHnfl5YTrdGviCu4cFZTs9UPj2X1t9GguFDp+DHcmuYbrPNTU38CSZlI
	 RMI+IgE9v+81gbdnrqUTkuZBgbTi+8z19M3mvTJ8A8zBOk4XYg4DP1reR9zkKXm5WQNuJ
	 mHAGc3T0VVShhvU/aeHtMFk7zk5UFJbOHmooPCZSwoojCa2R6tJAFPPBbcpQWZVHDd0fD
	 cgbX7v5MgWSgi1aBN8CUnKav/OsXRAuuvCAHmzphFt+9Xq5W2rtpdK8M4bHm+Lu5XQ0dc
	 QKs4FwTULjJhYchSCy6EzBVTCgeX8VK5B+DQX4K9/LmpsUVduvJuqaK9D6m1Zvm90oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwgWNXm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8245E606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwgWNXm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEE61F000C1;
	Sun, 29 Nov 2026 10:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948513;
	bh=8hjfPDjf1adraZOJtUuTmtk37++17aQC3SOrhiT+U5k=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=YwgWNXm+ywIdeK6/Gz4njXIAPIH1JUe5WE9o7rdKPOgqtKncyzdjqvDatkj8dmEUc
	 FwhB5HjIMFJVj1QhN5Th12hjr5SqL/j98nLClnZb/iycHNUh8eV9NXJ8+mhkWh/ytf
	 rG9P9vSSOXuJc1v2Kr5Cesmg9WRT/vW/DiG+LxE2OdINtdoOolynMHHmT3CPH1T/6G
	 ikdvqpGmL2P3sXNWZHdULd2di7LYXdVN3igS+apZEj4e0JYGiCkbdymM1weAWzAslJ
	 OHENLZ1pS68Lurwx4C0dWbGlDiVKOxottJFPf3+hTUmyIODhWaquqBHFExlNZNNCe2
	 lOa2yeKGXhp6g==
Message-ID: <3a5c3796-8ab5-4516-bb3a-e1c3993d5b8a@kernel.org>
Date: Sun, 29 Nov 2026 11:35:06 +0100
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
Subject: Re: [PATCH] mm/hugetlb: stop hashing address_space pointers for fault
 mutexes
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Zhengchuan Liang <zcliangcn@gmail.com>,
 Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, Davidlohr Bueso
 <davidlohr@hp.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com>
 <650e5497-1625-4e05-afc4-9db9472262ae@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <650e5497-1625-4e05-afc4-9db9472262ae@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/26/26 12:20, David Hildenbrand (Arm) wrote:
> On 11/25/26 07:15, Zhengchuan Liang wrote:
>> hugetlb_fault_mutex_hash() uses the address_space pointer and page index
>> to select an entry in a global mutex table. An unprivileged user can
>> create a no-reserve HugeTLB memfd with an empty huge page pool, build
>> contention on one index, and time SIGBUS faults at chosen indices.
>> Pointer-dependent mutex collisions expose equations that recover the
>> exact address_space address.
>>
>> Give each hugetlbfs inode a dedicated random hash seed instead, and hash
>> the page index with that value. Operations on the same mapping continue
>> to select the same mutex, while separate mappings retain independent
>> bucket distributions without encoding an address. The seed is not
>> relied upon as a secret and is not reused by another hash table.
>>
>> Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
>> ---
>>  fs/hugetlbfs/inode.c    | 2 ++
>>  include/linux/hugetlb.h | 1 +
>>  mm/hugetlb.c            | 9 ++-------
>>  3 files changed, 5 insertions(+), 7 deletions(-)
>>
>> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
>> index 558007fa5e88..72a406b97f9e 100644
>> --- a/fs/hugetlbfs/inode.c
>> +++ b/fs/hugetlbfs/inode.c
>> @@ -35,6 +35,7 @@
>>  #include <linux/security.h>
>>  #include <linux/magic.h>
>>  #include <linux/migrate.h>
>> +#include <linux/random.h>
>>  #include <linux/uio.h>
>>  
>>  #include <linux/uaccess.h>
>> @@ -1182,6 +1183,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
>>  		hugetlbfs_inc_free_inodes(sbinfo);
>>  		return NULL;
>>  	}
>> +	p->fault_mutex_hash_seed = get_random_u32();
>>  	return &p->vfs_inode;
>>  }
>>  
>> diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
>> index 58f755e70e96..61d833b7a76c 100644
>> --- a/include/linux/hugetlb.h
>> +++ b/include/linux/hugetlb.h
>> @@ -504,6 +504,7 @@ static inline struct hugetlbfs_sb_info *HUGETLBFS_SB(struct super_block *sb)
>>  struct hugetlbfs_inode_info {
>>  	struct inode vfs_inode;
>>  	struct resv_map *resv_map;
>> +	u32 fault_mutex_hash_seed;
>>  	unsigned int seals;
>>  #ifdef CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING
>>  	atomic64_t pmd_sharing_count;
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index ce9c8e57b8e5..6865ff468343 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -6091,13 +6091,8 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
>>  #ifdef CONFIG_SMP
>>  u32 hugetlb_fault_mutex_hash(struct address_space *mapping, pgoff_t idx)
>>  {
>> -	unsigned long key[2];
>> -	u32 hash;
>> -
>> -	key[0] = (unsigned long) mapping;
>> -	key[1] = idx;
>> -
>> -	hash = jhash2((u32 *)&key, sizeof(key)/(sizeof(u32)), 0);
>> +	u32 seed = HUGETLBFS_I(mapping->host)->fault_mutex_hash_seed;
>> +	u32 hash = jhash2((u32 *)&idx, sizeof(idx) / sizeof(u32), seed);
> 
> Both can be const.

Can you fix that up and add my

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

... and add some more details about what we leak and how you reproduced that?

... and then resend? Maybe that makes it easier to get hugetlb maintainer's
attention :)

-- 
Cheers,

David
