Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277073;
	b=ojTwXa8BU5idm6uzIomBKlVeALpv3iNvjlTnWXUt8LkTeCvq78NwreuWE/oY5TTe19tZ
	 3ZPGb6t8I/xb0ldwqK/i/C/AzpvwoJyRQxfbcngpW21b1KZ/FNjPSmaZuyyTbtsB2SM9D
	 udSpiM0cRp6sH1n6RRyTHbtT9eJp+D26nv+wvlYIalIZaeMRjf0dFo5d0mCB0JstlkP9i
	 Oi2s2PIycd7YM2aF4BPEI5G+cUVbWWH/vfF1XD028IaRnfs4GV5eb9JEi20QsbWEvgvsK
	 uaMZxiONb24J0EP/ONU5R7sbJNz32MZQIO0dwWUe5lK3uMyvmIZemKKIFE3eM0+AhYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=L5UbbUanONSSiDsfaCwBKd3D54Nx4G4Y9cQ1ie6wIdY=;
	b=jKYczA9bxxLZwvEk3caH0iIYxG2RawmeCBRt2aO9sinKir/SGZzmmE94r+z30SP3+3H+
	 D+rPUO1W+4EF6G0tlveMS17YsMkexO0h2kRW3aT9ilVPhCvL9j294uDH2uA67fbDONDsU
	 GDfUJrZXzv8aPc1ZT7G9v2r+EHPYsW1KiHHoP9cmZyw5902rTX1TP6UdmyIorZNidPM1I
	 /2JQCT8f0XAxpkiHy1h44PbjgArTas1bcHAQPFkdH75XC3qgFHTEYhTwPGvhhozcXYcoz
	 Feg66GOnU/JacNThxmTh7qbKrioCmp6Y4UrX9SdciHuZnfbqNHd3zjzMSfiMAeAgm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ot1vHQZ3;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F928606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F928606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ot1vHQZ3
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so8069802eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797277067; x=1797881867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L5UbbUanONSSiDsfaCwBKd3D54Nx4G4Y9cQ1ie6wIdY=;
        b=Ot1vHQZ347odpMzuZ927MGHtVcLM2+5AZdRiLsEOByHE0ARj8s/R3I86COueFEzIm2
         QvGclgTacy2KtEPF9+KFx7qQQ7hnANWf8UIc8tuV32pBZvp7DMndoQnuLpt42Sgk5fkt
         vsnqY3unNRoKn1+gs33ScuuS7c8zM1KeLW7zrwXn8VlLo+5IGvt9LFjXYYMhaCjYEBOT
         18wlULGYpMdM/6PzB5ARYeq3fxh28rCSE+AewFDeUaSdZRZgHyegqUmqAxCNKau7EApd
         +3fQvLudZRBrsJPp1J+NoSpN9cSU34vrz4UQumLT/IjNdnZdV1A72Dw90/GV7RBJu6+7
         8hng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277067; x=1797881867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L5UbbUanONSSiDsfaCwBKd3D54Nx4G4Y9cQ1ie6wIdY=;
        b=xROPZ/RoXTeqfOH3hwPtt+ZJ3PfZwv/+xWQ/tQi8mEb+JDOC2yb6YuBGY7dP6cYB5j
         Uoa/w9TZTALI1nh0AXRJ5PjLNDFjUEoNaw2HMJd0UosKVhr1YyKYEBpZxWAJGNB9Y3uV
         hc4G64m8ZaeEawkSAlduDrX9buoxHrLcDz/MEke82whNb6wINZvddVphO5MkZ3g6OzMw
         hp7hIIUSRnSqt/dk7i2WEM68G03laCZB3JgEi6hFIo8mwI7phWVpT1W2riaufdZe7EnI
         LIHx4fjG0WBQ3QqFVf0VVMk0dQXTsavdXb+lEHDw7RCKtu06II0I66tOhn39L+86V8Ec
         20Lw==
X-Forwarded-Encrypted: i=1; AL+hErF1DX0sxTiq30iHLxZkOcy/XlydFkAVz6F9Cedjun9/3FoFNPPU+VB8JVdmrFfxX4+1vMOX2qf8XSfnzaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YakFCVmZkdeUMI7ASkf/++dkdY+yJc02E6g1uU1OaLW8dqV2+
	40QTz+mm50aayDi33vBRVPivCIuBSf15psg2WRzb5LdjKr56ZF4nchUGQYxCvO07lzQ=
X-Gm-Gg: AZFdTZe1suglurRk2Y0PrvlEiU2utQZ/3O2sKi9wtvGiIyw0L7ntywMFb0jpgZOr0Zz
	1qmUqHA0G4LUSEFWRb/GkZ0lXUfck6MrMcUVyRW4FXWxQH5qOUAb1HdlbsbrWXuSTmiUmwiUMTd
	UuYJOSKIXu1aYrvvezbrSKjuECkvG98whGfLFN7K7BivsAEYsX3wTuRxSrs3nNfMAqhpG44TtY4
	tmx/Ndy61vl6yARmKsJZuwXzMbNbqa/bfa89wKFnPJjja/s3Ks9AzK4zJbZ0V7G6CCIuGhyV/CY
	1Yr4+thRxKVlM45BYBhwhmbmT35PqJROgxebiodE66FhTrexjzb3+4h2QV402UNPJdzIgeO9eNq
	MmiEC0Qd4Llu+o5c0L8AP5QlJfart36WeyhioWlpAO2z2tOu2cZRY7SKvcwfYLrBftQ4lP0UrhN
	VqMp4Bzwdp1epc207GmWdksrbz0QSqbmMsVs0FNzqpytQqlw7K+8itAzFpqY73eSQE8EYsdnkmO
	cjllULJm3i9jm+B11xoLCWgV3lZB2/IK37KeX7nXBtELs11UpGixUveaX5A2hmFW6X2/XUTDRnJ
	Q5B5Np49wgY+n75yqtZMtclFWyobD/2KB9bWXKOfTXl1tf3SWnvOkLH9/PMmrV8rf9XugdFWWSJ
	ppXNviTtYWerDI7MdNY1NpKDWIJkDmeS/1sKsTOtO+MSaXq9Fdp/Tw6IeAx5E
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr9069136eec.13.1797277067041;
        Mon, 14 Dec 2026 11:37:47 -0800 (PST)
Received: from MacBook-Air-4.local (c-73-222-201-58.hsd1.ca.comcast.net. [73.222.201.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm30789720eec.25.2026.12.14.11.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:37:46 -0800 (PST)
Date: Mon, 14 Dec 2026 11:37:42 -0800
From: Joe Damato <joe@dama.to>
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: x86@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, peterz@infradead.org,
	ak@linux.intel.com, nathan@kernel.org, ndesaulniers@google.com,
	morbo@google.com, justinstitt@google.com, youling.tang@linux.dev,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH v2] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <ayBFhiUSG79b8XE3@MacBook-Air-4.local>
References: <20261213065042.1586041-1-martin.ankerl@gmail.com>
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
In-Reply-To: <20261213065042.1586041-1-martin.ankerl@gmail.com>

On Sun, Dec 13, 2026 at 07:50:42AM +0100, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with

[...]

I agree with Nathan and Dave.

This commit message is all over the place. I think a commit message written by
a human could address Peter's question.

Nathan's version is great. Here's my attempt, which addresses Peter's question
on builtins:

  Prior to clang 24 [1], building the kernel with clang causes the prefetch
  instruction to be compiled out due to the build flag mno-sse. This is a
  significant performance regression on real hardware (see below).

  Fix this by adding a wrapper to force prefetch to be emit when compiling
  with clang < 24. All other cases (gcc or clang >= 24) use the compiler's
  builtin, instead, as suggested by Andi Kleen [2].

  When tested on real hardware [3], the patch shows significant impact for
  heavy NIC RX workloads:

   Xeon Gold 6548N
   ConnectX-7 at 200G
   24 queues
   18 Mpps @ 678 B/pkt
                            before  after
   cycles/packet              2423   2046
   L3 misses/packet           2.12   0.57
   softirq, % of 24 cores     47.3   38.4

[...]
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Nikolay Borisov <nik.borisov@suse.com>

I dunno, I'd probably consider CC'ing stable. Seems like the LTS branches
might want to apply this.

Either way: I would take a long pause before submitting this again without
significant human improvement.

As in my previous message: I actually hit this issue in a real world test
so I am happy to write, re-test, and submit something to get this applied
if needed.
