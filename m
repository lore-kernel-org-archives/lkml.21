Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545432;
	b=4/3Dr546Nkg7Avad8wCAc+v3vd3PlBZCzUmrVFw4dSGGOEkNBfueesGerjE0/a7AsQau
	 LFwwRDgXij6F6Buthwlk2EzkP0mZEQEdb13Wi56Zl5hpmZRPl6EYnpjLGB9P3O47JDz2c
	 2tkhVuAtx1L8qPAPTj63wGVLsrGyY2nz7RhdPUo/qHI6oaVj2hE2BdMn0KHmUuVVF+aJE
	 +aBpKtftmVPW5fegJ7dRb3Uw5b4/j6dbCa5dRuw07Y40ec9NR9EiTjknKI4Tt7OxUZxEX
	 NaRxhq3pOLw4Klxo/d1TF95KZYBej/uPFvhnnajjTu8NAblQWtQ7UvcJShuQuC9kPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sam7d+k8rpJY2Qm1AhsXSj3kme/a4fRJzQG3GVuKeTs=;
	b=aUkKdiPUdiyPJIjthxJp5kxHbJUbR1BBw/ODDxbD0IRygbFqMesssPxDeAxO77RKR7Zj
	 zBqSQnIA8lLuxfL3C67Ax/HEl5JxzAxxlEE7QF/yq3RblVceOzo2MYBEcg3m/Qq4YNDiq
	 lH+QguI7FiTwxv1a/I9GGVaRXRqVHfDxJZjrNmzn1aROs+PTmsYWk9/lqRns7ANFNGGj1
	 AOeGXJfBv4TH/g+HLy+ZutAKohyvVFPvdSkCPUp61lQI1njaTdqx5Ri/5wbvI/jQGtGBo
	 Ua1WYCyFCzh2rvxUaaDlSrfxgAga2TwozqAwZSVnIfeS3xiXwWDKTiuVarbwtVkZn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg+KvDV3;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C9D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg+KvDV3
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3584194a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545431; x=1799150231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sam7d+k8rpJY2Qm1AhsXSj3kme/a4fRJzQG3GVuKeTs=;
        b=Zg+KvDV31NhOIYy+ZRv3iGGDkvkcXY8AB6Tz+80uz53Q5foggUdQIheWalKASjduyJ
         NJLe/bCmEwK9jPCpZJKG8cEOUB9I0c/VN0/nDtxrE/c2Yn3rKKMQxnniZjrBs34R4izO
         2be5hm+1hOej046XnZQV/ko2c+HXAGdP5V+eCbsECFNXWS95ea7dpb4QMKIoS3SSd0O5
         yupdHx47SG+KuxtJ+0ZWm8K7+J2oNG0DcKyBscDNcSF4Jt4rzZOT+A2kNqiI/tgvNeE8
         E/u5lbGqE//Xeu+8xIg4ei+k4Js4IBQ9/AZQaDcV7JElTw2K5fu1qXw/S7Sp3b1xSAus
         0ePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545431; x=1799150231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sam7d+k8rpJY2Qm1AhsXSj3kme/a4fRJzQG3GVuKeTs=;
        b=G0uJ/VH7gH7c9f/lYINzvmgk4mtgSfSWnBzzfgphgOVXMmmNfn3I/ufDDTA6VAPisD
         LqAzrgK4Ud2FqcbcxCbWohuxw5o++g8YzV3XvYhtdzEVLmEie28pMjKV4P0KCXWpfZ59
         qX2lQC17jlmIrFjrsU55vyy8Jyi72Yr/Zya5WUHr1OAEMK7LGEXsLAGb+J3+AgUGjGD2
         sIFZyVOGHg3XbI/QTbwcTRNa5A3aEKVfVgojBpUCRIWE6rkoRcdhbnnpPsjLbkRyZxGW
         iRMK4FcbztnsM/iJjD5ZwyM8bRK6L45DwQkGPQnS4sB07Js6OyIj2WlDwzoDCxW8V1v4
         5STQ==
X-Forwarded-Encrypted: i=1; AL+hErHMFgS+KWrUHffjD9t1fK4AfUKUCVf10YvKsTuV1m+eBDVLB37MaU7ADPMqaSdDl/dOHUJhrtkjjywQmoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw5NtJKf68oYMYvDRoM8O/17TN916S6j9wEtI9x2NJgGXMHCDx
	e2zo5XvTTW7imiC1g/YfEm4KZGyHULMBI8R0ywNV8W3yvL8/x0py7OFo
X-Gm-Gg: AZFdTZcgHyR+RDrlybFYxWcya5ecO9Yh1Fexzx2z2ZJYd4VTZl27GXshWo3KW1IqBHM
	iuqMwKgoFC1gGL9DwrS6APyTAz0VaePSEga14wbG/rz61FGFzAxNj2EnnjJHfwxUI9QcLnIzbdD
	4fZEggccM3F2Uxsl/M5n0T8B7eArqDOilGYtO4yS4xRvG79I5iGi7dIllIUJYlW0RtvyYiMw3gH
	f2C3Ae825G3KmvOQa7+whEjcoAGbXgnbn1GyFjVFVC395x9KPvXB3xDw5j/QugOPGAuX0w/45Io
	/s1NJME1eGFV88alUprhUNmy+6x1e8VmkWEgXrUldTMt+Smtn2R1+nspFlQDs8BcJQ53tm8CuEB
	Eq4tJPVaZ1HZDt0WYZ++t3jdEo+qCGFSwjZlomErYmF5rJoZWM3nuTm2GdTvXO0YYZ5Eei0DCAU
	w2FxlRbeSoBkVq3xMqIAL660euQW/w4M7qW9yqIAQ3/9Xre0oFafZlPSJB4xVAle4t35BGxCHdT
	azilVgXblYCOG5+LnRBF5slc0d+4BsXQS9zDUbRwSZDSmh4hVYmI1Pm0oCT1h0tLmWndFfXppFY
	mFwKG9CVjKyjJ8TPUx/oBeVos7rjBugprAtHef3c7YVa05XW8s11p3cCtin0vHeyfZM3Szkjgw5
	AlnrA2rsmeUgJsuWldXX3QymHno5LY9E4A7LN1j86VJKW7grC0AdYmak60Kn53s2qsq73VNyAbp
	a+hTd7ZdXaxx0Md4Gq42eKWhGpBT0JVf+AIP4=
X-Received: by 2002:a17:90b:3b8f:b0:3bb:709e:dced with SMTP id 98e67ed59e1d1-3bbada48f52mr14044947a91.38.1798545430896;
        Tue, 29 Dec 2026 03:57:10 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm21887092a12.30.2026.12.29.03.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:57:10 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	chris@chrisdown.name
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	riel@surriel.com,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
Date: Tue, 29 Dec 2026 19:57:02 +0800
Message-ID: <20261229115703.295309-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com> <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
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

Hi Barry, hi Chris,

On Mon, 28 Dec 2026, Barry Song wrote:
> Chris also pointed out this race. I wonder if this addresses the
> remaining issue he reported in [1]. Adding Chris to the discussion.

It stops the OOM he saw, but it leaves a small gap, and Barry's idea from
the other thread does better.

I rebuilt Chris's test: a KVM guest with 8 GB and 4 vCPUs, one reader per
vCPU in a cgroup with memory.low=max, and only his patch 2 applied. 21 boots
of about a minute for each of these:

                                  boots with OOM   reclaims with no progress
  nothing else                      16 of 21       9001 of 5.2 million
  my patch 3                         0 of 21        406 of 5.6 million
  also walk the young generation     0 of 21          0 of 5.2 million
  my patch 3 and the young one       0 of 21          1 of 5.2 million
  Chris's patch 1 (shrink_all())     0 of 21          7 of 6.0 million

"Also walk the young generation" is Barry's suggestion as I understood it:
if walking the old memcg generation reclaims nothing, shrink_many() walks the
young one as well, without taking memcg_lru.lock. Chris, you wrote that you
still saw reclaims that returned 0 with that. I didn't here, so maybe I did
it differently, or my test is too easy.

My patch only waits if the walk found no memcg at all. If it finds some empty
ones and misses the one that is being moved, it doesn't help. I'd rather
change patch 3 to what Barry suggested than keep it as it is. Would that be
OK with both of you? As far as I can tell, shrink_all() isn't needed for this
failure then, but I only looked at the OOM and not at memory.low itself.

Matthias
