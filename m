Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565254;
	b=M4LwTEPoestKdkOUcRk6WQsOSbRDTNcpmIReqC4MrRC3lMlPko8xIFhgzD+LaRbuuX73
	 F3RLqhS9em0NynIZqX0bXLvXg91CcnGbx8LZ/ua+Biw9Km8GVDsNEqoebgPo5f308kly2
	 ogCf2RErpkhpVCn05OzWoW5QPueoW3oNjF/2BBdV2BVeVyur5EcxiFQJdalCWgjca+Vr4
	 q1DSSJCPXLWpOkWiBwbYl+bW624PuVlXcsOnSwXAcT053MXcvN0XSpCFONe9wGTe/6Q2R
	 v/gA9efW51UHeTqj3SlZFZvz7chGLVBwbhho49ykgxTuxylCbm9rmLE7pVfpkmxJYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BrTj8aAqBEz8z6V7bm2s3PuAUsOoycqqB+pjJSATPys=;
	b=IFaLwLVXmiAGVf6QAtPTIvNie3jb18PldprrFXBeM/+W1mwPTu0mIuslLW0/QQItwXVI
	 kX78oZ57seqLaTmiWs2lzL61qZqr8S+srwHKfxCx2c7ZEF1YmmQXojz+zl3FmJ1TSTfKs
	 wAML7d7B6yEHVQI4YaHWkEK3bZ628hDd49UhF0OPng11DBJJ4D9a/V+RudCnsdpnkkey9
	 3VLhruAULAd8n3pYp0WxHugtmrisqFYrThRl1bZxgqHwkpfGrVl+kNI7JGmEO58tt2DeD
	 g4Cfm/mOx/9KckT+xfq0agSuJ37tAp68RONXI8PfLfPKQklHv2V6As9DduAgmDDmpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FGA6AIuK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9A7606A692
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9A7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FGA6AIuK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so43802165e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798565252; x=1799170052; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BrTj8aAqBEz8z6V7bm2s3PuAUsOoycqqB+pjJSATPys=;
        b=FGA6AIuKX6zi4Jz0Vai4/uYLDDX2EBiOHOveAhnZO5aD3vb3weZ9F8SN+GtUQ2GSyL
         jFN4VUD9u08xPGL24cb3dxeG18Qp2506st27QKYXSQjzHZq+V6UdEvJw79yLEfVl9jqn
         4lqviuxzAffpMDVk9QexSrZo6EVIpzdZdXRO8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565252; x=1799170052;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrTj8aAqBEz8z6V7bm2s3PuAUsOoycqqB+pjJSATPys=;
        b=E3sNUlUxWpnjcYUgtVoPEuh9/Km7At+O+mIsN90OEx2g/hcdnFVS0tDtFPynWcxkD7
         8d3CaNigtrgzdUMXimQvIOxD7nuStac254EykCnExWUSlAAkxXgrjwmTlDFN5f80Ny2y
         L2+qC6QpjZzYDwnBHPNjdDL4LQXtCGeqeNZwkDBjgwQraEEBPAcuNHQCBMa6/6rxibMA
         R6B981JcwxQUcsLWy83mlqj6RBLXrpV4xKiuf6+57ZNbChRXiX0TZS0sCml1NOy+f8Cz
         HqxJPryhOfba8oDul/3l3aCtnUuvVc35i7PcGkV+I/VBb9bSygffiH9jJABr11VH3uTe
         GLvQ==
X-Forwarded-Encrypted: i=1; AL+hErG2room7ohSOV42qfkxszjKUs3JG5weTPgavoObHWTFMlNoZN3jWGKWhHOWKH7uM3ReGlO0yzUr3NLrp3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9xpqDl1McT3lbcD18Wkz7UJHRmu9XKs0YvlYjwd8obYHVEBd8
	0e8RWq+2r+UAWAXpBNShF7em5bmZTeu0yj/XEsIYO5xrp98cdsmsJveObXUxRsJAAIk=
X-Gm-Gg: AZFdTZeQihLyvlj+RNB6hvMSu7LOloO+uJ8SdDx+CcLaBfVjV7SLOBn22qIpeTrUtSi
	WB9iilZWo5MN6b3R++x6y1gbrt4g/rwbZjaK+pmfdmnz268hCzc4Vjz2utybS5wH0ZxLnsLgqVJ
	5lkadmMFN2UtqEnNxgyBCCFmwniUirQ2zDIUVoe1QGheamYJXit+u+//dQJFX/Ol8trswld3afL
	E0x8/CPEqCpdtQj32pHzZQlKjwN6efdAfb/IGv+w/5ReYjuA0XROhXc7LvlRYY+5r0LtFKnnlrn
	tib32Z3zqsJf+u/lrZHoOA3F45SPYUwM5HEqRUBTwQo3Nnp3HAR3udZ9BOfI9bbLX0OLFVBOn7C
	vPbgbQrtWj4VNaOvLP0Y/lLZUMHHoGkq32y4E5ccYR193c4RHPuXCSRtcrvHRPq2u1p9ImmUtd1
	jFI/SfpNDSD1wWMUDiy/bqLEcnkBJq1DA92tQuxhpI7q+4SNSDoo+GmdzebqK74TGVCMxlIP7Lr
	84h5TeiB35dWsEmiNcK7HuooKJoFpC0f3EYamM6eeCepl00l+5/tgH3w+Yz6yXp6OxU0l1g09GM
	1HQmD3CqbpQ3rroLUmtXqbwNwH8A/5GrG/1E4amUXXT1MfrWqJW/+QQaVi+rfy6eruAlTP+z+de
	FfSLxxi5Qpm6eg+LyE7d8ABl3/aTPJEOEn2WPMmBTnWNA2o9P00cKwV3qOXxUU5IrPWLqWYKojG
	pVTfqIU6FjYiWkRls5v6Q8dtq8QxW5P1TXJ96DfokvzjQ/WpFBP69850iRSe7sYnfdlUtV8YaNo
	hchvvIMKCvkFVC2fFCZrtDV4RuJ3w==
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr341593585e9.17.1798565252139;
        Tue, 29 Dec 2026 09:27:32 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a02::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm415852275e9.0.2026.12.29.09.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:27:31 -0800 (PST)
Date: Tue, 29 Dec 2026 17:27:25 +0000
From: Chris Down <chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: Barry Song <baohua@kernel.org>,
	Matthias Goergens <matthias.goergens@gmail.com>,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Minchan Kim <minchan@kernel.org>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Brian Geffon <bgeffon@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its
 generation
Message-ID: <azPtfWob3Yx-uy2K@chrisdown.name>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-4-matthias.goergens@gmail.com>
 <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
 <azPiyPY3JBbt9Kwk@chrisdown.name>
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
In-Reply-To: <azPiyPY3JBbt9Kwk@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Chris Down writes:
>In v2 any memcg sets and if the one we want is then taken off its list, we
>can miss it on both walks. Maybe just take the lock if the first walk
>reclaimed nothing?

Sorry, that was incomprehensible. What I meant was, in the proposed v2
here [0], found is set as soon as the first walk sees any memcg, even if we
reclaim nothing from it. If the memcg we could reclaim from is being moved
at that point, we don't wait for the lock, and the walk of the young
generation can miss it as well.

Maybe just drop the found check, and always take the lock before the second
walk?

Thanks,

Chris

[0]: https://lore.kernel.org/all/20261229131357.540658-1-matthias.goergens@gmail.com/
