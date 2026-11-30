Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035050;
	b=UFf3jDwYHycR3X9FI5CtN81MJATyjzT8JU03FaknSo4EVm8bPqOc1aRhemN7ryc+pmXy
	 7Ew6mUvI4OdSLlhpEJGLLRcZNe1w9bbFCGEoHM+R/AcGBmiWuqZkHqBgtBqt+VF+nhUKV
	 SVC2m/MCP0CQ27y2kvaAog4hPqFjuc1HnSW3obaFFeeqz+zdJ8lNobzGruTfIPvV3lii/
	 C30Cvvrn9/SxdO+jPnphaJH60BV3ryE4Rk42TNUq78qRN7DI8ZKm0VTyGvj4m+oeyqtKp
	 XrE/Wc9NirzDirbqoZNzX7cki57bL1p99MDjyjw+Iqz3ILYKeY+ka18xSVFk9D56lmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pK6yuTtwfGKihMYAJejSk4pQxGMBffJlrpdPT61X1rM=;
	b=bTxlixsdUxebduaSR+BieHHQrPAW02Xes+txKKiu5k8KqiKFfimCoIBR2gwPcmQ3D+GO
	 ZFu6xnFhdev4Z4limrK6IssO+mLlxyS0mWYR1o5Hv1WMqzV8NQtW5KRBSYed32PWayeCT
	 UYXq9EA6kXITWExlYgY/a5f2Hd5mfzzVJo7T3cw70mMqEepA6nI2hc5kCCFGPhFbgIyv4
	 IcUs9F5thbHtgFFrP8GyxTnp1XChudd2FLH6xB6z9podZHP4gT8aySaaxPVBa4UVf3S6T
	 v1CQ92aj+pgE4dL2/9L5D1hgDGEbdgmcgcUeP2p2M7u/yASk2Ug8hbj5N8MRQ0iknkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=UDbxSHDm;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD67606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD67606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=UDbxSHDm
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbb0db845aso2544875e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796035048; x=1796639848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pK6yuTtwfGKihMYAJejSk4pQxGMBffJlrpdPT61X1rM=;
        b=UDbxSHDmXWBxaEm5UFcK8/HVkk1FznXgC9PiwbpHdgCi0MY9gzJjZZgTnpB3Y+j85n
         yk9a2QF0b8lOJ36+xwaJ3CEBM9t4m5O7h9AhJQNRDyPFiTq4acV6uAcFjmvj7KsuosLK
         ekF4ffb7xAnSHHp1QANCfep+gAEtSeDTaAd8TVmhnKP7vFqf3HBfPHnRaOLMlg+x5VK6
         +8V7SQd6g6XQZZnA+9f4r6/ojwo0RA1CcYg8Sz2ta6h28opNJUoUKV751GJq4tgA1UEA
         Xvs2Lpun0xHh5Vq8bVZbLaLMx51COhd30W36+05X0CelUfAk/QIbosqbrUtKRZPcrgM2
         MR/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035048; x=1796639848;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pK6yuTtwfGKihMYAJejSk4pQxGMBffJlrpdPT61X1rM=;
        b=iQHStRAYKsIAUxatfcpCRHu7uvVAHkxvV6IWMkCR5rREILrwNyzwqpwaF8LfmnPJhj
         LWC0qrWVndG56fxvneuYVIEjwGsNn+yBOJ103G+RykPR8MnB7t2DXuMuDAGa+f1xJsSn
         kZ1LnnE2sS/IGBdhiVH69hXc0boBT+y+3q8r4RdYQ9QCtkuJx1Qh86G256O1yNlrICex
         9f65Plucd4MPcr8oRK7PWFWRmic+nneEyEbgV7J00z+pKrhgt1U+xkkjsm63vLPrbLzo
         VN4YpaT6UW9l9f9DYNGlkW0/iJ4r8IcXoU6d3/O970Q4iPdYAyV7BOztyx3hHhma1HyA
         bpKQ==
X-Forwarded-Encrypted: i=1; AL+hErEbHtMLq/DYzBrSueJ1vcjJsOyK6mruYe1b14KO1DH1LpGIpi88P17WDxKq+WNsnfNw952QuZFUzy33cGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+N/LzV5hLeuGL6hlKrM6ojreenMvJRkenHOETm5Bb7SVkaabTa
	w84ZYdbnPEDzSDL9bFpJ5ZaFGH3ay/ohMerU9QSNyuXRs1jhsFbJL/mFlkssS+qimwA=
X-Gm-Gg: AZFdTZdVDdl0folKG/aN18efJMT0AgWeh9Vx+bv/qn7UXJQVpByo4DoylUpHL+TBNNb
	Z00ayvyMTFoLOBr7lPAQ1qXWLp1IrOyJSOkWpgK4JapHsJ45RENBeCql3qwjj6Lf/SXB4yMHr02
	Fb+dwmQjWcHfl/NZlaTU7mtt+UJ0j1jx4u3oS4j8bjm9+IlvwXlOPl2opS7Wny71noy5H6rMJIi
	McDrPu4T+X5IrjnHqkEuvqoCi/cehgnsRPcPOvfn6o6Xn1U4NZz2ZuEoOroDBk8gV5btO141dGj
	fj7od/xIDp+ymKKvJPPqOc9IyiMjEhVC2bqZuNG3iPRKFwq9UaA14CE5B/LMrRgp5fH5bdIqoZJ
	zSW4jd51Va/3lpxMgnPhd/ObbodXsaW8YtNwZQntvGYWvNBIsMIRBldAlPWySlW2qOHMGAqM7TR
	Q1ES9XE0MRX0gHbhsNmw3fepavJsV415FSsaeEkmL1HWZJOCvFr0c947RYKGwchefDNtc0vbeYs
	1NOK1bDDwo7KdmFFZnJsIkzt+pzZYJOHXMXImZ4zPQLaeTvPVgxVOXB59Ula26CX0flGUFYgsth
	NO5hzEcNK2fBnCUPf6tlfsp8w5XG05XtYfqrRUe5KrnAp3B0Eh9owcWGIWfGMtbTh/Ebl+AEWb8
	WAiO/CA==
X-Received: by 2002:a05:600c:8284:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bb887f55c1mr608784655e9.2.1796035048282;
        Mon, 30 Nov 2026 02:37:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm53727505f8f.46.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:37:27 -0800 (PST)
Message-ID: <57feb920-02ca-4e10-b35e-4234f5bbc0ee@6wind.com>
Date: Mon, 30 Nov 2026 11:37:27 +0100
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
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH net v10 2/2] selftests: net: test joining genetlink groups
 no family owns
To: Anil Kaushik <anilkaushikwireless@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, idosch@nvidia.com, willemb@google.com,
 jacob.e.keller@intel.com, jiri@resnulli.us, fw@strlen.de,
 martineau@kernel.org, v3rdant.xiang@gmail.com, aliceryhl@google.com,
 linux-kernel@vger.kernel.org, nhorman@tuxdriver.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261127032246.2886407-1-anilkaushikwireless@gmail.com>
 <20261127032246.2886407-3-anilkaushikwireless@gmail.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261127032246.2886407-3-anilkaushikwireless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 27/11/2026 à 04:22, Anil Kaushik a écrit :> Check that a Generic Netlink
group ID no family owns cannot be joined:
> 
> - setsockopt(NETLINK_ADD_MEMBERSHIP) on a free ID fails with ENOENT,
>   and still works on an owned group.
> - bind() with a mask of free IDs succeeds and joins nothing. With an
>   owned group in the mask, it joins only that group.
> - A socket bound to the free IDs is not a member of the NET_DM groups
>   after drop_monitor is loaded. The test unloads drop_monitor again
>   after it loaded it. Skipped when NET_DM is already registered or
>   drop_monitor is not available.
> 
> The free IDs are found with a family dump, which only lists the families
> of the current network namespace, so these checks are skipped outside
> the initial one. It is found with its fixed nsfs inode number, which
> also works in a container with its own PID namespace. Kernels before
> v6.17 do not have that number, so the checks are skipped there too.
> 
> Suggested-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
> Signed-off-by: Anil Kaushik <anilkaushikwireless@gmail.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
