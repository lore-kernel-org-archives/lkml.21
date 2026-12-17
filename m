Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524232;
	b=s+ggIesHWsQyvT9ZN2YfK5rF4qUgBMAIgHfSET2l4uWu4v7MsRpkxBJkhci/ulBjdec6
	 hIIGbje0HNIHogaRg7rhcw2G0SdeuDleYhyz6izIXCUQhmN6PyBogd0gslqB17w1JM7yn
	 p7LP96EvQg3pH0qRaXHKLgpmayOkAd8bD+XZOVEhTTBAPeMwkTrWdbHp6PBqOtzEn5giM
	 dzS0ujjYdqY4XxFT61bD4Vz7bmRUNJbdFitxbCLl9obT1mwQRTq1X9qRToZpUhue0X/Ma
	 UgGMKQGL5JQFD+F6nyuS+sRy3+G32CuGSKs9TTsbN38Iky4Dtgzxw3+gHWA5zmd9N9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YNmpEJEVufOJGQhbTwIOKCPS6UPL0y8OWd4Yfua9E48=;
	b=z6cQPsTnxhx4S3P3tERkvbMfSBFc6UP4ggZxkNFTorZN0c/m7McEJtocHslTKxFd+hyv
	 8IJiDqzxeWiXfgRK1I3a/KpnOHa57pL5/g2a457WhKaU8cmQCB29BPZljKunpQUJ3aMUT
	 SZG64NVGr3PIGTmYjBQ6Rx5EFuPs1jhUCMqmKFGW9LCm8MZjixEQVUuaqro4haZZNJaxw
	 aZFxKWVgApYS026f6GlPSs1L+uTGJqYwoRfDj2tzundS5FtfhvLu3UpzgK7jgDEBFgq0Z
	 FPjtdh773ggTJtjpV8KuDr9BcfnekR8CD6wtxDpsvNbXFxol/sG6k1V4Im/YEC6qQMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFAUOiq5;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C17606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C17606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFAUOiq5
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso8920875e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797524230; x=1798129030; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNmpEJEVufOJGQhbTwIOKCPS6UPL0y8OWd4Yfua9E48=;
        b=XFAUOiq5NpijZsdCt+5GQ1UOLPeKlYGOYof0OyaMJaFNRrhPffd/sUzP805xNh7ydq
         yyOHvRkzFQYDnwt2U0gV3MGGti/CcK77KArznG4QCnWVyxA1980mWq8Ji9YjUJXoth3p
         aw0aQGf8FWZrb/3J8XmSMwI3+UwIXOkkb7wcEpQZo2T8vk9DxNcG6bNwJUu93wIYqSgf
         5UqvANqTCFHgZQgxo2wAsYArCl1Pbt1WdO0CdZtFhW7IaJQsexDzVp1m20g7Em4aGDXd
         +dKBF1xuykIXAxTTOQM88uiqSJKEF6VoDMRA1TEhTFsOfVX2cojJ0xwrjpbF/YSL88dX
         I7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524230; x=1798129030;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNmpEJEVufOJGQhbTwIOKCPS6UPL0y8OWd4Yfua9E48=;
        b=v5j6HO7A+OrwVLleVbWm7mKPkReJb1BxV8CY9Y37yO4VKbwWZHjyVB+AmQT/Y5DPvq
         WqL5B86gyf7af9juY6nVARgYA4DxMxlrorSAuIU3piUBnwJiLRnY5qMPqexUX6pITi32
         +EkITBtxNpFxqRffDA72WtSxRPz3T+5pL4x//IulN3b4fXXaRW1bznfOP/1wPNpxsbZL
         +9BXMAhoOaQUDqcLQb5nXoIi5awDHtYW4S+Nm8a/CexuOd01TNfKmXlcE2qqdm8oSvlp
         JN6ZFMK5f/cRD6B7u5xNqIOuemmOguFThUJvjBOFvkfdfgPLgiQO2F3Uy35qg4Efc5tb
         bl6w==
X-Forwarded-Encrypted: i=1; AL+hErFS6kM5oWci3MIhebZCyEFeNOwWwUxFCsTZgczK5lx8gdt3PQ7EZ1x00MHeAA3kwSwaGaGDL24mTLAa0oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGggSvIsgaNQU9QEeD4dR1ZT8ArBPbT2BUaVz7ovjepBje+UJD3
	Jl0JZHyESXR+NXVJiKKXJX0TXDUQCmRS1VKMCa52CDYOYD/O5qc5ZwBi6eTiks4C733CbY/VZQX
	wPkNsQjj2B4WIrQ==
X-Received: from wmbh11.prod.google.com ([2002:a05:600c:a10b:b0:4a1:70b0:32e3])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bd9e0eef8dmr44483145e9.35.1797524230273;
 Thu, 17 Dec 2026 08:17:10 -0800 (PST)
Date: Thu, 17 Dec 2026 16:17:09 +0000
In-Reply-To: <20261217144841.GK2160990@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130130447.2225810-1-jpiecuch@google.com> <20261130130447.2225810-2-jpiecuch@google.com>
 <20261216090127.GG2160990@noisy.programming.kicks-ass.net>
 <20261217143400.1425832-1-jpiecuch@google.com> <20261217144841.GK2160990@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217161652.452133-1-jpiecuch@google.com>
Subject: Re: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 14:48, Peter Zijlstra wrote:
> I'm thinking the FIELD_*() stuff might be overkill, also the code
> doesn't really look nice when using that. GCC will just have to get
> smarter ;-)
>
> But yeah, please send a follow up patch that renumbers the flags.

Sounds good, I'll send a follow-up patch targeting sched_ext/for-7.5.

Thanks,
Kuba
