Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520549;
	b=j8ttMlAkNkCInP5hA/+/asmEoBIjE/fe6As7c7+JHcH/U4f9+7jlYL0mdW2Qubt3XmsW
	 RspCfiHpmpCQE9XiI0azjK3RKOrIP0HYDdNO9pohyAJ7Z2GCo3StQ1AKbasMtd8BeQsfF
	 6fxMn1RHK5Ifjkm7L0OYuWeoPNA3HgYCz30/VWkPmT0/kRujw9vHx5Lrnrt8RMvKxExZb
	 +EtaSTI8OQDet6iIB5jiYKtcfbwxScoXs9cm5NdordEA3soTW8oZPSsUWnqngaaTHTzP6
	 oefE2UEoN2ndFEJQLZtQQ4t2G856DerfMHxhe+fe0dPn90sZZGzychOowbI+S881gTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kolA2Y4AJfMGwoRATcRlo1MmTtgkGo8kYkJBCq2zdrk=;
	b=RZzVD0ihuodpGIMdE5uCkXO/oI9Nfik3oySGsTuijlyeEoqfbsf8LCmm9G3TgwAgqVzd
	 AC0MPxkCGfWrYZ9r2Sw5j/5dcspufr0jRkhnz+kAo2SHWZt1TkO0ZFq8PXi+iY45GEN4+
	 ojcuIZUtZzggNGIvOWAZQus8hISLMh2/BYW6JF17HrqDBV+1bHUmkyWkcmaivIQrITr7Z
	 gxmU5tv8pXqY2cIv0mTSA4o7dqQmEv546tj82ctunDbNmzKoSZVZU8VVNTemHxpxHxsa1
	 LbpmnQanvfSKj3EuHezgdOeYNQvX/572M/S5hRNhJbLpDR+zXgbzqE4h7wepUzJ1LJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC35606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-483c607ccb4so549448fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797520543; x=1798125343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kolA2Y4AJfMGwoRATcRlo1MmTtgkGo8kYkJBCq2zdrk=;
        b=fQsIArf2hvXs71NMvchbqobsSBuS3Uxk9Lrqc10EwzEJNmiNZBaDk4N0QHKtoNqwM8
         UZaDOAk4MzpIJjAGBqtL5gCaP/XSzTaJeIEXpXsYUyMSoND19f2vn0rQYCUex8/D+5WF
         a6E1rHAPv81UWpPxCoCmjojzNCM33RJsJBH+xCos5kuVcasOJb5GRjQvQmrtLidhP6iQ
         6MK9XZ86ratXkXiF69K58KOBUYhhuOIDxBMlJnpgjy+IA3CoYTU5MhGjcVo/64XVuYeJ
         D+eEEhCYpFhu0qbe1Zv4MnqazV0C3S1gLEj2pvQL3J12qhNsmgivuPDyT8VefUVRZfBo
         UH6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520543; x=1798125343;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kolA2Y4AJfMGwoRATcRlo1MmTtgkGo8kYkJBCq2zdrk=;
        b=L6A6uVJOSKAIKb71tJLRbtqmtbvBcbtwK8PDVmpbVr3ZDqDO5ELqiRtVn/q1LAWLIz
         IXxeW5RDB949Y1q0UJXYNdRQVPdbIrj2WrlVa2eqNMogk8zZd3IIw5TeUyFUZ8h+pUiC
         3kaFVc3LBTNpCub2j16NFzG6yo31UT0GayK+PzH7UM8iN6v073mBijVWB21feLXst+yr
         m0z2kLJz7isc7GcjGzjw+F7AXZUA1oZ68G0l2GD3Yw3bT/y4Mlyhwf0geUJjbbhzkK6G
         s6vXcItR8+KGc5BaxWzdSeRuja1s2TT7PrwbJ7IHkV/+4bGPG7bP46hBWpDJNuJMM7eb
         a6RQ==
X-Gm-Message-State: AB4q+uGBFp/2uximc4ykhr4Zgqo4k3GBt83WKZ0xU4wJs5B+VKjZORzi
	HGlwPl7bbrNAdSgyArNzEAXzlRoLHiMCkHZHlMf0hB1TRwIX1VaV8/2ryCMsJ1x7Ld8QCgJF6EZ
	Ua175bLY=
X-Gm-Gg: AZFdTZcQOzKUjcCYtpA2RUi0Cnt2P0pq2P0+0tEQAtmVQvMtEWlCd4JqC7D1yaQqO9k
	PW70+yffT3P2MxEYfELcImiafVWGXFBm6b61POAmXYI5OhrPCIy5/kirtevZjBMb9XUZz+tXKde
	AFAw8Vcjr2qAb+/bPnGLdGlNs9zYOAcjCBjjX8IWfs3f1NFypdKEpojuOsgoBY64xhWaJH1yMQy
	Ey++d21588gVavlnTcO1601vDciT1ZD1AjvffVUVcqTlMURaAqMGd0o5nv9IJlN8b3Rp/qzztp8
	SlPAGU9UriG3/JY132up2Udnojqf6513txHWNZCujjKtm9ASHLFvzdto7NctaqHtYQJL8jGQkfS
	RVUPhjecBFfCeaw891FnECjeQq3JaqGvxPfHW03lHMHbb7WaEGDGcU8Q6o2zkpp++fplvBHdfE8
	28ptg90/MH1k9DcKH6ir/PuLSgEynu0fwRL2Tq9g44flkOY1P5teTUA+ArIq5+NaFt0VMHhkbsM
	DaTbL1SjDRRVttou+F5bkGMjcZ8GevDLCRi06NwHS/o2yOXzwK0/uGz6kyZlyVTt+yJiR74fcPV
	FYlc4aFUGtzm2Lulnc3RhBa00UvgUAnTmhM2m3VT/LE/uzxOCTWrWjLS3W1tMmO5RQWsx3oZmF3
	I0pjQ0fWONXMbm19a6FPqwpPHhu1xQk6RKK0f63ANEGqFVXeZEE8OYheHiuBNgg3dtizx
X-Received: by 2002:a05:6870:700a:b0:48f:e0f6:bd58 with SMTP id 586e51a60fabf-50c8eed1d07mr1467811fac.41.1797520543123;
        Thu, 17 Dec 2026 07:15:43 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm7608734fac.5.2026.12.17.07.15.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:15:41 -0800 (PST)
Message-ID: <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
Date: Thu, 17 Dec 2026 08:15:40 -0700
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
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
 Yu Kuai <yukuai@kernel.org>
References: <ayPvap44K7SVmgDO@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayPvap44K7SVmgDO@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 7:19 AM, Mark Brown wrote:
> Commit
> 
>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")
> 
> is missing a Signed-off-by from its committer

Would be great if the committer would be CC'ed on these kinds
of emails too, as they are the ones that messed up.

-- 
Jens Axboe

