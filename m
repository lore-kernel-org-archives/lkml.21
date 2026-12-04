Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392931;
	b=4GuGFqBEJY7QdLNd2h4433nSsRzQNFJOnKf40YGPqsGZJHqtrca0Qz3rpc9pzumojS6I
	 XxpwfVFG62K6066wVKTl8RLM/x7N+aWKkSMlKfebM+u2+FNhU388ISemddXFxYgdTYWBl
	 LrzXWJlPYhbtadOpIQBGQZENl59vxvsaxLSGTPKKYCY5oi1P/h1YKHJQVejpxsFmWeGFK
	 y3WSTXgTZ1m/3KexZJ9fFxX5U/DFLLTtf+iKG3abCiwghx7kp40sLcHJJl8U15v8P3K/+
	 h5pajPbYf83jjpCM4e/mMmlppf8142htP6ogoXTG0fTDrZ0eNhyYj6QW4HCndgIvhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
	b=CEIZf+hDhJUpB2eNN9PceYlix7W35Gfd3zXQ5S5sZuYlioup6LKreergUcYD8j5WbuRz
	 K+K24PKl/sszvsi/4sz1AGxfiAVucjdzpzRgqem7/zBzdSQRJ0h8q2YPrhs1Ms67292S9
	 PtJ10TKhUZIrKYB2sPAZqJOJReVnwMlckBJYBxo6U07u/vNOc/xhA3ZqcaGRvH+FagXX7
	 oY4zSYiYGjPFQ1kzhx4xafhwqCCqK72N+1aEUTu4wjsq+tVB6uZhrDolRvCIeOEfJ92bX
	 Z770TjmfaiSeHv2FqVuKRaBxlAsgT8CeNKvgf+mEWpVKKFKa+8dA6mq2fahbNtQnUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Cul1RfrX;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E2606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=Cul1RfrX
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4c685c751so7792597b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796392929; x=1796997729; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
        b=Cul1RfrXHkeLb0U4MDQgSC2M0raPT7fSn0o8PTJZw6/Oe9t2lk53lz9LjE/fy1VaSp
         IsI5VLp+0VPN5Ys3FJ5+vBwi+8KTIjG8gDuHZKPNPIwd/CRFx5TyoNz2fn8tOdxvPbr3
         2adjbtUVuN30nXkIrKzUIMqANfbxCHL09rB6UGmK4qp0l0YdQGcgR8rKZvLzbOd465VO
         JYcy+1961191mUsMtAeAg65gyYq1sB29WqtTedUaFWACf6Ys3aqGpqdvtLg9oDvW8xox
         m5lQNP0asMz0jurQwRF5pi2oFhMsIWiwluOBt3vhd+HGh3pTys38t3pHJTAZhxT1UIs9
         z6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392929; x=1796997729;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oV9sX9EAwCFTq7T1QkW7z3OiOvOnTVm1rzxJFWfdbQs=;
        b=2YCbsA3Flcil4kO/5rbyZsGXnTbj1iBJZs7skyOOvTIbGnwar5Sm+CtSCJNZtnuua4
         enHf/Kgd+kc6BG36xDeL//7eGOF9FnIvRaw0R+9PYXXS/Knuwp4aT7nxH0cOMKMLs5Z1
         D3ywneBKtO4guFRrqsby/c+aZdS6poVWzX9SYUgC/uBHYpL0kHQmTL/k3EYi9QKEEJgy
         4Lzdo6BXGhXCgAUvzlJ1cUnwZXIaSXn2gahFEbYsxnPJJViCudNs3lLuWafBN50zlEGv
         VGfzAqMOPsHJEO6evLvMhsF7UeZ+v4ZvWEHqnuz/aNP/cdU5mQLIdvK8Ckb8D88WM2bq
         GxYA==
X-Forwarded-Encrypted: i=1; AL+hErHMH8INscix8OJIZm2KFuwSFAhNiL7IzOYM7i6FevwmTuic+3PPq63ocdtWmW3dzOGSRBFXUP2aRu0z00s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwpVEI+yWkUdXr4p0qyzaR9VlQasIiLmHFReNjZKF2Bx2oxYZ4
	59iAwgvkdy8/m6tEZLOPOgpDzV5bzoR8qsPlKMLggxSI7rAqpBHb6mI76SCHN7UupnQ=
X-Gm-Gg: AZFdTZd5DDmjs4jsuAaFspUWuXImoC9rqr4t2FjjZagCSY2eYTDTZ+VTojmMaHuZDp3
	CPt+K107UeHMZxsL/Z1dZiDVZTh394GRa+BRsDPoll5sSfFUMr+rRbhcqJIXFxbPsUceH/UpM6Y
	QPYv+BjCBpnHEi4TbmTQ2GaDM44WxF1oNxrUi+He/EAq1vu0ryl6+OISjPoeLez+0IDvOz5RK34
	QsbhQk7Nc5HPHP21FV+j20OhOfpvnN/L0yDxn3HSniHRiO2kIX449DzCDlvivkgcLmLziYGormZ
	yEHyhD14/pFDzWOhWPnaPzPmMwMhKr2wZ/ayBeoFMe6eNovDUneW9pBvF90i/KJrWvveuq/SilY
	VPgsn436ET9prlesfgFCnYdu8NN6aS8GUX7LDyu1D6u+0mg2eI/5Z9tRIZLymAilyNeAuq4TTR5
	WFsVlGAKitJg6J7FgwZ3k1sFUdh5/YjqUyWyGasOIwECQ8aD1MrjdcIdYVgq4NZYZ67IrHQp8Bv
	hPSVp8K13xPoVgdYg7DTg2/v6atP6OkNB30TzVmqut1f5Kt89rMeb5e8dhgPkJl0B3ywuB6SNc3
	d2NM7p8jJnBhwSqDM3qeI0e9DA==
X-Received: by 2002:a05:690c:4913:b0:8b4:deb1:4aee with SMTP id 00721157ae682-8b659da20a1mr8621907b3.14.1796392928878;
        Fri, 04 Dec 2026 06:02:08 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d8463fsm9970407b3.26.2026.12.04.06.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:02:08 -0800 (PST)
Date: Fri, 4 Dec 2026 09:02:07 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: memcg: fix zero throttle delay on 32-bit
 kernels
Message-ID: <axLH3-MXFm8MMFLC@cmpxchg.org>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>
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
In-Reply-To: <1ef1fa130f9bd4a94bf92335486729f05034c30d.1796367145.git.zhuhui@kylinos.cn>

On Fri, Dec 04, 2026 at 03:18:19PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() stores max_overage * max_overage * HZ, computed as
> u64, into an unsigned long before shifting it right by 34 bits in total.
> On 32-bit kernels the store truncates the value to its low 32 bits, so the
> shift always yields zero: memory.high and memory.swap.high throttling is
> completely inert there. And since the caller reads "penalty_jiffies <=
> HZ / 100" as "nothing to do", the MAX_RECLAIM_RETRIES reclaim loop is
> skipped as well.
> 
> Keep the intermediate in u64 so the shifts see the full width. Also make
> the function return u64, and the caller's penalty_jiffies u64, so the
> value is narrowed only after the caller has clamped it to
> MEMCG_MAX_HIGH_DELAY_JIFFIES. Nothing changes on 64-bit kernels, where
> unsigned long is already 64 bits wide.
> 
> Fixes: e26733e0d0ec ("mm, memcg: throttle allocators based on ancestral memory.high")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
