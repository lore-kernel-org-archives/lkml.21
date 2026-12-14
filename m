Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255823;
	b=wmTnRbLiTcYDeHqh3SQK46+JFa+VQhN4bpwzbmf7s/CzjJwBmKIuiLwlG/R8ReIBOE7M
	 x1GSipKwYw7Z0cIlX1qMnp9LW08eZ8/92dpv9eoRfRae28C2oWuTbOOwqqdrCYozSowfI
	 sTuOo+B98C5EDckSZhpeK2IHJUW/eXOAFWwtXGkLqPQOyB61+71RSzF1BtqKLXXWjKq+3
	 kQlH46tqtTczHrKXfW9/GkNw68/mvSb4xLMZeTasq/b6yHWu/gDZOxLFQGAe5g2qWzdR5
	 LcK8WXfr2HjrEx1OQAXJJIY/Z8+lf1EOstA/CzqU95EdQ5afNX0NEtB0c715HPNkbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255823;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=bSSfA47DH8sbPL4801k3SSzrXm0zz4kEE2PqTZzoz1yKHTI3knVsZfToUOZkJfuLTTSa
	 Zn65GzNjG+YIS4oHQRGs9Wj6b/UadBt1pF3p2sw0VDKvOnvp4Hf/jUhu6i0kV3rIc9klY
	 QGSTiWjSurBOqNmFlt47NJAiQksRYFz3WKuQrgNUK+EMV55YYVaFwpbXuElQQ3drNsurr
	 O3gvddfsomDcYZBNKl+LGHQC15ZxdWOrQ5YNxIx8u6MX/K5l2kO2Tutq+FTJwhMBKBAC/
	 yX8bJsM+ePZ4bu7S1FBxrUBZKX2HCq1e7rIMgyS4k1BUtUhFAQwA47Ou9/ZtfXossCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hK4pzI2O;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4br93pSS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TvCqAHgm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="4B5U/pR3";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05752606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05752606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hK4pzI2O;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4br93pSS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TvCqAHgm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4B5U/pR3
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E3FF81FB72;
	Mon, 14 Dec 2026 13:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797255821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=hK4pzI2O7+u/KD7S6Bq5IhkkzXBrbciviilEhz9LgBnB6BSEUHzqk7bMI1oYOU3mGB96qA
	aHGTOWD9AuNF6TZFBTu1ICuPHpcRFG1ypwN2YPI2XFV8eD6zrVrzn03j0mLTZXfrqqo7L0
	BXFF4dYD3Svsn4mOADjvgHd6wZr/01M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797255821;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=4br93pSSFuTqhyNi95QLnGQGdn+JR9FLFYabebLDz6tGCbSLvfm6v1lziTK9laIDz5/M9N
	Ag9eBXlDjD2RcGAQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TvCqAHgm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="4B5U/pR3"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797255820; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=TvCqAHgmQuuoPIJcfRCHqTwUGP3/fqcebBQnJSS+EDKOegBWidDy/8T/mNNOb8tbg9CG1w
	/i3IOyuB8fXm5YcAmOMPdTvI7so8tBIY/Cz0pOYN6OO1KskZ99TgRLRYwTaVI4OVPbjpwf
	b/f5r34q1e4OhN8s/LJH+hRud3nambc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797255820;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dDHR3+SqpttKXobalHHEJiIG7IMSdRGWXphr1b0SPFA=;
	b=4B5U/pR3r8fLqhZKmEYbZjPxqncfRCt9zAyj/Foyf9Y0IX6FowtiC+GWuU+a4hsCl80c0t
	S7xqOd2fr20QZ9Ag==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0CC6E13353;
	Mon, 14 Dec 2026 13:43:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DsYGNIvyH2s7CwAAD6G6ig
	(envelope-from <clopez@suse.de>); Mon, 14 Dec 2026 13:43:40 +0000
Message-ID: <a9b4b6d2-b530-443a-b49e-04ed01518bfa@suse.de>
Date: Mon, 14 Dec 2026 14:43:31 +0100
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
To: "David Hildenbrand (Arm)" <david@kernel.org>, ljs@kernel.org,
 akpm@linux-foundation.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Peter Feiner <pfeiner@google.com>
References: <20261210115008.623294-3-clopez@suse.de>
 <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
From: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>
Content-Language: en-US
In-Reply-To: <76c8e83b-6d1e-4f6c-950e-e19fb727ae57@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: E3FF81FB72
X-Spam-Flag: NO

On 12/10/26 2:12 PM, David Hildenbrand (Arm) wrote:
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
> 
> Do we have any history on why this was required in the past and why it is no
> longer required?

The check was added in d08b3851da41 ("[PATCH] mm: tracking shared dirty
pages"). Back then, enabling writenotify replaced vma->vm_page_prot
without preserving bits from f_op->mmap() (e.g. caching attributes). To
prevent this, the check made vma_wants_writenotify() return false for
those cases.

As the commit message says, the check is no longer required since
64e455079e1b, because vma_set_page_prot() now applies pgprot_modify()
beforehand, which: 1. preserves the caching bits, and 2. makes the check
always pass for that caller.

The patch fixes the other callers, where vm_page_prot doesn't match the
VMA flags (because writenotify cleared the write bit or because
mprotect() has not updated it yet). The check mistakes these for a
driver change, preventing MM_CP_TRY_CHANGE_WRITABLE from being set.
