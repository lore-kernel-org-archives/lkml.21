Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667588;
	b=lOiDajzPdzwT3ya0asXv20XZOrT/2lBax9Ngy/yRTfCTVoALRryYmPyfNM8c+Cx0ejS3
	 R8KBg3tRvVlM2r74Ev6sqLSNlPJ6o9J0GG/9fnfzF6Hr2I5exEAmFl9n/TVYKjG7iZZ6u
	 19BlH5o14lAJJN0sInvNZ/N4ZxOoExtF4Bib2UcjNg/SXRXKwzh41VdoSxlcNJAUR7MIF
	 W81ZT5gm80d3oBpFzHI1unQkIc6tIazjxvSB00mQUoBhagpMsA2+9lCoNe/ChZEHZD/Rq
	 0rBOmEzRtGJTKSG4deTD37opSfvyjERfH+3UtN66P4/QMHmZ6Z8QDpJxcBqc+RDdUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
	b=l/IXwyBgXapBNOczeeiUx49GClMJK6Z1NpMxVHVkbBdsUAn8WTXDuGzND4UECbJODwuv
	 KAViHlU3fh9HV1E6Gx0wdmg7lBxkTschozI8xYCx5E+KQpfwH20ZoVEbb0mUS7SXb041j
	 krXXHpGYxrF/4Z5uepvJjtUfQueZ3FCOskXIFVL88p+vl2PwgH4yxS57b+QyqwIYx95Os
	 zsWCYFjOAvVF4mxC0pd1vKZLOuW6Br57cc2aa7vV7Cpv5Gc1nMLUlgcxU52I5N9Q7pJNx
	 zRNQNSRmZzz+pI3R2+IrF7iJ1m6AIx9HNWn+/FqmNPEXcOVuIth1afFkgMBd2zDeGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYHcJ1pH;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB13606A6AD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB13606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYHcJ1pH
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20b304c0so366567885a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667587; x=1797272387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
        b=cYHcJ1pHq+qZk9JzVbKcwGi8bkQIbDmK84HkBF6EXsu+/2dI2Ee1BNR/yHCeJu8m0F
         0KPirfIjL+M7v8h4rIBrQtVFtzqR58EPOlCmIRp1SOGQqh6Cqt7/IYoumV/rqYVm0Tnj
         S6/n9BzdFQVbj3fNqmKrn3HRqEkoGGSn+D7NyYJPBRjmldnP/oPVf2G+T0rmo9JcWFrz
         wqIPcuGuA23yWG6LPAnzytz3ycVSFhDke0Tih6mcpKA+Utyeu7q5ys38hzekWLA6B2Tj
         TP49NgcedxBl3lWhvlE6iIizMkulZSVpaqSo6CQBcvHlBuijDktrHtySpYeD5m915yDk
         aoDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667587; x=1797272387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+GrAA9PG5q/aSsomZRWiKqehrRCurcsdmvhCEc321g=;
        b=ZDVzu0fkN/drJhP/I3Vsra1MOxoTkY6NnmbuCJFVKDtOkTb/apCaFRwn3xulaRKl9R
         U+A3w1UogOQFhrewy3fMVAT8RkR1m6RvzSfsAW93V545vAIK/DjUMvo7FhFRj8f8qYWl
         zCaavD4/kXLKsvXT7JK3MKORYtCJ6aLAWdUQvmLxN8Z4Lisu14MshhNtYRNGTBYT2H1S
         7AMu7oVMKlGNaCktqHOwSqJrI1j+G7e3+cnUk/tYzQh7PvhS41hEw9ws/L+XNCR+l++2
         /uK/BGRb16eEAZ20gbS7ZQcDV8fhakhI4doySkF2oLx6gO8d3I1S4iAp3s79cOw3eInE
         IeCg==
X-Forwarded-Encrypted: i=1; AL+hErHgXiWuEuEhNX99fUCOof879EMSwSYx1s8RJupUGSInRm3PWNJXKp9ISvNRpgNhoFrbY6oq06zzawh3wGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mh9Xvj6iqXXRBphfWe/NmScmJ/UX1X4Ha1dnctZU14Ld/lzPU
	dg/GjaYlOVdcPJFPKX6sJk+IHk2axvCCR1AJP2K3SinPYF6YNuGJ9fla
X-Gm-Gg: AZFdTZcUi/eOa+jcf2810fma5UTiqLYUNeQyJPdq4fUM3SrTKoXMSy2NWL4f8+JsrO5
	hFIdM0PGp1q8U61TzNBW6ftTOqm+iORFcramswinKg4wedw5wdQOzOZcAs/M4MdkM1/tuAHpVia
	rh7Yr5Uk4oA1ec0vx2KGm14eRI+bIaQWcJSI40WBD0W3zHCLjkWEQYFLgErsFFCJ0I/jKKYb/27
	SZcwPdAYfNK7eJWPabt/grEz6GG+ml1/w5b8y1VgfhOrcoh5IoiiHX8gAAQaYRCulXOQlto90Qr
	YEZjEYFuWdiY+ON4WWF1aPZAV+q9laQh0auQqyPVlBzqd1hqYgXpMszGlnYa8uy4w5LPDuHtrnE
	MCxbF75E5150RBA2Uk7igu3nDoqGrzlvYp5mqT6gDa7Vbyl5sO9QIwcU6npJ7ddACHygc+q4f5M
	zxWTD3VTs2AB5CQGK4ciieB6sONnbsuvoXYX5/BT6iA70zhjp6FOt8IbKnMOZ6A55Ww1x4bAx6P
	lSCazkk9Cv++ZVnRVu8fqyI8mlHS1UGlHgVsSjpIlMF638jkVjWZr1/T/rLV0WBwEAUNp4RFrwe
	vwfgNwDskl+psq6vf6+VcC8DmZNHPDoLSGFz4kyOH1Z250YMwjL4S3Nt+Y+E8BvY
X-Received: by 2002:a05:620a:29d4:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-94a82f12a0emr1764247885a.80.1796667586586;
        Mon, 07 Dec 2026 10:19:46 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47d6f9sm982820185a.10.2026.12.07.10.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:19:46 -0800 (PST)
Date: Mon, 7 Dec 2026 18:19:41 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: deduce@gmail.com, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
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
Message-ID: <20261207181941.3384cac2@pumpkin>
In-Reply-To: <axbZLf14HnDcko0K@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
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

On Mon, 7 Dec 2026 17:05:01 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> Hi,
> 
> On Sun, Dec 06, 2026 at 10:19:15PM -0600, Lawrence Lin via B4 Relay wrote:
> > From: Lawrence Lin <deduce@gmail.com>
> > 
> > Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> > adding weak function"), ftrace_module_enable() checked every ftrace record
> > of a module being loaded with test_for_valid_rec(), scanning the whole
> > module symbol table per record under ftrace_lock. Commit 976c208caaf2
> > ("ftrace: Speed up module enable by binary searching module symbols") made
> > that check binary search a sorted copy of the module's symbol addresses
> > instead.
> > 
> > Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> > mcount_loc table") fixed vmlinux at build time, noting that the real
> > solution is to not add a weak function into the ftrace table in the first
> > place. Modules are not covered by it, and still keep such records: a weak
> > function in virt/kvm that arch/x86 overrides inside the same kvm.ko keeps
> > its mcount location, has no symbol, and stays in the table disabled as an
> > __ftrace_invalid_address___ entry. In an x86_64 distribution build of
> > v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has any.
> >
> > Do the same for modules when they are loaded. In ftrace_process_locs(),
> > after the locations are sorted, find for each symbol of the module, by
> > binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> > and zero the locations no symbol marked. ftrace_process_locs() already
> > skips zeroed locations, so no record is created for them, and
> > ftrace_module_enable() no longer has to check records or build a sorted
> > symbol array; drop ftrace_mod_syms and the enable-time check. This costs
> > one bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> > time once at load.  
> 
> Are there good reasons to have this code at all? Wouldn't it be simpler to
> mark weak functions in modules as notrace, as proposed here
> https://lore.kernel.org/linux-trace-kernel/awFSpF86nx3t1g07@wp.pl/
> ?
> 
> The one reason I can see is that those function will be traceable if not
> overridden by strong symbol. But is is this really worth the additional 
> complexity and module load overhead just for 18 kvm symbols and maybe 10 
> more from other modules ?

With so few weak symbols to worry about, why worry about the optimisation
at all?
IIUC all the ftrace requests are first looked up in the symbol table,
that lookup won't return a weak symbol so the corresponding ftrace
entry is never referenced - or have I missed something 'blindingly obvious'?

I've also been thinking about the table for the kernel itself.

AFAICT scripts/recordmcount.pl locates all the relocations to [_]mcount,
build a list of the addresses, and adds it back into the .o file.
The kernel link merges all those sections together.
For arm/arm64/riscv/s390/x86 the table is sorted at build time (by sorttable)
otherwise it is sorted during kernel startup.
Kernel startup also patches out all of the 'call mcount' calls.
At run time any ftrace request first looks the symbol up in 'kallsyms' and
then does a second lookup in the 'mcount' table to see if it is possible
to insert the trace hook (loosely re-instating the 'call mcount').

Why not add a bit to the kallsyms table to indicate that the function has
a patchable 'call mcount' and remove the _mcount_loc[] array from the loaded
kernel image.
It ought to be possible to do this in scripts/kallsyms.c.
Still run recordmount.pl, but make the output section not have 'ALLOC' set
so that it isn't loaded (is that possible??)
I suspect it also ought to be possible to make the table have relative
addresses (like the ones kallsyms generates) that ought to make it easier
to parse at build time, especially for relocatable kernels.

You do need more than one bit, on x86 there might be an ENDBRA and I think
ppc might have 4 or 8 bytes between the label an the location to be patched.
(I'm not sure what arm64 looks like, it has an offset of -8 for something.)
But that is a few bits that could be added to the symbol name entry
(I'd probably put them and the symbol type (currently compressed with the
name) into a separate byte - cost maybe 4 bits per symbol.)
On my x86 kernel mcount_loc[] (8 bytes per mcount call) is pretty nearly
exactly 3 bytes for each symbol on kallsyms.

Does ftrace allocate another larger structure for every traceable symbol?
Or just the ones that have been actively traced?

David

> 
> Regards
> Stanislaw
