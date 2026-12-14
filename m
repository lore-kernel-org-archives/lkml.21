Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239318;
	b=2RFTFWwlXF1pNFvomhLkzrdsjwyO1PrDKO8TZq7FZ18xxI8fM6nUTv3p7y0OwmBkYIiH
	 WoE/yI6cXVqMlB5IOSDjVxM7qumJ5xHIZ4TR/yi9Feyb+WP31hvWK3M5jh1ou5jcAgUN1
	 kfFOrdS7iBsYh0eAvJp2lUlEGHKgu70LPQrQuT02tjAVt1mVVVVeAPGGZ5Nc48BHmCFyP
	 MeiSOkAE8FD/WJNrWQ9Zlm8y47feLdmIPWZ6ndpmGqNHyvgtgH+4axr5g21EbTOxJotrD
	 8Kj4Su3roLsd5BEDJfU3f+4AnG+ROE9YtSD1QqnzYBVwogJzpqivigHA3hyb94WdvdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ExgWu8L5sTtfv9OtPYmiY5tkBTJ/F9Cyp46i5jNuyoQ=;
	b=ZD8/WzH09TXHbH9XRX62HvA70HDJp2jnao04jVUDw+HkPoo3aRfHmnDv+voWoaP9izbI
	 JqwEG4gjHtzluum4jDMFi9mKByxVKnOPIR6GnMh3hX5jzdQgFWDCLRhBvLBU9nYIY/7K4
	 8DP7D25EThv/x2OHbk+ntZOfHkWItuBgY8DLrRETVIHjCDboMsWlM4GepQJeJ1nBQtyhl
	 RZ+upgiPOyjt4tiRRJXYM3B99E6O+b/3gIX8LqEubi9ksBYp50CQ3u+8mBc8EeYGr7kor
	 1v3TejigDCA9byVpLrdOeanUixgsmSCeikCB8UNLN+KTGAZo7Jqil4hkyoXvpMNaR+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGyFIFXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F3B60884FC
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CGyFIFXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C741F01563;
	Mon, 14 Dec 2026 09:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239317;
	bh=ExgWu8L5sTtfv9OtPYmiY5tkBTJ/F9Cyp46i5jNuyoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CGyFIFXBSJ4memNEf5DzV64lE4SoEfwqPqvCE2y/pxbDJm/mj1go+L7pRRWflj3IA
	 34UbiYDjLcsYyuiJ7xGxWs0ENUknD/ex8mbZj+NcfT+HzMq5W001QbH9j6eRhOnNgt
	 TVUFOZAO7eXYJ6hfhc9k8D943MaI3MWVtXYn5E4XUWsl0aNG5ZU0QtbmXiWfgBlGD3
	 PYVLtzXyyXN2togQYnlCQj6JRQmsSxA9NB00LfZMESGZsNXGPN0TxGiR2BrAIFRxss
	 Dv9meNMmpsPY7B8uXmwuyABMYWj4jNzzVYxLFpRZ23NyWiEhus8pyboTCfZ2uiBy/s
	 Y9hZjzERV7OWw==
Date: Mon, 14 Dec 2026 11:08:30 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
Message-ID: <ax-yDleLBTnNRTEJ@kernel.org>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
 <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>

On Mon, Dec 14, 2026 at 01:00:06PM +0530, Mukesh Pilaniya wrote:
> Hi Mike,
> Thanks for reviewing, please check inline comments.
> 
> On 10/12/26 10:37 pm, Mike Rapoport wrote:
> > Hu Mukesh,
> > 
> >> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> >> index b7e29e4d4ad0..5b08d6785ec4 100644
> >> --- a/kernel/Kconfig.kexec
> >> +++ b/kernel/Kconfig.kexec
> >> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
> >>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
> >>  	bool
> >>  
> >> +config KEXEC_ZBOOT
> >> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
> > 
> > Does it have to be user visible option at all?
> > 
> > And if yes, can you move it so it won't be between two bzimage
> > configurations.
> 
> 
> Placement fixed in v2 — KEXEC_ZBOOT is now after the
> KEXEC_BZIMAGE_VERIFY_SIG
> pair (kernel/Kconfig.kexec:123), no longer between
> ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.

Thanks!
 
> On visibility: I kept it as a prompted bool default y to match
> KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
> of the decompressor selects. If you prefer it hidden, I can make it a
> hidden bool with default y and have arch select it — please let me know
> your preference and I'll respin.

I don't mind it visible, the question was rather why user would want to
enable/disable this option and how much expertise they'd need to decide?
 
> Link to v2:
> https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com

Heh, this loops back here :)

But I see it in my inbox, just haven't got to it yet.

-- 
Sincerely yours,
Mike.
