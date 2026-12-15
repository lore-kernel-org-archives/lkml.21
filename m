Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326862;
	b=NBfU89A+5lf7twkwgv0nLsnxN+EgQAsAVLvU/1aGIqdDTSY8yXiEGc2knlG1xe5JUfZ4
	 ZlTQqZGB5hBBOInL44cy+jHrGatZBy8ig0mzdswGPKuzlIT23ppB0zI/ui9EcACHQLUay
	 1KGgHBEJqVukRmcG7mRZUEyqp7LUCilO8XoGzw/XmGusTUksQ+ThJj9kL3ycnCv4bIsj3
	 1FhcQl71VoP0nZ7nk2Vs4ymWqWeiRoY8y2iWNfNA1C1hHPLFyuTKJk/lY3uBKX2ToF8BI
	 crF4DCNzDqWEPhxikY2VWzdig/zwvtbXoellU+nFZ3bbSr0JaDqaQR+/Jn7RnmAcBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fdx7qB4CMRg38xr7+n3EUob99pqDmsRIudGAZEQGTNk=;
	b=zyYhxvqylt9+qGUHS1Y2sLQqGN00CyorKk8LRzmH6Ecd0B3mXgBpsXMPkuA5ipJCsBcv
	 kRuckQLhXPHFhLl5WFmvoflN8qMvstTufT/X9KRc54teks24zvz9D/+7sArWFNspsKQuG
	 Rv/Tr817uTPIHKqZA1CJjVPnQV7B2w3QupxiL0maq7m5X6WGi6JMDqHBSWNyVA9EGbPri
	 vIdbrNHjS+QIm54+NYhYPMVM1SnmOWtKYVeZ64BEY+zo6+iQoPOvcp9yNnzC01NroiKrT
	 snxCOs89LKB6KzZm78rEszmfGNJyxIbT5FVaXkyXLCCgnnCj0pvhfYb28a6MnHfLXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vew/Aifm";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5033C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5033C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vew/Aifm
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so317163f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326861; x=1797931661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fdx7qB4CMRg38xr7+n3EUob99pqDmsRIudGAZEQGTNk=;
        b=Vew/AifmQvptTZl48HTsaYtwyTWO3jh2gXnzcn86PXQOisN2XBDOGIC82tfSH6Ld46
         G4pJ+8BsCbfUySu1DDwOlG98G2pTQwOI7o+WQtkKUoFQLtC7JqBMKfe56pI+61dq17ro
         cfyDOBCpyhvlPW38UuMsLZPJjI7aMNeQAma5LRkJK9BkCgilKzMSHGVMjOJD4cSqAMkb
         7S8HMxXgbfyVfR7ErBPy2OuE5TMZatO7GA1+wlQ3Z1cug8jfhtNYNKd+LqsJzKzYFR8B
         OWJ70wd4BMNuMqMyV36ylgw3lMsPwrmOFSxbaGlBsUSiJOp/JD4xYggO3Igculm0HtqE
         Q5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326861; x=1797931661;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fdx7qB4CMRg38xr7+n3EUob99pqDmsRIudGAZEQGTNk=;
        b=QwfiUkxGH61sJHCIWyiTrsjShweJDdbuPuca+0XSo+3CV/XzBQh4IjghnScZ1OSE6H
         iHZYyW3waSEU8Xu8orb6K6RJsAWTq85rFkz3C0Pzd1xnzNW9TuFEZz3K8Du3Yvk+n/42
         lhB4SAYHpCGQvug2CxQOssr840tWAfpUVqKih4kG0yATxtv5CIaSkmIPmfeTfrsU8x5E
         ravn/AYPD1DENoVA0p6WBfV5GCVT4r+3O5gQKNw4hKzpKBIx7qmX8zhXEV3IPudRI87L
         bF8Nl3a3L3yDV1aOWAaLAAlTE6ugb1s51GgpZYIdrYuxM2QwiHgAV8cveXzddvl2kkop
         cd5Q==
X-Forwarded-Encrypted: i=1; AL+hErGMcSySiM4X1F3Ukx7sm7wPu1+KwG5jaekjJbcavOX4oqcGefKZCg+ENYmpICjqTo1ePwqJaQ+NQBWRM68=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wukp2enyCMBJ1JwRunfjL5Pgy1/8igaLWhYkhYI1MAOkGJwAM
	7qKDt6H83nffIu8gcIoMIy0ssKFYHyyldaEnyif/EB/ivz4PWP0cdDDR
X-Gm-Gg: AZFdTZeBEAcl+ZOJR/4gEW0j6zg80QAOcXvBodt26Jwn+jtkWn4alXf2vZSNN+KqB6P
	c2Gwjwp2NdtqGThXSN0GcKcDNzWRlcm4kEQMKVwuqAOKixYXabXSXoqCJ1sO2UBgegenFHEbPs8
	xSPMQMai63hyuC7zd+vsC+RiN6n1yRGLPLO6JLPbaIV4rx3Vei4w3Glh5p3r3/DPEpl+xDhJDTZ
	i9/6UOaqo6VPBcsqOkf7ixTcH0JBhchrYXDA+8KX3Q0SmxVwZiZG2Y97k91vqBmOcB6EuVrav2h
	JKbR7kCzDKpgNYjuB5S/glBO8Y2+DBOutjBBMOKW7eJYEKshLWDtK4ZB0GWcHP9IF1u5KADjpQS
	NB2lxDnguKni1Ay8H+1r4twrhBeiUW41tnxAd6+uxmVxCQxs3sQW5v8wz1OhlIsjQpzQddYganu
	RuIj+Vxg0OEFdkr8f1syHYGf0tNTRaD8AzGka0wYhxLuKA2BHT2GM3a680uV0jjbsj4NOV2uznt
	vRghIao27zacbZU5SWynv4Ih52+5HRuoppidqYSVzXB5c1+I8ZyOWC7TOadUqG24mPGaZ0/1SBt
	exIrvszms05BjHnQdKxauaX/lRS0asmTpmWs/Cw8dtFguguWdtyBC9y8QZvV7bAVfQ==
X-Received: by 2002:a05:600c:3511:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc368c4387mr169839215e9.20.1797326860540;
        Tue, 15 Dec 2026 01:27:40 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm62035305e9.3.2026.12.15.01.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:27:40 -0800 (PST)
Date: Tue, 15 Dec 2026 09:27:39 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Steven Rostedt
 <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on
 panic
Message-ID: <20261215092739.04d4f9e1@pumpkin>
In-Reply-To: <undine-1797299964249855577-42b163742d6c16fb@undined.local>
References: <20261211085052.19721-1-mhiramat@kernel.org>
	<c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
	<undine-1797289769047759810-fbb99a4910802191@undined.local>
	<056be5fc-30de-485f-8393-7d6ac08afba8@intel.com>
	<undine-1797299964249855577-42b163742d6c16fb@undined.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 10:59:24 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> On Mon, 14 Dec 2026 16:27:21 -0800, Dave Hansen <dave.hansen@intel.com> wrote:
> > On 12/14/26 15:09, Masami Hiramatsu (Google) wrote:
> > ...  
> > >> This is missing something. Do you _need_ to flush all the CPUs caches,
> > >> or just the one this handler runs on? Your LLM waxes on about how
> > >> CLFLUSH broadcasts, but then you also do WBINVD which does not broadcast.  
> > > 
> > > Yes, as Steve explained, the persistent ring buffer has per-CPU buffers
> > > written by every CPU, so we need dirty lines from all CPUs written back
> > > to DRAM before reboot.
> > > If the wbinvd() is misleading, I can drop that because it is just a
> > > best-effort fallback (and that is not recommend to use this.)  
> > Yeah, it's super misleading. It just plain doesn't accomplish your
> > stated goal on an SMP system.
> > 
> > In other words, you _either_ need a WBINVD on ~every CPU or you can
> > CLFLUSH the range. A single WBINVD on a single CPU doesn't make much sense.
> > 
> > Please do fix the changelog to make it clear what the data structure
> > being flushed is and what the goals of this patch are.  
> 
> OK.
> 
> > 
> > BTW, the other way to accomplish this would be to actually _do_ a WBINVD
> > on every CPU while you're shutting it down and completely skip the CLFLUSH.  
> 
> At this panic handler, IIUC, we can not use IPI. So we just warn it and
> skip if CLFLUSH is not supported. (And need to document it)

CLFLUSH was added with SSE2 (P4, P-Mobile, K-8 era).
Older cpu are still supported but are really unlikely to be used.
They are also almost all 32bit cpu.

David


