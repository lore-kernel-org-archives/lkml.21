Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252557;
	b=hx+xCGs+G93qD3pyybursCIkH3HMAhRXK+5olT5eZma/ZQk9fGAriunEgXXcnBG3Pbvf
	 dX7pho/6AbcToKIJkaqCTCbb49lldtbVEH8Ok9quGj3M2EBhVcgOh9JTJS6XUGGB8h/d+
	 cff1CWEHPW+hTDA9RbBWL0W4eRnSRecXmLvC0LyKCL4KOW2IlqzZy71NaA+e95H3IT9EV
	 zGZRbTE55d6BzzRulO2EUZLu1nQka9tD0gSUHBfPiiEpdZzTmtUmWjp3ryuRQ9mPXVXYQ
	 KQWMEctjuK26IZAfBV6kukgTHOmlm8USLgJqA8jcQywf2cr/CA4UJ5AxBFa9zyTGFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252557;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FX5hYjGq5eYwws8pmP5Yz9a3Rqq/TLeCguo8v9UC4MU=;
	b=cjhZVdGkLUBD7QbSOiYiKCW47z737IITOohoTRC5Djsl0BVz5rtAK2AsYY0saJ5sl73f
	 S/mLV5QHbzyvV5fuc/ceI/8KupACu6T7co40acvTYSMrF7VcBNuwVYyiemfR26EDc+Nxn
	 VIwMwes05kFgNaYlyw6Oz7sLaYRhMJW4mSYg6ha+BjTDURAR5SflJgy91TwEGTRzKfYUz
	 NzfAA+Ibrtmp+lSihnUUcgNESk1r+DrKRswiHvVsE99/oQGZaWSgi+GX++rfnPWGFl3Yv
	 Mco39dga0yCmBldH7WPJ0UrH3x3WzFJmQLrTh3k4RcT6PagVHUNIeE1KifTf1tSrILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CXTx2yza;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68BB606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CXTx2yza
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=FX5hYjGq5eYwws8pmP5Yz9a3Rqq/TLeCguo8v9UC4MU=; b=CXTx2yzawo7gcACXWFHobF5Gnk
	IcF5VT/P86hqN67HxKTzPF9YofX+09XaGthAJKBN2jNfXiCG+l1SMGFU0NnjZz0uFLB3NoeTIjNwP
	Wroz9LzwN3wjyECRnVkeLCjeS72m1RSP2+n4cOb2So9d27Q5DTANqtdkWnQ+2JPtaPEU/TmX4IR4P
	juYi98BICDd+F3RfXGOJ26P74YTgdgsAqenE5XTP2SjPCzIj1kKD8DLfOCmNw79eoGIAHbTmP8P3O
	wNBfB1Z2Y/+kJd92NczrZn2ppFiCszRe5sh1WXxzjFHF21wrw9KgXWh/xZMKEFMz0gniobwMaPD7v
	Yv+AmySQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5UJ-00000004dXZ-3YLj;
	Mon, 14 Dec 2026 12:49:08 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 22CE73003C4; Mon, 14 Dec 2026 13:49:06 +0100 (CET)
Date: Mon, 14 Dec 2026 13:49:06 +0100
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
Subject: Re: [PATCH v6 3/5] jump_label: Add static_key_batch API
Message-ID: <20261214124906.GS2668804@noisy.programming.kicks-ass.net>
References: <20261212-jump-batch-261128-v6-0-3c6a1664e80e@gmail.com>
 <20261212-jump-batch-261128-v6-3-3c6a1664e80e@gmail.com>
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
In-Reply-To: <20261212-jump-batch-261128-v6-3-3c6a1664e80e@gmail.com>

On Sat, Dec 12, 2026 at 03:47:29PM -0700, Jim Cromie via B4 Relay wrote:


> +static void __static_key_enable(struct static_key *key)
>  {
> +	int val;
> +
>  	STATIC_KEY_CHECK_USE(key);
>  
> +	val = atomic_read(&key->enabled);
> +	if (val > 0) {
> +		WARN_ON_ONCE(val != 1);
>  		return;
>  	}
>  
> +	guard(jump_label_batch_lock)();
>  	if (atomic_read(&key->enabled) == 0) {
> +		jump_label_flush_key(key);
>  		atomic_set(&key->enabled, -1);
>  		jump_label_update(key);
>  	}
> -	jump_label_unlock();
> +}

> +static void jump_label_flush_key(struct static_key *key)
> +{
> +	for (unsigned int i = 0; i < jump_label_nr_queued; i++) {
> +		if (jump_label_queue[i] == key) {
> +			__jump_label_finish();
> +			return;
> +		}
> +	}
> +}

Strictly speaking this makes the whole thing O(n^2) when enabling a pile
of keys, but given we're bounded: n<256, and the real cost is those
IPIs, this all still works out I suppose.

Just something I had to note.

Do you want me to take these patches into tip? They seem fine.
