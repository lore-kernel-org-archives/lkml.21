Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740197;
	b=BIiW9Ezb6ADUb1TNpPMDlh7JTI8BCbpFqpr3dgXSEH5lbX4Y7NeDMgxKFnlBSLOtV0+g
	 pfZvH5jUZ4S2G5Ua3VO/iJiM9mLzhpLYx6Fcl/1eNBDmTNCE+TeNNQAGI/5uerydK1jLT
	 gPKV+DBicuBy730DOoKMA7LXWArJixn+vB4rntDiimWkY90QkNCLvm2GX6ZPLORM7IHGB
	 Xv6oK7HkHXxPkIJy7KRM2ZtbijDDu1hXXZQoMAwEOMOj9b2ApP8BbVkkNa8lmjMEoXEGg
	 WMiDIDcLTg93jn5BjK0UGDRxazyuAap+IYw8BrFuQwKZbRnL81v4AvaU2Rg7EauHasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=quhlhl+/9T2i0ffOgrVuESCUOEnyXWkEmjGV8vw4PUM=;
	b=Kf3EiM+VT5wOYlNU5zDXaggM/ZcSlJYX+kUNKYOY3BqWJpYIDEOoidpl87VGFWuhgIq4
	 R3dWKs25LT5utO6jChULo2BPuTow4rYSrO0MlDRlJcy6AmDoSPeEIuaNECjMiaqvOchiG
	 yYMgVAC1t/fD7LNp1rnHT6IOmAwJwZqCNcX2nROMmI3l8XJg9QNUdbL6/wT1qBDg4uSt0
	 m2qsb/PcG99M3OuD+JnLpSOCpsUjpiFGd8XcLZxneEDrc7/mUpFAtWM5MseqNmgm0fYAe
	 2u/Xwu/65Nrucwmgn5g3Wsk25RaLi0AwLzZiaO84bf6W8S0L3lAnzdEBh0Rxkfy3rSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT9NWAUZ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396B8606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT9NWAUZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso11629565e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740195; x=1797344995; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quhlhl+/9T2i0ffOgrVuESCUOEnyXWkEmjGV8vw4PUM=;
        b=IT9NWAUZFPq2+9N4kuBMmTw48+QkV+DSaPvpm+hc29R3gv2hXPXisXLm4d/hs65Eho
         QM4uIgjSCkBrRkHA3FdtAwPyf8yRQ7riPuo1y9Byc1kKpv+x0AYftZLK4KTyeqDDIFPT
         i2UUERqD9Y0i66tb8QnMkYwqYd78BQy1hrbqyUiMl92Atntsxu/Y/hXZpMNQoAtsc1gu
         ueNF7HhuAI99Y2q3bLJXMvcxdwrWkjjOpExYLO7Za/0Vtd+lna2n4QymUZMZDshkYIv+
         YSkh2JbRAOM6kIALMCJ6B7EGv3hyn7wnQ9OXrUjOru/ehtx6YJd5ZlbyXXaKgghzdVzo
         iznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740195; x=1797344995;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quhlhl+/9T2i0ffOgrVuESCUOEnyXWkEmjGV8vw4PUM=;
        b=lrHq3G4mb49abXotg5tT0hM8+tld7oyL+uG0bJqAT0Wtb85YsxkLti39wH5oD/gt8g
         E38/xG18D4HJlf/H/tLqw51a7oJalGnbIk+SCbUDBBfLaY9WUTzHVhL7XICNjZf3N2sW
         aBM0d6waXHdOLeG3Q3sngicYWEuFrTMOLDfxXqGYpLSTN9W9mwvAxUyi7IC7wqrBQ498
         i+2eo11oIxh8GdiKi8pbdLA/7W9EaMnz8ZK0/ihMSN4KxzGeT4GDsUpWXBrrZXQJ8R4k
         RFltW1axH95ZctZanR8iJ475d4ITTo38xzzyacdaP5pSVIkSEqnjyeu8uHu1fieXFODC
         cIUw==
X-Forwarded-Encrypted: i=1; AL+hErFkNeuloMXPs4SKgye0qFjcTN4DTUQ4T3aaQA28RaQdMUyT8VKMLyyNMyKj+VrqAI58ItriUdTQ5G4nvWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e/E64viP5DmpQvsrtKZtDE9Wcul/Z3l3QlDeDsKcnzd+yZudu
	X2lAr3LUdpVXho6aFVZSEOxICtJYv9wlMGW47n21U+U1HtVq67AQ5n3/
X-Gm-Gg: AZFdTZd7jbA0vrOvuUP/ZixhRMFSAurJSBHfT1vezmFXEN0cDsp0bsGYhM79QHnmmCz
	/HBbPP1xBM49mb0gT7bZjdA+Gcz5NcUH5blLqvc16aYlzcMD9M78mtgW3tq+wqUyPUNCJ0RGKsd
	lIFJFXIj+hNL/EC9L1xOMUHv+7o8eBAqAX+xhIBaj02mKziylh+AVPFGbXZKJYRFwvKJhk+wUkR
	nfSc6dYIVfQWtrJhYPsowYMaMOl2oJdXk4ASRH9T6n3H8PnnAVChg0LYBcluvuPCOpMzwe5vQ30
	g0QU8XQK0HCr3pdu8W5xiDV8hrSyGLghg0KdUYUZqqnc75SYy6MLWmtHxMf14lwyYBkj+R0dytm
	ZNtdivMDl5dLTYnxs6eKlAxazAYu6T6T80n3xx8c9R97Epq+ZU7uKYzLduogCXW4mzCEJZLoYhr
	QgmfV7Uj67MdWgFgoUEesCS/wL2VcDCI7TrRtINGYLQLl/lMflxzfs6jCPR/10ehoyYo32aj0Sp
	aTEbiDq/3bjWgelFyhZp4fgyfIR+l9PIxq2eg4Fer7Xp1i7DuNoZAAs7OSx/PObv05ahKIPFsDz
	oU+M1ez3MNNC6xiX0peBpaUREAKRCVxmK9mzo74dxcOLdo6gY7TL8KvBizP9dRfOQ9H+02jR5O9
	n
X-Received: by 2002:a05:600c:5d2:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bbf109ba7dmr153867035e9.1.1796740195420;
        Tue, 08 Dec 2026 06:29:55 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm31490112f8f.22.2026.12.08.06.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:29:54 -0800 (PST)
Date: Tue, 8 Dec 2026 17:29:51 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: peterz@infradead.org, vincent.guittot@linaro.org, 
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>
Cc: christian.loehle@arm.com, elif.topuz@arm.com, 
	linux-kernel@vger.kernel.org, mingo@kernel.org, sh@gentwo.org
Subject: Re: [PATCH v5] sched/eevdf: Fix vprot across reweighting
Message-ID: <axgQwcyaUUjugBlf@scheduler.schedules>
References: <20261016153721.7843-1-kayracizmeci@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261016153721.7843-1-kayracizmeci@gmail.com>

On Fri, Oct 16, 2026 at 06:37:20PM +0300, Kayra Cizmeci wrote:
> Currently in reweighting, while a tasks vruntime changes dead protection
> could go alive, or alive protection could decrease, increase and go dead.
> Fix it in reweight_eevdf(), and just cancel it in the sched_change_end()
> path.
> 
> Fixes: 80390ead2080 ("sched/fair: Separate se->vlag from se->vprot")
> Fixes: bcd74b2ffdd0 ("sched/fair: Only set slice protection at pick time")
> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> Signed-off-by: Kayra Cizmeci <kayracizmeci@gmail.com>

I was bored then I remembered this. I already pinged this, tho not
much happened since the last time. Also I started to lose my joke making
powers that I mastered, so I need to get on track.

Gentle ping, Peter :-). Or should I do anything else?


Cheers,

Kayra
