Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609250;
	b=FvAEX5rlGKgIZW+hhT6Tqa8Tr+EmWmLdKDcg2aLttkW657p0CraiVn89hsc+3elZWiu3
	 o5Zau7E0T4L2IOLtCtZG4LLAethcoCiKBzElm1yFMdg45mCuTguNX+ftVcLfoUwwvec6/
	 qCZn0fe06at6XXUlzWne7iC4MME/Lqll3Q+gdlD90gugcUI8G89qBhMuH4Hr2p1SUyLV3
	 lPHJH0Eov7AkLANvkHwd8qc7+YsG7u0bP5TLk5ey/BEABcpfnjuaHXyUQiGT/j2bXVha5
	 BS7gGwlXkoV++YCvgO1nijfkRKZ3FPgFU1Ysx3APqWvn4X2zWH4Kh6fzEs+iUTZM0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
	b=XC2QgEEoESbj8ikjOefcUXV45K3u528kauSDd4DAEZ6JDy+0ctfVNV+RSMkXcSzB22i0
	 7Pk+PHV7Dy1Zp8uxug+X1Un19ylmh2td5riw7pWkyR5F/LbvPB7yP8SbsCcwfPIIdp25+
	 Wk1AVkbIalVYLZfe59u4C/iMALutLXBx8qg/rwtetVw/5Lh/GCWowb9lzeoNSON8qXXpy
	 FhgIeM9gysllma8gZy+SPsFI9QDv4DgwUnwM9zYeIGFgv73LnjVbse1fBlz/Tj2xERqc0
	 uAl7dF41y7ZdEK4xzD5KeB0qrQYlvvxBhfbKv2w73Ki9YNZrEiD0hHdFTBJO04zfm/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6863B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6863B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866154e7ca4so957085a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797609248; x=1798214048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=a+9fpAz89DCWieWGnyqgK9M4cKLeTiRLJHP5IKvrtpZpitw9QuAeVTq1UYMaWDKW/u
         iLKYdyFOygtleaArcDnTPiJe3ebpEMf0wJFhF0FJ2u0iqIa+XKbk2xJkFmJmOQlpBO3E
         B+NRPubGuZXSRke+WelLHAZNG5ienFv7g7ixt9OxJRNQWKqQI5dIYqZaOzeZmecErj88
         GkDj3QAG0jm6uHfJC4wAQEwlhPjByIznxJkRBxDgOqwQrU3Uovp23HcwF0aIz0jLW01u
         uNorDGtI/7ua5bka2a1iWrggTn41/s6Uw4zsobqUYtirGCC7t0o1FbaBVude54ORTogf
         rHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609248; x=1798214048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=i+5Z4RigpVBowj9BUbPviJyNu4LR/QyrE8wSkWkifHoHHFSEZiDKTLQCkIiMVC+WvL
         kbDrKLRGJiaHUk2O4HW2a5SaOK7Ux7Zqs5iU/I74sbCIDT7CPMAELUa4CbrBh9u2vrKZ
         mhc9MnUximIj3V+ujUYVNXQ0B7rKbvSXPyyru5A3e+YyzUOxqujcup9dM3hoO7W5W9Ao
         MHfNDpJ3mexkBewn9Vz0xopO1r6dvcx9nPvwahRnZrreVU7w22LffKeUgl5jxGLvWu3U
         vXV/iDgL7pkVpBDRUIRx3WGyigjdgADs7PSVKqWs+JkfPPsSlTNAeasJcpWCjtfSWlRm
         cunA==
X-Forwarded-Encrypted: i=1; AL+hErHYFQYE2Fgpi88uWI7AVl043U46f1+zt6+fFneQuaPLYQSFu+GunAj3ir36lnz0x8S2ksamvhppoJHfX8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG34ybFTauplwc/l6eS3fLpFWb5vpe44d6SUosxHeC8RHoDr5I
	wxrLSh/SUJ3gx1CK06swWjmloHSoQYw8aqO+hCGjJzOxQ/OgL2HHbYu+y9y9jV/eJmw=
X-Gm-Gg: AZFdTZf9vWyIOB+wS0U4Sui6aBIco/qBfBEhRHDoz3pQWKwtl7mOB8Oi1FGD0FVfLIr
	Jyih03YrLHwKH///rLrexT6dID7JL9PO2cpbvf87Tg4gEvoBhZ8F8dqcgmflWhnXP5RsO9TxUmX
	uuIrr0lINTPXCIElU3TvHtc/MSaOi9GZShM9CuDeq4JzOYBVGaltGYAJiL/hhZ9y0J7cw37HB05
	RS23LXKMGONUnepyfnw/noEL7HXSgflOaKNeA5oOrCDjy+gO4idbmc2/Iizjr/QKZvSHcSUCZHx
	nWf7C9p7I9xImVEl1njco9phPr7xt5uYOCyY32Dh322l85x+Jrazve2a3t2FQk71FiEBxgfIczU
	yKRGYMwu/LiQa/UQpfXgzCrOoY//K04O7NervtKr+ETZWY/JIntZLSrveabm6t0Ay91yG1MOhtc
	Dsk5VoOYDJmxbFHrCFSrGlFKSDKufp1nobOWrjAinNfXYHpbP4QSDV+COXLOAh7EW/Xiero8xO0
	6QiFjTVmKapgTq/VgVMdNWNYgnFTJKc57rKAWe6h/0tdd2R486PuFGojtcrW+F7zhbGNHz8bQkJ
	ikxO2uO2zAjbBQNDQkKBO1qSjqEjbbWf2SbuXk1bYfCpNkijOvpwrpEJRGuYrEAW2P94oVo3NR6
	RJNuxPFGVDXPjxMrPouVap5zVYt3h4H8SCUpWVZ5vQYko3OKq6dohvd+WNaAeuaxa/0Ue
X-Received: by 2002:a4a:ee04:0:b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-725d510631amr4030217eaf.36.1797609248331;
        Fri, 18 Dec 2026 07:54:08 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm10802622eaf.12.2026.12.18.07.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Date: Fri, 18 Dec 2026 08:54:05 -0700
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
Subject: Re: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>,
 Ben Boeckel <mathstuf@gmail.com>, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Will you stop respinning ours after spamming with a v11?

-- 
Jens Axboe
