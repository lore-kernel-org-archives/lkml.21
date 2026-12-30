Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622452;
	b=vSZZgvBvzy2fEQAwKpFdoZHcbzTE8CjGe+XW9JKHSqWKWAq5H4SJyiMszurDZKdNUPJV
	 gLTcd78lywTewtSM2WSHPHGML1YP+h3D5rOqbfeFuQNeSUZsDg07bIeNUCldZF9Iyzttz
	 3BXyfrO9J7CZOUJDZ3qKdCNIr95mubilQRL9kUMAwF1FHwBT13SE1rOvTYH7l+DX7Ardn
	 Crd96oDJH4l3pcOyXp7R85FsBoBvAB16D5fTOKMMZe0Q5Cm+CqH1NCfcQpOZQKEFPhxXb
	 5yXMGYJNyZ1s+/FM70/vnx56+T1eYsBLR/c/LAInHpkD5nolN5YaYkBJ/OAOcKD7qNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mC3YYfZi0+/Oe3tqIoGOYGZVNGd2xgwzPgehqeQKes8=;
	b=5i5CF4oRz677PKK1QlHrzBy9jeRf3R3VGu6GkIxc6tIdEQt/z3ZGrfgl5NujFoQ14q+l
	 HFKy+nus7kB/IDVgVoz3NdydpI7IFFieAeeNmtAntn/xm8ApSEMnD4GTNR9VY0KvyGlST
	 TCJU9BA067XtvJO451FhRnrE2HZZLGreW/L1dsMs5r5s8NMpUzQ5cQcaQpUSjzjlgVUvy
	 rIS/siPr1xCVcWWT81GtfgwN9UfPqDbr6aKouZ7IMFokf77rCWxOejtthqVOzDwBT1MmI
	 jNeO+g1Ccsiv9z3z8UHJAK/F+7eJQri970MMhrscEE6LPEIwe8tsZU0iBNqITQypp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LLuNJm44;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7672606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7672606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LLuNJm44
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2381134f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798622450; x=1799227250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC3YYfZi0+/Oe3tqIoGOYGZVNGd2xgwzPgehqeQKes8=;
        b=LLuNJm44Uka91FQYU3Wb3OIg9hCDzU5K1jU3bz9UhuzI824DLTVLkv11J+twMvnFig
         pRq59Q5o/aprunZSq8LClY/1+KQEZArIPB8pBZhfsNpufwwu4XxKN/CLB9QC1E+4T5gg
         0dmORXDXTw3LJU+QCZfykyYeP0DtD8fPe8gz6F7rYuU0KXwFfY+QQ9Xehyaz+fRIzOHz
         CZoUNf3ZsP0YaYJVUFUI0DWTwM8RrguBsMNcA8hTOQ8oa9sm4aTowfpeqN2ZVDBvZEgD
         CndJ0epJUYZBdifK065b85n7w0Jh66kVx5+4qcOGrKNqylj0D7PLX3XxxGZfg7gPnlrH
         a4+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622450; x=1799227250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC3YYfZi0+/Oe3tqIoGOYGZVNGd2xgwzPgehqeQKes8=;
        b=NM9cW3sSgy8X+3CqUKTiBMmVv8/70wa2TOyURtYQnSKDwNsrXR+3HhlPcqwfKHybsi
         g6nBlP47n9lRnFKt6wXHCwCAsxB+6e6LHZhh+NQQNtySjLZ174lGkCTLlVH8ERSbIcTH
         25Pvg5eUPbISFOFIL+CcmRFkwlepBpu5DomyGU53mYNnxEkL8YpWP4rh9lOiM+Iwoew7
         Skjc5pu/QEKtmfnjXshul0+E5TFr2TZ7qR104c7VfjaprV9aWUlnkLSLlMNN8MWlgVMo
         T3O52b3sOzhA1sMxjfDjh0imh3Wvj3ezWesQYOSHKkKlGo2+8/LmWIwKHVK3wd9HCkCs
         yZkQ==
X-Forwarded-Encrypted: i=1; AL+hErEXJtw3e+weVLuYNsE10eAVKqRJAenrRSaB3PXJHx8XqUdqM+jjPRKuou4XNJU1+PdcDzaaNNTOZ2Nf1L0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeEpM3kZ95AqYavSctrg6EzFAJJHU6v7eZkaxSepvHUtmNQ5d2
	15HNR7VXGKvGEWHjs2qhnYMD2neigDtVwLnRLf/bspue7F+g+ELfBkey5yNztVl4NVMEe4nlSGV
	D0hPb
X-Gm-Gg: AZFdTZexiaiL0zfNsoWGXe1WTsvhCcmW1am7A+9HSXCeGLQTlrF57xPNsTPJ4RWGJRn
	5t0/iWlCcoOeABs9gqDIBkWnB1ey02rQSOmAC1BfmnN2fWJ3YKWyrAETdDTKNiS9Mb70rJDZIY0
	WVCRjgnMax4o0qH/dva0QyicOjkVnMmsK5a5AM2H0A8r9LFf2vfDhlfwridVXMTIs016tH9ZhTZ
	fyd4vZb5m3MCUHxeBJoUr2onW18zS7cPIyx6VRK/FSw6r8Xx0rWNvde1Ff3x0azveADzyoH+U/x
	f4zz12FApBSwYTqInlbdJF+L6m7HP7vqiKeJCoVKyd+433WppGQ47881TZmXmyE+AU0B3D2xLeL
	0F6NvwgYNfxTvdWZeCtCrPIsC9m+4STj8csU5vc51VN2tMS9iN4dHI5qhI8x00ITnsOiyqbwoGb
	DTtczGFuJp9mD7hngQX2mQuKw4I4TRajDxAEqFiEYvEYIjSBUHJavVvie4rZRYMsHymClCLoZrG
	GM1IPztg9FxjpGZ9Gvl4/NDaVs/whJ6AFEAEuTKaZnjAlNwsYrhmgsizZt9/4CELBeeRaoPY/RX
	CFeVbHnbNrV/54mU2qGIF6gS8ks3uNzhLJe5J9TbkWEOE8CwP37jd9OKFsIMJGi7Uve041URvT7
	D8CV0sWl0CrF+Y2I=
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr167899945e9.28.1798622450022;
        Wed, 30 Dec 2026 01:20:50 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm628787795e9.10.2026.12.30.01.20.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:20:49 -0800 (PST)
Message-ID: <5ff69386-78bc-4072-8ef4-abacf05d3735@suse.com>
Date: Wed, 30 Dec 2026 10:20:48 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
To: Alan Almeida <alan241093@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261229170442.621087-1-alan241093@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261229170442.621087-1-alan241093@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 29.12.26 18:04, Alan Almeida wrote:
> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
> is a different part with its own firmware. It uses the VID and PID of the
> genuine board (2341:0043).
> 
> Its firmware passes data from the host on only after a short packet or
> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> stuck until a shorter one follows.
> 
> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> genuine firmware.
> 
> This does not help with another bug of the chip: it stops accepting data
> when a single write is longer than 1024 bytes by a full packet or more.
> 
> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
> without this change until a shorter write follows.
> 
> Link: https://github.com/iwtga/uno-r3-fake-16u2
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Alan Almeida <alan241093@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
