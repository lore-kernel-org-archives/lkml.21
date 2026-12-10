Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941809;
	b=QxbPAST7XAFONlgKyuQ+UbHLrA5L6YCS0eSQK7ftq3+FiXGI8Kpzc3cdQACPrqo7gugv
	 MCATC4qQm9sT3TG43WAlsm18N5gUVU9JyhFk3FLE2iEuyXiCyJ+OIyq6wN5XydCQlXSjQ
	 hbkm75O1041fOakCMgCbltFAbYfJi021mg1wfATXu0QkxOhmDuDs8akKjdHVfr0BZeY4V
	 WuJyp8I8iQpNFagVkZUv7h9zB9JLSJ8H10Ck1jxBszmBE0VrynpIt+BX7gh75msAtxAyH
	 GSIliX8HiajR9Vj02KjNNuEWwA+ccZJlV7kQAeD+5ghnmUFOlyKWQADJ/frb24H4U3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
	b=fwR8XLEJ05X/b/GlvXtkovoS5ksdE3DnoaVE2QxOI11j2QrOvvlkWWX8bei8eQB9Jux7
	 kPL4rZUwILQhTwwfRWDIs4GXUbwmYmjckUJ0x6E17uALBmMvx9qcy6DfsmO8otL6Z5kGZ
	 awFJ1Lz8L//FmmvoGhy+BIMFaCBVVHX3dlGwqwrq56xx6qnUTeMvghxJGDZ3q2S1VJgKv
	 yts3rfsuazyILdpT4KogZEjG5OjOM9/evz8soDD3fGlQGcxfLvE0JYLr2KEH5V9kEDtFV
	 rhQYwL3fRHAEI81w/3MsTlGk4R7XzMjPBBBmDzGxNhz0dHWC27oVNX/OaXW959WXnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ceEZbMv0;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7730606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7730606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ceEZbMv0
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so2703875e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941807; x=1797546607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
        b=ceEZbMv0/pnHS0tWqE9rryLC3gJqTZZdcR6UgHMESPFiDKMAM4cmDUfq5iV6ipuiWz
         2mJeBxuuPupczMboTh1H0KOYNOPu3I6CsdHJazuosf/0/HSIA9husaoSB2XM0TFUrlSV
         84JVgbFDzvmYqGLOybiIxhFFhL13gMHTI/2YSgXAsw8ea5pcd3lISFf/gMwS5LpNTZgm
         y1ZzK80LxsBg+pqUG2WsEESVxLty7lL/2yGf1/PqX+ygA0imeX40o9tJod9FFvqFEw2R
         gzryaorI0JOH+2FxhW7j7e0wm4/wutBABoBPUzQr1zo2bG0IbDpbqRSERz74xvXIGW8m
         i9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941807; x=1797546607;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
        b=jTqIbZKICwFCwLSmx30O+Nxemx0wgd30oBmC/cWYtDHAoTfOVJKeznYG0NP2wo0vpL
         CcxmZ81BVdKFnY1tu2rJREmJlCCtzlsg6Zwy74Oi7xN/BmtaByehUto22AbLt3nlMgf+
         XqsmrS99pEpB7eTW89msjaNdGRNwebNescM4iRUdEpzzDqs8frKgVaHC5gh0XP5WXUlT
         Z1xTfrngU88wxifFcpMHCqio7rIJPG8uyfJZyuObpP1NDPKBRifHd++E3l+gp9MT6ROM
         iCvew3ygao7wcBNwnrjyH0FMkDvivEl2CGlLm0oBWYsD174+5TvZKq/pcWhadOaXHymo
         Nb2A==
X-Forwarded-Encrypted: i=1; AL+hErHKrp1uTkEh83y8z2/FBfFT00El3T7QrS2aS4EIQSU19LP5ACUQtNtwMUNUdzuRoymNO/PxW7OVHTWiBw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LB5EnD5ZbOBMuUXZ6vbvjbK0yf1mccS0Rn23Xp6mmABBtM2tx
	xpXVh9H2ngBWE9G1MyZT09YT+xoRzucMWry1SO2Ns3s1An8qbANr/tvMibnXbh/t9V0=
X-Gm-Gg: AZFdTZfdXGxyHg9JjkD/Gs5Zw310FpjFCVr84uW/7SQz8k+Xk3jbymclNaXsirlfzFL
	ilVIhLBTFZxfZbsalzWbFZykPYSa1qRIam9wATiy27vkIse/yiP7/7uLmgxPLb3hG1VdMYnOoDG
	c0yLDlsYaAXylAtOBEX6UqV26kyA34lx3MxEsuwrQF0vIwf2GajwGAmUiRSms6v2uc/Z1Q0KSFF
	QGdPyqudtaBh3gOMz0h16Ua/+Pv/GXvEpMx5cxzyPsvHMOG1Y4ibCYH7EL7jkgocwHtdrceQT5z
	YoyWphwBek7ve7EpIOXHH5Wvyz3WYRdjx/vLm8EJk2NhAK2iErT3LGAKYNQ+oUFCCDI+TV+3ROH
	Oo0gZ5FvR6SDo4mmqpVc0FhBRKfNoK04fNnkDIhHwISzLwrfBtc/SkXxScnLQJQh0Ca3ty0sEQh
	Qpn2fcUfUkYWf1lCGuc89hKinvoB8Vp11dBejHd1MJgEKcAMKoIG2Z1u0lIhPOXUsglomnaUbux
	txvznNS5KZ12l+Ska0lqNqusPZ2vqjbYYrlofRVtpBOWSxXAmK+ud2CgCdpb7ZTRfZVr5aldiTb
	+56fg04Ujlnzyytzf4Yjg1zE06vQkxu2/5KdhPLS
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc27a4ef4bmr13476825e9.32.1796941807313;
        Thu, 10 Dec 2026 14:30:07 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm5663695e9.2.2026.12.10.14.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:30:06 -0800 (PST)
Message-ID: <426be33d-c6b4-4293-99fa-7958c3ae2fba@linaro.org>
Date: Thu, 10 Dec 2026 22:30:06 +0000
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
Subject: Re: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID publishes what it knows about a frame start and leaves a
> consumer to read it whenever it next needs it. That is too late. By the
> time the VFE handles a buffer done, the published state may already
> describe a later frame, so neither the timestamp nor the sequence number
> can be attributed to the buffer the VFE is completing. With two frames
> in flight,
> 
>    SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2
> 
> BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
> carrying the same timestamp and the same sequence number.
> 
> Add an optional callback, invoked from the CSID interrupt handler once
> the SOF state describes the frame that just started, so a consumer can
> act while that frame is still the one being captured. Nobody registers
> one yet.
> 
> Signed-off-by: Loic Poulain<loic.poulain@oss.qualcomm.com>

Not so sure about this one myself, feels like putting the cart before 
the horse wrt stats/params and syncing but.. hmm, will get back to this.

---
bod
