Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838213;
	b=VK/uaUc425kkVZ6SM58VIDer9/PmZtIjRij706u6Py3t03OJMUiK1l2ur6n64bXva+xD
	 NoR8VMTIyXZ0PDUXLKzZ8H9vtIxpE2sqgeYw0jVQ+gJiY2741fuTj1EJHe0LaWPmPPQX8
	 AsikyYem6BxKkTbXnbd+Xsfpd7HRjnXLF8ammrZKLsZ5RsRlwG9btnKJa3pToOc1rwQKl
	 njtI3eQeuBorb2Dict5Q8kat3dwObPEy4dDLOCQf75Yo+tb+G4t5BqKwu6fOqh0sNcVwb
	 3XcWTNpZd/JLK8Lzw3bCJuvpC0PfDl91nwe3hhB4/IKRN53pjkY0LR0cHTUF10WXPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838213;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6qAsWim50/6HtiTw0M3bycgmUAQ/WqkDKKFlKLCcNxE=;
	b=wQYpbHPJQ9aeSAAod9hrdDYrZz9s2JyIo2RQsIz7d5RSBy8ZoW4isNPx417ZXXolGsN3
	 By39ZHeHnZVG4HUEsl2+oxWybXuBmiKkXWKH90QONhUOS5W7VjzPa/UCYvBillNVxN9iI
	 Yhv3QPbjID8atEHettthUCfJ6XvCO3ACC14x96NI5W8vWsUwfhQ9bmljiETBUkQYJFGrB
	 aAFro8lPDJTrRj5Ey9d27Ue2JfQ3YYT3WKDD+YuiqS+Q/C0x9kIhDexmITHC1ip7ytyRT
	 SoLEtSZrmgrPIn2HYrUmLWIyMbACHJhUwJ7uI51vr0WSBtgJNzup/w+eosdfJ8keX9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G2+7p5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F7C606A31D;
	Wed,  9 Dec 2026 17:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G2+7p5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD0E1F0092B;
	Wed,  9 Dec 2026 17:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838213;
	bh=6qAsWim50/6HtiTw0M3bycgmUAQ/WqkDKKFlKLCcNxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g2G2+7p5J/IHiKGWeZLWM1E6TQq+4fbVtcIOzmw89LS6tCPdPpSte8Kb9Byl9Y3S8
	 kEcbr/21gR+28w4uv6fbsWx5Lwe7oS9LxQXS9HzjHi0TsfnS1o+6yJDOOsWX/N3WnG
	 NoqFmNJ1nBcUasIFOWOXpHz0YO+Gos4wY75oOzUfvNkeLtu7ragHxBFpsOHS++Rk8x
	 apV1LpXgkb2JM57i6WeqvNcNqD30IDsMswQ3861docQNsmnlWVHlYXyUx1SgNYm79P
	 bfKyqz7bPtx6hgguQDKabusqmyX9QUXxAnc3OE9Pocqv5RWQilUUWGYLA8cDvd7ZZs
	 Aw6/LwYfAXHxA==
Date: Wed, 9 Dec 2026 17:43:26 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-ID: <axmNiIUpdt0W8bao@gremlin>
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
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
In-Reply-To: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>

On Wed, Dec 09, 2026 at 05:42:41PM +0800, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line. Instead, they can only be configured through
> the top-level 'shmem_enabled' interface now.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation to make this clear.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Thanks :)

The clanker points out that this was already all totally broken anyway. So if
somebody sets transparent_hugepage_shmem=deny that's parsed in:

start_kernel()
  -> parse_args()
    -> __setup()

Which happens before:

vfs_caches_init()
  -> mnt_init()
    -> shmem_init()

Which does:

	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
	else
		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */

So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)

For force shmem_parse_huge() does:

	if (huge == SHMEM_HUGE_FORCE &&
		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
		return -EINVAL;

And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
somewhere previously.

I think probably worth mentioning that this was already totally broken here?

But now we have an issue in that transparent_hugepage_shmem=deny previously
would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.

I wonder in general whether it's worth having a shmem_parse_huge() failure
fallback to 'never' rather than to the default?

> ---
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.
>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
> ---
>  Documentation/admin-guide/mm/transhuge.rst |  4 ++--
>  mm/shmem.c                                 | 12 ++++++------
>  2 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
> index b187d618452f..0a8265d1cb55 100644
> --- a/Documentation/admin-guide/mm/transhuge.rst
> +++ b/Documentation/admin-guide/mm/transhuge.rst
> @@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its policy will default to
>  Similarly to ``transparent_hugepage``, you can control the hugepage
>  allocation policy for the internal shmem mount by using the kernel parameter
>  ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
> -``never``, ``deny``, and ``force``).
> +four valid policies for shmem (``always``, ``within_size``, ``advise``,
> +``never``).
>
>  Similarly to ``transparent_hugepage_shmem``, you can control the default
>  hugepage allocation policy for the tmpfs mount by using the kernel parameter
> diff --git a/mm/shmem.c b/mm/shmem.c
> index b40ab9dd3671..a233b18ab38d 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -675,7 +675,7 @@ static unsigned int shmem_huge_global_enabled(struct inode *inode, pgoff_t index
>  	}
>  }
>
> -static int shmem_parse_huge(const char *str)
> +static int shmem_parse_huge(const char *str, bool allow_deny_force)
>  {
>  	int huge;
>
> @@ -690,9 +690,9 @@ static int shmem_parse_huge(const char *str)
>  		huge = SHMEM_HUGE_WITHIN_SIZE;
>  	else if (!strcmp(str, "advise"))
>  		huge = SHMEM_HUGE_ADVISE;
> -	else if (!strcmp(str, "deny"))
> +	else if (!strcmp(str, "deny") && allow_deny_force)
>  		huge = SHMEM_HUGE_DENY;
> -	else if (!strcmp(str, "force"))
> +	else if (!strcmp(str, "force") && allow_deny_force)
>  		huge = SHMEM_HUGE_FORCE;
>  	else
>  		return -EINVAL;
> @@ -5920,7 +5920,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
>  	if (count && tmp[count - 1] == '\n')
>  		tmp[count - 1] = '\0';
>
> -	huge = shmem_parse_huge(tmp);
> +	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
>  	if (huge == -EINVAL)
>  		return huge;
>
> @@ -6047,7 +6047,7 @@ static int __init setup_transparent_hugepage_shmem(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge == -EINVAL) {
>  		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
>  		return huge;
> @@ -6062,7 +6062,7 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge < 0) {
>  		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
>  		return huge;
> --
> 2.47.3
>

--
Cheers, Lorenzo
