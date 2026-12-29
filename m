Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550784;
	b=C/nEuKfcm4fPxh0yp0UJ8cGrZsCgnCZj+2WytfzCo999X9r92Yg1wAGLxRxTF3pcuSDP
	 e2vWPucMuMtI6RwfHkE/ZfiwFb3fbsOAyJXD+2TYxHtZr/asTnuI3ka/DxSX+gprOTCEs
	 6DcAeByfizfcaNbZtjW/noJEMARrBtUjmIjdUTrdrmRRUEX46u/WtYj1wuqTpAo9miIva
	 hVR42rgqPlB9mA5rlSDQzGq38B0QZqqw4VBnQSlUzOtE8g54jEdUShxxMh9pIhe5M2W4S
	 5FwbSuFs/otJm1gyfl9LIOAXh2E5mqhPrjpmbYS/ba9WUCZW8IjvMYYWBk65x2z1wBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9frdYWTJ5UiHhhlT5VNHvIktEb29oL/PIBNXuhe0QLE=;
	b=irMbTR0nm57jQEmHBpERgRI+VqGsomwHAhKeWIgeNcw3005jwVaOcTA42oqninW1axQV
	 4mt/V7nIVnVwijFfoWvAq88Q3ZAD/bryDVaakDuj1u4FwXytNFLaSUTA2Z5ObkJa5ntFn
	 9sek1SxJQ6J0DoDVsMDGLa97mTe0v4hfY2t5MoWlgSqdyrBUli57cOxSwwzo9dZleUGFG
	 URrhXtHyLfsyq9tGcNj/efiBtJ4lW1qka/mOAoDY2PYTKVVhugTa+KZtAm1IErlg6F7D+
	 vndnJ25LHyCZTv1IzEdm03bIXpKcCVJ7/fBggEXVEPV9kxkxi7j0oqxKKi8EGQ6en8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NwlneRX4;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA5C606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NwlneRX4
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so7166844c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798550782; x=1799155582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9frdYWTJ5UiHhhlT5VNHvIktEb29oL/PIBNXuhe0QLE=;
        b=NwlneRX4b+1es04X/a53mlPppOKFEEFTfouhypAWIrwJSb9k2uC26LBR3aplSM6dzg
         PDzSVAOuMEAlGan3kuDZssixOKp2pKBhyiPaz291eD2PYVscO2nXWkp8O2A4dxNWOKRt
         fz8KIS8KnvAl0kyK/i5ilemBNzzvNVGye4c0NLltuYZ08f972+5j5mroz8FVSr7eRdC3
         QZbIsDupgEtuHDWRnAAVW8OxlRtWs/4zGdsbmiNQPZhxsL+epop1VhLSX2BJyOpRTSn+
         ale+5EhzfMLQVMO1pWEmyby3ujU+px5o31zvmImmAhyH7GcNC50MbOsqMOnrN5jo18pC
         GF4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550782; x=1799155582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9frdYWTJ5UiHhhlT5VNHvIktEb29oL/PIBNXuhe0QLE=;
        b=2a2JZRNoooI4laz2Q61nKe00v84mJZ8zB6or53JQhNVBX0hMrRKiuVW+oAYHsgUNRd
         w5WvcILVOmfFw3OpgSNCThZZEK903OKHf/Jo1bv2accP24qiDARKc75Vm4ZGKIja3brZ
         fFGYjoQnEPKqrmVtXe6TS/3OMwlnSpk5zrkXfNybJmoRURviyZ/n4Um0pVeCGJ36mUpa
         ZPPQpsTjhYnkuMNOMEQi1Cilq62Y93W40djDqNHfeaApLjynbVthbUje1ru10gP75hmM
         Q2hWON4SureFgi8VI9AdEIIw2K3KzfOgREvtoIQu+uDfAMN33t05EcMBsJSdgdIDZFSw
         xOSQ==
X-Gm-Message-State: AB4q+uF7zjEDuiuDInOoHZCZ3mTGmGbzUE2q1uJ58SRDTMuzj4FUQjLp
	Wq7Dqyikwm11iQgR4rvO6ObAjafFIQInSO4LDg2BZ+RuwFJ52hd5sEl/gtG/tCnZq8d+rn89Pbw
	SVkyPv9A=
X-Gm-Gg: AZFdTZfn89zMnCBQDCNFATuCQwxaFdqSHeRb9dRGqFPNXbO+4fQoZeM/hxHlN9TSF+1
	QPaw3vOaTh/dVhfpG2shdnms7ced6nttZOMFZMVyVuI+1NMfYbajTiXASDPJBCZZyd7/tSo/QpG
	YHWDkT5c35czW+WgeWrYOVB/fJLPpzwYhx7uQ1hsu9J1Peh3FWbU1FjF3FFfXjZVNtxv4ByYnOG
	1eP6r6MFGsk+CL2pxwAmU4DePqY9OZOhYmi95ldadjWJ/Q2lKdkm4zYycNYbMwg7J+RMbF6sx8u
	8LcjL1mdVgF7Wkas9BlHGT2eOrhb0WsVhsi59ZFqbwDXbyB/ML54bIFxL3Kv+A9W7wGc7SiNFRu
	ICV7moSse+DcekR8cX5+eG1vgh6jiacumbJfO7+IpyQGkenY5ALpqBbnT7sQdIBGDiCeZGfiy7j
	yw3BZdGofK6Yprnf1xRRsSiEEGN+tDs4qQ5E+/bNamwIQbHR0+5rV0eK0/0+Ad4OFJc/1w9ZQUY
	r95dhYOoMcRIxFSPG3n20o40axUtN6tyQt341mhFfEHY+5lQ0bik+iqRJqy+Qd+ZWz2CJ/kdxgG
	B6qZQ7uKFOnDLS21+cMBLCjLy0o8TYyGhyqWHgfm/E19Z/hh/i+cxDWtU0+bz0ET9kUvgoTNMvc
	pm5L0arD7VKYzQhSD3bZweslbBXF4UW3qZ6tt/RGgSJ8H4DFPut373hqIi2X8Ri3prTi2f38N
X-Received: by 2002:a05:7022:798:b0:1c4:a969:1554 with SMTP id a92af1059eb24-1c9b7db106dmr32023121c88.30.1798550782087;
        Tue, 29 Dec 2026 05:26:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm97883164c88.10.2026.12.29.05.26.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:26:21 -0800 (PST)
Message-ID: <f3626ac7-e97d-4add-8397-4b1e657f4075@kernel.dk>
Date: Tue, 29 Dec 2026 06:26:20 -0700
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
Subject: Re: Missing signoff in the block tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <azOnLG6sTPud5bDM@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <azOnLG6sTPud5bDM@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 5:27 AM, Mark Brown wrote:
> Commit
> 
>   053203ff7e4de ("io_uring/kbuf: add consumption alignment for incremental buffers")
> 
> is missing a Signed-off-by from its author

Fixed, thanks.

-- 
Jens Axboe

