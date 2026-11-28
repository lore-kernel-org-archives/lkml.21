Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893736;
	b=NNeTl6tuxXCm+Z2nnoUsKwALNf11RUXlp9+pfCXbGafieW0MXhlMWD0GWDfcxdLhPKaS
	 AXswoVynIKB6kAR/FfHcoI4Es0u8M8WMrmT3IpITeXbt4B/ccrx9rAf+SfZGnfzDzuRVN
	 VFwK/brDWLde02C7y3qdxll343No8m1+nXFu6T0N+D0a5vdSZxgt7SL/SeZU5mQqxCsvP
	 coS/KRMrEXbaPoxPkeuNqOXIE+UqjSiO9OymS97gdIuWYw/KlSgvrTDiX0hwAA2gieE0/
	 CJujFsD/XGn473lvbCC59wRMcHVKzlpNE88uv2kRGACWkoLX7RjEvN9CfDhxSpvr6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
	b=qOIfhasfJIujwfld7G0dZ0Vy/5Jg+cWSvItZ2Inp2fmVq21JtMX3f4n4IB0FOLvYVPHR
	 IHuWHVmPaHviaD+hmCEKBbR5p56RS8w1v9wbpDZvh3SzGYpMM4/eaK4+9JKHjesXWJxTX
	 aN1Hh+KKpSziYIH3kVevjckQfGo7yz03cyv/Mndxjr0PgsrisyJYDf4SHScR5d6l6bsuX
	 HkX/dQ/X6JBfcAB1aNNzbIjDgXNeblQjMb60BS7sO+UfxfAbu7OYJnCEEW/dF+AusmDHL
	 kQyhzhvWj5cDLAoCDCNQNptlvalCnRTR0LW6z7CkA9WiPkUsvGSDMvnwzaFqJi7MYJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uog8XOqc;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A3A606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A3A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uog8XOqc
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so63321005e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 11:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795893735; x=1796498535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
        b=Uog8XOqcz158wukYhNWwjr2zbGyiL/VjBleWF+EndfTzntvCUctd0cbOTjmj6hYgs4
         7vymrlzuJp1whUHoHOUFX9J8qLboUD++D5AwAlF7l5G66a4mgklqNm3FCip90lLs09s/
         w+I/KzzOtgazC5ZMrukhvRyX2x6hFkIqC+Qe/I9EqVt5W/GVPFerYbslEPgmqkxB8ZiI
         KeSkbFPXUQddbmNUv772lR7OaF/Hc9XeoNiFndq6Pe6bToNfwfQ4hFVgZogHRyCCAvht
         cUUuNbW0/+6B37oW7G2YEFzsOm49gvixfDygxaV7m8L+Tm59hU5Vcrpi8XeNA55stt4y
         TbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893735; x=1796498535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JETgnnuy/TYspCBqj3YJA1BqZ7//3+jC5nTRA+HallU=;
        b=B9r7VwD1h0ZKJmdYNTNrQJyHn3SFtbnz6MI7qvemJLqvlDBMtGhXMuvHNOHA2dxqrI
         rSfQLToeqHkp8W0LMbOuDkEk5sMlFMGSwPHp8OGkmz2cGZCrpc04vpqoLnOn6lsRTtAI
         nY53Hk9ADSNGEHH0VrM+N5Nci1hzsl7Yljw3uMHThNo9b8iSQ3sWhsHtAiSad8XqleWx
         suggsE2GHL7dgQhRQivsltb6EAptnfumOgneYdBYE3dtD3PRHQPayMZcuBBRtqc+UgM8
         rPXfQDxikcSO5VnBIMB9Jh3YF/f5VCB0a8XWAIUUflnWoivbWXXOS08dKe3echFYECtj
         l4Kg==
X-Forwarded-Encrypted: i=1; AL+hErEMAxK6Rq9qWibOPFBPdPbJeZvxt5wBKtn0oj6HTtlQLm47xK3CDyTMNiiu5Yq04o7S1UcNcXXd3F3cSHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bt/Go+Awnk6ITsQbQXzaRz38ZmhmThgI42GIu39srDZTrc+TA
	rxIaMdFG8mugAFuWM7wlpIVf6bGAx/nIi9Nt1RD9GzaD3SJc7KVkVr0a
X-Gm-Gg: AZFdTZeOJpcslLgdd1eU55dVaqGtngYZpfujI2672KmImJ0II9bV4iWu34c3QWA8GHw
	AGP3QYrU8nmDQJvEpm0wVnpHiXXIUwYf/a7C8ciIlm16RH5vFxG9YYv7Gu0PRs37wqqEk7LaHwO
	/KZA2Woq6kK5V/v7fc0N/vRQ/DjHb8f3NT7ucn2dgrh3ZufacleOOWRRdo8ZyvIAsW6rm4zV56M
	0HQQ9SD4McTPU7ndFJkWand6zoCurxPwiUFNUwRjB7ikViWGxiSV3yi3c2ubU2/xVnaMi3XlC7K
	MyoQJCcbrFdSynwLVg6vKjunv0qZe5WNzxz6z9kb6SUqginO78ttOf+/GJAvfW8JbARUoHW8zTZ
	NjeuyzBQEP1fTgp/iiKYCtZIT5GrcgQgsD5v0B1FR3iatb/zw9RCEa3UDXqgJiVyKXj+Y5iKbpa
	QSsees8/Sf0D6OU8ei1HBLyjyWQBDvxxh5Z4ZacGYMLSJIpe4VCc4rK4koKZBK1I3LdQ0dM3MzR
	ubbivV25SH2/gPjGzbtdaf6Ae2Dp+MsYA6JP58/s8h0j3FvXOt36+UcxZS6J9W67vq6BUdoyYV6
	zwYEFP4qV8fGrR1r3Y3BtcVG3Ej893cREOyGR8B7cZQHzHW9U4X0uAJ4CzibJaRRA7XeWr/9oes
	drETqSQs4S8jt9XZqUOlTOI4bXQnogKTJOzjj8J3sKyL+dKMTP870m36vVTHDksrI4zD1MTG+0B
	BZaVb26TMhJaIlNbZzoJRsuCl0Ic9kTjlPtOdl5w==
X-Received: by 2002:a05:600c:4f84:b0:4bb:5f3b:25a9 with SMTP id 5b1f17b1804b1-4bb88820f39mr536768845e9.30.1795893734417;
        Sat, 28 Nov 2026 11:22:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-a9a0-e301-d19e-76f1-f69d-bf77.310.pool.telefonica.de. [2a02:3100:a9a0:e301:d19e:76f1:f69d:bf77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b2c5sm779630445e9.5.2026.11.28.11.22.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:22:13 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	paulmck@kernel.org,
	boqun@kernel.org,
	shuah@kernel.org,
	kees@kernel.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	oleg@redhat.com,
	bestswngs@gmail.com,
	xmei5@asu.edu,
	xujiakai24@mails.ucas.ac.cn,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and affinity
Date: Sat, 28 Nov 2026 20:22:02 +0100
Message-Id: <20261128192202.93895-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <87bj79s11m.ffs@fw13>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com> <87bj79s11m.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 28 Nov 2026 11:28:05 +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Reactivating MM CID is only required for the success case. The
> +	 * exec()'ing task deactivates MM CID after bprm->point_of_no_return has
> +	 * been set true, so any failure after that point will prevent the task
> +	 * from going back to user space.
> +	 */
>  	sched_mm_cid_after_execve(current);

That doesn't hold under ptrace.

bprm_execve() uses force_fatal_sig(SIGSEGV), so a tracer can suppress the
SIGSEGV with PTRACE_CONT(pid, 0) and let the task return to user space with
mm_cid.active == 0 and mm_cid == MM_CID_UNSET.

I reproduced this on tip/sched/core (arm64 KVM, RT and !RT). A traced
child unregisters its rseq area and calls execve() on a static ELF with
an invalid e_entry, which fails in load_elf_binary() after
begin_new_exec() has already run. 

The tracer catches SIGSEGV, sets PC to the mapped _start, and continues with
signal 0. The child then registers a new rseq area and reads mm_cid:

  baseline (RT and !RT):    rseq_rc=0, mm_cid=0x00000000
  your patch (RT and !RT):  rseq_rc=0, mm_cid=0x80000000

I also ran Mathieu's tests on the same kernels (2 and 4 vCPUs, RT and !RT,
PROVE_LOCKING=y):

- execve_test case 1 (07/17): fails on baseline (0x80000000), passes on
  all four configs with your patch.
- execve_test case 2 (08/17): fails on 2 vCPUs (mm_cid 1 on CPU 1).
- execve_test case 3 (17/17): fails on !RT baseline, skips on all four
  configs with your patch.
- exec_affinity_test case 2 (12/17): still fails on 4 vCPUs.

Thanks,
Karl
