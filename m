Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123434;
	b=ebfSSg1OfIZhPjrXIVpV2UVrKUsCErtXiqXCbgFC8abuFavbUG5ldoGSkm2QxoInOeH+
	 vBwqYXOo5eIKtVlwc/V+7g3Nqf2uzVzW7cH4mH+fZBkP4FcRhamNQ64NwCrkGdu5VOVUm
	 oCOzoywklSvfJvdhpvg6wIzTg4J9ol0FCtNOmkADf9ql8MZ3oZUnUcGBdyg65zrfya/IT
	 q88WcwJKl2hiRdSKTbf3cMVeIQ4yQpKQkhB3ctzl7/z1BbFOGmKkAZzXLNbl7odw9Ej6G
	 hgtJycotpSN1S8CWCfkjDaA9KdwjodMGzqX9Bc/rTa3aL3/H4KpOy8PwVAnxD6vTEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123434;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
	b=X5PZLCuO9Tn7sXw+daPiN5JsBbl1w5yPBjcDubzUroKc58Jsc8g2nnu81m6mlqoYEnoo
	 CM7Y9lmzICV2+i++qYSOIkZ0dERpacxSjEBFMQa7OCe8LMEGhA4cu5DEF3q2kaRP1RcYO
	 wL8u7P3p5kEh4a7XrrJe1SgR2OmxYFH4FGk1GjL5S3XJKv2AfShkW0+VgdPiEITd7Q6GA
	 fz3dkIupLVt6jPEeWUrohD5GiXv9TP//puHzwhp2GxoH0IP0yQRy8JLCFN3ERtaCT+1wJ
	 sC2wQzLcSrWzTEbl3+qKCObrXBEG6xCEm4McYARd5fb6iEwD5CBC1EP16BfBq5hkObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T4ygAd9r;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aoe1iMg5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0A9606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T4ygAd9r;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Aoe1iMg5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123433;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
	b=T4ygAd9rISbzzud2LPvPyLpp/87H2GGpZ4++TfqdFn4ecMZdKmbie5m7lOhrshCM7M5ooc
	UXlJjFBHQTu5TxttlT4ecRJAfWON/2eXdoiM3IHKP4FXQuoiwh1/Tcn81JHkOz//tobFyP
	l5oskP8T70q6cxvotrcbCAZ4K9F8SlM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-363-VsQgtJ_OOIiSFaXVvtwUXA-1; Tue, 1 Dec 2026 11:10:31 +0000
X-MC-Unique: VsQgtJ_OOIiSFaXVvtwUXA-1
X-Mimecast-MFC-AGG-ID: VsQgtJ_OOIiSFaXVvtwUXA_1796123431
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-492b5408dedso2781681f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796123430; x=1796728230; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
        b=Aoe1iMg5cQUKCNjEXjvp9unXgEHE89GFsZkxrm18joonAUj5f2EsoEwHz/lgrWDFHa
         bHaNZLC/Gu102WgXAAfjhK33SqLdbkU6SGMjNLKw9VwvMEwTd/dZ5NY7KXgWuWBmUUny
         Q7Aa9fNzIQYa1p1c87+emlPgK0ow/YrH7/BHYFF2vOCmOfZONmi4zwHTju0vtqEaQxOH
         g2pPCJlRBvFizYkluGORJcnrCDDjWML9X/JKrGN+UaxHeJKFJZJ76JHJkuO/jQPqg7gL
         piNqiLDGJTj42rtFfOQvTsWaioI6KPq+1+vL3n2bfNwXj/Nhs/962GScliT+uCclQLcx
         17bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123430; x=1796728230;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
        b=JkwGvfedf5xDNdulVA+7fa4TrOo6IEXV/RXttaPUAOOUegvi5pY8qwlqGQ2/79Am4+
         5Jz4gNxupqvQNroNXYmbJ9jW2Na4RG6xfuP2032INOc5cNsFOzmchTRRR9h6oC/p0i/3
         W1P31Q5XM4egqx2RexW5urNT0vjQWKE1cHz5BTno80yUM26eor8PO1ub8J7OrC6i9WEd
         kgSUuXyg21gbh288CM7Jh4Tp3oNMobF7GFkwfaBBK/zfoRMHtJALgGtofgMQShW+s1yP
         CDaF5qlNNPC+fnIdHhmcR9MqBFo6Uc6YPl9lSk5HZoUIXwEu4PLHvNa72hVaV+u1pNvR
         OILQ==
X-Forwarded-Encrypted: i=1; AL+hErHX2+tmT2ZDaXyH4613fRkhqwvojufumjK9ciKWLPHjGar/G9A0srAv4jONzk4jb0eHsKd80qbhsDGvuOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AMKHYQLLGKg6oBHphhpqegJzA6VHSvIKWHXPOnsjb4qgo2uOz
	NG2sgYYwdma0u/ZpT4Kpg3iVChv0gjkYz8kI9zeFIoaRNwVw7kuoSggWREfjOssbDnARhBtG/AK
	4Nkqz5Wj3ZnVsv5c4FnDYjQ2NI7RoBGjjGy2dv4kE1FRuGrUvKkMM2zVnvuqq3USjoA==
X-Gm-Gg: AZFdTZeO8zPoPxpCBW3upM7LStv7VF4UVbMJ+8jT+lxN/Pt7x6VV2EScIWUodARpshb
	k4Wa2aq39TPJpTrmuucMCEW6wHRvDHvT4BPytlJeR8gIWF2WY63dlfjsUniJk9+i4XMko0qGFQE
	KZ3cTY8eK1F0fg7QmwvM+bTmysGiEoVoA3FlsH7uTMyWYApI+K+k97y5PSqpBsCfDn17mOPCpwz
	q+xsYPhHuETeCmIqDjibYfzM/CywF8i3/6HrmHcE9RfBa8NYNEPBCGIGUWnoTmOsNSY8YUluv5/
	vgFx5d9WBGUI/+ij+cUiqzLlSbzwh9pc6GGrfJ75TTMRdONRsKHfzd2zqPpGzNh9EEkUShjSR5V
	NgNKEdNsq0ISTvG4hryFz/DMVbkHuB4aqaJ/6w+GZ/nCRtPRSeFrYCRj6rWh//zHjjq/v0dDAul
	H6MhV1JAIDDjdHwrhE7RbIef6AGUFTRvpTaQ==
X-Received: by 2002:a05:6000:2903:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4b770aa4574mr50019554f8f.38.1796123430428;
        Tue, 01 Dec 2026 03:10:30 -0800 (PST)
X-Received: by 2002:a05:6000:2903:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4b770aa4574mr50019443f8f.38.1796123429931;
        Tue, 01 Dec 2026 03:10:29 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm72665670f8f.31.2026.12.01.03.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:10:29 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen <dave.hansen@intel.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, x86@kernel.org, Thomas
 Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg
 Nesterov <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark
 Williams <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair
 Podemsky <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Daniel Wagner <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Beimborn
 <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <20261130152239.154d8f0f@gandalf.local.home>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
 <20261130152239.154d8f0f@gandalf.local.home>
Date: Tue, 01 Dec 2026 12:10:26 +0100
Message-ID: <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 30/11/26 15:22, Steven Rostedt wrote:
> On Mon, 30 Nov 2026 11:40:40 -0800
> Dave Hansen <dave.hansen@intel.com> wrote:
>
>> On 11/30/26 11:31, Mathieu Desnoyers wrote:
>> > 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
>> >    synchronizing instructions) when it does code patching.  
>> 
>> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
>> one means that the TLB needs to be flushed on the way back in to the
>> kernel as well.
>> 
>> There are a whole lot of moving parts on this one. :)
>
> Yes, and we have an awful hack to get around that one. As vkfree will
> eventually trigger a TLB for all the virtual addresses it needs to clean
> up, and reading the proc file system causes a lot of vmalloc and vkfree's
> to be called, monitoring the proc file system from the house keeping CPUs
> will eventually trigger a TLB shootdown on all CPUS! The nasty hack is to
> delay that until *after* trading hours have finished! :-p
>
> Yes, we really rather have what Valentin is proposing!
>

I'm replying to the tail end of that thread to clear things up somewhat;

The whole x86-specific grubby kernel entry tracking is *not* required for
text_poke() IPI quiescing. Thanks to Josh's objtool patches we can actually
validate which keys get used where, and that means we can shove the
catch-up sequence (serialize()) in C code. For reference this is what I had
for v7, leveraging context_tracking:

  https://lore.kernel.org/lkml/20251114151428.1064524-4-vschneid@redhat.com/

And on the plus side this mostly architecture-agnostic; AFAICT arm64 would
need that too as of at least:

  cfb00a357864 ("arm64: jump_label: Ensure patched jump_labels are visible to all CPUs")


The real problem is those (kernel) TLB flushes. I found no way to
check/validate when/where exactly vmalloc accesses can happen in the kernel
entry, so the only sane approach was to have the catch-up sequence (TLB
flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
switch.

All of that ugly ASM code is to pretty much reproduce context_tracking but
at CR3-switch level. If we can somehow validate/confirm that we can live
with stale vmalloc entries down to where ct_kernel_enter_state() happens,
then I could have this all be tied back to context_tracking() which was so
much cleaner. Unfortunately from what I understood from Dave regarding what
the CPU is allowed to cache behind our backs, it's really not that
straightforward, nor maybe even possible.

