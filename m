Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729358;
	b=ilx9936WXMD/DYyhfuEK5sXDJWVyld+G8nFQf2LWJudnlCUrs8dykUAItnL2vE6uXkOV
	 fcEUkA4Je/6uR0lTCK4JolNwKtdfqTUt98M2S/zz+ZjrT13Jt27F+2sveuMl8oJNDLqDu
	 ioDAOlvxMaZi0EcnMNWQ+TLq+Bg552q+ZcGK8yLKu/PwX1akPdRTxIFzqfzCs3TL7t41Q
	 zMLi8DS3PaUB12VNnPaL+TMKDLp1slRb+VTfoRO7R+tu0h3wH+0divLOSrVJTbQGqnr7s
	 9aZV+H9lAS34/4dBZgeu+ijAAeuTmt27clSRFP+gSLXU7n2P9GsBKmj5FbdZqsOFFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yhJmD2xbpM388NHPDgX+gG3Mdnhg97/tUlRa55lLFL0=;
	b=UUFn9FPlois+WC295MVv1br146+Tvr8a/MRS32P6kBlRbPXMsWAAsdYRGK3I/WpiGEAG
	 rtUgDlkVT/OWKeBt7d8FhPde67/dYa6ieQ4zDN3vVb5aDZxno6fu5dwJ+cUe4bwrkeo/g
	 dNrKC9mZSjSggddMhaA25EN59rI1gVPCl3VLdaUAR67F/9rqY3/zltSjELkQ0t4BeBTc9
	 A/ijNnCF1Sc+N/6x7rXZ3VTX9JPkefVuffpZjchSddSUyJUdrHCE1OrLOQHxUzaWlwTdi
	 AeOMQdBSkCbbpZPsAaDYW2omC64CrsKSichMNtUqY7jsbvLbAFv6z2KQztGmcQX/Ywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGbGHqWK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA4E606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA4E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGbGHqWK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so4395914f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729356; x=1797334156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhJmD2xbpM388NHPDgX+gG3Mdnhg97/tUlRa55lLFL0=;
        b=tGbGHqWKzBl1eCT5FQwqc2tTO8ByVOns8vLIsJZgBgXCluOyoKkjZlds3RKPh8b8Uu
         jKtEALCoPjS41niq528FvB4qmaPftZK+EGvJuBWfCqURZiLVkm2iHt271SSJjjfPS4bb
         SFwQMS/xBUGmIjXIgxsiRmi1OkkHQyyxbG9YGQALnAJpURJJTBMYu6S9DcHifgKMbakd
         xXGYvqEhIXvtYv8gR7QveYzjVK1dTIPqfyvdwAk1IEy8oeEBEHGi47oJzWWZLXFXVGoA
         /mZ+GUrCk8aQluF9V+hAdPwrc0rkkO6cvWzsb8G7GKTBBGhUAgT/n/nYrL1WQPYPk9Kd
         X2zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729356; x=1797334156;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhJmD2xbpM388NHPDgX+gG3Mdnhg97/tUlRa55lLFL0=;
        b=x84C6MNz0CaG9aYrb9xuSb0SvYU1Ne3hKPCzyMzc3Gls3a8sV9hG6mSUyp5o2x/l7t
         c0Hk4gu4YP1xnYoMONP9zeXwmDhPA8XLTRHAlYAIR5yoNLvCK7f/ZPEWpKPbPF/Z1t3B
         MQgmVs1LXJSQuAbxkRTwSuk41Z3SBu4G4w2gShW3Sv7DC9r03Twp2a6kOHALGJagqAim
         mp4vMcXcTrLQbKBPEgEV0RJr6UeLQyCWlRy8pw2EaLIYohKRFYQOAKxgbj6qdxI3Rx8V
         XUFM/uR1vKgRfWzDs2UOQv0kyrXhKH3PAHx+h6eZqLuHlHxY9cBG/HTqWNhQt5+EfEqn
         9E2Q==
X-Forwarded-Encrypted: i=1; AL+hErG+MWZgvkABuVMJZa7oMAer80vnXMVod5dWgNTzLtqM74R+wqvcmV6NDIg8fhDPj+kkzKCLWKNj5tZgfYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDofcTnfh4sNb/CrDOJh79lCdxJZzPAay+BQ+ZoY2g2Dqge+V0
	LEdBbuy/H6XzfA+Keg6Yizz3j4seg5Bv2WcAGb8Q55HKWqUhfsNAwq06
X-Gm-Gg: AZFdTZdKOKZEHeGJTsRUtTLBMtBb17cqcqDKGO/6suDUL5q4aKONxggut+YftBh8tWX
	2NJ+M2SoNKRCc2DiaS9wJgK1iJomotTyAb3evicz9C4p0dRCu3aj6tTbU162QKw3tvdz3mAjdht
	qES54HMDcPAjZeJXGw0+KoZB/95qCHx3pAb0gAG7SD+yq86OnR7a3Z0Rfsp1+dUOziCKtWOB2x2
	VYn781qgrdkpNVSFyOwLLah5InnuBpPDb2oT24+q2MYY70zc+TMTM1YSSgFbaGlYV9c1I8V0eXj
	uqfKrDichEDE53h50FN0wsY+VK+TjsYaVVo9pA9uwtG2T1NkjZsdLmdSubTG88dkhM92ugKmKx0
	3MmVuwCxTVE62hCcOmaHU3TDWfgc/29NOc44zJrZsS4OVgF41bYX6KQ3ev+IZUaQHOrtaJqcunn
	WQ3PSbro0Mx3WDOZFtaKBiMHcTJuI9NAIDTkrmn2wD2VfJuLXVDAKFnDGlMAXgKYjdXUtv/i1Fc
	y53pubZxU7vcwMDzQe3ZB6QlLdOltZSk18PKB/jqPvYfoFZKADgokpPlE3+SvFoLjwy19YVtati
	VqbnMmrfF+aMVo8XNjS10uj3mJuZ4kT4lFLvor595jUkMxBJXMeuG9lrUG7qfECa
X-Received: by 2002:a05:6000:2283:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4d7a608390cmr17298249f8f.25.1796729356185;
        Tue, 08 Dec 2026 03:29:16 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29276779f8f.28.2026.12.08.03.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:29:15 -0800 (PST)
Date: Tue, 8 Dec 2026 11:29:14 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: Steven Rostedt <rostedt@goodmis.org>, deduce@gmail.com, Masami Hiramatsu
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
Message-ID: <20261208112914.689f047c@pumpkin>
In-Reply-To: <axfbqM9a1IV-qRjg@wp.pl>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
	<axbZLf14HnDcko0K@wp.pl>
	<20261207181941.3384cac2@pumpkin>
	<20261207133246.566a3ae9@gandalf.local.home>
	<axcMzCDtSkvU_6Oo@wp.pl>
	<20261207151259.6856a23e@gandalf.local.home>
	<axcevklltJ7smt4e@wp.pl>
	<20261207233121.3be2a7f0@pumpkin>
	<axfbqM9a1IV-qRjg@wp.pl>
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

On Tue, 8 Dec 2026 11:27:52 +0100
Stanislaw Gruszka <stf_xl@wp.pl> wrote:

> On Mon, Dec 07, 2026 at 11:31:21PM +0000, David Laight wrote:
> > On Mon, 7 Dec 2026 22:01:50 +0100
> > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> >   
> > > On Mon, Dec 07, 2026 at 03:13:09PM -0500, Steven Rostedt wrote:  
> > > > On Mon, 7 Dec 2026 20:45:16 +0100
> > > > Stanislaw Gruszka <stf_xl@wp.pl> wrote:
> > > >     
> > > > > > Now, I forgot what's the issues to doing sorttable and removing weak
> > > > > > functions to module code at build time. That would remove the need for this
> > > > > > patch set.      
> > > > > 
> > > > > One possible reason is the build-time overhead. It has to be done for
> > > > > any build module (or some program has to be run to filter modules
> > > > > without weak symbols).    
> > > > 
> > > > That wasn't the reason I had. It needs to do the work at runtime too
> > > > (sorting the tables). The overhead of this is really small for build time.
> > > >     
> > > > > 
> > > > > What I'm proposing is essentially like:
> > > > > 
> > > > > #define __weak		__attribute__((__weak__)) notrace    
> > > > 
> > > > Yeah, but this then does make it impossible to not trace weak functions
> > > > that are not overridden. It may not be a big deal for you, but it removes
> > > > the tracing scope.    
> > > 
> > > Yes, that would make them impossible to trace. But we are talking about
> > > only ~30 functions. All but four of them either return a default value
> > > or have an empty body. It might also be possible to make those four
> > > functions non-weak by using CONFIG_HAVE_* options, but I haven't checked
> > > that.  
> > 
> > Aren't those the functions that are overridden my a real function (with the
> > same name).
> > The ones that aren't overridden still get called and you might want to
> > trace them..  
> 
> Well, yes, my concern is the cost of keeping those few functions
> traceable.
> 
> > I'm not sure whether you can use a weak symbol inside a loadable module
> > as a stub for one that may be in the kernel.
> > I'm pretty sure that works for userspace shared libraries.  
> 
> FWICT a weak function defined in a module can only be overridden
> by a strong definition at module build time. So from the .ko file
> we already know whether the weak or strong definition is used.
> 
> What is causing the problem, and being root issue here, is that
> the linker leaves the weak function's code and its corresponding
> entry in symtab.

But doesn't the tracing code have to look up the names in the symbol
table in order to return the names to the user?
That is a slow(ish) path and the symbol table has the weak symbol flag.
What you need is a marker in the symbol table that the function is
traceable - then you can scan the symbol table and return the function
names that have the marker set.

It wouldn't even matter if the 'call mcount' weren't patched out of the
weak functions - they shouldn't be called anyway.

The combination of the 8 byte mcount entry plus the 16 byte per-tracepoint
data is about 1MB on my system.
Pretty much never used.
Yes, if I trace all kernel functions I need all the per-tracepount data.
But that is a very slow path and slows the kernel down significantly.
(I've only ever done that to find a call graph.)
Even if traces are added, they will usually be to a small number of
functions (to my mind anyway).

That is really true for both kernel symbols and modules.

Big modules probably ought to have the compression (etc) done by
scripts/kallsyms.c done on them.
Ideally at build time, but I suspect it is doable at load time.
The patches I posted (did you look at them?) speed up 'lookup by name'
by a factor of 18 for kernel symbols as well as improving the compression.

David

> 
> Regards
> Stanislaw
> 
> > David 
> > 
> >   
> > >   
> > > > There's already work to remove notrace from inline, we    
> > > 
> > > FWICT there are tens of thousands of inline functions, so that is
> > > indeed a big deal. But weak functions in modules, IMHO, are not.
> > >   
> > > > don't need to add it to something else if there's a better method.    
> > > 
> > > I hope that method will be simple and fast (no code is the simplest
> > > and fastest code ;-)
> > > 
> > > Regards
> > > Stanislaw
> > >   
> > > > > [But have to deal with possibility that __weak can be used on data,
> > > > > so introduce __weak_func define and use it for module weaks functions]
> > > > > 
> > > > > This should eliminate the need for handling of weak functions in 
> > > > > modules, both at build time and at module load time.    
> > > > 
> > > > -- Steve    
> >   

