Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529427;
	b=ZXVuXUvP3BO9wg8ys+yBkM9Z1A3GgTdFZBulA5tzGlF5jap5SYdWp13cKQBDt/9BD3RC
	 U3n84WZT6NIcLptY+GzDMY3h76c4BW7rlGXVWBJYDC2TR47wm8lp6kUriLjawuaNM8VHV
	 b/kiE3yWgY7sto/DcWGohNT9QKeXIb4noGYdx12HQEqO6V8rIZHYKGpLb23in5q+ODE/X
	 hRQ9BuAqx0q319PCPwJTqsFaEBM19WWcSo/qU+TsDw1nUJCi41c3mahtlpH0D4nzXsWHX
	 wvBrt/SQeCPs5QRL1zOjOJECcBee9coN2SOENOkqK+48u0EWPbREjoalPQJ02KGRerA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RdPTZILs9XMRH0FoB987raISll69cHVZya5T41AIydw=;
	b=lsCtR12AOhvMyzMkwoB2mVCWZGh1E0KlZHTjeFOfOnL0YXc+pXnbuk4VbiVh2qrkJOks
	 Am2nKl6ABwevwaq32uEjLhALfSgvEvBKIErbkOxCW3bfDMJMDRNvlR153oeWEZwp1Cpln
	 5CIh0xrat5rKRlY3X1050V5KWlpL3t3Bb9aEzqgjh7hzaE9QtlHwNPYRcRWHeAjM9klvk
	 yRnt4H2oZedrla+6Ey/tw0iZsG9kJIGCpK+vKAo+u9ttfVbtjy7jnuq74+xuodYfFAwG+
	 J8Utd1tuFHEeyGGYUYA3esLn4b14myeu6+43MQSnRef2QRgYNqupVjY89bKXp7b6VNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DX1s16vM;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44B5606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DX1s16vM
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1158549eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797529426; x=1798134226; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdPTZILs9XMRH0FoB987raISll69cHVZya5T41AIydw=;
        b=DX1s16vMA00lX2gBtTdKtEaa018fjxClSydbN7vebCQVk0qvPdTLOHX+F1dcYfrvzQ
         zldHQmKv7mOjGNuNFrPCUOHIYHIGCk3aWineVKAOQBQjG0OlWZ//WM1io/NVdIRMfxKR
         NALElOIvmQIPD6QVnTDBiH9dnIaYkv+J18XUkNZuzuQl4rkZql9Q8yg1VPfnqHCHnzEo
         agf4ppzpEBMuq9moc7lqWwBecbC26fcoyktE9sEta9T74OGmHefcoV2XjcJKNx4mkCfO
         9ktkXCxeQoeQMqE8W9duT2uyXsJmrYTbkbz75XDa6GH5acrn11cXcXHT8s0aNF1radsD
         cXUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529426; x=1798134226;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdPTZILs9XMRH0FoB987raISll69cHVZya5T41AIydw=;
        b=IN3otMNlZEG799X97nrjMMdx/ft4JD8CF9lKIzuagA8ByIsRIEzZJRdf8/yieWFjjh
         peAVgb349XouHBoGXFqCaybNGEsySJz/G5tRHh//DnWQLI0zupTke6hXhIM7YSEZTHUI
         CnTIxqq1B11b0H5fXkyQBwElTRT7waUgDGitzoEWGx50EtdwlC+qeLYY+DBoVlfVPNBH
         0DHQc2ajl2Ni8zFo/Qn3qYeHLMfhMsxupoENKplP9kcFNPYIg95HujVAmnK2V15Vmila
         oZbG92h84DXOdQW16/LxV4kZYCN94d7le2TYWQyA2zzPT8fUkDfzaZlGz8vLsBIrmAu6
         EKtw==
X-Forwarded-Encrypted: i=1; AL+hErF4aBdR87f9pvLGx+WTpZtlWanh4gBv/S0XSpMnoVd/4BoiieAiAOZzJAyKt4Iss13mgpydIpIqLv4NFI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGegRY2vMpnvPfARSlWFm3KDW4l7GWEfM6eglrZEEbmjIv7oavU
	m9UxAMHCL1W4OFKWWNFjGqcNbqRg50wOdcEOCXl2U3lqX1PIJ4Je1Lqxm/Mflufy2X/nJNDbXjo
	172toO56SKEDL6kjDNA==
X-Received: from dycqv10.prod.google.com ([2002:a05:7300:df4a:b0:38a:4162:1231])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:7487:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a72613d85mr3391831eec.20.1797529425022;
 Thu, 17 Dec 2026 09:43:45 -0800 (PST)
Date: Thu, 17 Dec 2026 09:43:41 -0800
In-Reply-To: <ayOTyR-jZ0G1RyCP@gpd4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797477291.git.penghuang@google.com> <ayOTyR-jZ0G1RyCP@gpd4>
Message-ID: <20261217174341.3069717-1-penghuang@google.com>
Subject: Re: [PATCH v2 0/3] sched_ext: Fix proxy donor blocking on class switches
From: Peng Huang <penghuang@google.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, sched-ext@lists.linux.dev, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Tao Cui <cui.tao@linux.dev>, linux-kernel@vger.kernel.org, 
	Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Makes sense, your switching_to() approach is much cleaner. I'll drop
this series.

I found the DL total_bw leak by code inspection, so I don't have a
reproducer to run on your v2.

I'll send the SCHED_FLAG_KEEP_PARAMS fix as a separate patch.

Thanks,
Peng
