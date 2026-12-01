Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131846;
	b=k4xov6phytmrVf50iNNkK1h3Lrb+6xiB1Ld/Qw9gEJi7RU/zzgvhqAy6W99/pjQCHz+K
	 HXFWg6gcT4dgK37cWPe+WFlfd7gnCA9OvJHCvBP5W97WSCMzn386cG55f/e2ycSLOEZR6
	 ppBDyQqlJnlDVsaVAQ3sQqi64QZzPkeX7WvYryQTGYlz8dXD9DMLtGV2e+B6+pF9sUV5k
	 bP8708I1BcZHFyz5J4dIaXHpfWNAgHOV01LTpS6pXBD6FChF8fkgP1T2mLQU+6S2GjD9Y
	 i6twHYemA9xRbEMOOTRxhxzkJkEUfh7YsJdAX4uHn3MwX6WhAXHeh1rGgnkrUsH5oUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TKZRv22prJ9IIUCDUd/wsiKHw9R3LWZ5rlo4bPsXGJ0=;
	b=Q7h8FS9S+6mVd0ybbh7wYcSGcN2b7/0r5YnS61AJj4eXAeqMab9e8/4zm6E4pR9SBPnH
	 53g0ozQRL13I3PlBasfk0XkeGdMS1pjLQ9jjXb+2GX0+56L0h1ww8gLvkCNAA1V7GVgo3
	 e7//k3DiF7bxrGQSgvyRsYHp9lMD1XaY9JurkwHlVmYncIDTi7yMw8J/STafbW9I+ULdB
	 Wa9TnmxJ8YDcYGdlKTvYmS+u6l/wN9fYxeBDmisxehanmkp4Olf9aPuWCMxXMLRnBX6at
	 NLZ9IL5/zoWop5iW6lX5BIrYbZu0QVL4+93TOllWeQkXinGMJPirHNybCQGVWLs2K3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbhqcHEM;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20E9606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B20E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbhqcHEM
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so69559615e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131844; x=1796736644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKZRv22prJ9IIUCDUd/wsiKHw9R3LWZ5rlo4bPsXGJ0=;
        b=TbhqcHEMp76X5uPJuxZyRMx775cj+NONQhlsalZF2p/9FBsK0xMdbD+JBWTAfzz7Ao
         DvjUFRDXra6aM+i48DZuP8LK7K8NIV4Yb3ZRGnJQsLI12C2vXjFIGRlphV3Tnwcyq3ar
         1/PHKbv+zkQL3fMSDngrRW+J+aBBMQvsOOHVlXv626nJ+WPNa7jR3gzu+2PBAaQoFcqm
         +wXM8kUMccokvT6E9jQLr3RKwAKlzd0c3/EfcpReUVLQnsP31Kwq/UwbbAgohqjtFIUO
         XBYYwKf3wcuz0iNq19+PalmMq8XDVJYj57jH03/O3Z2eLF16V2Mrs4w1PnmcwmDb4QAm
         VHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131844; x=1796736644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKZRv22prJ9IIUCDUd/wsiKHw9R3LWZ5rlo4bPsXGJ0=;
        b=LjTLMn/2+pj+fhZMGkXBQ1ZaEdyaKpQVOSWSsA/ZYA07q8gpUha9U43R0vrXFm0Z7p
         LTRWqxThkMutOyMvCRMfMi33fDQGJTLpkngl7ARn+MnZ+PwtEOTlwZriRkcLJvh8tnTr
         Cigbznt40MDo9o4We1t0aM3lnYG3XHSd1qyNsvD+X29WRsI+kh/WhuXIfdjLI5aCBxtB
         qDu3OLSRy3C6KbyRVre9ZiOtltwBur1fABSgxyD5jQhBej3Kt/OjdQoQ3lqPbMICWteS
         siXnlCoufVrKXusbNYarA9AWZ7Nw0VTA6vIFYTqEs+AqVl5wBqvOOGSX3viyOH1qdhjl
         VTPQ==
X-Forwarded-Encrypted: i=1; AL+hErEIYZI5BFN9ciztGizSJP6bRSxk6psLaXz7U0TGS+6iDL9Gn+veznZyubDumXfFIprSMq847FbnvccuzKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xYnexDmVwRORR+ZDnVSTXVFcLjidWw345UZbZFXIaGhOauO6T
	ENSWY7MBKL9KJQ9cmxAkwQGfBRkp52DmabYIPOX/8zbH4U4CuNq8T3Sd
X-Gm-Gg: AZFdTZdDjNJ89I2Hw+Iw/FwgJzbjznWMj5UXBew/8RJGnyIM0ibPx++aKYn5UaMhMtE
	zfZG/cMv5WVB0tyQj0xxTjnCQ/nHjqVZVMXIEfTOZL5qXLi//z3UrfYdqYDCyAn8rajQL2WJ+2Z
	aI7IsaE967KagFrvsOjh5MSirVaJjkBgwJXSq7SdKM1hb9V8IbtZ4EutEVb8jArzLXRmxIfuiCL
	ylDD5VLXneVov/U2UL379j5uIt/q0UqtxAnoDdbFwSS3H7FOyopUM3JS1usnQ/0eHSlvTgsVVjD
	xKW7/mMG7HReKTyc9pmnbwB8ULl6niDraCwNrabTa2SjrUc/uGmP/7MnxlYvn+GnQ8hlO78XJLD
	kWd6AHQXJaQD0iTlTfuuG3GXA4hTlUIOYbkgOzK3eGbv9bZV8HpfyKkfLeG2l7GrLj0JGyMK80a
	hmfxdSPHPWF3exHN6Kts8iPItC79Q/rxGuQ3HMu9Wl8gCNetkBgCvzzOPKAw/hZLkc5wRS48f/3
	hjL99KTvlbAmCOsdlPRisuckDL1rdZ4QGp+aQi1lQj+kUu0OPyXd/R2TKwa4s0usEVNbQSVbc0s
	LxK3i1ijGdvJPu2eI3ObEWMoMDejMzJ1byaUJWWP4WXoArJF5NnNbjE2+plz7cB38Ifp7+sTQq9
	g
X-Received: by 2002:a05:600c:b90:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bb8892cb02mr725105175e9.21.1796131843801;
        Tue, 01 Dec 2026 05:30:43 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1071429415e9.2.2026.12.01.05.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:30:43 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] irq_work: Fix use-after-free in irq_work_run_cpu() on PREEMPT_RT
Date: Tue,  1 Dec 2026 14:30:38 +0100
Message-ID: <20261201133039.7540-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201080525.SHqAV1O5@linutronix.de>
References: <20261130093411.5582-1-parri.andrea@gmail.com> <20261201080525.SHqAV1O5@linutronix.de>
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

On Tue, Dec 01, 2026 at 09:05:25AM +0100, Sebastian Andrzej Siewior wrote:
> Do you think you can shrink the commit message to something
> readable?

Sure, v2:

  https://lore.kernel.org/all/20261201132530.6995-1-parri.andrea@gmail.com/

Thanks,
  Andrea
