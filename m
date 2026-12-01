Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116369;
	b=Lc62PYFem+BWlPVCMJi+z/Ea2pjUooH1DEgVObbNTFrl7E31ZqOi9bkDEJaODsCevBNE
	 CuyfUoQadB/rLkfoZmqWoajERTU2LZb3kTJySrluA9qIFrjILIXmUHD3qJ599OjZwHESG
	 1d+lXGS5rWPY/dOejI62qpqC861N3/YEtexHxQWU3bDJSEMjRgyZEheFCSiW2MPbndk1G
	 Il56dzPeYg5AD2YPSiaSV+IMwEwryX0hGWRJWY7mbphHUMuaKWVp0XyOZzbaabBzcTYnb
	 CeK0PGCz7QZekeJtu8t23/wXWkgORkfSGQ6tOeVSPJz3ilm1eFTeWGqJkBzeUdgoznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
	b=z82rxWzbPRnS4gca2sZ0pSbbsfqHZ7+8E4KzG0t6R4mGvLuzS4M+gES9ozl1HDlizxLJ
	 38tI8g/xM3FnzhTUr1R9vUXc2RxCHsr8Y7K5ENMEj4qH9gB6zMyEIRyajKM0Z7SXdqTB8
	 zwa3Ssdflu3FfcRA+PSVJQsz8ZzI83Yi9uZ2h6RgMYll4GdKxLQHjPVuOafO2z64G+uxe
	 ujoqIeUiGQESo/+hkvQpdBaKNSA6mUzNfHAsBl2Y0yLIcZK5dzzeBCcz3hv258nlJkwJ6
	 jBrh5Y90h+Zf5LuhfYDCqXWWtZvhVPqNLrNbDSlT4LMwEzSxlNLnu4c2RMAjZn2kXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e9DVJZQn;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69A2606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69A2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e9DVJZQn
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso141484675e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796116367; x=1796721167; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
        b=e9DVJZQnA49D6T3gy7MV405w65BnHPq/2K7HZYHxvMTf3t1PYPpvOEQmfkFDsb/uSm
         QmdxuCXVWumWu/1i58sjjVoW69/nlcX2KaTcrQKdk2BkMLSH0AF/8aZH7nm96Vm7/CdZ
         0KU7UzAN4K0Gz1FUaNS5KqhF5DBzrSreL0ND3b6nlkw9Xu7RZ13Ug8K90ZEzdb1XTxlc
         yQaGNSzkaRnYlBRaXW29ac22EXbgzzhGczBu/pWbxiEIq1lfh9SUVPO9Rbsk5/PCKyyW
         VqdE5/tNbyWMATPLMdbPUkaKFEw52i3jFRsCAKk2DsgMIZwkYq+OyZnGQcEY3Kx6Gs2w
         J9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116367; x=1796721167;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
        b=blnRklrzPd9j7w7Mq5qXeBLbmq0PPjcB+BNFcOEtxFgi9zBT/acStUueBUZhze1YiM
         RNqkGajSUqivRvPDbONkSzRhv56C0dKSC3z+AnvdeSr1LwveP3TKZu09fl94rGts0UWX
         iEjxYt3PYwWgHJS4RG7TcXCWWfZPVkhfV1h4XusF2n51SJ+P9J1kiJQa8muyphfDUjfx
         rsoUgzn0nZcztT9jwZVBEpGBNZ2cFG71bJaFUL45TQC6/t32p+jTERcXonfuDwoCulJG
         /109FKyPMTxd5vcz0IvkAVkxFigvndLethRDz2cZZMILJ/bz7NlYN7zh1hmwj/cn/+k1
         chkg==
X-Forwarded-Encrypted: i=1; AL+hErF+alyn/0yQu8rpc7ZtRy85yZ8ORDLX+mLVcy773f/anMLxfAa4A8BV/4vpS11jsQPAKgu7qTtlmZIHB2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z959hPT3PKbKSUpiYVYkOV3wAPvn3kPYs5GZEOo55wP35KVjf0/
	n/asX99djDoergx2l+KKE8F32bZv1p1/VienXIhPk5GPVWULAzDNLqvPWyBMpgvMscU=
X-Gm-Gg: AZFdTZcor3sjz4vnrsqwSIRxN7dsmeUBAoV7Rp01EMPgnaDifD1il1qVi8UrO0C4tDi
	UDvGPvmEEokYLBhtAxJ+uN/2mndY609FQin+JXv6VFiDanNDKWWaJ278QWnogGyWJDkdZvc7Z94
	Fx2nVGODdOEjoHGM7ou4FMaPT9WaB4nrVN9oJCYEP74+2ry/5Vga8HA8LhFH9B92hq1FK9YwUKj
	jVAzmaC051Ik+RkKDbHGE3pmvB9uJCZvz/BVJ8gX8Sqg//RE2cjrnLnEak3GvrNmHOu7KyH7f0A
	iSoEpAkXZg0Pbx9WHatQrNb0F3jLbDGZSSXcJYyd5Z8oI+WJbiBDu2CwkONHVfkR2cQ7II2PuEn
	7q4l0vFJgGuKMthgaHhZjOCSGgjAbAwOJpvJ2v/kfZqQhLQ66xnv513Y/6+FlsJ5G/DASHutxZ3
	fhrCd197hUO5VqYQUm6fyGPeIKW0ScUcCAk/P2gdMoOa1Y+TPDzgLlUfIotZOygZ/aq6pfNKbUE
	ZJ9YLJtCHtvthklHJMmfrJBioUMC7ucmsarhbqyEW46C+Cs7cRKYDB+9JM/555Y+8GX9bfCZ8tj
	iXWMAmEWjHBM8RxLGVH/nM2KTIOtx13d7Zj2IO0BINRzFyxn9Hl2Gbne6/jC
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr620838955e9.5.1796116367106;
        Tue, 01 Dec 2026 01:12:47 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1110186025e9.3.2026.12.01.01.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:46 -0800 (PST)
Date: Tue, 1 Dec 2026 10:12:45 +0100
From: Michal Hocko <mhocko@suse.com>
To: Qi Zheng <qi.zheng@linux.dev>
Cc: muchun.song@linux.dev, osalvador@suse.de, david@kernel.org,
	akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw6PjVj1Z78xpqnF@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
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
In-Reply-To: <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>

On Thu 05-11-26 12:07:44, Qi Zheng wrote:
> From: Qi Zheng <zhengqi.arch@bytedance.com>
> 
> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
> unpinnable, causing unnecessary migration or pinning failures.
> 
> These folios already own their CMA bitmap ranges, and memory blocks
> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
> HPG_cma to be pinned directly, including in ZONE_MOVABLE.

Sorry to chime in this late but I just learned about this change
recently. I have to say I am quite surprised that long term pins
failed on their own cmas. Is there any actual usecase to require those
to work out there?

I have no objections to the patch but I want to learn about why nobody
cared until just now.
-- 
Michal Hocko
SUSE Labs
