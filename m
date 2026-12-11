Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003732;
	b=SShzadNsIYVab4ygln5e+TeCL4nZOmv0bFhJ/uFGOwh6W8bUxXq1mq2WJGSnPby++zB9
	 CKib9djlYMY4QFVT67iJVuMIiJWbInx1sXh3q3Q5IBDzakjW67gWmjrrhlTFsZ/z7inhX
	 M9j+DVDQDte6QNz7zPpd9OFJFrWUxrETohJKAZpZ+YrzXA+WtGHqYDydaAqGZMrzljJaq
	 a6GBQy1PJOKvfJNw0vvS3sZZuimes4SthkAmkdQ7D3I2uXKesCoOD5mfQPA5deStnKpU4
	 Uc5y1dk+JYRLq+yhysPXPr9slNdCo5xzSMAlxZPuN82F0pUa1Ctpo2p5tUzOkG9kV0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003732;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9NR4g+FkzAby6rOfrY3F3hybT4X1HrOLIfsZrthzMWw=;
	b=4pEtg7vyxGB7JGtzBX6mYytGCjqUW66k39Sci1FgOKLrxXi2jho6DAtxykuGxPhO4wP6
	 2P6htkWoSelunxwi7DnVZjwhW44+iodZr82ujLQEnWtQk4EOd0dML/jFigbKyTJ2gBMjI
	 NxvNVS2TmeJ9WWA1f+eG4FmX9nC81zG6hhHpGE2S7Ud6LZV575UZlJ9UXeTm/C1RWKX/A
	 mvqufZq4qmdeozc3zWYKYy4mO83beJtRXr90szfDnxIe4JYmUSqAcUgvwGKToEVjx5rrb
	 i8lvDbOshXh0A/g4uE18KliGB47z0PIAjMDzM/3Adl8EYEDYmBHzCTOdeUBtC0jKI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7OAQVod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414D7606A31A;
	Fri, 11 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7OAQVod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8DF71F01562;
	Fri, 11 Dec 2026 15:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003731;
	bh=9NR4g+FkzAby6rOfrY3F3hybT4X1HrOLIfsZrthzMWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I7OAQVodgXEdrikgNyWtua/aWpkY3ZNquGZTEIUOrZjNTsADkAEsjPNhBvudnSMf+
	 L4ZcGv24wkutn4OKtM0PLWLawPpK3N/tPHGbfAgO5GAEzxSW3dHfg6wEcVwl3qSfYF
	 cJVaCgjySCzP1S+/KoVmjsI+T/33bxVMF+jBUMtLqQjplhAfK+7pev6VkW6wt2CGX3
	 W5ETVV6cYppEniNVtwXzhZgc/cWuiDOGDAfKJR7DrRXCH6NZSeK+/C3+ACS6uLfQMR
	 lMzQK0gIZB+tth9hjIBkl6QY6clFB/fxiVFVe9qhmM+IJF8FTh2WuyRNQP4K7GXuFN
	 FmkzmBfRleZsw==
Date: Fri, 11 Dec 2026 15:42:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-ID: <axwZecJ1HHEPAuLs@gremlin>
References: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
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
In-Reply-To: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>

On Fri, Dec 11, 2026 at 05:24:07PM +0800, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line.
>
> Additionally, these boot-time settings were already broken: 'deny' was
> reset to 'never' by shmem_init(), while 'force' normally failed validation
> because huge_shmem_orders_inherit had not yet been initialized.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation accordingly. They remain available through the
> top-level 'shmem_enabled' interface.
>
> On parsing failure, fall back to 'never' rather than the configured
> default, so rejecting 'deny' does not unexpectedly enable huge pages.
> Update the documentation to reflect this fallback behavior.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Great, thanks for this, LGTM and:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Changes from v1:
>  - Fall back to 'never' instead of the default if parsing fails, per Lorenzo.
>  - Add reviewed tag from Barry. Thanks.
>
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.
>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
> ---
>  .../admin-guide/kernel-parameters.txt          |  8 +++++---
>  Documentation/admin-guide/mm/transhuge.rst     |  8 +++++---
>  mm/shmem.c                                     | 18 ++++++++++--------
>  3 files changed, 20 insertions(+), 14 deletions(-)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..325c43198157 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -7901,16 +7901,18 @@ Kernel parameters
>  			for more details.
>
>  	transparent_hugepage_shmem= [KNL]
> -			Format: [always|within_size|advise|never|deny|force]
> +			Format: [always|within_size|advise|never]
>  			Can be used to control the hugepage allocation policy for
> -			the internal shmem mount.
> +			the internal shmem mount. An invalid value falls back to
> +			never, regardless of the configured default.
>  			See Documentation/admin-guide/mm/transhuge.rst
>  			for more details.
>
>  	transparent_hugepage_tmpfs= [KNL]
>  			Format: [always|within_size|advise|never]
>  			Can be used to control the default hugepage allocation policy
> -			for the tmpfs mount.
> +			for the tmpfs mount. An invalid value falls back to never,
> +			regardless of the configured default.
>  			See Documentation/admin-guide/mm/transhuge.rst
>  			for more details.
>
> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
> index b187d618452f..e3e27ddaeade 100644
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
> @@ -401,7 +401,9 @@ four valid policies for tmpfs (``always``, ``within_size``, ``advise``,
>  Additionally, Kconfig options are available to set the default hugepage
>  policies for shmem (``CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_*``) and tmpfs
>  (``CONFIG_TRANSPARENT_HUGEPAGE_TMPFS_HUGE_*``) at build time. Refer to the
> -Kconfig help for more details.
> +Kconfig help for more details. If either ``transparent_hugepage_shmem`` or
> +``transparent_hugepage_tmpfs`` cannot be parsed, its policy falls back to
> +``never`` rather than the configured default.
>
>  In the same manner as ``thp_anon`` controls each supported anonymous THP
>  size, ``thp_shmem`` controls each supported shmem THP size. ``thp_shmem``
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 61e95d32b769..91564c38a69e 100644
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
> @@ -5931,7 +5931,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
>  	if (count && tmp[count - 1] == '\n')
>  		tmp[count - 1] = '\0';
>
> -	huge = shmem_parse_huge(tmp);
> +	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
>  	if (huge == -EINVAL)
>  		return huge;
>
> @@ -6058,9 +6058,10 @@ static int __init setup_transparent_hugepage_shmem(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge == -EINVAL) {
> -		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
> +		shmem_huge = SHMEM_HUGE_NEVER;
> +		pr_warn("transparent_hugepage_shmem= cannot parse, fallback to never\n");

Great, I think this makes most sense!

>  		return huge;
>  	}
>
> @@ -6073,9 +6074,10 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge < 0) {
> -		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
> +		tmpfs_huge = SHMEM_HUGE_NEVER;
> +		pr_warn("transparent_hugepage_tmpfs= cannot parse, fallback to never\n");

Similar here of course! Cheers!

>  		return huge;
>  	}
>
> --
> 2.47.3
>

--
Cheers, Lorenzo
