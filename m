Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887309;
	b=gykhZWkNyPwT5qnzGEwul0Kh7oyTpaxtCJTZInUpJulxs9+RFOxH/gEa0bV8vBKjXB6s
	 eNweqba80PSw6O1noqS2MbV9zwXoyYul+KQjTrbYkIO3MC/urxo1EKhbZt92zEAN5o+sC
	 6EpJSgEqltmvTY423WcMvah55RPpuZDuUZJE+KaWpsf+LwymkQlIC8j99oDSVQObP9OMH
	 iLXA7CyWDymgdF68r9AHf0q6XhlDiJIIkYqK5iDXGbzu+NKZsfk158ecBddL0Y8ZKsnyR
	 7IsqcbmoFUIxauyvSckvSsbZrcDMDPkeunm6R21SAN20ZN5ZZ3cnaXJMGY9gGWOoa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887309;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oM1D7Pl6f1yrTkf+zHxu8aIYJxdgUSwTblV/0DSxZJ0=;
	b=A6Y9b10dQtDlAcN7cQRCHtGNa/jOCLO22Z/Ex5C8bIPX3nVvsWUXb070wU1GpKGYlV/a
	 PGhPm9U3g9kN6hfw/zWXf5mdjJrFuMzNyq94ouHo8ptK4+8PrFsdwgAJYehbOJ+NX7YC1
	 yrDwmP61slCCsKAvgDMTEzRFBn8ozqNaa5WwnK5cN1V7sF2ZSdKOORNt8UCBoY1bHSpf3
	 lKCIVAb+m40ISxQsOXjIqb44a1d9X5hHltIOzMT7tji7Lq5pheeITIP/jgPNuj4ibwS42
	 dQ77nrBhEPmMWweMenOdMJrc4wKBFd86PhGl4S2Ypn3/wPd9BbHAqXdUvhYpcRJ/Giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cMc2wn/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8395F606A31A;
	Mon, 21 Dec 2026 21:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMc2wn/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17B661F000D9;
	Mon, 21 Dec 2026 21:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887309;
	bh=oM1D7Pl6f1yrTkf+zHxu8aIYJxdgUSwTblV/0DSxZJ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cMc2wn/SFF8Imju4wpmdEO2f0oMcB31ZTwiUJ/Se7CCRpOskfdC9rXLGA+rmOLCXi
	 2bLkfH87bKK4qCTB7Mx8jtYdp82mE8gqtWqqPjI7dzhXC/GW4EUDz+R2TTVSmdhiMj
	 gP0hgr1MQgdlQfCNtwlx7+nshF0oBJERztcJjUS1Fdup75+qg1nNoHitbMbX7Tfmq3
	 HOMdDHY8kGXkW9cd2VcwzptSzzyqH1car2/EB9Pr97CNMYfUWz+8QSIU15foD6NabQ
	 cym2hUbLFkJFqUktLQHQh5cdfY6BcA8qIs+ccaWPOINqfocpR/mLNYZG4lLEKSVjDQ
	 1iQULaEWsMtvQ==
Date: Mon, 21 Dec 2026 13:08:27 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Arnaldo Carvalho de Melo <arnaldo.melo@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Samuel Wu <wusamuel@google.com>, torvalds@linux-foundation.org
Subject: Re: linux-next: manual merge of the perf tree with the origin tree
Message-ID: <aymVS6RWN3qGHkjK@google.com>
References: <ayku7_sUEX0rUrjF@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayku7_sUEX0rUrjF@sirena.org.uk>

On Mon, Dec 21, 2026 at 01:51:43PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the perf tree got a conflict in:
> 
>   tools/include/uapi/linux/fs.h
> 
> between commit:
> 
>   3c543b996c1b5 ("tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h")
> 
> from the origin tree and commit:
> 
>   273241f38d4e7 ("tools headers UAPI: Synchronize linux/fs.h with the kernel sources")
> 
> from the perf tree.  It looks like there's some confusion about how this
> file is intended to be maintained...
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks for the fix, it looks fine to me.  I'll mention it in the pull
request.

Thanks,
Namhyung

> 
> diff --cc tools/include/uapi/linux/fs.h
> index 302e74ed4c399,a46c33692aa21..0000000000000
> --- a/tools/include/uapi/linux/fs.h
> +++ b/tools/include/uapi/linux/fs.h
> @@@ -567,62 -674,16 +674,74 @@@ struct procmap_query 
>   	__u64 build_id_addr;		/* in */
>   };
>   
>  +/* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
>  +#define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
>  +#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
>  +
>  +enum kallsyms_query_flags {
>  +	/* Match query_name as a prefix. */
>  +	KALLSYMS_QUERY_NAME_PREFIX = 0x01,
>  +};
>  +
>  +/*
>  + * Symbol returned by a query. Each buffer pointer and its *_len must both be
>  + * set or both be 0. When set, the kernel sets *_len to the string size
>  + * including the NUL, even if the buffer is too small and the ioctl fails with
>  + * -ENAMETOOLONG. The module name of a vmlinux symbol is "".
>  + */
>  +struct kallsyms_query_sym {
>  +	__u64 sym_addr;		/* out - start address */
>  +	__u64 sym_size;		/* out - bytes to next symbol, 0 if unknown */
>  +	__u64 sym_name;		/* in - user ptr to name buffer, or 0 */
>  +	__u64 sym_name_len;	/* in/out - buffer size / string size */
>  +	__u64 sym_module;	/* in - user ptr to module name buffer, or 0 */
>  +	__u64 sym_module_len;	/* in/out - buffer size / string size */
>  +};
>  +
>  +/*
>  + * Find a symbol by exact name, or by prefix with KALLSYMS_QUERY_NAME_PREFIX,
>  + * in the entries of /proc/kallsyms, except undefined module symbols. vmlinux
>  + * matches come first. A query_module of "vmlinux" selects the core kernel;
>  + * any other name selects that module's symbol table, excluding freed init
>  + * functions and pseudo-modules ("bpf", "__builtin__*").
>  + *
>  + * Each call returns one match and sets pos to its position, even on
>  + * -ENAMETOOLONG. Start with pos 0 and use pos + 1 for the next match, until
>  + * -ENOENT. Use pos only with the same query. Matches can be skipped or
>  + * repeated if symbols change between calls.
>  + */
>  +struct kallsyms_query_by_name {
>  +	__u64 size;		/* in - sizeof(struct kallsyms_query_by_name) */
>  +	__u64 query_flags;	/* in - enum kallsyms_query_flags */
>  +	__u64 query_name;	/* in - user ptr to name or prefix */
>  +	__u64 query_module;	/* in - user ptr to "vmlinux", module name, or 0 */
>  +	__u64 pos;		/* in/out - start position / match position */
>  +	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
>  +	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
>  +};
>  +
>  +/*
>  + * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
>  + * ftrace trampolines and kprobe pages are not resolved yet.
>  + */
>  +struct kallsyms_query_by_addr {
>  +	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
>  +	__u64 query_flags;	/* in - must be 0 */
>  +	__u64 query_addr;	/* in - kernel address */
>  +	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
>  +	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
>  +};
>  +
> + /*
> +  * Shutdown the filesystem.
> +  */
> + #define FS_IOC_SHUTDOWN _IOR('X', 125, __u32)
> + 
> + /*
> +  * Flags for FS_IOC_SHUTDOWN
> +  */
> + #define FS_SHUTDOWN_FLAGS_DEFAULT	0x0
> + #define FS_SHUTDOWN_FLAGS_LOGFLUSH	0x1	/* flush log but not data*/
> + #define FS_SHUTDOWN_FLAGS_NOLOGFLUSH	0x2	/* don't flush log nor data */
> + 
>   #endif /* _UAPI_LINUX_FS_H */


