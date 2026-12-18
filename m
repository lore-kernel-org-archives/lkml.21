Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618490;
	b=NpVin8JSiVq2Bpnv9zHEkl6AhK8YmuMA0NriR4Xz35qToJg8ah4dNyGFBoEWI+DrczK6
	 SPQ6SnthrajHNFzmPu+eZRvyrd/K6mrhS4BTM15qpFiMuHf4WV+d+HM3E8AZLSKpG1ZLz
	 2JSQfyOwNeLCAKLbTdr/jTmNJgFUjosCQKKDMFN9K9asVTnoLvV+/4bqc+VrK0KnGlarX
	 MvoS2xcFeFWJjC6QymE2qqn9kQQtU2jn36Js4MviYceIcMTWePMoXbe00yNFItqQyc4kW
	 kVhulkmd6JrdKPJ7zKZff4C0AOfIw+03OWihKMhR54Z+E8qxy6tCaMwoXq4lpRQzrGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=633Dtm5AD+qDT2YV0B6BtY8obrGV4wAP1+ofLXDAwVg=;
	b=cWwVODWuBH78Ox/l0dkoWfq4vOTYMJofwuISrr5UWSAcrteZ6CRinzKvNwixBzeZsHyM
	 IDjqklfq/CP8IcJOc6Cn/SzB0HV31Jft41YeRuMQQqfrnyAtt7ChvdBhQWi/tzThRieD6
	 kHI8sLztfPR1iHYC+Hub7KwkeudisqCOpuSduB1TEcpFC90lM4DUAdbh5ZWpztMwJlcP3
	 YW76Mn6XITupiWyOdyfnXKeMPlYaP5XOzK1dCbMxxdFftQd6WfRcRnf5gOyya4lcwQSt1
	 qqzh9br772rwP4TynG1E9K4VmF5ADbzPiHJCv7VS3mHMNPu2tN0Ry08Wls0IVH1RgWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FFRQfkfE;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D76606A697
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D76606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FFRQfkfE
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so2393603a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618489; x=1798223289; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=633Dtm5AD+qDT2YV0B6BtY8obrGV4wAP1+ofLXDAwVg=;
        b=FFRQfkfEi/L2iVOVKoDKyGgYwxnFK5qBTHDnkBBWKrBokL9yBwn1EhuW7s15yX7Rto
         TkBwuxfAldffp2wlo+2g3bdSZfFLrkkwqw1w4VOlTBZ8JTwr1tOn3fOhY1r0DfCGwsLI
         VPjMdxAz/oSrzwXy4ntGUfxST2nlcyMqFZfdIwd+KWzGauBu/uSb41B1jxVsfqXiu5dJ
         dGSK2lHpvMO8oYU0SK3hmhHoNeOFyWW27OVflZa9ShLNAIFkSDCG+t9cxpcQBcl2vWhV
         JdJ7HBgbYnt1pvZ1er1Ih2vNAySgMj2DW6ZsQnEQJOJGlkgC4W7a/HQ0KHlWjzlwxjxs
         DHIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618489; x=1798223289;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=633Dtm5AD+qDT2YV0B6BtY8obrGV4wAP1+ofLXDAwVg=;
        b=T20GEzAfHZQHdYidbVODQ+iAfxxYuOy/cq7eKfgCfctwwIUgF1NfLBMLMe/18GaQMA
         VCttmgc7L53zAYuy2UEwsxEsD/ZkEn0bWkmhGOUO0vBa8ZTto68fcjSM6EjcVgk9Se0W
         k6d90uqUEam0tP+cekkmMGBVGbGNRD8SBAuZmSG9NQnQ3XJE5wufZgbJFPWEfqTnJTpP
         npLYv5CYxLobJYmu/2jQqER6b+X+8/3GlVnHnYKZPdVi0HQzC1WWNrDC4QexqPDp4GJx
         +QExezS5s7sUWUaU602zPIMjNnTkvUa4Enh59mofiFVkaw6R/jm9VGPohFfOnfHct2kt
         lWTg==
X-Forwarded-Encrypted: i=1; AL+hErGFWpMSYJjjT1kqKUdHfA63qXc4CyuKSb9ccnTOli2GYigZvx5zECT1VnH/PY/ApZ31OmGYrKDFncRwE3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdr+Hryu7UoiCxWKbo1n+1FhqHaRhSZCQehKjmOmq9yC2+Po5J
	YxxesR5iDqkh/FM7igaKRYXYnYT9JQDab7gLZqD6d73XDpREp0lPpiZmQ47ypfAMum/by6/5zpq
	aKvfsn6HCQVJRO9gOrhDCH0SGFTrf2Cn3Xw==
X-Received: from pfnj22.prod.google.com ([2002:aa7:83d6:0:b0:8bb:1b05:dd2a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3987:b0:3b5:a3:442c with SMTP id 98e67ed59e1d1-3b98f6b6b0amr2976682a91.48.1797618489407;
 Fri, 18 Dec 2026 10:28:09 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:03 +0000
In-Reply-To: <20261212-efi-runtime-timeout-v2-1-3c0bfb283d85@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212-efi-runtime-timeout-v2-1-3c0bfb283d85@meta.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182804.2255233-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] efi: Make the runtime service timeout configurable
From: Priyank Rathod <rathodpriyank@google.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Breno Leitao <leitao@debian.org>, Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org, 
	linux-efi@vger.kernel.org, Atish Patra <atishp@meta.com>
Content-Type: text/plain; charset="UTF-8"

Hey Atish,

Two things to look at in v2:

1. In runtime_timeout_store(), clamping `secs <= MAX_SCHEDULE_TIMEOUT / HZ`
   lets userspace write values above `MAX_JIFFY_OFFSET / HZ` without
   hitting `MAX_SCHEDULE_TIMEOUT`. When passed to
   wait_for_completion_timeout() -> schedule_timeout(), calc_wheel_index()
   sees `(long)(expires - clk) < 0` and expires the timer on the next
   tick, while `do_wait_for_common()` loops and keeps re-arming it.
   Bounding non-zero inputs to `MAX_JIFFY_OFFSET / HZ` (or a tighter cap)
   avoids that.

2. Because wait_for_completion_timeout() sleeps in TASK_UNINTERRUPTIBLE,
   raising the timeout past CONFIG_DEFAULT_HUNG_TASK_TIMEOUT (120s) or
   writing 0 will trigger hung-task warnings (or panics with
   hung_task_panic) if a runtime call actually stalls.

Thanks,
Priyank
