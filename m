Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354964;
	b=KkGpNF0hj64vwj0l1YVnR289EHFxRh83wUuRXCA1x5YIytftJYPagPntA97J7c+CqV4M
	 MI+Si8ITExfd+8OMIn0u3BgotlRIVP7ZBF99RaUArloeSh611LA/pXcF40Ig6a/PUx/cQ
	 dqOhXSmBdtgSSo4cOoRSO29ItTPTtyTMAaPguxBqSpViqwSFtfaadvAKC4h3IFbcMTsBf
	 rfANfJsAwzMb0r3kO5PYg1ILF9kY5LcKDxWzhYQ8bR8dDMFTthZz79QqzY+3xng4wLPoT
	 /OwKshdnLeDzE9Xn2ZEuKKLTivpKfa63htAcCl/mzpLFFc2R5/tHaCItWB0Rb7xV7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=92/UIACZZaHNmYUOTeLRItgRdkQGWJY4uQjJIArr25M=;
	b=ei2fj/DwhzJWCtt7R9YJzw9quhrAGK8SeXDofmPMDxumhPYYEmalkopoMidIsAc2/sZo
	 5lHtHLf6elAAmojZ1pLig4kzKd18gaqQ9eXj2xF21ymnnFWlWunWfBfjTysAysmM0xjL7
	 3A8q+DlQT01hZjisf0qpqHBbUDg0poiggIQ6GjRT94bL6MpfKaUXT0nTtrxiYC1oLhGUn
	 r1ohnmvlJTGp6aJhiiyKKV5tMQZFDhIqxkHNh6w+IzhWCfMSPJE8HBkIERTPYAqv/EgeB
	 bo+BEHF+cMU0ThkNtxTPI9r90jFz+cYPc79eckfub31IZMbD3mgDdm+X2xsiZzg9g8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jlNiHpNb;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AC8606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jlNiHpNb
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8633b750a12so552470a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797354962; x=1797959762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=92/UIACZZaHNmYUOTeLRItgRdkQGWJY4uQjJIArr25M=;
        b=jlNiHpNbE3PE5kS+GV6c166Y3UP4ZGhGiiZ4C0qzTFj1IL++wpxD5JcK3Oi0H/sG95
         v36oulIOLGvxixGrerDSoRHRBJbjAT53PKVheSpNfj7YB5IB9VRoDFcrkJ9tzvg3WM2q
         s0QJ80NnUmsaOAglTW8/A5zqhXAiOcHW/ZjQCRmdDrg1cCZD3w5zZ9Tc4BwrdNZK09T5
         P4YXqq2eYKHo+REPJkKdwBK1rdg7HCx2osJ1QcLygXgKhecCRQ+5V30Y3xKyvofE77Y0
         NeCGHcvFaIqr/5p4CtbTQ7ewFvVB5vqX997hAnQZtW35QnkXWnRjvEct8yuts6gxR9CX
         N69g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354962; x=1797959762;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92/UIACZZaHNmYUOTeLRItgRdkQGWJY4uQjJIArr25M=;
        b=ZNi6Xz4vDouS/rX9oKhSHriIqh/KbcnD2ARe3xTYwCHrizGDR1LvoRdN3P5YRHVOhm
         LlXdz2IAsPOMA2WUVfU4Xu2hbKZdyGO/jrhTpfaZvl5YLiJLt1PF8qECEHOVth1mFm9w
         Gjosfnncaibo/N8fYXg1Yvo+ejMN/9QHUJJGmizQAu630eZS2/gFq90pS5rdBZZwUehU
         +0hnmsybeZsSVS+Sauos+ijE+Tc9HKmAHnfE4/cNdK0kHorOb0whd5xtztWlaUllbf7Z
         Cs0zzKsTokIZ3R7mXfqDYD90nCccRFNbmIfQgzEsjyx8Al4QQxLLwPfMJK+kKonrVGA8
         2rCA==
X-Forwarded-Encrypted: i=1; AL+hErElnxwxGVdFuZRrYTTkmMdwwBpDY02yjD1zKiAD/xV/NR4iBbTyuznTmRVREUMi4wIkUq+yAmwi0v+JT7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6r/9gHjTg9Z3LmFoOaErrYP9xv2GQGmn0SF7FsbIszaQ1AiC1
	SFmD9oz0wMx7LE+GJayi0WpzzSdIxIpRA+hUQuHpsF/RqFpZyazzosCym79O5whAuKk=
X-Gm-Gg: AZFdTZf2BO8t//5fv+01OT/H8VF5fUstYZWkbR583p1ntKtkMcb+PqHp9TntHIFKb2d
	75xTwjD12+SCX8fQcaY0QgzMHjObZNQCv8QXjFF+kAs9/u/kzY2uHUJhiyCfyXgzCgh5AxrSNBf
	61yWi4YK469X8hqbrj9JEiT/EMSn6/CeoV0wOlE77lNztWEk5n07zKpBsKPlQrUAAobL8GMTRKn
	biMH4CCS0jA/g053GhSFsQfs9UdeppTQVGpmxkjFuvpxYgKzlroCQuEXYVlSFwaxGbCeD2XjxpO
	QeOa08r8eXUc+Rt2xR8BpdEWvmSgoU+SmsbXDKtcA4035tpmwsmUJWb6LL5826FuMbkxxMK8iZP
	UOVVm1yXYEe0GdPylzYR4lKv+/wpmhDXnS0Ge6CiVouFU8QScsji2BlylgsDh762DLooztFbwgH
	JHKUphmmNt14ZfZaknG8N9k2UrqB0DUXWk4WKqdUeh8cJD6PMPiuCuTgYf9opJ8srWgwwb75si7
	ck+CdaycJy3zeWmw4HWK0EcnQmIntDzRb6A6LBzoztQZjzMEnS61qhHiAYLXC+AvZI7U27rEDKB
	o7BVqITCJfa+ANzlc18GYXdQPqu+uigvTW9dmtURbJR8nML3X6tm0motgDzhswy8g82DVNQ/eXN
	BfLM4VoDoIAsTWhT2gss9JIcGKB7x+Iz+9xqErpd4R65WGXD/1EymJAHtxYgAe6uDRnS2ag==
X-Received: by 2002:a05:6830:439f:b0:7fa:5c49:523e with SMTP id 46e09a7af769-865799413e6mr2742790a34.23.1797354962499;
        Tue, 15 Dec 2026 09:16:02 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm2454754a34.10.2026.12.15.09.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:16:01 -0800 (PST)
Message-ID: <cd78f0b4-4a55-41fa-8be7-f74eebacec5d@kernel.dk>
Date: Tue, 15 Dec 2026 10:16:00 -0700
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
To: arsenova@a7snv.com
Cc: asml.silence@gmail.com, haoxu@linux.alibaba.com, anuj20.g@samsung.com,
 mengmeng.zhao@linux.dev, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207112821.1026630-1-arsenova@a7snv.com>
Subject: Re: [PATCH v2 0/2] io_uring/rw: bound the -EAGAIN/-EOPNOTSUPP reissue
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207112821.1026630-1-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 07 Dec 2026 11:28:43 +0000, Yun Wang <arsenova@a7snv.com> wrote:
> The series is based on io_uring-7.4. Patch 2 conflicts with the
> io_req_{set,clear}_flags() conversion in for-7.5/io_uring. I can rebase
> it onto that if you prefer.

Please resend against for-7.5/io_uring

-- 
Jens Axboe

