Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950623;
	b=Khm6ACrq3/ZLDioaWn847yBe0miA0lStHjkXmlSmtWccYAGTHiK+j1iH2NNVBsvnc6EJ
	 6OHw1HG3/Et4MyBoBepIc3zdj+5SKCvMZfeOFAoqdwBs9wXBvI/MfMtjp3pC6TzkZ0cnl
	 b0Cl9LNtxqtiuvU9eU/oOCMEC2nXZoESkN3CIlTkcvXixBnhaWgRKRE/q1jv8mFMimbdl
	 apJOZ+9kGcecRSznW4SWXMZJg7wDVsF1p+InGKbs2e142oj1JPSDYtQoT3LNYlOkTq6sN
	 iZsoxQnTWca2HyVIq9vOekSpoh5NhUSNPfhLNGHFUtro9TVyqpxrEBxYUFPgfviy2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950623;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ON0dcHC7uUxSTtl0GDk+nR3CUW6hRJfUNV3X5CatWT0=;
	b=ft82n6FNEd15ycwqSHMvaw8O/CQ6AfuUzzTBKai0EjUDp4M8L7kJl9M8qFRyaedGWxIE
	 Qutg/wsjqPTFYnF39VzhnY6X3C9mgXYb0ekiqxKUNUXCO7HeEHNnFI8qP8KvG/jcOVtwy
	 FzB9W5C0t9PpCWirDzzuHW7Gdq7c596oMqGtUXptkDG9pY4Q8r4tFxOqDNo/xKglXpo5Q
	 3STI9r3FpBmTzymJZyOxXqnoKqB1xqV3ZEzwyVH+sZLkUKC+lOfO8silZDp3aqLUXs6qP
	 +PV06/9YtcO67MtnzflnQw40DkOI78+usAAWgEb/erpvBNtXRsYy0eVFWgqIG+h6bwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="WNTtjNV/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GQcFJBNu;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61EE60A5BD4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61EE60A5BD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WNTtjNV/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GQcFJBNu
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 084D6EC0261
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:43:42 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 09:43:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797950621;
	 x=1798037021; bh=ON0dcHC7uUxSTtl0GDk+nR3CUW6hRJfUNV3X5CatWT0=; b=
	WNTtjNV/VWQ40VnNkC6bs1TG5QUhWjGKMDfIfqHafBFMNGdTZeykPR991oVKJddF
	lIDlolBr+XFAo6p1C5Z2pY9SgaA0RrBbEHGM0vYXYdXvHxzA1qan0LwWp/t4C87C
	qDnAnqHWJFMd6YxXaX8EpDiDE0UFJ9sDCqt2g9WbEsppbS0jFHzDwxi9EOiVx2lU
	VARix37EFxuIc7pOjOmR6EAnosCp07mA+3AzeR5yxoy0zJuI4GEN5m15XeI3vW7r
	AJVOf+GOJPLSzhqeeaPdd/+QGZ+5g+mujSpq618XfkEBaVzh1fTpboK0QGUDis/b
	2cJ23ZORZoe3TbgQCwxGAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797950621; x=
	1798037021; bh=ON0dcHC7uUxSTtl0GDk+nR3CUW6hRJfUNV3X5CatWT0=; b=G
	QcFJBNuN3srO0i3KvAkHGLSwzD2Vcn3pQ/BAW9ELmTgOybN0b+IpH5tPFnOe9WrQ
	9j2ZxgioMv98WDjpAu5uLwAOzHIGklnBksd+HuhWPB32Ux9ryLI6tXR2RArFpAhc
	L+tsIUxNCON0GLDkeMaxCZ+Srmd6eFNI/aS+fjI/Dtnfcx1hkYeJk90J/LkrHVDr
	JHZAhx9eo+hiEHhzUl+rkbbkxsBwGVTcgxuXlNOrd7IW3JN1tZ03XFIMxinEF359
	aqKBEWVfaeRZJ1PxdI0ZYAfMqwOPubURA5PaUHi+PGKOV0gCVelJWBQT+2tDwN3v
	UBzWyryg8qAEHoHMiHXVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797950621; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZD9kt3HTDdB/Z0G4HNIALvYLLoWYTTZ2cD8o9BZjWeaZV4T
	oLsY51UL6DrugvwuJmPGqlT5dWuta2wGCvu1gZEKjHUUorStmmE2hm+O5F9pRWFl
	CUauPuYq9W17oB7XSCOiD66vBOCnmfAXzxd3o9fuVgGczLpOnIpbO0JnBvIz12m9
	EjPmkJEm904GCPrnh2zi7U8P6Qauzyx0+L/I2ImuDJufabbsdbb9U/SDiQERoVQo
	goqhJTfWQRbyLSQWphqgitm3peE9YbL8osGTSoJqIoexlG6V356If6SkRsnMujIl
	Gcx9YsPRBdRCtSYr90qN3ZFbuSXJAgD7zNb1epw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:GNJUjZaKa5fj86vZA1ZYEB0SWG7wR0fO465J/Igy6uE=:zcYZhGxmJnCSocDW7u/+8l88TAWvk8Tog04YA0ELM7o=;
X-ME-Sender: <xms:nIwqa7BzNc3yoYrz-6ZlnyTFgszZdRjt8wvf58WbsBn9FXZ60N7p4A>
    <xme:nIwqa_NIBrWMlap-2K1cBO1z98ubmvhISJOE08cOfSq9F6qrU4M_uHeh87RKqq1fF
    _BLL1UqvtT7xBeAU2hrtw1Vk_ZzrTYBU2M-IUWCVvbe2tRNx9bs3_Bj>
X-ME-Received: <xmr:nIwqa4VLrgZtSmjWk1OiIz5mQbb_2fZKdrX9fDVUXAg3zthUAu_GDtY7akU2V0Uu-ufXEt6MEsD7w162g7tqVip0wx4m4TTY>
X-ME-Proxy-Cause: dmFkZTFcB2gJQlnQrOzMR1JDXRghzLmfTAcI0Ec2oRvwmJ/WBBqAbhtwjWiyo+ZA4Tv+/j
    v9aCRPMlIuOwa/or/3cDkMt6qz7TeNnLi6Mp0vOz0NP9AFnYDuHdfZU2Mt0Tsn4xQQeUr6
    omiQ6FXxuR8ZwzLmWYFR3dWbkf6mrL02t2iCWjhKOCdjSIYY57I22YgNGvaxeZR35+h9sJ
    Dd5RTI0rb4JOtBWNA96F1hKd+TvYWn1dpfxqYUuZB9zRCE62g/PAJ7si2fyrh/W/IjjKg9
    XOJRY9/onFH2uFXSgAtcPCDC+lyXM0AYEj7Dn+BkLLwgwALnw5KYRXYyntPC8u1qtcb4be
    yT7qsxR9ZOtd2feUYUrCFffjh0LieXYFN3bKqtRHJXvAiw35GdAWEO5mcfU4xTQrajzv4L
    VwSP5ZNLkV+vlEcSuc+Fe5nkT39vQEvjNDr+1hZTd/P/lPjds4z1n8oDhjTAONyceWQ9js
    pqdjBiYsqkdBWA6TxD39ERXtUZNABq2O3ArbZMfkPrIOKCKslfMrQXgfXHSSK/8w8v92Hc
    kgx9o2xlqMiwGBhTecPXH6sevw1xBk3bm2A4I4lpYBOOd17FMmsY+BraXwgCPTqDDYD7eR
    kgnL41Mp8q3JOxNc102Qqcl1iO90vAxotExACzm1f+x93MgzDAXVKUc4LFFQ
X-ME-Proxy: <xmx:nIwqa6ReF-BTy_X4KFamgjVWWoNF8BV7YFobVapZOzX6kunaz1zy2A>
    <xmx:nIwqa206hqBz4JK2mQOJpwrS1nhptpoZK5rbLyfez1Aq---8TMCRyg>
    <xmx:nIwqa_jv6l07Lcm-mvkVE7c4HrXHQ7WcEjlmMbE89SZMqKSFi0JEfA>
    <xmx:nIwqa8awTyP2BtEvuP6RlzmfQ7S8I2sWnwrwgP0w-HNDq8Feg11k7w>
    <xmx:nYwqayd_zIXG3kfR08Wk8ooYLwN_y46yjJ2k__XGs2YgaeoucuwPV3RL>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 09:43:38 -0500 (EST)
Message-ID: <eff3189c-702a-4cc9-af26-c01676be6ac8@pobox.com>
Date: Tue, 22 Dec 2026 06:43:37 -0800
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 7:48 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1, an Apple MacBook Air 2017, my
DIY amd64 NAS, and an arm64 virtual machine. Aside from the i915 S3
resume splat on the T14 (as expected for now), it's working well and
I have not observed any new/other regressions.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
