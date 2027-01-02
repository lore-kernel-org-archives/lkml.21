Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852248;
	b=EJUaXOCcNcd8YYWzOACFAawpuewFgFVFEzEyA4qXDsDVfPbq2QTOMbzLWArR5CINCIpN
	 g3sqZkSWpd5xw0v4s77faddn+sqehrCJZKfGxMbrmOVDxIzG+Rgn1fIZnMUDKvsjFqqxa
	 cD213yUV615Vx9SHX0/zU6HoZA6emU/rCwFGqP9FNR0oZc+jHnaO6nUvnt7MeG6+h7/n9
	 GcGiKbtlz6679LTTXaHLxRWgyw4vP/gpbes0urBBJ4zNi/qEcbig8lLYGGYnmiGPBgDSe
	 ukBHq2ymM9TuVTB6oDm5N0r8gmSNaHOSR0L1OhwLZ44xFYuWimXFjcqoJcIsk33ovvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FC2JtehnwD7AHs8RA+KFA4b30R6l25Hk7AtJSgqs38o=;
	b=pIsoEqswbYhig4EFUnZDGd0qcmdcWEf9IBHmYY0C27vtYH35vZ/LQqsxsYdOZyWsTfJV
	 bEJmAcbihgUV/mAxWwvEhZEojoBcSNpqyfq2vkYATxLLkv0jcn90h0JeTcNovzc2nIsBP
	 0T+nwPyJi09A5EQtqopsZ/LYf6n0qHhBlrCwhwOTBtqevZvssKdeJcjAuf0kynT08zXOO
	 5/s+H0q+jXtT4dnk1jKJ+j0x8rDF1+ZEqTqE9TICp9krWW6k4Ktwf8u4Lde4lQVUAkMsS
	 lklBmLpeNbjvW3c/2xImVyyiP+U12I6qYbcU2j057cWJD780+YDKET7TNw0aJVySQGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=pass smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=bQVSW5Wn;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C4C606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=bQVSW5Wn
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bed610fb3bso276869a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1798852247; x=1799457047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FC2JtehnwD7AHs8RA+KFA4b30R6l25Hk7AtJSgqs38o=;
        b=bQVSW5WngjxnP2T5DA7wbwESfCWEZcWherDrRhhcMElnrlkT43Ps/QW4pgcGdps3AM
         PKbRrheidbEL0PuNPCBRdGiUhqDB28ijczg0qsvSr2jBIuPC7wprCepWMGX2MnnmDfgJ
         ved4/wFGgKHp6aZBFg0SvtBA6j4dzwfLQhzWY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798852247; x=1799457047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FC2JtehnwD7AHs8RA+KFA4b30R6l25Hk7AtJSgqs38o=;
        b=LNuHqPG6sM6r9kLtqNpVh6VUZ41qSpyiRfOORII6v0JQ5yv2uw67VeYU+RAz0lT2p3
         9Hc/B1pm20+/UKdNxsJwfJD9CEOrY7xoSXMtMtK2e8o5GFYylEcqXAVhWhgNPRI3OWUa
         F08+h2TFHcuPkWKO9cPQpbnlDKJCL8bDlyijyH4Zrj2XZpKLi93HYwg1vpwLteZDI4Mr
         b0iURYnnGQDdm65WRxFAT7bnPJU/1mI1lbWQ5nXAqRgycIs1ixdlmIEQppmXoDaPQ2I2
         7LA/7v2FuNgmrV7LSjE5Ml3JAFQCPTtsYQREt6FMz7a9v04MH+fOo4cQkNmIntltaWEW
         3aCg==
X-Forwarded-Encrypted: i=1; AL+hErFsKPiftcloIHIR3wgD3VZ1KriKu/wwVgpFM6848DwRP+Xwn15xh6EH97i5fnpEXr5U2zbranA3KmNsudw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEecQM4yxPZsE9S1FNStxH6RwVM04zluGwhdGUTO/lBsTe6822O
	likNYigohOeKw76HZlrh6wWk1uxvoL2CzBO0A5KKdTuNx2kxd3jy3Kv9/nm/jtItdM4=
X-Gm-Gg: AZFdTZdQyCSi14TwgoEYL2W3B9828w11NmbRggx+LDC5Cu8sNmlD3dLKBlyppftwADO
	LBjCokF7lSNFwWl5HZAF4qj922RH5ZTjoGYeAdD290isSZzk0OhD4uc9kcVakLay6IGddPBJef5
	Do/hKA91IfHdGiMDnjh+xJm+wf8LuwuTLPwIknf69WEigKqR4e+R2P87LkfmSi11+JjNhSH0Y2w
	GeZyztcjHyCBKetT3qyDAjnij9THBaA1Zho3V2msPCuVasT0MYKVzi3PpJLRd+/9qX8TEWBlGko
	0QM+4TFOEh7h3GiJfRQlBpMoNtZJrk0UV0/5gAG9/fhGhuaRudFYr5LS/AnmK5kpa4zQtQ0RXb+
	kCLoFwgwF0X8t7n18zLEiBRtgMi7nK0z+1KiDMBu+nfdcFe9dQFQo0+6aAiKDlUVUqxmUT51SN4
	cHvjlSTdl5C/JF+s+a5p0i7QKsYL3QorC/M+phMA4dWm3Xz9//LE6B/9nh1D7uzFevjfpWRVUWA
	57vv++bsp6H107D8oNFaV8cHlglU6lY8jTfP1eIO8DXT2smB3ODIkXZme1sqEjQn04y8vbeDvCf
	6PHMUT1jR9MoeXyP9YxhWIFfPP4ngz/XIPUOmX9h3G32GidDbpJp7oXxd1gdhdnhpTuWzLL12ru
	g+gc+i4TI+WOZaB0aYDAbs/O5ZbFu6z6pfQ==
X-Received: by 2002:a17:90b:380c:b0:3bb:c759:200b with SMTP id 98e67ed59e1d1-3bbc7592293mr30114293a91.13.1798852247314;
        Fri, 01 Jan 2027 17:10:47 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm29220274a91.2.2027.01.01.17.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:10:46 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] accel/rocket: Fix the removal of the NPU cores
Date: Sat,  2 Jan 2027 10:10:31 +0900
Message-ID: <20270102011031.594107-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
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

On Fri, Jan 01, 2027 at 08:56:24PM +0530, Utsav Balar wrote:
> I have no RK3588.

Tested on a ROCK 5B+ (RK3588, three cores), backported to 7.2, without
KASAN or lockdep: module reload, unbind and bind of all cores one by one
and all at once, unbind against rmmod, and failed and deferred probes.
No warning, and inference is correct afterwards. With a test-only print,
the devres of every core were released before the array each time.

For the series:

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
