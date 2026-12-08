Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744407;
	b=tviYq69fQNaMGkKt1R6diziYXmT4boI01T7NfMxasGCARSYgvQz/LfdcCf70s9GR5Cg6
	 VzEj55eQCPOmNV7z3EaKfpFUgtiHPj2LiYoVG6uVLOrSIehw7Vd9gqEgXudxVEsCSDYXD
	 f0eJDUSL77/4sm/HltE8jL/LFeHg+1mFQhT7CX0iB29ZoWVe8EBojNBlRufCruwpfK/IM
	 RUfsHABJZPVQ1gUar96pKT336R6ZhVDUEOkkgW6QfudxmfJbN9esaF+XWzyQmd89RosbQ
	 cJlo6IDW8YC0Gb45t73FPTRCvKGRczVoLyRIi3VS2xBmBqqLu6ayLajg/y8u014x5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7KqWfWHzbtOt2fzV8L+027WssUqOhhPQ1L+E+/xxatY=;
	b=Kd5pvFbonWwdpxYQorcnA+KDjb8WQp8qjdt03u3zy6zTAIgI7xjGu7umw0sczrbvXGSJ
	 pgSg3Amn6r04s6Cwq4wjeib6eoU790I7+FuwyIJxB7RY59BEYXAUCC7/IFNqfuPsz78bg
	 9/Meynu7ikn90Fghay9QTAmpCNNXrSThGPintm0y9HSHdobm2URjyBYQVHbBYcf/bQprW
	 MSysgtH90MH7GQ3DpuRIWKXsRtcztz0hr9c4CUYXZt++w46LhomcqWRySynvbZracv/v2
	 /XGJEKWAVG8E4UwkFRWEQyCFvwRBrxvXnazXx4nC/x9IhsUx9iy6yU41MXLrkWAlE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVfAjCAR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69F0606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVfAjCAR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so33631775e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744405; x=1797349205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KqWfWHzbtOt2fzV8L+027WssUqOhhPQ1L+E+/xxatY=;
        b=mVfAjCARCx5cJMBReAm2pZKZOSU60gQwSaqgM3gdeVz98m8qyTwKQu2yA0tLuN4E35
         5/v1OUIBtJLk+NA1MljpvGpY1uw+3NYStgY8UCII7owaQQl+MGIcO7bUnXPcXHHuRtsA
         Ju44bESgI7sk0FY5pFcWJFdlPuj7oz6o1tLP8fhy3wgWxSj4oYO80K80yFvA5sfZ79Zq
         rdSEkmbmu6BjhVMGI4ZxwjiQcb+Wq36H+ElhnHLd3Vzn7+aQzVnladrBB/Vwy+dJhl9Y
         XfdaYoTCeIPv5gEQ/BSV/NFNRy+zVqc8nrJbeRp9NrALwuijD9SZvu9o0tD5xNLc5NPl
         e2Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744405; x=1797349205;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KqWfWHzbtOt2fzV8L+027WssUqOhhPQ1L+E+/xxatY=;
        b=NE7Pm9nxt4yU8Ytkfk4wWHJ7DgiTSqEKK6olPYm68cJd/rVy2moAYc1bV0FC5Qj58s
         TK9kIrScnaQ1YAfR2JZQCGCl4Dc5iu8ed92YCiJyMUm4Hom12RvjS2BcQgjNGHGbRn5W
         N53ZPTRa75pUiRlKznHxbKfHvdCHCRVcLuGaMUEw9owPPP9RTFzh2FRCQYDKUMPUUfDD
         A3qZq9xG6GhyWknjKEkjrQMFN7ApSo8V5Ao9TLO7LukVAtRrXcdGeyyqxIqZU76kRds0
         UTPULEwta0SUTfhMW8BJBFj1L+Fn5NIEOBZVy9UEhJSYQt3gLbNEUBod32CM18zFF2MO
         v2mQ==
X-Forwarded-Encrypted: i=1; AL+hErEcbfWDKj5PVBjviX+dfQhatVOnMrnI7djmHfEyh0w6MRmdnqy7Zjs1HGTBTLVNRsaodfalUzYtu0NNJok=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZKEjZi5oOL3jVqOT75IVruM2NxTVbiTjOCTMXBjoO9mccpChn
	dnIVHrhsRrBtMMonXyU/afDZ9RyTDVj33tler+DXofF+o+9Hr0ThOt0ecsepac24
X-Gm-Gg: AZFdTZcntOaCdgf79IGEExT8Rou2oIzjbFq3MxiSs5Krov8dqOyprAiGenexpiL7qlF
	vS3jvMY8ZsOO2XzvRsQHKWqziNmwln7Srnc+bngrZjGoINh1Bv7y3Nu+XWBpJMQQFBRTN782uW2
	zDa/uEOIZ/y5v9OUzY+OkG7wXk6DilAixQzFGkZSv+j406rI8pTsJin6VUXFlmXbmQKGs+K6rFg
	elC93bdHUMXKnVHibaDzZgy0TC5VRonOShweKU9rPaMAygPAy9HlCWDlzavDYEsFy6XR8LkIwu1
	QbDRxlFVVJfUWo+bT57FByFRVQJXoZXwFzEkTUOgvYnn8Go2Q5ERzSPN1B2ORxtYtu9a4D94kbu
	Ygdf843zAyUud0hKyQOo5BQC7HKamPK8tvja4s6J6UhttllXLO6v222MEhs6n0hhN/65wGCnhjf
	Aclz0H6yFJvOU71DW4Q0D1eqfV5AF1PNSsTwrm3vvb/UC2xLBDtdJIdQFf9Fv4ZNJ2P1MkRPKAW
	guNJqd275hFPEvrYXHobL/2UVKB8yF/o5hwORt0DC/uPS/JajzqkijLpUJms2qs4zFjcYs+EEaA
	j3d9p1lhk8OVhdATzu3G5Ll7SmuyEREX/OayJYaW8n3kS6c9cu2/C6EHT9KCVyde
X-Received: by 2002:a05:600c:848d:b0:4bb:6947:3e1d with SMTP id 5b1f17b1804b1-4bbeb8eb88amr246457895e9.20.1796744405063;
        Tue, 08 Dec 2026 07:40:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bae488sm95804195e9.4.2026.12.08.07.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:04 -0800 (PST)
Date: Tue, 8 Dec 2026 15:40:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Stanislaw Gruszka <stf_xl@wp.pl>, deduce@gmail.com, Masami Hiramatsu
 <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261208154003.4de9ed25@pumpkin>
In-Reply-To: <20261208093217.78d9ac07@gandalf.local.home>
References: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
	<20261207233121.3be2a7f0@pumpkin>
	<axfbqM9a1IV-qRjg@wp.pl>
	<20261208112914.689f047c@pumpkin>
	<axf6aCvtRMOljYGi@wp.pl>
	<20261208093217.78d9ac07@gandalf.local.home>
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

On Tue, 8 Dec 2026 09:32:17 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 8 Dec 2026 13:39:04 +0100
> Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> 
> > I haven't looked at the patches yet. The idea of storing traceability
> > information in kallsyms sounds reasonable to me, but it would also
> > require quite amout of rework. I think Steven should comment on that.  
> 
> The thing is, the tables have to be ordered by address not name. The
> setting of the events are done by name but that's the slow path as it's
> human controlled. Finding ftrace locations is done at run time by kprobes
> and other functions at execution time (hot path) based on the address of
> the function so the way the data is stored is optimized for that.

Does that need to find all possibly locations, or just those that
have already had a trace attached (normally much smaller).

> I really do not see the advantage of storing tracing data with kallsyms
> especially as a lot of symbols are not traced.

The kallsyms code has three big tables:
1) Symbol addresses offsets in address order, 4 bytes per symbol.
2) Symbol names, variable length records in the same order as (1).
3) Sorted symbol names, indexes into (1) (current kernel) or (2)
   (with my speedups).
There is a much smaller table that contains the offsets into (2) for
every 'nth' symbol. Currently every 256th, but 64 is a better choice.
The kernel I'm running has 124k symbols.

The mcount_loc table is 8 bytes per call and has 47k entries.
So you could add 3 bytes to every kallsyms symbol for the same memory use.
All you need is the offset to the place to be patched.

kernel startup reports 46k symbols and allocates 184 pages (16 bytes per symbol).
In total that is about 1MB of memory that is rarely used.
I'm sure that could be allocated 'on demand'.

I just looked at amdgpu.ko.
About 18k symbols in .text, all but 250 of which have mcount_loc entries.
Most of those are perf_trace_xxx, trace_event_raw_xxx, trace_raw_output_xxx
and __bpf_trace_xxx.

David

> 
> -- Steve

