Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908398;
	b=uzjOA2J0VoNAws8AXdl3cxWKJXKpYmI9irUq7rgJHuEEcNPaAYwStmber1U9h+xXG02f
	 E0H5+TgXKEbxFpPIcMBIpQyDOAffeopkmxhMI/7Z99VLbS795pQjXHAZ4CK3iEJZCpUXs
	 uhemdULeIcHShZkSFFWtKkCyg70Z/9XKYohypU19zFmEz552+cHWPTCvKyPy6aIwZ2wHO
	 SMSeC5dwDqgnMqX6NkoBAnT3TY/sPVIkEv1cpWdE1+kvmpoXgIEWQaljp8+on5QZQw4it
	 ZHD74mgqq4zZqV78lj2wR9Ba6f7IsVVihVPkA2GRVvR5R0gnqJLMDdj9yQUxDx8w5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908398;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ayLjV0acprAwAfelNPwgBLX/hQge7xuNPNK2H54EQn4=;
	b=D8D1uQ3oYeyHoo3ce0rM7bBgUuLRGm4MxVxM4PKD9QY1gsrPdUSHqjNWqVBrfOxyB0S+
	 2jMnkfz2k6Dwvr5QZhJg+nibph+LIe5GKHPTV+zTNU+KkWSVVngMrdzOohKhDMiwpE3D9
	 v1M49m2fSxWj5pivBCZ1nlznxOnmCv1njsZgD1jtSWXb4BnZhD6rhmgevdWiVkNttxvaP
	 oziMitP1cJ4QD7eMjtX7ahLuOYjg9gd1fCsi213FE+5eiJelf8ASKjfEGAcUPBp0udkAv
	 2GyFaIBFjcAIN1B1TLWXifYB/qBohpOpUjMuf3ZwMt2pyEJYVHw7IPljnElRBeM/Q0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nc2/RWWN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F95606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nc2/RWWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CD61F00A07;
	Thu, 10 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908397;
	bh=ayLjV0acprAwAfelNPwgBLX/hQge7xuNPNK2H54EQn4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=Nc2/RWWN7cALT86jigLcWoedXuN5fW2xNHRO3mXvOreVVpG8Vh50peVxbePzU/dWQ
	 sPUFNj9sVqNCsLN1f2sX92rJ60TcpS6q97AmcMk6DoPFNCflwVQQFryTHWSqKzzSZK
	 TVCVJDvMprZfa0NkbHJDqWhj1IVYLGksah8MsJG3+39qOXvfJLWj2y3wL5KqYmcHjV
	 V+ECUPSFlqIWa/iEzV58/LdBupIBhB3mk/x8xu0SZm3X1wHWMe9r1RwiuXz9UaP+ZL
	 cl4wD4Tn2ouk7m16FthTFC7/8AS427Q4S+9Gy7L5VS2LJ1PuWnlvRBf/v7yn2Fbr1K
	 MN1N7gSc+dZjQ==
Message-ID: <c3d28b47-9334-47d9-8007-90588374bbeb@kernel.org>
Date: Thu, 10 Dec 2026 14:13:11 +0100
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
Subject: Re: [PATCH v4] mm: avoid write faults on dirty shmem after unprotect
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Peter Feiner <pfeiner@google.com>
References: <20261210115008.623294-3-clopez@suse.de>
 <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/10/26 14:12, David Hildenbrand (Arm) wrote:
> On 12/10/26 12:50, Carlos López wrote:
>> When UFFDIO_WRITEPROTECT unprotects a dirty shmem range, its pages
>> should become writable right away, as intended by commit 931298e103c2
>> ("mm/userfaultfd: rely on vma->vm_page_prot in uffd_wp_range()").
>> Instead they stay read-only, and the next write to each of them faults.
>> The same happens when mprotect() restores PROT_WRITE after a soft-dirty
>> reset via clear_refs, and on NUMA hinting faults.
>>
>> This is because vma_wants_manual_pte_write_upgrade() returns false for
>> these mappings, so MM_CP_TRY_CHANGE_WRITABLE is never set. It calls
>> vma_wants_writenotify(), which compares vma->vm_page_prot with the
>> protection derived from the VMA flags, and the two never match once
>> writenotify has cleared the write bit.
>>
>> The comparison was meant to catch protection bits from a driver's
>> ->mmap() that pgprot_modify() would drop. Since the fixes commit below,
>> vma_set_page_prot() applies pgprot_modify() before the check, so the
>> comparison only fails in the case above. Remove it.
>>
>> Unprotecting 1 GiB of dirty shmem with UFFDIO_WRITEPROTECT and then
>> writing it, in a VM (median of 5 boots, 10 runs each):
>>
>>                  unprotect   write    faults
>>   before           3.7 ms   157.4 ms  262144
>>   after            6.1 ms     5.5 ms       0
>>
>> Fixes: 64e455079e1b ("mm: softdirty: enable write notifications on VMAs after VM_SOFTDIRTY cleared")
>> Link: https://lore.kernel.org/r/20261112142039.907090-3-clopez@suse.de
>> Signed-off-by: Carlos López <clopez@suse.de>
>> ---
>> v4:
>> - Split out of the KVM series (David) [1].
>> - Remove comparison instead of passing the recomputed protection
>>   (Lorenzo).
>> - Describe the userspace cases and add before/after numbers (David).
>>
>> Benchmark: dirty a 1 GiB memfd, write-protect with UFFDIO_WRITEPROTECT,
>> time the unprotect, then time rewriting it and count faults. Patched
>> and unpatched kernels are booted alternately with pinned vCPUs. The
>> same test with soft-dirty and mprotect() gives similar numbers. Private
>> anonymous memory, as a control, is unchanged. Unprotect is slower
>> because change_protection() now makes all dirty PTEs writable.
>>
>> [1] https://lore.kernel.org/r/91f70794-470e-4d37-bd84-023e832f36ea@kernel.org
>>
>>  mm/mmap.c                       | 2 +-
>>  mm/vma.c                        | 8 +-------
>>  mm/vma.h                        | 4 ++--
>>  tools/testing/vma/include/dup.h | 4 ++--
>>  4 files changed, 6 insertions(+), 12 deletions(-)
>>
>> diff --git a/mm/mmap.c b/mm/mmap.c
>> index 7618e72766a5..7d2b8086f82a 100644
>> --- a/mm/mmap.c
>> +++ b/mm/mmap.c
>> @@ -84,7 +84,7 @@ void vma_set_page_prot(struct vm_area_struct *vma)
>>  	pgprot_t vm_page_prot;
>>  
>>  	vm_page_prot = vma_pgprot_modify(vma->vm_page_prot, vma_flags);
>> -	if (vma_wants_writenotify(vma, vm_page_prot)) {
>> +	if (vma_wants_writenotify(vma)) {
>>  		vma_flags_clear(&vma_flags, VMA_SHARED_BIT);
>>  		vm_page_prot = vma_pgprot_modify(vm_page_prot, vma_flags);
>>  	}
>> diff --git a/mm/vma.c b/mm/vma.c
>> index c82e9306b11a..f2f4254b1a98 100644
>> --- a/mm/vma.c
>> +++ b/mm/vma.c
>> @@ -2280,7 +2280,7 @@ bool vma_needs_dirty_tracking(struct vm_area_struct *vma)
>>   * to the private version (using protection_map[] without the
>>   * VM_SHARED bit).
>>   */
>> -bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
>> +bool vma_wants_writenotify(struct vm_area_struct *vma)
>>  {
>>  	/* If it was private or non-writable, the write bit is already clear */
>>  	if (!vma_is_shared_writable(vma))
>> @@ -2290,12 +2290,6 @@ bool vma_wants_writenotify(struct vm_area_struct *vma, pgprot_t vm_page_prot)
>>  	if (vm_ops_needs_writenotify(vma->vm_ops))
>>  		return true;
>>  
>> -	/* The open routine did something to the protections that pgprot_modify
>> -	 * won't preserve? */
>> -	if (pgprot_val(vm_page_prot) !=
>> -	    pgprot_val(vma_pgprot_modify(vm_page_prot, vma->flags)))
>> -		return false;
>> -
> 
> Always sounds too good to be true :)

"Almost" :)

-- 
Cheers,

David
