Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299143;
	b=H0YhMLZ2JPFm3WT8yMRxJoLronAsmXCjxOOI8kDhhUZSdfaUuH9WjjuxeYzpd7lwMCMV
	 1Las+lHcKpr3XAsnyPZecUY46KskddGxLIHaTpVcfR2Fye/XQ8TibrLTmA8jEHY6j79gI
	 0V3Ahy02zF9p2Hwo9mnCuSCKijOTAoyu/N1/aAzZ5/2I4ssXEboUXMx3sM+X+/JZl0tB2
	 QuoybiI4Xk1+V1pA2r+lB8axpHgLJFITF0x9ur7cu7YfH3QQEMHm4Jzoxe90fFMVWOSyT
	 +dXPAfnLfFNoInKr8mqp1fU28rt4cX9eLPBp86tl6hvamCr8SiTd/QpxnC/2J9tsMFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299143;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=wWZNQtGFqca/kEAh7Z4NfKdjnXx3u/XHLRXxSCCMASQ=;
	b=0duxwObaR8ApSMe4bRdFvyEitCKCnfYVCGosUVNvRdqkrWAxbQFSJylaf7m+yn98ssrT
	 ncc6k5FLyQvWn6VS2lWZRMoUfr1GWcOFtZKNdGiFnQwCGmjKHtdKGu4G5tJemwArrufcw
	 8A/yzwgUfucq1HQh0XjTtfwLlYb4vVFHF5EXsEGScFAyZjMVQrWGOakwQ7v3lPp5Sox4I
	 6a1rP3/NwfL1lO3XQ8w3yyinEMv6+Ysi2qIScGlxhyvhdDrXYMu7lObRjXmssLQOL+l/C
	 3q4LOlk9IUGaQkbhuLi52VyufGeN5LDWOIhGtGpBED2260G7Gb64CVu6w/E6EvU+8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QMBiEDvs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97614606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97614606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QMBiEDvs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796299141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wWZNQtGFqca/kEAh7Z4NfKdjnXx3u/XHLRXxSCCMASQ=;
	b=QMBiEDvsy8xlsVgc1+bDG5FHP9Qma3RBbwKLsyNFbxF8CIX8BjcTlFmc3SkGGVb7Yvdrsr
	BrFUG3egTyr3xZg7PWvMaQDsWKtkGa3JZwE7KQmMYTgDzcgW8Lzvlaq1cvmpHHUJV7TwtO
	8lqgVMf9KrLLNunGMSXCe94vtm/iM9U=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-577-FUDO3c1CMRS2kSdm3EEuxQ-1; Thu,
 3 Dec 2026 11:58:57 +0000
X-MC-Unique: FUDO3c1CMRS2kSdm3EEuxQ-1
X-Mimecast-MFC-AGG-ID: FUDO3c1CMRS2kSdm3EEuxQ_1796299135
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE066191AF29;
	Thu,  3 Dec 2026 11:58:54 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 4FA18195604E;
	Thu,  3 Dec 2026 11:58:51 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 12:58:54 +0100 (CET)
Date: Thu, 3 Dec 2026 12:58:50 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 2/2] uprobes: Skip remove_breakpoint() if
 UPROBE_COPY_INSN is not set
Message-ID: <axFZeslQUWCfJ1Ac@redhat.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
 <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com>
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
In-Reply-To: <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/03, Masami Hiramatsu (Google) wrote:
>
> @@ -1194,6 +1197,19 @@ static int remove_breakpoint(struct uprobe *uprobe, struct vm_area_struct *vma,
>  {
>  	struct mm_struct *mm = vma->vm_mm;
>  
> +	/* No breakpoint was ever installed if prepare_uprobe() never succeeded */
> +	if (!test_bit(UPROBE_COPY_INSN, &uprobe->flags))
> +		return 0;
> +
> +	/*
> +	 * Pairs with the smp_wmb() in prepare_uprobe().
> +	 *
> +	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
> +	 * we must also see the stores to &uprobe->arch before
> +	 * set_orig_insn() reads them.
> +	 */
> +	smp_rmb();

Acked-by: Oleg Nesterov <oleg@redhat.com>

But again, it can use test_bit_acquire() unless I am confused.

And perhaps it would be better to change uprobe_unregister_nosync()
to check UPROBE_COPY_INSN once?

In any case UPROBE_COPY_INSN must die ;) see the TODO comment in
prepare_uprobe().

Oleg.

