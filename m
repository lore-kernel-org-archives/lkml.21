Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904742;
	b=DZA0jHMIfPBB/SE3GQJ+cPcJag4EkE9B4RCfMyVrNlnfHge+9VlUPpu1DR+kaCkPKz4b
	 MwWE/Skhew2sB7vnmQhtCRxjEDTmZqBSYUo/mqlozQystKCiEqgou7DkIAKxyB4/0BqbN
	 CCSPkvJ7TacYuoixPtwTvVjWrOZr8ZX8xktCVJ5QCa9aALbdMfy/CgOebIXXbq4LsQDj9
	 coClVKwmZP4M2VvzVCJ6HDc7/+P6blVKzfHtGgzuVFHVrbh3NYDNSfBSfdHfEVnElpJ2k
	 2qj0fQxZo9XKIA00uxFL2+TwPo1xmjJboWnmlSyfiCQJ2DWdLDAN06Q2qEQjafX3jPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
	b=SGF98+sV6e8WmTlWTfU+bQg9ODevfw5sEp0/ZNjtnWJj4x5uE0P4G4hzNWkqrZWiy783
	 gCNRGxdbGlXfyG/EKv+Xk/CHrxgK12fFsH9H9z/Q7jCD9oudV/QWfZDdkB1FOxG5jUz0y
	 h9sg4a5e3EfyXqurr2g7Moz76/TIixg1aHc9rmHBo2cXwSkPNaGD0Ot+BXC8tYtTPyKeN
	 jLCEU2E6RGNf/gO/o+v4V3vTdfzBeU2vXCbJ9Ap6Dg9p5+iaPg2JvzenufKE7sIeQpiL1
	 5pLLA1o9pCAzB3yHdE/vsDQ96qSMG4oy6Uxvx2ZQ56zH/0JFWZhvLAZHrZQe8bPGodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoQ2RHx4;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4DB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoQ2RHx4
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1897021easo310757a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904741; x=1797509541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=CoQ2RHx4V1+ndEs7uMvolLzBufFXiU08vhAisYc9JutB0FdwNOjRnguXVHLgUvlIHO
         L+zgBieI1W78q7LwaVkfDjC7loE7XDKSdraM9iWeKJQ9IUv7qu5kX+Ben3YXoJ+EpsZM
         euY8W+Di/BxllaBuLljiXBsIIh79Gwdd3SmoS0E7LIPpU0NqClFt/yPlkb8Bdfp0lZXq
         Qhbg5+w62jg6JIYE2ncZoFbg/5tR68o/eGx5lUBkQmuC+5tFSA2//Ov1wqC2OW6uC6AV
         gQxmrfDgAnt61ukI+Q1lF09UAPk3GEjc5JbrM/nzKGCB85jpqiLaZaG6uIPyoiR2pQeO
         ym2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904741; x=1797509541;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=fqAKanrayTsDb9FomznVg7GJV2bLKbGOffPy01E3UWSJU275S1w6vGQ924KDhlpwnC
         gUhV/W4twlLWtd7JtWTAHr615Y5IuJ9Q6GYt8r+HBlBbmnuBEGUMbrbSuaXZ0etrAmg1
         kQgvbfCL0I3A67VTE+Lc412CHr59TIIQE0Mn2HALqQqII1RmvrtcJRC76SRVFCx/bDdH
         t/AWEamVGQQt2EtC301P3Al4ujfHAhEzkqSZTxLi0RFdXEeEWw+SR2kiTKzF4+kDhqw6
         oDEiqhOc95X5sVJJxK+I59b5TSgdaMr4exK5s8OyFKEv+xFRdoXrGQEzEkl0Okxh/vVX
         /yeA==
X-Forwarded-Encrypted: i=1; AL+hErFrGeLryx67hKRiH5n1MZvF8r6/biY/m1fNwc62emFOFwnWuPEUhE/tgfOo260NHScF0D7VZ9nj076eLTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z95cO2nAvt3CBDw38QTemTNPboV6POykXaw7ppw5KevV3yqcX/Z
	lg8QcbHyTtNYu+GZKWracCcNe4LlchIPghhjoM628r6shMOeIdx15FXH
X-Gm-Gg: AZFdTZckJWAI3gOrjy4diHC6GGN5ORKRRQGigAk8Br+gPV/j+l7IOnXWlKcbFmRz5tV
	gz4w6SFW7Dn0U31YCkQNaeHa6pCqHezKfInMr0DPiBQ+jly51DGPX4rjVOXgF7zJhP1U1DbkdmH
	VoKFNd09QVNZgGMLccAuBSg9zqbZvMtK065vOtHR3xHI0QKDv/0QMhMVJuGCi6bg/OS7eNT65Lk
	WpSCrpqSFxF/mZzc3q1ii3J3yECWENQ5RzcxyS6RBJodt1avM+cL5OlNm1vTCENhsEEo/K1/cC1
	btRdezJpz0CchK/TclNsKwzOmO7fBb2dxm4O1KsX9/TAoYP87V33gsZyC6rjte/HfBzCOHT+jLm
	ZTEht61tJrhqtktulwcLtu20lydmUmftItC0SF1JeALrJ28gs/fkAxmIwAqsSJ7xJLqaadfCyjp
	qvz28QETyVLAsphA+lrXABPNL54sBnwsWfrk1C7ioh+LKo6ewzrQhq2/sSwCE+fnBbfpJW6DSkn
	Vdlc7HUS6gpUMqsQM4eEDa2JEl6n/eTNVsmKNiWto9zMR2s/Zx94z0EE3ZmyjCL1AErNjqxzGtB
	HXMWIR9TNi4cDkAlQmisksCRx9my2977neJvaYkWJIi0FvqqLzYsRg/f8zE+t+OlyE3LnY+SiZC
	8rzUndw==
X-Received: by 2002:a05:6a20:e20f:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-41c5b0ed859mr6145503637.36.1796904741406;
        Thu, 10 Dec 2026 04:12:21 -0800 (PST)
Received: from [172.19.1.42] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174734da3sm3457770a12.19.2026.12.10.04.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:12:20 -0800 (PST)
Message-ID: <ba88e05c-32d7-486c-a354-f53f5cc99f77@gmail.com>
Date: Thu, 10 Dec 2026 20:12:16 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] iio: adc: Add Nuvoton MA35D1 EADC driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 chernyakin.victor.j@outlook.com, cwweng@nuvoton.com
References: <20261117082832.1551574-1-cwweng.linux@gmail.com>
 <20261117082832.1551574-4-cwweng.linux@gmail.com>
 <20261122030647.70b41b61@jic23-hlaptop>
 <c88fd429-025a-406d-ad80-ec464db7d1cd@gmail.com>
 <20261129001728.41b338e1@jic23-hlaptop>
Content-Language: en-US
From: Chi-Wen Weng <cwweng.linux@gmail.com>
In-Reply-To: <20261129001728.41b338e1@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Jonathan Cameron 於 2026/11/29 上午 08:17 寫道:
>> Would it make sense to initialize pf->irq to 0 in iio_alloc_pollfunc()
>> and clear it on the attach error paths?
> 
> Perfect. I'd written exactly that above before reading down to here.
> 
> Thanks,
> 
> Jonathan
> 

Hi Jonathan,

I've sent a separate patch to initialize pf->irq to zero in
iio_alloc_pollfunc() [1].

I'll leave the attach error path for a separate fix and keep the
iio_buffer_enabled() checks in the EADC driver for now.

Thanks,
Chi-Wen

[1] 
<https://lore.kernel.org/linux-iio/20261210114936.2437932-1-cwweng.linux@gmail.com/>
