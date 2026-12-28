Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466760;
	b=dDzI6Ca9AskBJnn5HSK8RZKEjH+8nEZOYyx5GOL4oA09E22yggKtSlDHOcJCHlD+ZA/8
	 7RICAPefivlmCUqYXl72UxADWRh4WtDW4KRNzJ5w1w61PrUhDh6UFZ/KNMJbL6h4MPolq
	 czbAr/+eypJdnBldP9w9iwSXHf/3/A2ELmehNXxcDid/xF+U4ozSRoMoWU7wkhZxoOAdM
	 x4klXzQC3wQyVfNDlfxOlVsAtQNl+FyNd5R6Sjjhnc5HV9MU4iMtKvkp3pwC0zNaq501K
	 unBr54Z2wLxHJkq7fT7AQpvSGsQyq1jfs49AKq54rvH3qlVj2l5FJWdeE24qSTmXmVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466760;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3v8yPlxopawqjlUXUUM60fB/g+MAEwYXj/KmMNR7JmA=;
	b=Jr6E46zeqSj9S8T2+JT40pCo8wWCRWrO2rkOHb879TSD/IYb0ngYC9fLxOgOXdaZ/qee
	 wa07sdKDYJ5cPL8ePVOMKtb5aPcCyM0Kdcd+i+Q2SL55xUeRKaBlfeeQa31/F84wkciLh
	 iJYko0ZlxQbJWxmzFoqg/pXziRh++1Rj13qBWsBXU2mi45mPqT41Ab+YD2MbPbJQ17/v/
	 YMLXS6Jrx1lWxbiEbXmhrcvO6wLBhDNid4shMcL2ZpU/rRIAzaCcFInP+dPc5H2tD4YA3
	 nBZBtnOOUUVlG6HJYHkDLbC7N0tTgndD5FLlx3qHcFHGr7Rh0D8Txl1fePXUpTyl2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rZPgeBYu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=A9kIJDhd;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5F3606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5F3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rZPgeBYu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=A9kIJDhd
Date: Mon, 28 Dec 2026 15:05:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798466750;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3v8yPlxopawqjlUXUUM60fB/g+MAEwYXj/KmMNR7JmA=;
	b=rZPgeBYuwL8LAP7MaDbbDYATaEiqPr4H7mgQ8M25hzHESDjkiiSslTCX+UghNHWXrboCog
	Bgp5z8QPXqW7niaY24EH0IeW3TQBRXTy9KlcTPr5kWrg+c2vjbWmY70L6gFDFmiqnPZO5Y
	QZ4Bz6bSmmMy6hlrrr6jvA/aKpTUIjBK64jENKJJ5/cLerTLJuLUw8Lev98BOeI3iVuo9J
	jFmP3dy1UJfaRmDKr6JX+FqtX8CTW//RC/kWy0T9P4Z2QzgGRkxayZP64YTjgS4bDDtVtf
	oyTczLw0cnXE0bjmrnT/q3jmbGREK265TOOSQZNN6DL2ngHbdUbbnqTNwR5LSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798466750;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3v8yPlxopawqjlUXUUM60fB/g+MAEwYXj/KmMNR7JmA=;
	b=A9kIJDhdjlx5sJ8O1XxsohpWEF/fnD3L7obOrj074fKP4S+ksT22peciIkLU3IyoB4lys+
	F28kpQXl03ppZdAw==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org, Johannes Berg <johannes.berg@intel.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] um: link .lbss/.ldata/.lrodata correctly
Message-ID: <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
References: <20260923153523.987904-5-johannes@sipsolutions.net>
 <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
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
In-Reply-To: <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>

Hi Johannes,

On Wed, Sep 23, 2026 at 05:34:30PM +0200, Johannes Berg wrote:
> clang 23 for me seems to put a bunch of data into these
> "large" sections, causing said data to not be considered
> kernel data by the kernel, in turn causing all kinds of
> strange bugs. Link the data from these sections in the
> right place rather than leaving them separate.
> 
> Signed-off-by: Johannes Berg <johannes.berg@intel.com>
> ---
>  arch/um/include/asm/common.lds.S | 2 ++
>  arch/um/kernel/dyn.lds.S         | 2 ++
>  arch/um/kernel/uml.lds.S         | 2 ++
>  3 files changed, 6 insertions(+)
> 
> diff --git a/arch/um/include/asm/common.lds.S b/arch/um/include/asm/common.lds.S
> index fd481ac371de..6585cb93e6eb 100644
> --- a/arch/um/include/asm/common.lds.S
> +++ b/arch/um/include/asm/common.lds.S
> @@ -11,6 +11,8 @@
>  
>    RO_DATA(4096)
>  
> +  .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }

For me this bit has the reverse effect of what the commit message promises.
String constants end up in this section, not in RO_DATA() above anymore.
So they are outside of __start_rodata/__end_rodata.
Which leads to: is_kernel_rodata((unsigned long)"foo") -> false,
breaks things like kfree_const().

(Using clang 23.1.7 here)

> +
>    .unprotected : { *(.unprotected) }
>    . = ALIGN(4096);
>    PROVIDE (_unprotected_end = .);

(...)


Thomas
