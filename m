Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024880;
	b=Ik3U7IZIkdcPYG7BNbPPYet3E6mrxi+0Q2JVLShA/Sf2nEuB5PXvb1D0fwqm+8NbttWM
	 415A+autz48vz/4g/WetpCKuUbpKZfDm4+NgM/FJU5mOJhUZlL6bFFDVcBC//amYu7jMB
	 TWD77PHpm2jAmZEnNzVeyispbXhdfQNiFCNp66XZNXXhjxhataU/Hqf0ftaVahZk8J+xE
	 MEc4Ag0FX8LTYE7XvYiTwQioEGxIGbOIIsCVcX7k1vRqN24zUurZZ96MxjHUsUMC+4qOt
	 aeZajYufRD1ZGJhr9q2ZgVHbg2jk0APTHZscSnO3fRdfgSfF8u5Wwc+roSD9jWWbHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kk/6BupYsNjTVm90rKgMnJvuV7wyIEo0PEuK2ASGPOs=;
	b=GQzYUc0V5RhljZNqoChjZ+g+eHc9H1AIiatweN/bH/i4/gloltvpU7Lx2zxaiMTelKjU
	 1swxPBtzxgjXHDdEqGt0QPAXTf3XYMzsngxp4ZkXEtV/ewb5cglftPpZUU+PzoFRyCey+
	 JHkX+Vw3KvIhFeDFtFrPa8oJfT0aPm/5KPZTkw/EmZGIaBblerbkmYpjbtZhqZO5FwGvL
	 ekQwM6c78/xcFHlwh9COsO/gQAG9exh00I8bUPdm2mjq2Xbq0+/jKPFy3mPpKcRsLbOtH
	 rjHv7qQfUMyQn/487f+oZuR6pAQV0pvKnyTy9rqxVOEyAd6pVTXhiP2FnEHgfWVx6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmABVSbr;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E81606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E81606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmABVSbr
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-55650fe1f0dso747688b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797024879; x=1797629679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kk/6BupYsNjTVm90rKgMnJvuV7wyIEo0PEuK2ASGPOs=;
        b=QmABVSbrZAmJTcLGr+ect6RZjjvdIBmbovK6fNPoNJClB6xdQYJQQ7kDTcFpB6xZGH
         NuUHrW03wJFjZL/LGW4e7Yt56N8ClV1D0Qwp4JyvcVrzn7oiD/g/vG823VkldUFG7xw4
         57Hx3d9BxB0rkrwJAFGavvJPtcK4mI+5SLw8dXAbIc0g5AoGi0HZj3RNOlUz00bK4ZH5
         cCMOT+x94NkaObd7rD8EYRKuNhafXgfKyAsxniU5SbotNr8HZxX8IohUHdBBh7DtoC4S
         HN/NRRuPFpx4Z66056QUoru1c2F7Gul3Wk1Jn/CqtSP06jWiyHVgY4xq3niHhW1mTKH5
         qZ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024879; x=1797629679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kk/6BupYsNjTVm90rKgMnJvuV7wyIEo0PEuK2ASGPOs=;
        b=udFLUBPOvgCT9NS+9NlTKYgcQNIsjSsr464bPo/FrRMY7nNBtnoq4JgpyBknKM8y58
         dnsyPVGH7zlYD/ox37fsWqe0F/oAxT62d6LiE+MixrGPASYP787DWMLkjhoNDnKk+3Yi
         HvAHCTnEjOgJU2HM3SWz2G3c85GGy9/17bAv6YPc5iQVvLiBQ4I6ooXBVM4k8MlWjoWm
         6eFpmG/Mnp59gBT5qvs67ye5i78f3CsohL0oucSVOW2Z5OpePtUeynHHcS+gcLgQw4QY
         pCAN+IYeukrTbPaMVD7XiORDeVW/LtDLqJWQJ4Y5XEiglMEIUqISQct0iFML/WUniJYD
         k+rQ==
X-Forwarded-Encrypted: i=1; AL+hErE+9s3yjQVLtsKHOIAYPgig4el975wFuiqMwYOkIh18bcTinYOh/aUsIQ1FRLufHH8yINlpfoEp24bvQ68=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Eh+ilwz8jrwl60eA+RD6LOSqdsjaHUN2UsBVH3/kTK7POxeCE
	aK+J4bCj1MnX8MLtua2zGkInT+z+2vUUFWtO/PdYf8uOHCEzJl4fBQTC
X-Gm-Gg: AZFdTZebG7GbWv34OV4/QAaZ0R3YDjD7XzhxKrMmXbYFS0ZSnhvhXz6NkAOFzHholKx
	V9VtzbglujLMq2XPjXU9GEkeNpL6zql8kq7S8iFtQoszFuAkuSexBPMunuxBQJVlA9pWC1obORB
	C+vbtsRm6RQuuKhy/hwd3Qb3IVrmTfKX8w6G1I2L5PdAjVotfTHOCKRIEuPZMbBF2VbmPWAQHb/
	Nbb5tRxehhx3iZiio6AUmGU3/EWhICsBW6IdjQwFUPn7mvq1dhqrx7gsEA37AsKZIBjjNncOoTW
	lTk+6BMPrSnfJ4SUW/79PZeJKkMq5JY+cDJKivJp885cFShcZoUYpTRLdsJQZsEC/HIbR2ligRM
	FTYyzpfBnMA428dkoNlCowcmlKIyugO8c1c48L7gXUKM1EqB/5lah1WVjqEmQWnA4U+VxMtzPEg
	+RHq3bZTyV+s38YANAo24eis6T384eVCr1o4Bk3k2YArooEXZd6/bdLSczh6HNUJ3ohrmDouUwF
	ELCMCR6M8PJTSKvrHbq9Az9Q8eipvfR0eh7bb8P91cghwQ+QyIJBh26Q+s9f1nBih/ElkdgOnXy
	05eNDRD2ZWwaPTrLSV5IVH3ocx8epXrBv6nWNYjGJzC5i2wyQuzNbNpip4vekx79BCofYELL2j2
	DwqrFLmHBtfA+gCtUEYWyWLERCvP3QYTVaG76oFQu
X-Received: by 2002:a05:6808:2381:b0:56b:4351:49bd with SMTP id 5614622812f47-57fc636365dmr4441922b6e.52.1797024879192;
        Fri, 11 Dec 2026 13:34:39 -0800 (PST)
Received: from starship.unifi.local (107-216-42-6.lightspeed.austtx.sbcglobal.net. [107.216.42.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fd516bcfa9sm660135fac.4.2026.12.11.13.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:34:38 -0800 (PST)
From: Lawrence Lin <deduce@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Lawrence Lin <deduce@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	=?UTF-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules when loading them
Date: Fri, 11 Dec 2026 15:34:10 -0600
Message-ID: <20261211213410.3283730-1-deduce@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211093604.7a207671@pumpkin>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com> <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com> <axbZLf14HnDcko0K@wp.pl> <20261207181941.3384cac2@pumpkin> <20261207133246.566a3ae9@gandalf.local.home> <20261210170918.983659-1-deduce@gmail.com> <20261211093604.7a207671@pumpkin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 09:36:04 +0000, David Laight wrote:
> Just zapping the reloc type a build time doesn't work.
> The full list of relocated mcount_loc addresses is needed to patch out
> the calls to mcount.

You are right that those calls are then left in place, and I should
have said so. I looked at what is in memory after loading kvm.ko
(x86_64, gcc, so the sites are "call __fentry__" in the .ko), reading
the module text through /proc/kcore:

              the 18 weak sites    the other 1489 sites in .text
  for-next    nop                  nop
  v3          call __fentry__      nop
  build time  call __fentry__      nop

for-next still makes a record for the weak ones, and they get their
nop from ftrace_module_init() before ftrace_module_enable() disables
them. Both v3 and the build-time prototype lose that, as neither makes
a record for them. So it is not particular to deciding at build time.

It is also what vmlinux does since ef378c3b8233: in the same kernels
596 of the 42121 "call __fentry__" of vmlinux have a zeroed entry, and
the 577 of them outside the freed init text are still that call in the
running kernel.

In kvm.ko the 18 are the weak kvm_arch_*() defaults of virt/kvm that
arch/x86/kvm overrides (plus kvm_cpu_dirty_log_size() and
kvm_vm_ioctl_enable_cap()). Nothing in the module refers to their code
apart from __mcount_loc, .call_sites, .return_sites,
__patchable_function_entries and the debug sections, and no branch
reaches it without a relocation, so the calls are never run.

I only looked at x86_64. If there is an architecture where a call left
in code that is never run is still a problem, that would be an
argument for keeping the records as for-next does, which neither
approach does at the moment.

> I wonder if some of the work could be done by the module loader?
> It has access to the entire .ko file.

That is v3: it zeroes the entries from ftrace_module_init(), with the
module's symbol table at hand, before the records are made.

The scripts for the above were written with an AI assistant; I ran
them and checked the output.

Lawrence
