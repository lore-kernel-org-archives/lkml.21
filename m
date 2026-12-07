Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687294;
	b=cMG779p3OY5prM4ALU9VL4prKzyMKD9eEOJ0fQVmC/MWwTqOOgPjseO28xlUmnhPuaOV
	 +ExvJBB0ymerMJBL6fU75SWpJxPztItQcOaqGGFiaB2VB2683HoP9bdPRCp3d5LY8E2Zd
	 tKwyZ6qOD54wZA7wxwURlh0LMPo368NwhKZtZ2gkeltGhWFBuM8ey5gxLPSMF/V5ICy2f
	 hN7DGHyXzOixU/dSHyzQsKi6dqURd/w9hC6c0x+yqDQlkkWzl2apNk6lMCuQ6XosCrTJ+
	 M8EGErkxHCC/ch3SQ6q+A/POj/spl9rA9hBX9pWxcxuj8URcbM3ByU+NQlU0KV/DVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
	b=yLLQBHuWbleEXHMGCcPzJ0tx108oNNY2cdSTcY0hfXBYWUg7GdzEY0BBgcNDkGNetrn0
	 26t4cE7sP9OVkOVYSD9fVhPNGhE+32b52oFiTVlMv6Tm3rLqpzUdUkyGl5qlqkxt+g4+4
	 yw89Ew1mXj+usKfIBv4J4UTjoEeZ/vRQkfkm/LhTEcl7Gej6slsDFpJ8E3pCSefVfSTmN
	 MTMyfImqeJJnsVQWBwL1cwqliyl6635k75buTIbHoa4H4Mb4pKEIivbAvDjeU1mBzH/wN
	 71Do15R2CuERPc6KF4USekkt3I2TcIGq0CIOlz4mkL/0Te3DcPD/Jr+1fH21UiE0Gxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8fO3pfi;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAFF606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8fO3pfi
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387504e1934so4240813eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687293; x=1797292093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=n8fO3pfi0u+2rNiLZ681e1XjBe4BZ+3+rAD8yhE5tQSloV0FJAJBW9cxGUnT0dJ0uT
         ZsOj3vgAHsbTYpZrsL07cThAs3s9LJU3ezBvq6ZMEkvhgvigoi4Yu1JuS4knvyRHMaUw
         JTVbfCpzwC6WOLf+gVl1OXwbmDxjjYdFQeLXCe30rmyzewKxvmnqP3MyJ6Mc09SJWsBu
         tsQ9rd4/OFU+sE0I6DFrMubudaAf+R+9NhhRjDlXn4z0/DWbGpLYGT/8AcdO7aEt7S+j
         2fKzTE9K5ORcsP9O8Drgqhxs4fGgCvL+7ePnDyeOubCEhj+hA11/5zRZ1eAZde/H7cpY
         iUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687293; x=1797292093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=B2KEZt7DCHM4WebshaVYrenrqMAX6jX3ykiQ9ChhbB/i+4WNTqGvHZSWw7JmLD1f9p
         FTPtRBcXDmDWgaBFiY2Wpcnm5DafVOaHGfBBulexRwjjwsrDwc+WGaRMwFDJrqsoF0K+
         +sVVBM03kddgJi2PPD0krmeq+lhMwf2p9FVaq5JiaDdYngXA2iog3fDMskXAFrkCnSQF
         3wnj0v6t6b0SBIzMwZJ3w95ed9/NEvsf7oy8UjCdGypCwzRN1r6xTv9+QjHoEADuqeXc
         M+4Q6Ho7OUVXbw6/GdOhNjVCqlFrF5gqqKNOtB5ipFv+bMECyxfjiO2NQ/7VD3lrIwgp
         m7vA==
X-Forwarded-Encrypted: i=1; AL+hErEbzYJaFLSOz7v8OBb6wSa2zRfspZxz7vnk8JmN5yVRGNtdpNx0aaunvl5sVX72HeS1UyvR+yohKfBgdtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH863RvSdhkb7M0ibDJmKfCI6Gyx+i39KcEzsYylnxOZ1bfgHjv
	ZRpiBvl1/bumCjlG8Rk4LE+FBkgBmfTAtdrYc+K6wp102Ajnh+o4a+as
X-Gm-Gg: AZFdTZcOMT7hOm4/nQEMnNNVkcCjbRht6GvDFbYFq+HsGjHPYzzs/Jtq1GQeRDUYHA1
	C8AYuw3XjTfs5hZ+8CwonOXn61fiXe3rv3qSZaOYEWK//jMLEhZg8wG3n/WHNLBWQMBZxMfiomv
	G/Jzchkjfx2cjDaX44yceqL/BGvw1UxrBJyhxeno8ojlU5UVxBRgRNNEly32Lo4M/FvA91eP78C
	mfWC3dgFqiMK+Zb4NbjIo1gV69bHx2QCwNXVpReo4x7WnxrTpWZUd5U8ThMPs1FSyLdQyCqExD8
	+8YrPec6B3yRQhlaTGqeJ+eoZSx6mfz+Vx1R0Z07XlFBQip/eCXaWFe/DFtXNZXUTo5eldKDeQ1
	GuzPrJAUzPH7A2Qmtqp/ShIqi1X+PV/Vo1UdZwzAcgxyrUeARsqbCaQ0BarsieLrEmcGYKVrAZ3
	o+v/TsmYJL/ghxzwyVY8BOAK7X8eyraGlYiuv/bTTf75fsjZKz1mUSMX27yqZ2GmAN739UfM0bU
	Un9dDUYQ4BA9SOT4+RZxRHuf0ZXGQTbaSrJIWLbL020fBF/VCgx6xbcT+OKSz/h7ghJr4t5YCcT
	VeAf9oAvo/rXjr0yKTKiPXjHOKcftZWqoAgVq4+riRg3j423NLIQMGFlzrS6EeAf9Un5l0+vcUz
	z4szaKM9gWAPr/gABMoOmC/M0nqElA7LXiguqPLMrqlGTHf8DFipPAujPmbs=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr12992869eec.22.1796687293282;
        Mon, 07 Dec 2026 15:48:13 -0800 (PST)
Received: from ?IPV6:2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0? ([2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm41278537eec.17.2026.12.07.15.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:48:12 -0800 (PST)
Message-ID: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Date: Mon, 7 Dec 2026 20:48:07 -0300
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
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and
 drop redundant OOM messages
To: Feng Ning <feng@innora.ai>, andy@kernel.org, hansg@kernel.org,
 mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com>
 <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com>
 <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Language: en-US
From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
In-Reply-To: <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 22:17, Feng Ning wrote:
> Hi Rodrigo,
> 
> As co-author of 2 of the 3 patches in this v4 series, I'd like to add my
> support to your ping.
> 
> The series is still marked "New" on patchwork and does not appear to have
> been picked up or delegated yet.  Since d178c7ca8fef has already been
> merged, the remaining changes are small cleanups on top of it.
> 
> If it helps, I'm happy to help rebase onto the current media tree or
> prepare a v5, subject to your preference as the series owner.
> 
> Thanks for taking a look when time permits.
> 
> Best regards,
> Feng Ning

Hi Feng,

Thanks for the support on the ping.

Please go ahead with the rebase onto the current media tree and the
v5, if one is needed. I'm fine with you taking the series from here,
as I'm short on time at the moment.

Thanks,
Rodrigo
