Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440660;
	b=gfddlpIAuaqT36pgSXB95cY4pPuU6mMQb7dNF2ewNbaTXkmfnYKU9u1c+xeQ/HXvrdk5
	 VCrSxz62Y0m0vfduGoATud6N3LcInO0iOssgPwt4xHez4uRctt0l0xm1gxpTJTejzlmKt
	 wOmYUINN0vWnEKqN4TqFSNXCPwqkphO1DJQbDfLACvkoimn0e3vrvKZn8npbGFwKxiwrN
	 DGqn+uuFNZapc3IFaHswme3VLH9rFzxsPirP2TDpzkOTpkFvU/Zjf7lgHmLwo8IF84eUv
	 KzYXVi3tzGFux5ohe/46IKWjMb/68kLVRpV/mp+2+X0OZu+cCSXnYwcyz6LoEvWr7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
	b=JQilNFohHsCAZas791OG+XDgIuaWSyUd9ZXaoqmCRmlshUYJb7XGJbwLWhvI1Sn5aa7Y
	 DYHIjYCNRz1ihJHEe0Wqp2PohI2z1MBATE67exBTFp3QUKjOpFHzZhzci6dGlN+YhwCSb
	 i2iqoKJO9bnqMg9IRGNgypZxOsACIPQRXQ27E85c/5Gi3yQIf1aPN7CNystM8pWkgY2ob
	 XHB7P68V7SixCFvgYSl80Yybfi2kH/3uVDoSOL8cAAfaGClUDsdDNNYEUbwOytWM4aOln
	 6yAnlXZ86Je/Rq2DVoXBXCb6kMaTFqEVyBSwOrPZAKZD+IVHa08pKs3ggyFniveFcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ABY2ledw;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7D6606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ABY2ledw
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7607efdb3so43934905ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798440659; x=1799045459; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
        b=ABY2ledwNbDWuldXf/S+VkqXV4tiBUSj6RMh+Sd1pf6BX8+73kkJEjDMqMWfjWxTZu
         9efALwr2OtlPSHZqgBOkSa4hyK88Kdvsw32f8gcMDpkY19QQLBUtbJ51kE13VefD80Ec
         RB5ba8yNowzDDKQqYwgGS5WIPzYEkIP67/RP0PyFue+dZPxr2dByO2iAYns5FmpjcOpQ
         DbtVJ2mma6t+8TtU4ByYBrweQC7dU0qj24t9TCdavnVu1wquks/1UWNF2j7jJWD9rO/g
         5Sghx9HBH+jhum/sRRuhe3gPKGSD+ojl7NyUBj2PT5rKnEOO896ePSrYBzyxp/4ItrgR
         goRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440659; x=1799045459;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
        b=JxEdTOj9Nt+VW51orPNsVsn2ENsjdFmY309ZGdA/2335ftkveWWKUPFeevtP6v6H78
         ihfjWF50SjASVRQAUQuPhuDdZIWBAmYvctan/P4a9J004vGfIulEwS8f7NQN4SJXnjH8
         Ed/nFpUOUHTfFhYJ94cFHOyOLYS1xXALR11GrL8fCFnknx8F+l3JwPC8iSJ/r/vodgUL
         8hp5d6aBGrLJlzxfTgUODoCiw5CrcVLcGJ5ISdH+Oi7E82X3Njq5HybBEEFj85OLm+j2
         Mq2TtFx3dMwuGgGpalyQXf76v4O2bXDcrM+KV/HvwvwOGRV/9Nif0cUBuJvQmS2WdMvL
         Qm2w==
X-Forwarded-Encrypted: i=1; AL+hErGlRECc4FF/CltKxtX6V0DSbIEoYxvr3WKU2VVe/Lx6w5ojV8VbxkregNclfXJUxKjU66dL4TLuab6/sgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC/cICPSzp6UD5tBXSrRKxEuf2cvjyBiutvAiTwLNG6v2O1VuE
	I72C1m3nbXaOuylV3MQy/ESqyMfQyov+2FcjsJfl0HQSLFSeZnpYbfPFnsYfe5tjhb8=
X-Gm-Gg: AZFdTZeMGA10WyQ6uwNc/5GEWJwKggy5/QnZGILHykQa8BkZ3NZRdFMy5bNoRCXnw2q
	sJOWS8BChr1ABB3WJQaHK2ml9UhJXn3LRHwzs+Qo343t2dfiNn5g2bAXD7PF/FGlLUJPyf9Eyz+
	RCAX9wtxIsGdL8TCOywd5872k7Yzf1uamh4rQyphl5u/N3Y6HYrVzw2gVDgq1vLBXQN4GZi3j4+
	Dv8/U1RbPucRSf1ps+g8Lm/eVsi787HFMmsBh/IFW2q+xMwRr0g6OtHu+kgARVBrcWWF2d5bri2
	TiLPkzMRz1H6QdVER58JuqoTKgwcLPpjzUI4Gc6qFPzAlI6g0b6o7L2ReCkDu5Gw6EpRL8kZaRJ
	tzNy1WduQ6ZSq9eR84u9h/oxRnLHeWebw1WKjblk6e+V9YJhESG2qpo+8ZOO9XrVDVp0Ce9htmV
	lLhGmNZ9Zd0rFBEyVFCSIQv9BYf3IJH8BfU63ucp0GpnSCDIjr2GI7N4foE4r2BjIWvbINZqtCY
	pfPe8gzbP+EJsDhQO2SWMga7k4x9AFrcDrxGCkavFojJJnJR6tdjmRUzvckl0X9fOPDF9vKmNQX
	PVDJ3AnOw6QNoUTqbLKsujClAmqIhwjTmLzNSryN58RtvKAb+Ao=
X-Received: by 2002:a17:903:3d10:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f7722fccf3mr162267665ad.20.1798440659178;
        Sun, 27 Dec 2026 22:50:59 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm35499335ad.4.2026.12.27.22.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:50:58 -0800 (PST)
Date: Mon, 28 Dec 2026 12:20:55 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Lifeng Zheng <zhenglifeng1@huawei.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
	Christian Loehle <christian.loehle@arm.com>
Subject: Re: [PATCH v6 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Message-ID: <azIGzyfdtjXxbIgA@vireshk-B250M-D3H>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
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
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>

On 24-12-26, 14:33, Ananthu C V wrote:
> Ananthu C V (3):
>       cpufreq: fix policy max not returning to non-boost freq on boost disable

Please send this separately going forward, so Rafael can pick this one
right away. Bug fixes should be sent separately.

-- 
viresh
