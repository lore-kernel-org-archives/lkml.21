Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960580;
	b=MvMn3NGtKK99HzGwrrA8DwB8Y/tqVGhexXBFuI9090T385oEEOMOrqgcbQT03GEembu2
	 z0SuUdq/BPGSgohv0maqVMCc/DzRnTWGgS66izUdEhi1MuMBz9k0qpzMyhoIwCY6SXVo5
	 +N0vMyAV9dlKwTvnDb8Ph1ZL97F1CieBty7CshjxleA5TysIazQSF6KUjrLMYUXO/mDU+
	 /LsDmnQIy5pTEiTtCWp1UoAKIWgc17nwNzd5QFiClJ/prmttxhVtrtHaPoowCcqmrzCAV
	 ufNYunvzKchgxp2m4qZWkrJJd6rvoHGBmQ3Q7/J4D6e9MWGFthDAITffvHL2K7QTiEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=FVmSbPhe05hDY4Z6n8De2unPlOQSG9DfNi/WlM9Ragg=;
	b=Ai5gwyY4rVSh+QLMK8b6inGGhYf+ZkCR4UoloCGE3wiBSv2P1O1Z4JJV6SqaEo8/9C3E
	 xsYT11NDfxip4vozSWSofvWSMIQAnz5E8aax46MZZ6zZJC8ea3k1SVGQdadYW5S1eZ8lq
	 pEB6sey0rWuWeQ0qYt48puoFi3zelSFjMiKdp3WYwi8A7FLzg7xjHfTw6q3TB97bK6hZZ
	 8zH3DvkUeNtqrrq4TkicLEaI8i2fBCSafAml4oUysXIiv+tab2Icme0oVHvBE9bHgd+24
	 UjD2hj9Pa97LYszrOEWtNKe5lkD5v/jHfN4BnMNaKphe/Ft5IZ5b4yvy0GyVIFY+1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Rxa4T0NC;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D6A606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D6A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Rxa4T0NC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso642849f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797960577; x=1798565377; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FVmSbPhe05hDY4Z6n8De2unPlOQSG9DfNi/WlM9Ragg=;
        b=Rxa4T0NCUGbLQHPsyN6HAExflLDJEEj7ecFr6ldo9lGpvXgD09TMhMvYPCF6o2IgnP
         SJFUW4CKxjDZuHlZynNZXBDaAKD/5BxgXrJOo+z876HvHXh1Kk/Nrz8DA5E5kx7miDpx
         6Mwv33Kko3rliZnxAsZlAipF9V/4iAVkd9Tr/3JCd0ZrDGkCBCi5h43LGROFAUgZETV1
         MnAnPcb8ehsMIU5dtQK6SP212nTy63l0N/ziAfKJO54UNvVp+T4a0kBbWUHqxMT5HoF+
         KGWn2ndvqSgs4QtbDO73e2OENI1DYHVBr0LbLJ4zfgOgrNlk/U8erG4x03l/m91zMZsc
         /OYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960577; x=1798565377;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVmSbPhe05hDY4Z6n8De2unPlOQSG9DfNi/WlM9Ragg=;
        b=ij7gJZR2Hmt1N6cVPvvQktG3SF8Dd+W0qi199CdLua9ZHz1o8wccyMStjMJvtGWfwy
         vfbRaI+I49YHnlzvGr80ejBlCbA5Q40SZ2fGL235qOvxGTFceuGYzlxW3RjsCgde2W9B
         F6e785vFnzozJRrWs7KVdzV4hybTqus3TlJoICEQx9EK/kklLhMHn+KZl11cv5bTKEw8
         tqxlc7/viW6hd+JuxpTEhnkcjIgdqE0s6OnuhXivg1v1nu/wx9ECfTQuJC3c1gu2vjrm
         qkY01QllqClJcsVr4ToJdq1KgIR9alYsPSpv+hxDP9hWjib1ZKxIXkDy4AK/FgRGicBQ
         l0Dw==
X-Forwarded-Encrypted: i=1; AL+hErGUhKGFzomCrCofkExamTAS2D/gQoM7Du0V4tQu4OEvoz/IqMXuRPQBkjr+baUfIReKB3Rj5WI8f6ecF/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpxMSYWT31avhuSYT6slM8SqkVdyW4EsW3pfsAiwqeO7zoQTsN
	qf3j5Fpu4Q2x32VwYq7rQs1xBZVwAyiHYbGO8hylk2kELGNwTERyanpkI1N0lAHaK0U=
X-Gm-Gg: AZFdTZdClmEuUlQnsta49xti4pNkvQ/UoU4zjFv9ctOtK+MDaqDfCC2oa2a5FwUwvwv
	g4z7vCSN2NAb5IGYE8a9w9w3JhcttHnZg31zmhQxkbKuNVKaZeJj2KQkcNRmktx14DCCtP0hyM/
	gFru42a9ka9Q4GZQrSnqJjy2mkyROxfUj1/jA8OhdnoBWJ0k1jiPew8YWUldiXbur7XniTe8p35
	sriJ12FJ4nCGBpyJwEYNi+ezxwEyAolD8aScWy5jCAS8DBPpW1tgcNBiDtdo9WViFhMlJGypBmc
	cSmOd1agL2h7Z4pBE+tO8oVL0uoYpp5kF1C1alUEDFZIqatnL2L5Lcy5K9Jw88wlluIIN7E63e0
	ffYWN7M1/SlmXuKt9324lYjwTAHhUd/EMT3lxVGvNFkveEiPsvYQez+BNjzS0wREBGfzPoRLo/4
	Je1GvTXZsjk8gPev86Qa7yXIyq4ywrv0b8sOMy7nq68Gz4cRvIrNBzUqajvC8E7cg66zDWfXqMI
	KD+6uQ/E+QFP0UGVPUtL+ERJ6PxDXIcKOsgzx1pP4Oa3IzOsLZWG2kqonwsJB5NycqttqAALwI1
	UBJVMSa2ZGBvTREZFhJ5stwcY+rUIEC1dxLi8HXirMibACBJYJ7J
X-Received: by 2002:a05:6000:288b:b0:4f1:382e:8708 with SMTP id ffacd0b85a97d-4f1382e8a30mr3268121f8f.51.1797960577426;
        Tue, 22 Dec 2026 09:29:37 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa57fd65sm5884777f8f.45.2026.12.22.09.29.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:29:37 -0800 (PST)
Date: Tue, 22 Dec 2026 18:29:34 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>,
	Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] printk for 7.5
Message-ID: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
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

Hi Linus,

please pull the latest printk changes from

  git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git tags/printk-for-7.5

================================================================

- Print hashed pointers when symbol names can't be found

- Preserve the sign of seconds in %ptSp

- Prevent infinite spinning for nbcon context under port lock

- Print irqtrace events in emergency section only from lockdep

- Do not skip entries on page border in printk index

- Code and documentation cleanup

----------------------------------------------------------------
Avi Weiss (1):
      printk: Fix skipped entries after index iterator restart

Breno Leitao (1):
      lockdep: Move the emergency section out of print_irqtrace_events()

Chris Down (2):
      docs: filesystems: proc: Document the nbcon flag in /proc/consoles
      docs: filesystems: proc: Clarify the p flag in /proc/consoles

Eliav Farber (1):
      serial: core: Don't spin for nbcon ownership with the port lock held

Hungyu Lin (1):
      lib/vsprintf: Preserve the sign of seconds in %ptSp

Nguyen Ngoc Thang (1):
      printk: annotate the intentional data race on the data block id

Petr Mladek (2):
      Merge branch 'for-7.5-vsprintf-kallsyms' into for-linus
      Merge branch 'for-7.5-uart-lock-fix' into for-linus

Safocl Stollmannovic (1):
      printk: fix duplicate extern declarations

Sebastian Andrzej Siewior (2):
      vsprintf: Don't leak pointers for %ps without KALLSYMS enabled
      kallsyms: Don't leak pointers for unresolved symbols

Zhu Jun (1):
      printk: ringbuffer: Annotate speculative record reads

 Documentation/filesystems/proc.rst |  7 ++++---
 include/linux/printk.h             |  6 +++---
 include/linux/serial_core.h        | 38 ++++++++++++++++++++++++--------------
 kernel/kallsyms.c                  |  2 +-
 kernel/locking/lockdep.c           |  9 ++++-----
 kernel/printk/index.c              |  2 +-
 kernel/printk/printk_ringbuffer.c  | 28 ++++++++++++++++++----------
 lib/tests/printf_kunit.c           | 15 +++++++++++++++
 lib/vsprintf.c                     | 11 +++++++++--
 9 files changed, 79 insertions(+), 39 deletions(-)
