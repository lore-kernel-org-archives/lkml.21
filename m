Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366670;
	b=lsEdL9x5PkdRIvsR2LHvcgSINonR8b7Zi4GykHAleXTsnSFblGxX7t+BWpjfaGiT72bV
	 0BD5Q8a28JZhYI87vbw0DaSxidyzkP2BwKpTvCpw0y8VQMw1FNl0WpuQBCdieg7d0cD/z
	 wyRdmvm2bIbZbobbfaJmaLzct4B92JiIvtzknhf6soyFiF1jgq3BB8X43Vhd6eHYG838G
	 f0c79VXNFSFe+IVF96tASjujWKL/VtlQ5SPa6ODN+1ioKu8blWz7dgYBZgL6SFiXZg1Ou
	 gW0Ww+erTckY7uQrPwwMWM3oG8D4TyO0NLFcjA/JY6Xcchk959w6PgiJYtlSqIEjIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366670;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fQHShunakhpSuRWnsxGHgdKDQNOHDHx59QQ67KCXaEE=;
	b=JXdkeywoGCytTWH589fl/2+pjSwidlhIGHk4oLadPEyoMEYubt8RYNWMzHZbzaOo3gIB
	 AfsK8EGy3SmgQJNCdgzqrwmr7LBo2qbicoNVV/P44C9eGKgp/WhIaH5CK4Jw9I0Bv6NdS
	 T8+iiVxEoa4wYbvKccDAuxhncRzlqtRVgNtpMLemvDRm8UM/7kzO1N+LKFZBkGsymqtz3
	 Re0S3gdir/T1X7p6b/W5giVzW5r2uUjFLBLATMaBS7OTdqKYqvxpBp4mKD/NIJffOl10Q
	 5LAIfC97DVqokw0eKl8uj8GangySi2rVpOcXeIHSzjDllcMjndI50eOssCE5ix3dhPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwVey3ZQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C507606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwVey3ZQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5101F00939
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366670;
	bh=fQHShunakhpSuRWnsxGHgdKDQNOHDHx59QQ67KCXaEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IwVey3ZQyI5yZrMUXb66liB3ibVjaCLfcAcY9/jnd4VnaDByIYYLPMOI7mFQPtClb
	 5Hz4ivnwgDAEJPz4//O1iL87JcAua0EAOoWoZJyoMiZBAZHu3w5UHiszKhhpzZxMFX
	 GIHeN/UviHR5jwHkJ+Rs6AqYmkjqhn/AKLGdfdbYChJlB+0JgegMddbeF+oEyjkkoY
	 UbDTCeKPoDE3N6ehI8iP5npdz58pVr9ZrRsz4T3rwrDKU5B26eI1nXkU20LwOF/rZI
	 32vT7TtLjCnBLcmuB7Ah8EarE84rHg7O4Y751vW9gkd9UjLbiLaiI6q+VbCGSuUkE8
	 6CDtkYyuJ8Ztg==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso856397a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:44:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFA4DRWbff24lQLJp1lej4XDGW2VqZ0xTlbxw5G7ZWJbCHRYhXMnUMSeBS7myYPI6erkeeciac+cY0B7m8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xmbYKOVcVOAJv/e2msGLjK0KAgK16I0vEuDN/ZLuYlWrt4zMn
	sc/dZdaWvkWQKPGfN3DeHLWLk6CpptXrg6foM4e2rmWcUXx48IbYx7AfogBU4Ug7xluLlkvsVHy
	C4/oeuSUsL/E/88tT4gd3p5bxOvI7qFk=
X-Received: by 2002:a05:6402:ea9:b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6bcc125d7e5mr678132a12.31.1796366668130; Thu, 03 Dec 2026
 22:44:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 4 Dec 2026 14:44:16 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Gm-Features: Aa3M54pf2O-3uzoF9Wjy-wDBfdA0cNtFZtyGUb1z5Q0z6-5Ym2GHGbaQyAe5d1Q
Message-ID: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Ingo Molnar <mingo@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Mike,

On Thu, Nov 26, 2026 at 7:19=E2=80=AFPM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> LoongArch selects ARCH_HAS_SET_DIRECT_MAP and implements set_direct_map*(=
)
> APIs to allow coexistence of hibernation with KFENCE, see
> commit f04de6d8f252 ("LoongArch: Add ARCH_HAS_SET_DIRECT_MAP support").
>
> However, LoongArch does not have page tables for its direct map to begin
> with. It maps the physical memory with a hardware window, so there is no
> way to change the permissions of an individual page there.
>
> Protection of KFENCE pages is handled outside the direct map: they are
> mapped in the dedicated address space area and their virtual address is
> explicitly set with set_page_address() to keep page_address() working for
> those pages.
>
> Selecting ARCH_HAS_SET_DIRECT_MAP enables secretmem on LoongArch, althoug=
h
> without the actual ability to modify the direct map, secretmem becomes a
> limited memfd and does not provide the security it promises.
>
> After the rework of the temporary mappings in the hibernation code [1],
> there is no need for LoongArch to pretend it supports direct map
> operations.
>
> Remove the set_direct_map*() implementation and stop enabling
> ARCH_HAS_SET_DIRECT_MAP.
I want to keep it.

Yes, for now LoongArch does not have page tables for its direct map.
The major reason is PALEN and VALEN are both 48, which means the
virtual address space cannot cover all physical memory in its direct
map and have a vmalloc space at the same time (unless enable HIGHMEM
for 64bit, but that is a disaster).

Things will change, new generations of our processor will support VA52
or VA56, then we can move the direct map to the page table mapped
area.

Current set_direct_map_* API needn't change, in future the direct map
will be above vm_map_base.


Huacai

>
> Removing support for ARCH_HAS_SET_DIRECT_MAP effectively disables
> secretmem, and memfd_secret() returns -ENOSYS on LoongArch.
>
> [1] https://lore.kernel.org/all/20260917-hibernation-v1-4-7f7dfae3dbe0@ke=
rnel.org
>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/loongarch/Kconfig                  |  1 -
>  arch/loongarch/include/asm/set_memory.h |  4 ---
>  arch/loongarch/mm/pageattr.c            | 60 ---------------------------=
------
>  3 files changed, 65 deletions(-)
>
> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
> index b5ed4881d3c0..bad699e2847f 100644
> --- a/arch/loongarch/Kconfig
> +++ b/arch/loongarch/Kconfig
> @@ -27,7 +27,6 @@ config LOONGARCH
>         select ARCH_HAS_PREEMPT_LAZY
>         select ARCH_HAS_PTE_SPECIAL if 64BIT
>         select ARCH_HAS_SET_MEMORY
> -       select ARCH_HAS_SET_DIRECT_MAP
>         select ARCH_HAS_TICK_BROADCAST if GENERIC_CLOCKEVENTS_BROADCAST
>         select ARCH_HAS_UBSAN
>         select ARCH_HAS_VDSO_ARCH_DATA
> diff --git a/arch/loongarch/include/asm/set_memory.h b/arch/loongarch/inc=
lude/asm/set_memory.h
> index 4bb01172fbc2..64c7f942e8ec 100644
> --- a/arch/loongarch/include/asm/set_memory.h
> +++ b/arch/loongarch/include/asm/set_memory.h
> @@ -14,8 +14,4 @@ int set_memory_nx(unsigned long addr, int numpages);
>  int set_memory_ro(unsigned long addr, int numpages);
>  int set_memory_rw(unsigned long addr, int numpages);
>
> -bool kernel_page_present(struct page *page);
> -int set_direct_map_default_noflush(struct page *page, unsigned int nr);
> -int set_direct_map_invalid_noflush(struct page *page, unsigned int nr);
> -
>  #endif /* _ASM_LOONGARCH_SET_MEMORY_H */
> diff --git a/arch/loongarch/mm/pageattr.c b/arch/loongarch/mm/pageattr.c
> index a728db40f9e0..7283059d6e1f 100644
> --- a/arch/loongarch/mm/pageattr.c
> +++ b/arch/loongarch/mm/pageattr.c
> @@ -156,63 +156,3 @@ int set_memory_rw(unsigned long addr, int numpages)
>
>         return __set_memory(addr, numpages, __pgprot(_PAGE_WRITE | _PAGE_=
DIRTY), __pgprot(0));
>  }
> -
> -bool kernel_page_present(struct page *page)
> -{
> -       pgd_t *pgd;
> -       p4d_t *p4d;
> -       pud_t *pud;
> -       pmd_t *pmd;
> -       pte_t *pte;
> -       unsigned long addr =3D (unsigned long)page_address(page);
> -
> -       if (addr < vm_map_base)
> -               return true;
> -
> -       pgd =3D pgd_offset_k(addr);
> -       if (pgd_none(pgdp_get(pgd)))
> -               return false;
> -       if (pgd_leaf(pgdp_get(pgd)))
> -               return true;
> -
> -       p4d =3D p4d_offset(pgd, addr);
> -       if (p4d_none(p4dp_get(p4d)))
> -               return false;
> -       if (p4d_leaf(p4dp_get(p4d)))
> -               return true;
> -
> -       pud =3D pud_offset(p4d, addr);
> -       if (pud_none(pudp_get(pud)))
> -               return false;
> -       if (pud_leaf(pudp_get(pud)))
> -               return true;
> -
> -       pmd =3D pmd_offset(pud, addr);
> -       if (pmd_none(pmdp_get(pmd)))
> -               return false;
> -       if (pmd_leaf(pmdp_get(pmd)))
> -               return true;
> -
> -       pte =3D pte_offset_kernel(pmd, addr);
> -       return pte_present(ptep_get(pte));
> -}
> -
> -int set_direct_map_default_noflush(struct page *page, unsigned int nr)
> -{
> -       unsigned long addr =3D (unsigned long)page_address(page);
> -
> -       if (addr < vm_map_base)
> -               return 0;
> -
> -       return __set_memory(addr, nr, PAGE_KERNEL, __pgprot(0));
> -}
> -
> -int set_direct_map_invalid_noflush(struct page *page, unsigned int nr)
> -{
> -       unsigned long addr =3D (unsigned long)page_address(page);
> -
> -       if (addr < vm_map_base)
> -               return 0;
> -
> -       return __set_memory(addr, nr, __pgprot(0), __pgprot(_PAGE_PRESENT=
 | _PAGE_VALID));
> -}
>
> --
> 2.53.0
>
