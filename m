Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864414;
	b=5eKcKxeFermvAxY8hyAmu5LqwJV6BbXdgNbTzPfpGmVHFPG9SVg8RLCI0qUSs2fMqW4N
	 kfy4elFN9unNZJrpjpLoPBj5tYJXypkbnYL1Fc15dcCtdOvRgN+wVRt3wuaQERfDJskXk
	 8WNMYpC55hdpuegqfmamc10Eo2cJjTZ0vHbo2wttzOdISsnSeDZMloEw8fwxags36H/Nj
	 bgGvXuBCijQIbHnQWOPpL7sJAXS03xniV0Z3iBKu4u56f40Pa0dunZk/r2f2sOV4i8cHU
	 UyMbJgEnDRumfJo6Mq5oetmpIzf6mCGDPugwDTBI6Dv1orxMFNzGTmFYu30xc+wnV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TSIuYxESRDbG6LsZa0ty9g7Z3ONHhJypHxeoJgLH8A8=;
	b=wwFtF/IuPT9CaYJ9URMsHOXIt1EKN/G2mpCfNpt7psNG5xSa0NbQxj2nDsHb+CMneauj
	 XF9dZMUyHqq3adRT3K481sFo5Li7sBQRwOqkTV+Zk7lm8gRHmEGZRBFMdfZUuTMpKqidr
	 +LQiIfn+w/uv2ggIab2iFw9cIou/eh8xzODmW1ogbstBr/iR/ZFYtiWK1cRPKklYrVU3+
	 H2T3dBMRxhX77PsP+ywENZ2G7FbAo1a6w9Arb2pTmJvu+pGy4qAm3Olgwj1zASzl3Qx7E
	 VT1BZnbGxQ+qw74txE2PVT2sz+I00p/S+GBwjd4lNIpDOWVVcEmlHFWdxOafXACx1XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qoM8gtsb;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E53606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E53606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qoM8gtsb
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso87124535e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 20:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798864411; x=1799469211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSIuYxESRDbG6LsZa0ty9g7Z3ONHhJypHxeoJgLH8A8=;
        b=qoM8gtsblHUtL29iEMqBjgYizliDa8fWB6RDSuuFyTbNcEGlrH8c0bXVLVFnlBYyUo
         sq1In4Lpby8GiVgfYH8MvBi5HHg1fRNIEi/4hz8zn9DkAM2sP5Y98T1qB8HOF8rnKefd
         EuNCQentL12sFwonJcyfbJDP8gy7duvlY57WXoIeo7QE+zbDDdNn/b28Z8X/1yRe/MzH
         Zh+tbV7zdzgsvSfDHtMV0UPkEUW53kAYyjAeo91rEHU00R/sbkXiPXMzgYveJ2NpCl4b
         yR9U4z9niiHq582tWq8xscHMC+hsL2C2GoeDWkFF5yb95B31oHZOOKpCPOcB078RQpRg
         YCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864411; x=1799469211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSIuYxESRDbG6LsZa0ty9g7Z3ONHhJypHxeoJgLH8A8=;
        b=cgnlnHJbo7TNC5lgBozkPmDwRMGohi7FRqCyq8AJewepllFQfyERROEEO0EF/lL+yc
         OLffBdxvlhRcJSctGGmmsHKpb9/1yvNYJ4KsXnbZwuNuYkUeJTajQ6ZnrS0PYWIAi4ZF
         6AWiQYgk68YjfJbPLMylsXtdfayrdeYj867dcW6nLEy1lB7LADNgg1V6JMQodMtD451/
         XMvUFwNaVUqeaypaOWfWczIYvX1TGvFu+/VHwRS1dvZSiRqcJHMK96S3S2sngJqH15lr
         +zfsJhH28csPI/t+hRRD5WSvffxzPHRQ2CMx/86xEzGEcjDEgelGPrUPhlUyB+L1gyVp
         1DWg==
X-Forwarded-Encrypted: i=1; AL+hErHuQ1AvmxjVjrP5AwcssVFxTE2FxtZj2VJdlXsr/5W2fa7PgdxZQmgf0QPBLFK7Z2kdCaMpfDw32kKIaNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNl4WcqwHsr6N52wywdXmRbdZcpQJ8upg1VKyVqFeLM9SAgwUj
	uiYj83AuqVGarmDEwbf3xmt1yEz8kCfcANWGKIJU9asYsS59EhI20MI8aSL+uYG/V6k=
X-Gm-Gg: AZFdTZe9uxLKyHKQOFw1bO4EsScKlmSkQUVlenQk4IALlehRgzkC4WuzF15mtiYWZJj
	7kcFM4LIQIKdJpBkFMn51cm499hF//m85QqjS9NH3ePBTsIAcubSCb4eaAJctN3EwRD22y34Z7D
	cysbMjrCWEF5I5zVaXAvOYNhk+foNqs+ihkFmEJOGbO5wq026da1Bj4dB+/yzr4x6cNwhQDQ6wA
	I3EnB9cv85lLwtXoiqC+ks3J1jYkbKCF55+uuRTDaupxjm5MD7QsvNDMH2smujn9pnEmrlyztrG
	pyAtstT/0vU+oDSwJr0F2sD2s++muLImZgbfovRhcLw8tGZslhBL5kO3FNnlz9/OM/50y84BSzb
	qvx8jr/uc5BWTqFNr5oTkNgIozYe46TNAji/1pF+eiP21k3kqJ8UGumQXMUiO4H9RlgWpN5Ub6s
	j+W9N9Jlf8pBZul/D9yuwDmjMbWaZ7TPuOLlNELMNth9eYt/TtYl0dcsWzjwYsfO8qwkr/5Xh86
	LGiJXMQ+Mytc8CBG+H3sfNCER9Ex5d/C+PjDZxedlbLB3lV8MY5XUFSsAwjms3vO9BpI7cOVQUF
	m57/nPrgJRzxgwPbI88AM25aQwtt/t+BbeNSSa+/V0T8ZseLyisRRwoLbzyRjzSL38TfRP/DYPf
	ZyoLG
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr536660685e9.30.1798864411658;
        Fri, 01 Jan 2027 20:33:31 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm61656560f8f.11.2027.01.01.20.33.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 20:33:31 -0800 (PST)
Message-ID: <f0ea0eda-9b84-47a9-bcca-80997e674446@clyso.com>
Date: Sat, 2 Jan 2027 05:33:25 +0100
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
Subject: Re: [PATCH v5 0/5] libceph: support pg_upmap_primary (the read
 balancer)
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi All,

I sent the V6 to drop the 1/5, which will base on aainscow@uk.ibm.com's series， 
and 2/5, which has already fixed in the testing branch.

Thanks
- Xiubo


