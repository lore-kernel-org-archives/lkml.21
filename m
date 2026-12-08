Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763349;
	b=ratYTu5CuQByQ8tbzONzNDeZ/UeUIt6j+g38VS4N4pqwzCOR5Uwk6VtA2Snh7GrvfLdB
	 OFBVPm9Z4plQJZHvVIOVQEgBge2wF0o3nQqBO1FTCWiCikSGE3gvXMCEALx9leHC8prOg
	 iwTRxxavd9pXCCSUSgPLArLZvPbPaKO9PwUVQX6OfT75oYTcWwh+IHtkLS0GmotuPMAe4
	 s5LPl1zBANHFtjQzvxX4oeyoUQJRFrXAGWpQLK63G9XKt5PCF5BhdRzW/6mMhCXqDr9zE
	 pIziaAViiLakyVxZ72DIDDofqgrQ2J8kUSTjqkDG7Nc4lIXe2VTSfHHYQGg8QXauC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
	b=PFrshLPkSkFwl+QjR4dJdOxiLgNJXl87kLr8c9kTxDQy2E0eqTjoJDcu3f5K16VLn5k5
	 sEH+s0+Gju44d4czfzqgA967pG3pov7bEqxWdHTm2WALz3hrWYJ+5baHH9xnequ4ilaLZ
	 EC585IUFqtn/jS1LFN1D4zd3KPHNdW2d9zxm/i5SDtBCR6Snwh5ZUh88iHFjWV2qi280O
	 meYihzXCR/l1DX2bx/1bWlIFbekrCotVEh2kmORsrLJYO53++Q0Y+UyR7EW8qOsxRNwOw
	 aOZHYpA6MFrrVR9eQmZoeGjX5xlD4COo98OGzn1M9y0gGnA2mBKBNHQ6JJQLRx967TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qJ2sbFJb;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65321606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65321606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qJ2sbFJb
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d543b6b6so2046107b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796763348; x=1797368148; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
        b=qJ2sbFJbsMhem1xGrw3CsVAzm8c4D3Jr731+jNZt9gOITF6cHkMklHi39V17XoEOys
         hyDu+wqo+6k/60qInjfTrMaYXxSLACuH4M8IewU4DMMsVASaIXx7oPj8WwHIzA/tkmB/
         Ci0117E/3VKQuK2J3jA0gKruTvkD+qRcWj9QE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763348; x=1797368148;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
        b=fl0tp8JvN1d8lqGb2RcMtzeRjstXt858iOdIn3ihUW1QmU5SepknakGDVGkR2QEt5O
         M5hHlglkkd/agkXN6phXsVdblBCwKoIqF78HPjthdLAEMB/TYBwTqaHYMtiNRBAO0r7B
         UwnhzxynCXHP6tXTCdPbkv4r0dV7q82LXrqh6yuTkYLNwoSNhniq0b8BRoTsWZPeB22E
         KwCaAJlW+zlVG7SIBa9WLa+HucOHFrfYj26gSEqQEAK1ADzXfXzSWtRbqS9FlhGlyTrr
         l5bTHK128Uckv2zK5UXQl65v7P+YB4OVGr8x5nXQT3g4LZPxEcG5baLUSAVo3crm09WD
         wNGA==
X-Forwarded-Encrypted: i=1; AL+hErHpwsCkf4OPR/01f0dvGscbA2ZSL/mE+BCbmuoucpcuYChfSgwlBWQJ8wNNkpz7NS/dIRkCU1yqsNSWb0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMzI7UJcTn+coGhKzhl2hpO7yM2rhG7xmMLLLRMEY84lklmzT8
	t9jG+qj7b+i8RJJP8a75tw74P6TUJezp9zUlbED+2Wm8nHwAKlvDZZRCkR11JZbf9oRXD5yNH1U
	SVnjtZ18JQalIZw4=
X-Gm-Gg: AZFdTZdzHX5C/XbMRtzmVJ6rgtrya/bak9Wy4ar5bmg3Z978F6/t6e2au0UVd4aEWdH
	Rz5mUfzp3YVbiTCEqbg+PlJdchwaEN3c21ERl+IfbqwRdientGARVr2gQkqlfdCSTkkfaZdKaEF
	mycGjzZdm+I6tHz4EYlcA/Z9M18yXyJTJ0zkA1mmi45WGlrbaCXyZhUNaJ20odMAXWgg42qyh8W
	psh1ZW/QuqFWdDbhmm0OI+wbNTHRJ59AtVbBx3igsqFpCUjJ1aZwIGcdaJxoR/PLrIjgeImluuQ
	G+aJH3ERRkZ1rBM7Y/eqRqbgdAHR0XjjIYQOokTWW6mXQlKOYkuUG6AgHf+pQxQw4f4txVypvkR
	+II5BU5kLDNEF1jvtxbYGhqMm3llm97GSIswlgCb4Yb9ogrGGzEZ1R0Rpgv6La5mCYspOS2foO9
	bL1PLsgIQkVBsL4Hslwzx8nbiXlxsv1ZrfFyzb82r5HZnZalQoeNGknDDBE9d0QMgQNaU1E1Ecj
	IR7JgyOH5eH+Ya8bgSpvjMi8Y92ensNRXn7K3iRgoJe2ETGRonXkzY+edl87rOTASgwFrV637PQ
	cgCrwCmph4cT2/61GhOyZ7MoTCjM4E0K0bh25BkQ8Ee0pGJy+wTLoJPEGn+UjOszU7k+k7iJlxG
	egkWPvW4Aq85DLun54IJ3aftBJukYpMdEZqz2ZupBIKgvhsBy9sO+v+bTAP1qG1L1Tk2LCG8azQ
	6DuD26EDqaYHlF3kn+dtERvhTR/smS6Jd1sDx+6xqLyV/wkmsGFdP25H+3lFfn5BpRDhMrNoaMr
	AjFf9/G17XdCRt2trLFgM0vCkNXlwCRQLgX7waa
X-Received: by 2002:a05:690c:dc8:b0:8b0:a957:80d4 with SMTP id 00721157ae682-8b735a974b6mr2154437b3.20.1796763348410;
        Tue, 08 Dec 2026 12:55:48 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm1078207b3.36.2026.12.08.12.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:47 -0800 (PST)
Date: Tue, 08 Dec 2026 15:55:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
 senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
In-Reply-To: <axgt7TJnJyaQZnia@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local> <axgodAGroPsmHVpK@chrisdown.name>
 <axgt7TJnJyaQZnia@ashevche-desk.local>
Message-ID: <axhu0ddLI5b_Xtn3@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Andy Shevchenko writes:
>I refer to this case 00ee22c28915 ("PM / wakeup: Use seq_open() to show wakeup
>stats"). Yes, I see that here we use procfs and it has some differences, but
>the question still stands: Are we sure the same condition may not happen here?

Aha, so your concern is that with seq_read_iter() allocation under
fragmentation could be very slow right?

If so yes, it does look like that is possible. Ok then, in v2 I will keep
the seq_operations so a read only ever needs one page. Although we should
avoid how they did it there, since that brings back the same problem :-)

I guess I will have c_start() find its place again from the last console it
showed rather than counting entries from the head of the list.

Thanks!

Chris
