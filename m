Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929541;
	b=qOBGQ0m39UpqcNR9H+Dd+/e9RFmmH196tl6ejNaCc/HS344u9sDWwoRLSBj73qKChR5P
	 ch1nsNrU0MknSVigCc9EqHiIJnZh7ct0AEqgg6QrMrl/U6hQwFttEFuNlYM/vtIY9LdoG
	 VP+MzPTWO8ljikPP1l1C9oYwkg9uTycOFV7VNqMEpnIvqPLRAlHOLr/YELzZuFrbQZ/kl
	 OtrEafqS77Ha9jpbFnb+pLAaIMJLP1epkta7Fkyvk80mXVPcxaZ8R3Tvn3VfaYclJhO8Z
	 MmpuMFwGp8pmTTiQXYFthV0TawS6VBwrIuBLqRu776dtKbLnkA6BGmZ4mX0DibtuKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Status:X-Comparison:X-Evidence-File:
	 Content-Transfer-Encoding;
	bh=RBhcZ+cMNGouhidNd0EcUZ+jhscrhbQLxaGzcwKa/9s=;
	b=3kztOp3+iNmgA+PIkKGimWtPnCzPXxRWNj1sdHBFvM/BQr9fghdH8bTDyenaqTBsh2t1
	 UvNPPZhH+wSSnmTN0WgWwTXsm0uLaidIFnxdKZSlpopG19YXswz/Ac7H2SNfYwaj2aM0X
	 ER8HT9/wYIT/+Yb5xSXtfcMepAaU9XWFHafU+XkKtC020x/lgebMjpWMyWpbYirFQKSjU
	 Qi+JZhS6Nbh+aZADncp3Fe/eTj/G+vuvpNDh5+CbA1ljLVgJ44KYR/NqH6mn2BmG8hAEi
	 wIqzQG3VTMFUZheAEMkzyjbtquBo+jif9MwgHUvHbO7C8r8HjmRaRVMCnP0ARSTfxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eowYzNYb;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 13FDB606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FDB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eowYzNYb
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso262407a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 00:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929540; x=1798534340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBhcZ+cMNGouhidNd0EcUZ+jhscrhbQLxaGzcwKa/9s=;
        b=eowYzNYbRP4uc/tbI7SyJxRUC6tiBw/tMb4bk7WL3rrtcmmW34haKbivNWpGuicQT7
         FG6jwsAbT41T8pZ8cCnpOhNXIzQBp0vJvTCV+j6sm3saRGY77XssKYZFowpOvQ3PQ+wA
         8CuLFSMmRHZ5jDEgz35TiX1syJKAc2jtm8/dZ5KF0GC4K+ZYdJT6Hw9axboPbVeeUIHQ
         9ricLLEwmrb9oeF03v/FfqjfJY+ZHdFQKVYhOuvu1KcxMg1G5A+skeQUH9rslVQSWRf0
         0sS5f+y70JdV3wjKUc2uD1LET/ix/cv4LnTieTVjQpmPZVL69Sb8ydQKvhCHa1VNHwGe
         cIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929540; x=1798534340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBhcZ+cMNGouhidNd0EcUZ+jhscrhbQLxaGzcwKa/9s=;
        b=W9/qVqvnmHFkR4nMiSs3TTtwkJOWrKvGsGiZpsX6Y3z8BenUVqmik0EHtoMTdnlH2y
         whxwfk51AYKK84Fqjq1KcNBsJJ5wLIXFWxl1RhDEiydDhEsDoZNey2F3/ky0VtG6DRuw
         5FFzhKPDNnGtDUiJUO41nIX7OoSm9ZgYuB6pWYc7RhBrDxu4HUzKuczgYy1DrAmq+TOB
         jFewrfGyHDUYg0rNSV+Gsp8Ohehxal+Tn+98EajSw+rt42EmclaerbdnvqOlE05EAD+O
         c6pJXRUX0NqEgpx3zNsZCL1MzJl9SUmBm2gSOa7sT7UZww0lbxVZ2qTO+seMExJlKC+w
         olsg==
X-Forwarded-Encrypted: i=1; AL+hErEjW1zn4Ca8hy5ZpZuLbagSaCvKTHe7kG1kBEjt4/jqAY3zmu0SsdtkLAbxCAq/NzM/lOa/fHArrWaC3HM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA0eXz/essT92dBN6xzftbI/99LvAdspHznMZUdA2AA3fykftS
	dBgKMwX1TI7JlR35OCeB8GqaZ1sbn8ht1As3ShPX+ExygbFityeGr14i
X-Gm-Gg: AZFdTZeIu5DTAPDoMDyC8WvodvEqbRdXsU8VWb9vT4x/7gj/iN6psagfx+7q7Luy0WZ
	9VIJ+mnM8goO6xAo3XKfuRkm0NLfpOur5r/n3X7mFYvNskNGgbzQr332VUN9Cl8GxRu7xbfTBIG
	Q9qwmrt561w4ZBmInBCC3/1E+xm72LSolOy3KHS5kE0v5dSnODR2emGNu1qcBYVZiEsLmWr37MY
	HxeUduk0L2e6NlNjGMJaM3xpJJDaH9YC92qCTagJ9U8Iuw2UmRRtOJTFoI4uGBwyX1gK5eIm3LM
	nQM6fBBIh4cwtiwNnCWaMEbI49PMUESL0l8lLKCXcexniODeDTSAknK28S+7UPrFrIHNqbdnE9I
	t3HFP1Ogmdwov2pc2YzAQEB/iI+3nqqkHgodDtnVgl/B9bK/jTDDvZ8yEx2cfKd99gZwxcdRNK7
	tH+QxPGF9adAbu3b9/vig+U3MNw9Qpq6cxr5bTcTkP7wVGnFU7kdJYAKkJ+WE042rFE1GDGqTjT
	re7z2J9mTN+5nxsNc92x9W9pcQ/7iJYMnh8tENRC6OXrZOQicIjarX1g5ELqQBuMFc37XFIM22T
	G0Mct3yhyj/kH4vr02BJmUutd5z10uGxwKosFwZU6GwNg123zjPXEvq+OI40fiYKxIh8aA7LwCj
	5J24nPa4Lonz1txhC2MaLhNL1f7QW
X-Received: by 2002:a17:90a:2cc5:b0:3bb:bdb0:3883 with SMTP id 98e67ed59e1d1-3bbbdb0394fmr893127a91.53.1797929540425;
        Tue, 22 Dec 2026 00:52:20 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm15760537a91.16.2026.12.22.00.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:52:19 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Suleiman Souhlal <suleiman@google.com>
Cc: zhidao su <soolaugust@gmail.com>,
	linux-kernel@vger.kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	jstultz@google.com,
	qyousef@google.com,
	ssouhlal@FreeBSD.org
Subject: Re: [RFC PATCH 11/12] futex: Allow userspace stealing for PING futexes.
Date: Tue, 22 Dec 2026 16:52:13 +0800
Message-ID: <20261222085212.1146656-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260917043339.2093426-12-suleiman@google.com>
References: <20260917043339.2093426-1-suleiman@google.com> <20260917043339.2093426-12-suleiman@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: PING user-steal+exit wedges (ESRCH forever) vs PI owner-exit recovers (OWNER_DIED) — both are owner-died cases, so comparing their recovery adjudicates whether the PING path is wrong
X-Evidence-File: analysis/proxy-exec-v34-ping-steal-exit-bug-20261222.md
Content-Transfer-Encoding: 8bit

On Thu, 17 Sep 2026 04:33:35 +0000, Suleiman Souhlal wrote:

> +		/*
> +		 * XXX In the case when we are ping_state owner but
> +		 * the futex is actually owned by someone who stole it
> +		 * from userspace, is setting ping_state.owner = NULL here
> +		 * enough? Probably not, otherwise the ping_state could leak
> +		 * if they also exit before unlocking or someone else
> +		 * fixing up the ownership.
> +		 */

Yes, and the futex wedges. Repro: A locks, B blocks, A unlocks handing the
ping_state to B, then C writes its own TID into the word (user steal),
then B and C exit without unlocking. The word is left with C's dead TID
and every later FUTEX_LOCK_PING gets -ESRCH:

  A: lock ret=0 word=0xa4
  A: unlock ret=0 word=0x0
  B: lock ret=0 word=0xa5
  C: stole word=0x800000a6
  main: LOCK_PING ret=-1 errno=3  /* ESRCH, forever */

4/4 runs on 7.4-rc5 + the PING series, deterministic.

Root cause: no top waiter + non-zero TID sends futex_lock_ping_atomic() to
attach_to_pi_owner(); find_get_task_by_vpid() fails (C dead) and
pi_handle_exit_race() returns -ESRCH, which futex_lock_ping() returns to
userspace with no retry. Nothing clears the dead TID or sets
FUTEX_OWNER_DIED.

The PI path recovers here (owner sets FUTEX_OWNER_DIED, next locker takes
over); the user-steal path bypasses that. The TODO is confirmed; I
haven't verified which fix is right (exit_ping_state_list() walking the
uval vs making the ESRCH path recover).
