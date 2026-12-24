Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120230;
	b=XuR+aOO8XAoq0CKvtsUz0aI6DebvVNn+2rhB0BaBmjD4Z3dsLg5jiXZBF3UU/23hS0D8
	 0SnmLM46G55X8Xeicr3vvWfwmgoqGEpFmXJ6RET88s4GeQ7yKlkpvm7jSG6gRcV3yVqYZ
	 qZtJ38kqYbyYmQx26+IzELhWkE8VAaHWvDE9D853VcbXI4G2PZc1gZLbD2A9TkLoC4Pdo
	 4ePjD83FKl763SWdZii6R0u1FMdQ7P8iVQHDnnVlO1jhDYQ3p2SlXTvIDIsXeJWkImY0F
	 U00xS28VoqGBB4k6Ff3Ka8W0jA/7d56pGxrlqCJ4cgVSxFyfZQ4fN2ILgGYGNvzhV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120230;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+XdCjpZgzQoHiE8eIt0pPMaYA+U+HLMHZfVTjmkpeNw=;
	b=noLkCWc13pAHLRa6gB9yRV9dVwK0TS12igCdmuGNx4tiYIz7jBPEQL7qzoXj4qvejn75
	 eP78OM5SkCfRB7zVZik15P84k8NTH5ohv0zvDMFQdM30iXfi5GwQNniZxZFlgN8sNQ/rc
	 wcWFXNthlNXhGVQ0alNGxhOxl02iTTZFYM+EbmcWBZVyr2FuKl5KCX2XlT30rpSthyBed
	 /a87liUAIAxTLiU/PAg1HPckilFRbRSpps5GMksW7wGME4GKyRBgxFMR4HLnX/2fVf28a
	 IboLW20PBKOrp46yIZjO6JfpKmJfP0nyJCaYkKZiYD1FGpeb3kZ7onKnzxxyL9O0Vaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyQYciy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2423606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyQYciy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB1B1F000D9;
	Thu, 24 Dec 2026 13:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120230;
	bh=+XdCjpZgzQoHiE8eIt0pPMaYA+U+HLMHZfVTjmkpeNw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OyQYciy9m4T0OnkE+NFvXnLcVVBFyPmYfK6Wmu4db9CHzbCha4BE25sbgxGvPFHeE
	 b63zd/5KDaoyP1/IMbzM7Lf5Db1teaPClBXHeO8h2EFSrOIsSqALIWH/pfeutIWnXA
	 n+HOQHoMx8hqQT9pmrdlzeYBHGwEWjv6YDppnH5C6MXhMulY0Tpj5M8CFkfm9jPNlq
	 29cBqKIACU0D0ewsldRPeQ0ba/ogHPdZ0ax1Y4Buf7vJx4DleeQjukvu3VENlkoP0P
	 /ZYhGhj5yQXtZpZa5iyxavJPkvL8cr31bAsPYzmRSotD8/ER/L3Mbdv+Vp1mmGskOJ
	 9UGftxsgTwNpA==
Message-ID: <5f078a53-9bb3-4695-a30f-be92ec03fe11@kernel.org>
Date: Thu, 24 Dec 2026 14:50:23 +0100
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
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
To: Pavee <pavee.zheng@gmail.com>, Alexandru Elisei <alexandru.elisei@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
 <aykPgdxMDR4lCsHL@raptor>
 <CA+razEP3c3WyBoLzBSEWtCaX1WAkWmQ7YCnHkLVbSRhWZ4FOEw@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CA+razEP3c3WyBoLzBSEWtCaX1WAkWmQ7YCnHkLVbSRhWZ4FOEw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/24/26 03:29, Pavee wrote:
> Hi Alex,
> 
> Thanks for taking a look!
> 
> On Mon, Dec 21, 2026 at 11:37:37AM +0000, Alexandru Elisei wrote:
>> I think we should skip nr = folio_nr_pages(newfolio) instead though, and
>> mark all the source pfns up to i+nr as not migrated. Can't put my finger on
>> exactly what will blow up, but it feels wrong to migrate __to__ the tail
>> pages of a compound page, but skip the head page.
> 
> Good point, but I think we're fine here: for a compound dst only the
> head entry is populated, so the tail entries are 0. They hit the
> !newpage check at the top of the loop, which clears MIGRATE_PFN_MIGRATE,
> and nothing gets migrated to the tail pages.
> 
> If a driver did fill in the tails, __migrate_device_finalize() would
> blow up anyway, since it would unlock and put the same folio for each
> entry.
> 
> So I'd lean towards keeping the one-liner, but happy to send a v2 if
> you'd still prefer clearing the whole range explicitly :)
> 
> Thanks,
> Pavee
> 
> On Mon, Dec 21, 2026 at 7:37 PM Alexandru Elisei
> <alexandru.elisei@arm.com> wrote:
>>
>> Hi,
>>
>> On Thu, Dec 17, 2026 at 10:32:28PM +0800, Pavee Zheng via B4 Relay wrote:
>>> From: Pavee Zheng <pavee.zheng@gmail.com>
>>>
>>> When __migrate_device_pages() sees a destination entry with
>>> MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
>>> MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
>>> jump to the next label.
>>>
>>> Execution therefore falls through to folio_migrate_mapping() and
>>> folio_migrate_flags() with an order-0 source folio and a compound
>>> destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
>>> mem_cgroup_migrate() triggers
>>> VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).
>>
>> That looks to be the case to me.
>>
>>> Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
>>> compound destination without accounting MTHP_STAT_NR_ANON and
>>> mem_cgroup_migrate() moves the single-page charge onto the compound
>>> destination while clearing the source folio's memcg_data. Because
>>> MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
>>> the destination folio (uncharging a full compound folio and decrementing
>>> MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
>>> cleared.
>>>
>>> This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
>>> caches order = folio_order(sfolio) before calling migrate_vma_setup().
>>> If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
>>> PMD after do_huge_pmd_device_private() drops the PMD lock,
>>> migrate_vma_setup() splits the source folio and populates an order-0
>>> src entry without MIGRATE_PFN_COMPOUND, while
>>> nouveau_dmem_migrate_to_ram() still allocates a compound destination
>>> folio and sets MIGRATE_PFN_COMPOUND on dst[0].
>>>
>>> Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
>>> is skipped (with nr already 1) and __migrate_device_finalize() cleanly
>>> unlocks and puts the untouched destination folio while restoring the
>>> source folio.
>>>
>>> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
>>> ---
>>> This analysis and patch draft were prepared with the assistance of an AI
>>> coding assistant.
>>>
>>> Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
>>> CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
>>> CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
>>> via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
>>> with scripts/checkpatch.pl --strict. A full kernel build and
>>> runtime/GPU/HMM testing were not performed.
>>> ---
>>>  mm/migrate_device.c | 1 +
>>>  1 file changed, 1 insertion(+)
>>>
>>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>>> index b4660eeb975a..8b6396b666ec 100644
>>> --- a/mm/migrate_device.c
>>> +++ b/mm/migrate_device.c
>>> @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>>>                               (dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
>>>                               !(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
>>>                               src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
>>> +                             goto next;
>>
>> This is definitely a logic error, because a source pfn without
>> MIGRATE_PFN_MIGRATE communicates to the caller that the pfn wasn't
>> migrated, yet the code migrates the mapping and the folio flags to the
>> destination.
>>
>> I think we should skip nr = folio_nr_pages(newfolio) instead though, and
>> mark all the source pfns up to i+nr as not migrated. Can't put my finger on
>> exactly what will blow up, but it feels wrong to migrate __to__ the tail
>> pages of a compound page, but skip the head page.
>>
>> Any thoughts here?

Note that we are in the holiday season, and non-urgent patches will be ignored
[1]. Please follow up in the new year.

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David
