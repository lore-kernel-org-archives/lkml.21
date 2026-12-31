Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706161;
	b=Q/YROUvLdYHN2d7+7mpqDITyeeTTcBmRMxq8TSREvpKOJOnYtUrEW6HytyoxXEXWGIns
	 MIeWGRK8HhI/rv/nB8Kl0hRuhRM9ALMuL3YMYJRtXmGfqklV9j9G3zw9shmxI09Zos/6g
	 XSHiYa6wAUSbM1IHnYQ3dzgTPRx6X2vMQalu28KOiy9k5NaAkvB4IL34lI45a79SOa/8k
	 LhRLGTxDomZQZLcNNPy/WbFsz12OwfmMYjPtpRZ6TZHBtpbPfgKhve0ND6OKx5EAfu0NA
	 SxEkTPph3wjToP3E6jixn8LteD3PuBZmEBB2/S2z3ha3AyHV2R9RLhSCnAt2+0SYmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706161;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9c/5OFIf7yszNvnu11PG7teMxHFszST95ZZHdQD4WCM=;
	b=sd6FtsvDZx/IlwMSROVCuH4FMyEIIKlWif/Z+uXCPO0DzVc5WF1uxQuLTcUzVNpoSYU4
	 PQx3ZmTlaw/S6uiknMDXbU4cefzQDMS0z8n3B0neVRIQHP2ncvF/YAv9z3teMvYbkKGaR
	 C3s96LpOTRA7O+rEZqbld1wY+ihlnpZjgP7rOb1GklSBW+DxKkvVaLN4Ti+fPqWzo1wC+
	 t6l9DxdqZHsdQ0/O0VsyXsu3pDlErRI/Wf19a47/v8XsnF3xO3EJ7CYf5BJq71xdtf4A2
	 GbTL8pjAoIp7BeTqtoozQF9O44zPdOG81qr1INK+/vYBOwcYJ5ZKYvqhWIZqvgIUnTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPPegeiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB30606A683;
	Thu, 31 Dec 2026 08:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPPegeiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3354B1F000DB;
	Thu, 31 Dec 2026 08:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706160;
	bh=9c/5OFIf7yszNvnu11PG7teMxHFszST95ZZHdQD4WCM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EPPegeiLwO73Vr/BYxAiVrExFhz+zzqg33HdtaK3fCUZf3g2NPHDh1JziJuPHpRUq
	 suyzr725jI7JdQozAl4Mod8V6sxuF1sMVNydC1rNWyvJ/WmJ/FZoLBqQbmOhBf8SMf
	 bSWdL/bzouh57qHpStnseYspoKr3cK3poVX28L7MIqgGEuevGwW1pp8WZ8o77cchs6
	 DftRIleQ0a7GSf1gQ8s4aAWL3020wp9N+afJjFa6bgMum4Rw5eclIiiw0LqRDOkFKA
	 npamzZMS2Wda0taVepMzvzYTGSxBcucLC97Uo5XK9/dvU67R9ixGU2nedixHYYT57e
	 VUJWMoVDhz2gQ==
Subject: Re: [PATCH net] page_pool: fix wrong KMSAN warning for new pages
From: netdev-bot+sashiko@kernel.org
To: kanishk25249@iiitd.ac.in
Cc: kuba@kernel.org, pabeni@redhat.com, davem@davemloft.net,
 edumazet@kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 willemb@google.com, horms@kernel.org, almasrymina@google.com,
 glider@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com,
 syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com
Date: Thu, 31 Dec 2026 08:35:59 +0000
Message-ID: <179870615976.2435140.11161061195093685950@kernel.org>
In-Reply-To: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
References: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] page_pool: kmsan_unpoison_memory() masks DMA_BIDIRECTIONAL
  uninit leak
- [Low] The Fixes: tag names c153da399354 ("netdevsim: support devmem RX
  and TX bindings", Oct 2026), but the behaviour being fixed is in…
- [Low] In page_pool_dma_map() (net/core/page_pool.c), the patch inserts
  the KMSAN comment and the kmsan_unpoison_memory() call between the…
- [Low] The new comment in page_pool_dma_map()
  (net/core/page_pool.c:558), "New pages are blank on purpose: the…
- [Low] page_pool: redundant KMSAN unpoison for DMA_FROM_DEVICE in
  page_pool_dma_map()
- [Low] page_pool: unconditional page_address() call in
  page_pool_dma_map()

--

page_pool: fix wrong KMSAN warning for new pages

This commit calls kmsan_unpoison_memory() on newly allocated pages in
page_pool_dma_map() before they are passed to dma_map_page_attrs(). This
avoids a KMSAN warning for DMA_BIDIRECTIONAL page pools, where the
uninitialized contents are checked at map time.

Closes: https://syzkaller.appspot.com/bug?extid=0be490756ab5ac6cbbb2

> Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")

[Severity: Low]
Is this the right commit for the Fixes: tag? The behavior being fixed looks
generic to page_pool and older than the netdevsim change.

The warning comes from the DMA_BIDIRECTIONAL case in
mm/kmsan/hooks.c:kmsan_handle_dma_page(), which checks the memory before
unpoisoning it:

	case DMA_BIDIRECTIONAL:
		kmsan_internal_check_memory((void *)addr, size,
					    /*user_addr*/ NULL, REASON_ANY);

That check was added by 7ade4f10779c ("dma: kmsan: unpoison DMA mappings")
in 2022.

Any driver using PP_FLAG_DMA_MAP with DMA_BIDIRECTIONAL on a KMSAN kernel
appears able to reach it through page_pool_dma_map(). One example is
drivers/net/vmxnet3/vmxnet3_drv.c:vmxnet3_create_pp() with an XDP program
attached:

	.dma_dir = xdp_prog ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE,

In c153da399354, the netdevsim pool was already DMA_BIDIRECTIONAL. That
commit only added PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV, which made the
existing check reachable from netdevsim.

Could the tag name the commit that introduced the KMSAN check, or could the
changelog say that the problem is generic to page_pool?

> diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> index 1d97e1028c6e4..8827a4ca63170 100644
> --- a/net/core/page_pool.c
> +++ b/net/core/page_pool.c

[ ... ]

> @@ -553,6 +554,11 @@ static bool page_pool_dma_map(struct page_pool *pool, netmem_ref netmem, gfp_t g
>  	 * into page private data (i.e 32bit cpu with 64bit DMA caps)
>  	 * This mapping is kept for lifetime of page, until leaving pool.
>  	 */
> +
> +	/* New pages are blank on purpose: the device fills them later. */

[Severity: Medium]
Is this KMSAN warning really wrong? The page contents look like they can
reach the device, so this seems to hide the report rather than address
what it points at.

__page_pool_alloc_page_order() and __page_pool_alloc_netmems_slow()
don't add __GFP_ZERO, so unless init_on_alloc or init_on_free is enabled
the pages can hold stale kernel or user data. For a DMA_BIDIRECTIONAL
pool that data is then exposed in page_pool_dma_map():

  - With an IOMMU, dma_info_to_prot() in drivers/iommu/dma-iommu.c
    returns IOMMU_READ | IOMMU_WRITE, so the device can read the page
    while it is mapped. This includes untrusted devices.

  - With swiotlb, swiotlb_tbl_map_single() copies the page into the
    bounce buffer at map time, even with DMA_ATTR_SKIP_CPU_SYNC.
    page_pool_dma_sync_for_device() can then copy up to pool->p.max_len
    bytes again through __swiotlb_sync_single_for_device(). In a
    confidential guest that buffer is shared with the host.

The exposure itself predates this patch, and kmsan_handle_dma_page()
already unpoisons the memory after its check, so KMSAN coverage after
mapping doesn't change. But the map-time check is what reports the
problem, and this call silences it for every DMA_BIDIRECTIONAL page_pool
user, not only netdevsim.

Is this exposure considered acceptable for page_pool? If so, could the
changelog say that and explain why, instead of saying the contents are
not being sent to the device? If not, would it be better to zero new
pages for DMA_BIDIRECTIONAL pools, or to use DMA_FROM_DEVICE in pools
that never transmit from these pages?

[Severity: Low]
This isn't a functional problem, but is this comment in page_pool_dma_map()
(net/core/page_pool.c) accurate?

The pages are uninitialized rather than blank. __page_pool_alloc_page_order()
and __page_pool_alloc_netmems_slow() allocate with the caller's gfp and don't
add __GFP_ZERO, so the pages may hold stale data.

The device also doesn't necessarily fill them. In the netdevsim pp_hold test,
nsim_pp_hold_write() only allocates, holds and returns the page.
page_pool_init() also documents that these pages can be used for sending:

	/* DMA direction is either DMA_FROM_DEVICE or DMA_BIDIRECTIONAL.
	 * DMA_BIDIRECTIONAL is for allowing page used for DMA sending,
	 * which is the XDP_TX use-case.
	 */

The comment also doesn't mention why the call is needed, which is the KMSAN
check done at map time for DMA_BIDIRECTIONAL. For DMA_FROM_DEVICE, the only
other direction page_pool accepts, kmsan_handle_dma_page() already unpoisons
without checking.

Could the comment say that the contents are uninitialized, that nothing
meaningful is being sent at map time, and that the unpoison avoids the
DMA_BIDIRECTIONAL map-time check?

> +	kmsan_unpoison_memory(page_address(netmem_to_page(netmem)),
> +			      PAGE_SIZE << pool->p.order);
> +
>  	dma = dma_map_page_attrs(pool->p.dev, netmem_to_page(netmem), 0,

[Severity: Low]
This isn't a bug, but does this add work to page_pool_dma_map() when
CONFIG_KMSAN is disabled?

The !CONFIG_KMSAN stub of kmsan_unpoison_memory() in
include/linux/kmsan-checks.h is an empty static inline function, not a
macro, so its arguments are still evaluated.

On 32-bit CONFIG_HIGHMEM kernels that use HASHED_PAGE_VIRTUAL,
page_address() is an out-of-line function in mm/highmem.c. The compiler
can't drop that call even though the result is unused, so each newly
mapped page pays for it on architectures that don't support KMSAN at
all.

netmem_to_page() also contains a WARN_ON_ONCE(), and it is now expanded
twice in this function, once here and once for dma_map_page_attrs().

The cost is small next to the page allocation and the DMA mapping, but
it looks easy to avoid. Could the function do the conversion once, with
something like struct page *page = netmem_to_page(netmem), use that for
both calls, and put the unpoison under IS_ENABLED(CONFIG_KMSAN)?

[Severity: Low]
This isn't a functional problem, but does this call need to run for
DMA_FROM_DEVICE pools?

page_pool_init() accepts both DMA_FROM_DEVICE and DMA_BIDIRECTIONAL with
PP_FLAG_DMA_MAP, and page_pool_dma_map() now unpoisons the pages in both
cases. For DMA_FROM_DEVICE, kmsan_handle_dma_page() never checks the
memory and only unpoisons it:

	case DMA_FROM_DEVICE:
		kmsan_internal_unpoison_memory((void *)addr, size,
					       /*checked*/ false);
		break;

So there is no warning to avoid in that direction, and
kmsan_internal_set_shadow_origin() ends up writing the shadow and origin
metadata twice for the whole PAGE_SIZE << pool->p.order range on each
new allocation. This only costs time on CONFIG_KMSAN kernels, but
DMA_FROM_DEVICE is the usual direction for RX-only pools.

The changelog only describes a DMA_BIDIRECTIONAL problem. Could the call
be made conditional on pool->p.dma_dir == DMA_BIDIRECTIONAL? That would
also make it clearer in the code why the unpoison is there.

[Severity: Low]
This isn't a bug, but could the KMSAN block go above the existing "Setup DMA
mapping: ..." comment in page_pool_dma_map() (net/core/page_pool.c)?

That comment describes the dma_map_page_attrs() call and used to sit directly
above it. With this change it is followed by a blank line, a second unrelated
comment and the kmsan_unpoison_memory() call, and the mapping call no longer
has a comment next to it.

>  				 (PAGE_SIZE << pool->p.order), pool->p.dma_dir,
>  				 DMA_ATTR_SKIP_CPU_SYNC |

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228083532.666909-1-kanishk25249%40iiitd.ac.in
