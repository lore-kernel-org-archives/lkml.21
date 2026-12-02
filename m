Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232541;
	b=FOm4E4UZYEckAOjSukvgJg/v2Pqv3NA5iJEyHLY51ODZyGFa9xmPYRPJrmHsqYcdQUwu
	 xehB4TZovzdGurxLlxEhIeSoFCS7M9q0IiOhV0fGaKFp/h6qNNISmHornrMTvmSrfT8VG
	 EKFRc/Ng5FQOnrx6sXCH323ic49akEbNu/DIPfvAKMNIaUynGQcKNHBPQiGNjuflJdnDw
	 Ath39iQZZTyVymQU4H6d1IPv5lKfXHGdCE7IEzc58EhxnWSEkhB8s4ao/pdPhN+fLJ/xF
	 kO+vEVng2TWR+dS01YmkEr9MomObPcSbm4nEFO4WlcGJicRxTP+a4HaaHTQhK5tNBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
	b=0cXe9jG16vCje8j+G8aFgr9/kWnTI7FQDviCER1k6VyS+zKAoYoNfDVcvEw9kAPqCSXq
	 LJmXC6NQ7PVm43adihAKMcmBx6khVEFS46za8BfDlWP9BQPVZQaOrH3aXO2mEg10CAweF
	 J21RBWx9BD2I1B4a7THzOJRjSd/40DMb0P3xVSb7VFXw3cPiugwJ8djxNOFG09L9TDya6
	 J83w7xGbZPIKDnX9pfgVeWDUTco+2nc4yg87x4zNH+aIluc7WvTtmiQJ8qxhwtHwEIMJ4
	 oBASdQMqkO/GknkZSuHG1dj1G1LTeIOL0ZRKAmo44drOTVyIdVelDiBcDAIxuZo3pnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZe+Z9Qr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A158606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A158606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZe+Z9Qr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so116090385e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232539; x=1796837339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=lZe+Z9QrfWMHDz2WR08hVnH7JqNFQBSaVWmKMhfJhsKIklw8TzYpI0MNSM52p2OkGr
         vjUgqybW9YTWiNtb1+K3F1002QiZuNRUrWv/wxwg+0t9D7ojQSgvHrZh8Cz/OVPu6mNf
         QPFM0YhEuHljGo3GOjOKGlTn/r66k61qFDzm75mDOZEUy5MX8xbHxHM71NEpBbM6jbv8
         Vn73VUrG4mh0khOSqTSFyArRDrrncN8vPBJRqV5w53eB2ME0dL/xUbDlyMpDyLdGajcS
         FBNUghLtxXCIgyPBlSFzPBsqmLpBZyyxl2HuZrrM6+H715WH3OP6M6RS02YJE52LMH2h
         jZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232539; x=1796837339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=u64im+nrnxh3d04flg4KHD5P3o8ruroWpx+7tHUZwL1+9+r6QPoZ54ZMVu+xlMHucw
         P3xvzm7Q0L6ffX6r/2iH8eTr9ApYYIGpodNOKAH/xLQ6wsQU3wSTIbDMRpTrhKMrpjE4
         LhMTvJ1hRycqkD1a7uK2ZJ7S4+ful9ZL0Pgi73dXGxqrpGZRSpGXY0GagtbG+vQN15Ko
         +W3CPQ4FHSU2OA8+Ssb618KYga2KWvwv2lIkFHANrpxd9TNt54IEW97HCFkcS9ofy2O7
         SkGIVeXWBBGTW0AD9FCI9KnIbaoGYNAg3SoB9svbBhPUZgnFd/6BMRBma/axf0hQKwg+
         OlLw==
X-Forwarded-Encrypted: i=1; AL+hErGJQGkXD6k5TdayvPQauOVlEDEripif+HTfdIvVf4s+z7LOQvnzYPutfxU3ZBTb/0Ec1uUCR4xje4OREUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YvBnV6V/eLaB7Ng3sC60+0ZLfOnljVOSevW3lwzfVX//dvrRh
	lLXEG/SOh+lwWMuHl02XR5O+0BGIerBMA20N6QkF1J3+zh/ElxOVFTAj
X-Gm-Gg: AZFdTZe6kJYyxSlXRLeyUH0JypR++ULv4ljZ3c3D2KsHwT32mYTqzTeod6UUqo7oTeA
	nWGB7h6/8H3WdC+6Jm1us6pfVbsq2LIe0JBLjfNXcCWpiPGjCFYhQR9vxbJ4mJigGY1Hh7iWTL5
	f4+N4BGmg75imEMpxfG6qU/GpleeAbm455DgyfqdBQ9DRSBJZ6Mx+gwQD2lqMxBwB31EUOO9je/
	do7pnbLtHdCQ6QkuC8LUpLHUxelZWYrgHoyfIvU8oInaURLrXkEWQumb38qodSZ1aHFHTY0UBDI
	tyQop5asgxywlBdv28knZNDuR81u47Z9cfOsmK6iibCdB9uIBAy6Znr9M31GrFfl3ztDdRu0n+L
	svhCUKRK34w6PLRbGfuyXlW5uGShRM6MblYRn7hQA/3jEOYKQ+djPzqKrAtEIvm6mONcRtVIdIr
	prBbhDsZJqlCOmuuTj1uMkqrdz9t7mHdtfnzzdexOQltFcJeYdPgMUXsEufM6lM31rmBu5y+9JM
	E4cs42foTMwkqs2dZK4T1uqlB+QSenBbSVVDJlVuDdfynMDO7/HUvSZV+yBAPRAqDfLdmfy3lcy
	woHp4+Vd9dlf6fYYUIAf2xAf7hOxDiY6eNSBaUdU6FRICK9BfD3DhiDNusm/MzDH
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr834255755e9.17.1796232538885;
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm1882605e9.10.2026.12.02.09.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Date: Wed, 2 Dec 2026 17:28:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
	<20261202083259.6a20484c@gandalf.local.home>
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

On Wed, 2 Dec 2026 08:32:59 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
> 
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -		if ((unsigned long)str_val < TASK_SIZE)
> > -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> > -		else
> > +		if ((unsigned long)str_val < TASK_SIZE) {
> > +			/*
> > +			 * Synthetic events may fire in any context, including
> > +			 * kernel threads, which have no user memory to read.
> > +			 */
> > +			if (unlikely(!current->mm))
> > +				ret = -EFAULT;
> > +			else
> > +				ret = strncpy_from_user_nofault(str_field,
> > +						(const void __user *)str_val,
> > +						STR_VAR_LEN_MAX);
> > +		} else
> >  #endif  
> 
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you add
> a helper function for this?
> 
> 	strncpy_from_user_trace_nofault()?
> 
> Where it can be used by places that do not care if there's an current->mm or not.
> 
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Is there anywhere where it is valid to call strncpy_from_user_nofault()
when current->mm is NULL?
So the check could be moved inside.
Unlike access_ok() (and friends) this is a slow function and no one will
notice the extra check.

Thinks more...

I'd also have thought that kernel threads won't have anything mapped for
user addresses, so the access will fault, the fault handler will see the
flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
instead of trying to fault-in the missing page.
So the extra check only affects threads that have mapped user addresses but
don't have current->mm.

David

> 
> -- Steve
> 

