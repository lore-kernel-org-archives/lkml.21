Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416944;
	b=Dlljt9kDQjxNIiXRNWj8cWuWNZQlhj2e8uu0C/jdm2rBAZYl0NGXIKa7f8ISifWoV3dJ
	 9moTkBe0U0qTW9vIRfPEtcEoRunG70obIibxrsb85emk7d73H8U75We+Q0DvZEKUiINGX
	 dKQXjX4qi4JO82wTSj/+bBBaQVOlFoug389w6pK96RW+7MMYFLPuxqGlOb+FiEKosaAXE
	 sZEYEtHjAk6TG2bJk/KMOPBxrWtdl4ukLZ4n6KIxemem9rgAtNBnSVkLx5mNHeY3h0F5O
	 VfShx9jdEXKj1oHZu+mjtp02B2c8PFWsHfioLJfSzmOEpO7Ei/jIwCrsYztHQD+BflA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
	b=Ob1p4rASRLpbHLzdZMOgRLETYcwXM81UNwefxx205u1kHlTZohWOR8Jogx+SBATgXHL/
	 uu89DgE5saZQdA3gZ4i/pKlVTV6yuSzNm61Z407Ietbvs0x8NtGnLieq+YrJJic1Nxhht
	 OXRZWNuOdW3STHxgi6KCM6Vs+0/yVq618LwAs68LOoGnhwv9Jgzsqv/i65yXufMOkO5jW
	 eaqux/uK3smkLTjeycUbiBo9/nxF2nhErJhbmDz4AVNJJaFe/DdELmTDzejE3VvhF1oVi
	 ynU/MdL4QNnQSHLtKj38fvB6KzdfvtTMB1ptBA39oTTzreaI/bXe4OwdA/bB2T6cq5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EePpmnaD;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57C8606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EePpmnaD
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so10075225e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796416942; x=1797021742; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=EePpmnaDLFQ95/vu3d2Bbtes50u/RbH8Ucht0Rlmc04x4EKrfoyaZSGMkzvtMC9w39
         i9cnnyZCtPdTKzshBle//qrIRvqNtR06cm4ndk7jikDoGDIzrzJcryc0A2b4VNJ8EyrZ
         IENgOzPJwhus+rrCg+jX4qp8qcvYoFJ/CGK66EQVj22Vx9FgNe6PshmD0tIe6j6u6/Ud
         nWaBtpZ+xQHrG38Ca9aqw6PupO3aLUFO0lj5Hkuw6r0xVHcY4Sk7fimrh9iewBuWdBHa
         T7SYFp1lhl2UySmE6twILQxM726K36ixMFy5HivOTleEH4jVvHf2WfpJaFLBI9SIyprg
         BSAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416942; x=1797021742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJ3y4sZBNMK953EnD3r2gchFL14yy9/qdMM63ShMHpg=;
        b=Zhn6VGzxFA4w3hzQOwE6p0cNhrR1gTb05S09fSVfkhjgZC46aBN/su8zEaYuJvFmlu
         Muh0tLNtjUU0c7oKOROt86hylkyhn30xvX3LHjomK4EiwDItukq/FvheCZG0R2uo5Jo5
         E1H9nE9RIlbc+892pqxCj+eFvihri5EAwFJimuadZG/GSDUK8xOvPW5DFgb9I4+rlNiL
         fB+iK/JbY/HmjKcjyBA30b11U1SJ5W4HZ/mFYNJAajfdPtDERpopjdijM8tOMOHQGgkp
         34nt3rmPJCOSPmtmFGs/PJ2UOmGkEy6uGoayMZdtwbshfFQcy4Hdem0FmFh2aLIJwQgh
         MVEg==
X-Forwarded-Encrypted: i=1; AL+hErHbyHDje8uKancgBYRdTUz3jFc5B6P22oJDUWTB1ynuMNBaogFKOcziKIU0uC1KMYLP2F6KjdsMhFL5x4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I8kaz3uGOR3/BPWy28uY2JBLFBIkgu+cgLpQYnE0i/sjfI2ZQ
	WbIv7VA6Cn5OuiXn8K+NHfXWoa4SkKiu9H3/Bo/qSWAJJqRGBMFG1LUtJZCKuO/9Bw==
X-Gm-Gg: AZFdTZfmrMiAg2c51ZzNujge+JZk1k9HSTKo5iDMph0j7+IpEcoKFWDHMzlQ1pRcpM4
	OrXDwc+k+hzZLltaZM2ecxOMVJeV8uQIJloYDRCq2Ah0ITC6ZNTf1cjiwlVCEdg+7UxEWwR75RE
	xyqjooBTud7zOcFa8OuTGhJ3GIbSPZVB1im6xqRdk+uv9rqwV3cqBM9OSer/jm4+1Dfj7Fb7Kdt
	kV+k0yq+LT5GeqHnKkDuSbS/eyjtfmA+twjniyCE+L7DZHv0bvAdAaE3bIgU6SbCaZD1g00vT2z
	0Cg5XRn0EPYJ93taC6vG3CdhHtz6KAgk+dTVb/yHnOOTh1E1JoWtMtNqWPUinY9vLSDKTq9bylt
	RFtJrY0dGlH0vrpGaEqPPEintibXmOj+XnpHNylkfoL3ChArEmqZnp0M0E4ZtAxWuWSm/ixLTwn
	O4smaunLPQPP6buM+lGbhHQdjmIjr8UPMEJaZKWJWA6QLRvcbDzDMxBeHGiRvH0Mo4lYDhsTK2L
	3D7GeZz7zfb3odNORvja+EDa2jnAZPLZLlbhqo7Npn88vtg3qrVSGlxDf41U9FIGgKcVnYHr3K+
	Rumvs6tTMTSlDisUYT7Iz8LiuoWqRuICJp0g/FiwuWulDeDUOwVZH3/yaAuzWdEmxDUjhfi1peZ
	Qx2GgRfiXMENuBvgGdyeQntpHmdFtXfZ27dXZwm1+aQ==
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr40644145e9.19.1796416941734;
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm7545224f8f.10.2026.12.04.12.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:42:21 -0800 (PST)
Date: Fri, 4 Dec 2026 20:42:17 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>, mark.rutland@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sumit.garg@kernel.org,
	sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org,
	david@kernel.org, danielmentz@google.com,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <axMlqcGkay7HC2vf@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e9dff2e8-90fb-4233-b917-1e08e453c0ac@arm.com>

On Wed, Dec 02, 2026 at 03:47:52PM +0000, Robin Murphy wrote:
> On 11/11/2026 11:07 am, Vincent Donnefort wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> > 
> > Ideally, lent memory would be "no-map" but that would mean giving up
> > MiBs of useful memory, so let's try to do better with the help of a CMA
> > pool.
> > 
> > On arm64, modifying the direct map at runtime is generally restricted
> > because the linear map defaults to block mapping and splitting blocks at
> > runtime may trigger fatal page fault, unless the CPU implements BBML3
> > or the entire direct map was mapped at page granularity from boot.
> > Forcing last-level mappings system-wide incurs a severe penalty we want
> > to avoid. Instead, this series introduces targeted last-level mappings
> > for designated memory regions, along with a generic "lendable-dma-pool"
> > CMA driver to manage unmapping and remapping on lend/reclaim transitions:
> 
> This has a lot of conceptual overlap with the ongoing CoCo work here:
> 
> https://lore.kernel.org/r/20261202095446.2029567-1-aneesh.kumar@kernel.org
> 
> Delegating memory to a Secure TEE should be the exact same thing as
> delegating memory to a CCA guest in terms of kernel housekeeping - a page
> goes into a different PAS and we can (and must) no longer touch it, that's
> that. Shared memory is actually in the same boat too, it's just "delegated"
> from a guest back to the host, and while the guest does still touch the
> memory in this case, it's still a change of PAS (from Realm back to NS) with
> a potentially similar degree of linear map manipulation.

The way the isolation is enforced changes what the kernel has to do. On a CCA
host, delegation is internal to KVM and doesn't unmap the linear map at all. So
there's no abstraction to reuse.

That series from Aneesh is strictly guest side, and is about sharing memory
(contrary to lending the memory). And just like CCA on the host, it does leave
the memory mapped into the linear map. I do not see any abstraction that
could be reused either.

However, the MEMBLOCK_PTEMAP introduced in this series could benefit CCA guests
by having a fixed-size pool known to contain last-level mappings while keeping
the rest of the linear map with block mappings.

> 
> I appreciate that there are still differences, like some TEEs only being
> prepared to share specific fixed ranges of memory, that justify some new DT
> bindings and/or other specific discovery mechanisms, but beyond that can we
> please try to converge on a single common abstraction of memory state,
> rather than have multiple different implementations of the same thing? Not
> to mention the potential for conflicts - what happens if a CCA guest wants
> to interact directly with a TEE and tries to delegate a Realm IPA through
> this standalone dma-pool mechanism?

the lendable-dma-pool doesn't delegate, it only lets the caller zap and restore
the stage-1 direct map. The caller transport driver owns the actual delegation
protocal.

The guest would need to unmap that memory from its linear map.

Do CCA guests support FF-A anyway? If it does, it would simply have to call the
dma_zap_direct_map() before lending the memory (doesn't even need a pool, since
can_set_direct_map() is already true for those guests).

-- 
Vincent

> 
> To me this still looks suspiciously like all the previous vendor-specific
> "secure heap" proposals in a trenchcoat...
> 
> Thanks,
> Robin.
> 
> > 
> > 1. memblock:
> >     - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.
> > 
> > 2. dma-mapping:
> >     - Introduce the "lendable-dma-pool" CMA reserved-memory driver, along with
> >       generic dma_zap_direct_map() and dma_restore_direct_map() APIs to unmap
> >       pages from the direct map and restore them.
> > 
> > 3. arm64 direct map support:
> >     - Implement the "lendable-dma-pool" hooks.
> > 
> > 4. OP-TEE support:
> >     - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
> >       dma_zap_direct_map() and dma_restore_direct_map().
> > 
> > Testing:
> > ========
> > 
> > Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
> > under both SMC and FF-A transports [2]
> > 
> > static void dump_direct_map(const char *label)
> > {
> > 	printf("\n=== %s ===\n", label);
> > 	fflush(stdout);
> > 	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
> > 	fflush(stdout);
> > }
> > 
> > int main(int argc, char *argv[])
> > {
> > 	int heap_fd;
> > 	int dmabuf_fd;
> > 	struct dma_heap_allocation_data data = { 0 };
> > 	size_t size = 1024 * 1024; /* 1MB */
> > 
> > 	if (argc > 1)
> > 		size = strtoul(argv[1], NULL, 0);
> > 
> > 	dump_direct_map("BEFORE ALLOCATION");
> > 
> > 	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
> > 	if (heap_fd < 0) {
> > 		perror("open /dev/dma_heap/protected,secure-video");
> > 		return 1;
> > 	}
> > 
> > 	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
> > 	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);
> > 
> > 	data.len = size;
> > 	data.fd_flags = O_RDWR | O_CLOEXEC;
> > 	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
> > 		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
> > 		close(heap_fd);
> > 		return 1;
> > 	}
> > 
> > 	dmabuf_fd = data.fd;
> > 	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);
> > 
> > 	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");
> > 
> > 	printf("\nReleasing dmabuf_fd...\n");
> > 	close(dmabuf_fd);
> > 	close(heap_fd);
> > 
> > 	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");
> > 
> > 	return 0;
> > }
> > 
> > [1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
> > [2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8
> > 
> > Changelog:
> > 
> > v3:
> >    - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
> >      "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
> >    - move conflict check to flag-setting time in memblock_setclr_flag()
> >      (Mike)
> >    - Rebase onto v7.4-rc1.
> > 
> > v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
> >    - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
> >    - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
> >    - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
> >    - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
> >    - dt-bindings: Document arm,ffa-lend-pool (Rob)
> >    - Rework the Optee support with a separate ffa_lend_pool.c file.
> >    - use walk_kernel_page_table_range_lockless() for
> >      can_set_direct_map_range() to fix folded page table (Sashiko)
> >    - Add missing TLB flush in ffa_prepare_lend()
> >    - Disable hibernation
> >    - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)
> > 
> > v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)
> > 
> > Vincent Donnefort (8):
> >    memblock: Introduce MEMBLOCK_PTEMAP
> >    arm64: Add support for MEMBLOCK_PTEMAP
> >    dma-contiguous: Expose rmem_cma_ops
> >    dt-bindings: reserved-memory: Add lendable-dma-pool
> >    dma-mapping: Introduce lendable-dma-pool
> >    arm64: Introduce direct_map_is_ptemap()
> >    arm64: Add support for lendable-dma-pool
> >    optee: Add support for lendable-dma-pool
> > 
> >   .../reserved-memory/lendable-dma-pool.yaml    |  58 +++++
> >   arch/arm64/Kconfig                            |   1 +
> >   arch/arm64/include/asm/set_memory.h           |   6 +
> >   arch/arm64/mm/dma-mapping.c                   |  71 +++++
> >   arch/arm64/mm/mmu.c                           |  22 +-
> >   arch/arm64/mm/pageattr.c                      | 121 ++++++++-
> >   drivers/tee/optee/protmem.c                   |  48 +++-
> >   include/linux/dma-map-ops.h                   |   9 +
> >   include/linux/dma-mapping.h                   |  16 ++
> >   include/linux/memblock.h                      |   9 +
> >   kernel/dma/Kconfig                            |   3 +
> >   kernel/dma/Makefile                           |   1 +
> >   kernel/dma/contiguous.c                       |   4 +-
> >   kernel/dma/contiguous.h                       |  10 +
> >   kernel/dma/lendable.c                         | 243 ++++++++++++++++++
> >   mm/memblock.c                                 |  39 ++-
> >   16 files changed, 630 insertions(+), 31 deletions(-)
> >   create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
> >   create mode 100644 kernel/dma/contiguous.h
> >   create mode 100644 kernel/dma/lendable.c
> > 
> > 
> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 
