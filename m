Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046684;
	b=Lbpbshp3xe9T8DZajBeJQ1p0XXVGYdzzi6RrjVKgEHhHRQw9GzGCw9/lK+dY/RIK/1Qi
	 l7mByvO2/Nvk5Vqa0fB1jTmjRmDVt7NuXUJ8X8PnjaCOfZ5B8LlXR2v4dNlpa3eXvznGb
	 WKnsh0wuPdhMi/MaWlh7nqhjP1eRIkA37zKE8teRzcBHeFCQ7gu/FOcTqOJo/PQQSxNry
	 Q6e26/lbzrI8rfsAAs+m9PgaKcATHgS1QXltbf3owAKYQv2D2RZeHrhaITz44j1V0Xuej
	 J6N/Gg57uKLBFEyH5Ld5/BTFq9/832igJ+Qx8YTdi0iV3RsrVjf2Mznr1j/xmUr1IcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046684;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y3xNH424iPOvSVn1aOU/i8kN1kLnXRFJ1IA4mrISNMs=;
	b=bIl+HWf1LOlNLg1/b3JSuhwqteVOp5y579JM9lt7O8XtwZ4SxtSIWKtRKJ6GsCus6m9B
	 beLioLaWf/WXGV8wHgVy5Ra/oWrInFQgRknKaPZEYVMTaWKUqcXYWUmqgOOiMfB4SwrXO
	 hUTPPmMfhBGbtD+A42kVBxnPxfFn6HSSDPfHYB7WuS5A7qAX9dPyDaEpovENGu8y/cEB/
	 e+sfIo1R0lVYcdrMNBTH+9yl6knLbi3QfZKGczBdTOmGSLt2FVPpKhJSne5X77rw4AifC
	 1Z/6jg5Sh5sqrPVlHD0IJ/ZxR/1aaXIhdno4cOdZ3PfwnsBt0x5CIKioJKZBUug6HXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=tLAevgfe;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED93606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED93606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=tLAevgfe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=y3xNH424iPOvSVn1aOU/i8kN1kLnXRFJ1IA4mrISNMs=; b=tLAevgfeDZsQhID3uFaRcs1vhi
	eSLq1tBUe+v/QN3x17TGQSinVOo/3jbSSVYWfds9imwLiJih54/ZtIxOeIp1fwPJo+60jiqLdp5fG
	WljhkASGoHe+HW7saRGVIhQfeJeeaBDIHXcQ9zGSxV76VvZ08AHjGKRymXSADDsCXm4KoIlldPGD5
	fm3wAXk+EIvnEGzNPR9nUdc+sZMdMDrDv0HZ+MT99BLAYbAFOcRlqfa0AlDZ2wc7cE91QSV/hDZ9A
	KGeASz64GOlRClq76NF1sI736AStD2Rl9d2tQClz2xX7yKw3EFp6ucOomHGlTUQ6nIRpw28EOwg89
	KDX8u/eg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1mo-0000000EVKW-0QgZ;
	Mon, 30 Nov 2026 13:51:18 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 9D25C3011E4; Mon, 30 Nov 2026 14:51:17 +0100 (CET)
Date: Mon, 30 Nov 2026 14:51:17 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: jim.cromie@gmail.com
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/7] jump_label: Add batching API for queued static
 key updates
Message-ID: <20261130135117.GQ2669272@noisy.programming.kicks-ass.net>
References: <20261129-jump-batch-261128-v2-0-b1829d2429f0@gmail.com>
 <20261129-jump-batch-261128-v2-4-b1829d2429f0@gmail.com>
 <20261130115509.GL2668804@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261130115509.GL2668804@noisy.programming.kicks-ass.net>

On Mon, Nov 30, 2026 at 12:55:09PM +0100, Peter Zijlstra wrote:
> +void static_key_batch_begin_cpuslocked(void)
> +{
> +	lockdep_assert_cpus_held();
> +	jump_label_lock();
> +	batch_owner = current;
> +	barrier();
> +}
> +
> +void static_key_batch_begin(void)
> +{
> +	cpus_read_lock();
> +	static_key_batch_begin_cpuslocked();
> +}
> +
> +void static_key_batch_end_cpuslocked(void)
> +{
> +	lockdep_assert(batch_owner == current);
> +
> +	__jump_label_finish();
> +	barrier();
> +	batch_owner = NULL;
> +	jump_label_unlock();
> +}
> +
> +void static_key_batch_end(void)
> +{
	static_key_batch_end_cpuslocked();
> +	cpus_read_unlock();
> +}
