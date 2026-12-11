Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981768;
	b=ouMeuo63pQwZTPbyaEuvPCn43qqC78oHP2NzYcA5Z4Le6Yk/2jZAeHztrn2uaywSIz2g
	 CMD9QQHd7KKIykAdApdTesekgY++3Ye7eZ8oUCAdyTCOF/FXxnbP12fiojatX7BlWD82r
	 0FC3STBafA/eXInDPt0YSDWfXd4aAj/RsozOEcgvQDsu3Dmh6hWquA74f7h4f8GqZe4zG
	 gK1NOpadlH9irSJlJnH9wW9LXPFmHBdrLIE6Udbk+Fqos6LVzPWK6foDbHquNPaiElvoU
	 dizwqfCJzHTaKFy8CAihVXQWjjip7dXHoOFm2Ej+/lfzJbuXEZ46FwWXqWCpLkHRgjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
	b=1MEupFDScAfVqT/S71qFL6uEaUGsyUnJGEfSak7E7vy0uKiVyYtGug4Ox14VyoXZqFD7
	 X94ZNj04fAC2PVnxv+s30WolZ3Wd6DK2lPZzcO0BKTPfAHA3pxpU+1jXY2H28NTEiYOiL
	 3yCV4BEtTudQUjUCUa3zczZil6LL27CPnuhUrDOI2OhkDcrLMnaj7o4JSL0Vrxf8fcWy9
	 aOACIa0Qm8bz52xu4IXbcEUl4UtuI6rJEL5gnxSz4M9te6P1B+Ra3ioBnjY5esPGL9BOH
	 ADPqamokiXcQ9zE29paRstCQC9nCuet4Z4zk6vqxLbsYgcRYgond3avBsQo/Uptdp3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAykcTHZ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503FB606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503FB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAykcTHZ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4649555e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981767; x=1797586567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
        b=TAykcTHZbE2FcvDtHNa4HATaO9ltifO83/4wUvN3AGsBXA96DN9GIGJfL4C1z2sYr5
         MdI7kLu5cRUbPbSrPL6tcjI2IqWpHOJTZwrfqJAfFOffEdVyBs3owbqiXMvpI13UscZM
         AIdl8JtQGFhYmoe6L4/xvLqIXDKMNRrObKqHiaedBvcRS6jMDlddwOIMy0KGVkYTSIoH
         krm7zEFW9kDUpX2MUNyXyViNoTJbAWImnFbkJ9qnxsRiFCaykj76XvW4S8nSa/4+sO6h
         jfb4m4WGHrojxIKR6UxKc/c8aOzy577jov5sfgUhgK3h46k75eUrIs1zG+JWziCeUR8D
         le+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981767; x=1797586567;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogos29G9WcHqNS3VsCo2KIrPGb4gBg77We4jVij7iuc=;
        b=rudixMsX9ZQGZNjP2fTK6ueNXo1od5/x335gwDKr7DWA0A7PKydm/zqW4SPi99h75T
         lvieo31nRGz2OEbFbHRwmj7IXxsam+yfxGl+Q5dajJCbw4aYfSdCHYxp93yum6C2l3+j
         fzUCQ8ANFi+0b0kekbQenEdgeFBYrxllghJWEIJOz0sSXM/1JKpVggfDpsplA1w5rpHC
         1yc8H4LqgelZ98Eu0JzdR7EBs7aHisE+Q/SNGuXGmUVKfV2Oy2oPdD1xl6XRJwo9Bbl5
         ZggUg4eWt7b6Srg9Sgq5JjnTaM0N0jJ0mfHK4OMkUtSCoo2PZ7fIgsCwiQBUPv93aH86
         nxaA==
X-Forwarded-Encrypted: i=1; AL+hErGn6OsMyzEkctRmotExajMl+x2TAuikPoVw5O3DkbeR7pX6FgLXSKgl5N2TWEmpD1Yx/sqfUBOTCpHNwF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cFZil1Ea8hQ5RX90T9eRFFeYJVH4FkKDRm2hRCHkAsOuHYN5l
	xMUNkFkYu5CqcLcteSwGVlfkiG3EacD7PFpsVtPYwTi7aDFEYwHpr7p4
X-Gm-Gg: AZFdTZcTk8pywPvGkT7cNjtzTYpG0554DkLH7q7caUzv1oPMyIMzk4yDRGV2FxmW2DZ
	Js6zqJ+fHLRkxSNllQGU3DKbUbGsevq6E3OPhL/eRqssj4qbmiVRPHQaZDb6La2owv+AmxiZpie
	IpgfZ8I0BlO2P14nP6eyn6QBYGMALGU1mYQr0XO8saI5PT3JMwdOB6mjsLO6Fsxmk1YJqFGHu1A
	oND9yRUvvabI1wh01cyF/+Ow50vJrtUUPW1XGc6aoDLvUYc8O6BE7/9q/4OwrvoaqSzPq/YBW3H
	PFN0gLxZ2FN+fNbiOFwdoe4+uh5EN4J9HgMehuokPknSMAXyQ73aaLmVnhQBS9nwS4GhFVSrAzt
	nL0ZYxuKyuRyk0CmmdrQ8cyqKRksUBsMJmkLsoE6ynT7OnByjUHRQO/gxOz562Nj8t50GKAy4bs
	aL+eHGc+sKiqAvFRIYDriW5aTG3nt0rulBja6En6eYr28AEEv0ZRYqt28xBZuRPcDhiHMbxQ5Zd
	YrROYZ4ltyWDQ1jpo1Kg0GbGZC9Sv98tRFc6f/SB1yayWSLQ6hTPAZNMPH7o8TMcNk12zMmleyc
	1dnCU7Mn7XWmREoadJloduwupqr95KrKwf1NGOc66mRhvS3xcI0wmXxjFvVKjXwVbLA=
X-Received: by 2002:a05:600c:1daa:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc27be245amr36369075e9.31.1796981766462;
        Fri, 11 Dec 2026 01:36:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm32030355e9.9.2026.12.11.01.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:36:06 -0800 (PST)
Date: Fri, 11 Dec 2026 09:36:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Lawrence Lin <deduce@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261211093604.7a207671@pumpkin>
In-Reply-To: <20261210170918.983659-1-deduce@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<20261210170918.983659-1-deduce@gmail.com>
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

On Thu, 10 Dec 2026 11:08:45 -0600
Lawrence Lin <deduce@gmail.com> wrote:

> They differ on a module whose local symbols were stripped. After
> "strip --strip-unneeded" amdgpu.ko has no symbol for 8234 of its 15957
> ftrace locations:
> 
> - for-next disables those 8234 records and lists them as
>   __ftrace_invalid_address___.
> - v3 zeroes them along with the weak ones, leaving 7723 records. This
>   is what the sashiko review of v3 pointed out.
> - The build-time kernel keeps all 15957 records, as the weak ones were
>   decided before the strip (kvm.ko still loses exactly its 18). But
>   with the check gone the 8234 are no longer disabled, and reading
>   available_filter_functions hits the WARN_ON_ONCE() in t_show().
> 
> So deciding at build time is the only one of the three that tells a
> weak function from a stripped static one, but ftrace_module_enable()
> then still needs some answer for records without a symbol. If it keeps
> the check for them, it is back to what for-next costs at enable time,
> and the build step only removes the placeholders.

Just zapping the reloc type a build time doesn't work.
The full list of relocated mcount_loc addresses is needed to patch out
the calls to mcount.
For x86 the 'call mcount' could be converted to 'cmp $mcount,%eax'
(both are 5 bytes) in the .ko file at build time.
But that won't work for calls that aren't in .text or for architectures
that have absolute addresses in call instructions (nios2 at least).

I wonder if some of the work could be done by the module loader?
It has access to the entire .ko file.
(I've not looked at the module loader code.)

David
