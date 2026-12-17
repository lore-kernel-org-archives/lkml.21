Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515570;
	b=iWinPYz8zwY6GwzpAPXF1l8BPJlhF4GIpVNMYIiylGrkQb/QHTVOJau3Th+86BDcvDUU
	 p68e3WsJlxE+68eGQsLCFghEwE93jrjF/6it0TARNPehKXxJdfASLUrWB6C1+VOn0H4AN
	 m8J/PyJ5BzL2F2yRH/CPpqISyP3vtQfpOECdRAiqgIAZKM37GI+Eu4JnXFLzlzKIJ1RPd
	 7fMfmg5rhmUsDC6Rxp7zoV81p3QTrqrGZ0gPDWaQ4vX2PPzr36iTGhcw2GZcyBwGBrWBD
	 S/Qzg7HygIxSnxFRmMlh7mPXmq3tj4tbNncwAFBO6Yyk2J/6n9w4uW/5e1Dhl6aJGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
	b=kqrqgNcYeL9PF9/9GruSRO5d40zDt0IzcMbDoxIMLA7yHWPUnbTMnUvhSCsQfgkF0PFG
	 eFlGKgitY3gn9bqVtUgHqTCYzzx84WpV0h3BKh25ptHrliLwKCkrdxNiy8rwpKKVWGZCk
	 +fvlihA0EycpFS9SkD5LDMh2ghuI4kRrn1eigb48dat0/FRFikab8MzpDU/ERUj69jv9N
	 b9H1Is45D/8Ls2BVq/Z2uUtq9zbRi5WcUXDh2FEAdfOexMEqdarWiO7muygVAHMrbsOZP
	 x2CfVffoHRtU0vRu/w4VsY5GZDc9kXssupsQTAebmA+2bL5DgGTKgLhJ0cJioONRtTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXMOlxzQ;
	arc=none smtp.remote-ip=209.85.208.69
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D4A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXMOlxzQ
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6c368d49aebso800228a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515568; x=1798120368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
        b=RXMOlxzQ+X8wcMNyBOp9ALk3A6eedMe7sQE1/FncpW3AN/84Mw+RzJiM2h1AvdNT1i
         1v0pFsJoGRmVmSCzzQf7IXo4+9l6TpoRpndTenJQtPAFnNJO832U+FxpvSQr04zHsJn+
         yiJW4AC0PjR4bYOkspwj+rlyd4DSJbbZR4h/pK+WRfMFrRGruxnN5go/+EAo2nGNPxiu
         qYOmn3Xec7aHTXjTRcGYCFrVWfDo4hM8XSdsUTwQTL2WWglYGbo+D7SU2g4zPno8TfRh
         sSGz3G0niBJHiUN4bvRS1P/g17x4FD7dP/J6KFfFSbpU0S9cCzBlFmgcOx0Fv3cKXb2A
         sJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515568; x=1798120368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7k4/ZnoUJO2xDlrmhPZNlGu2o6Q/T03oMYx4HekHjSg=;
        b=ORfLVrQ7mnOvR3PeBFqWfKNxoWcGZeoOplangAKV7FWJfINl9FGoTrOA6I2DALg9EQ
         X8KWbciaZ+C+ut0JBjXYxbRKLMgrr/G1KE9Jgje2Tt1yW04U5FDORnh7+O/Jw14h8g9Z
         ad5J/4+kS6zQoS7uYaE4Wu7H3uYivLXa9zAV0nYlEtnVC8e82wTRTGhLM+hGq5uUyocD
         GsjTerk0aA5f/IPSt8SluiO+jplEgvwTi+9b3ohi+1al2L6vnq+uj+1DQBAdtwJoNFVZ
         VmiRUZ7jbZIBmRygkvn/apm1sHZ5nDnw6fnYLNWj/kQJS/wtaC+qF4QrUXntGqoCG7jk
         Z/CQ==
X-Forwarded-Encrypted: i=1; AL+hErGqDoMyMa9ZLDBlc4U2KiOB5CU1yaqXQmlve4ey7L7LPewLgHtre5q9ih630m3eUv6aRuv2uDJlGhQGCVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH04SPO2flVoYWVjv9nTPWj6uwNjOpPUqlYO/F7GG+Mi6gdT7YO
	qG/Q7bTr/ifAcNCnRqb5XWk13DlMO1hcaL1wXvrTE82GB7my3e3iF1ETT0S8gILYmWipF469oA8
	W4GQV1QJBdOS1zxLeSg==
X-Received: from edcqb14-n1.prod.google.com ([2002:a05:6402:c4ce:10b0:6bd:6f34:6fbd])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d4a:b0:6bd:2ed4:d0fd with SMTP id 4fb4d7f45d1cf-6cb3576c7dcmr1181398a12.26.1797515567284;
 Thu, 17 Dec 2026 05:52:47 -0800 (PST)
Date: Thu, 17 Dec 2026 13:52:46 +0000
In-Reply-To: <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210074617.442306-1-tarunsahu@google.com> <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
Message-ID: <9huzjyl8t3o1.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
From: tarunsahu@google.com
To: Mukesh Pilaniya <mpilaniy@redhat.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Mukesh Pilaniya <mpilaniy@redhat.com> writes:

> Hi Tarun,
>
> I read the patch against linux-next; I did not run it.  The flag looks
> right for the migration target, but the comment and changelog promise a
> bit more than the patch does.
>
> On 10/12/26 1:16 pm, Tarun Sahu wrote:
>> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
>> and MIGRATE_CMA (including KHO bootmem) before preservation using
>> GFP_USER | __GFP_NOWARN.
>> 
>> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
>> migration target allocation (including order-0 folios produced after
>> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
>> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
>> left.
>> 
>> Preservation is a recoverable control-plane operation. If non-CMA memory
>> cannot be freed through direct reclaim and compaction, failing
>> preservation with -ENOMEM allows userspace to handle the failure
>> gracefully instead of killing unrelated tasks.
> I think that is true for the migration target, not for preservation as
> a whole.  memfd_luo_get_folio() fills every hole with an order-0
> shmem_get_folio(..., SGP_CACHE) allocation; under PF_MEMALLOC_PIN it is
> GFP_HIGHUSER with direct reclaim and no __GFP_RETRY_MAYFAIL, so both
> OOM paths are still reachable.
>
> The vmalloc array/realloc and the KHO metadata allocations are
> GFP_KERNEL and OOM-eligible too.  If OOM picks the caller there,
> .preserve() never returns and a memfd that another task still has open
> stays frozen (SHMEM_F_MAPPING_FROZEN).  Could the changelog be narrowed
> to the migration target, or the other sites covered too?  Skipping holes
> with SGP_NOALLOC would also remove the biggest source.

Good point. I will narrow the commit message to specifically cover the
migration target allocation in memfd_luo_migrate_folio() rather than
preservation as a whole.

Regarding hole-filling during preservation: rather than changing
existing sparse-memfd preservation behavior with SGP_NOALLOC, I agree it
would be better if hole allocations in memfd_luo_get_folio() also fail
with -ENOMEM instead of invoking the OOM killer when no memory is
available. Since memfd_luo.c already uses internal shmem helpers
via mm/internal.h, we could expose shmem_get_folio_gfp() internally
and pass __GFP_RETRY_MAYFAIL, e.g.:

diff --git a/mm/internal.h b/mm/internal.h
index ...
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1463,6 +1463,9 @@ int shmem_add_to_page_cache(struct folio *folio,
 			    pgoff_t index, void *expected, gfp_t gfp);
 int shmem_inode_acct_blocks(struct inode *inode, long pages);
 bool shmem_recalc_inode(struct inode *inode, long alloced, long swapped);
+int shmem_get_folio_gfp(struct inode *inode, pgoff_t index, loff_t write_end,
+			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
+			struct vm_fault *vmf, vm_fault_t *fault_type);

diff --git a/mm/shmem.c b/mm/shmem.c
index ...
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2689,9 +2689,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
  *
  * vmf and fault_type are only supplied by shmem_fault: otherwise they are NULL.
  */
-static int shmem_get_folio_gfp(struct inode *inode, pgoff_t index,
-		loff_t write_end, struct folio **foliop, enum sgp_type sgp,
-		gfp_t gfp, struct vm_fault *vmf, vm_fault_t *fault_type)
+int shmem_get_folio_gfp(struct inode *inode, pgoff_t index, loff_t write_end,
+			struct folio **foliop, enum sgp_type sgp, gfp_t gfp,
+			struct vm_fault *vmf, vm_fault_t *fault_type)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index ...
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -173,11 +173,13 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 static int memfd_luo_get_folio(struct inode *inode, pgoff_t index,
 			       struct folio **foliop)
 {
+	gfp_t gfp = mapping_gfp_mask(inode->i_mapping) | __GFP_RETRY_MAYFAIL;
 	int err, retries = 0;
 	struct folio *folio;
 
 	for (;;) {
-		err = shmem_get_folio(inode, index, 0, &folio, SGP_CACHE);
+		err = shmem_get_folio_gfp(inode, index, 0, &folio, SGP_CACHE,
+					  gfp, NULL, NULL);
 		if (err)
 			return err;

>
> FWIW, migrate_longterm_unpinnable_folios() in mm/gup.c uses the same
> mask, and before that commit memfd_luo went through memfd_pin_folios(),
> so this was OOM-eligible before the Fixes commit too.

I will remove the Fixes tag, Agree, It does not make sense.

>> 
>> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
>> full direct reclaim, compaction, and retries, but skips the OOM killer
>> and returns -ENOMEM to the caller.
> -ENOMEM is right, since migrate_pages() failing does return it. But the
> comment makes reclaim sound more complete than it is;
> __GFP_RETRY_MAYFAIL just retries while reclaim is making progress.
>
Okay I will reword it. I am just trying to say

"__GFP_RETRY_MAYFAIL retries direct reclaim and compaction while
progress is made, then fails with -ENOMEM when MAX retries are done with
no progress instead of invoking the OOM killer."

So will also add it in inline msg.

>> 
>> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> ---
>>  mm/memfd_luo.c | 8 ++++++--
>>  1 file changed, 6 insertions(+), 2 deletions(-)
>> 
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index b8b995f65e8c..91aa938299b8 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
>>  {
>>  	struct migration_target_control mtc = {
>>  		.nid = NUMA_NO_NODE,
>> -		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
>> -		.gfp_mask = GFP_USER | __GFP_NOWARN,
>> +		/*
>> +		 * Not movable, so the target is neither in ZONE_MOVABLE nor
>> +		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
>> +		 * instead of invoking the OOM killer.
>> +		 */
>> +		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
> For an order-0 source this holds.  For a large one,
> alloc_migration_target() swaps in GFP_TRANSHUGE, which carries
> __GFP_MOVABLE; the target stays out of ZONE_MOVABLE/CMA only because the
> memalloc_pin_save() scope in memfd_luo_preserve_folios() strips it.
> Could the comment say so?  The OOM part still holds
> (__GFP_RETRY_MAYFAIL is not in __GFP_RECLAIM), and moving the pin scope
> here would be worse: the hole allocations before it need the same scope.

Good catch. I will update the comment to note that for large folios
alloc_migration_target() ORs in GFP_TRANSHUGE (which includes
__GFP_MOVABLE), and the caller's memalloc_pin_save() scope is what keeps
the target out of ZONE_MOVABLE and CMA.

~Tarun

>>  		.reason = MR_LONGTERM_PIN,
>>  	};
>>  	LIST_HEAD(source);
>
> -- 
> Regards,
> Mukesh Pilaniya
