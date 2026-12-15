Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342123;
	b=I+erZjfb1aQzuXSLZKEtf/QYKcM3hkXqUvucW4oXU8nODVXh+JKXjohw9386/V00v7P7
	 j4rgxVcQ/dv0uZTnzEh5Kf+PZu0iFIjtA8ReQAYGzJERLTDebI8iqTx71mBTapvO8lUB+
	 vMObWOXCzSf8YrwUWvtyLIjtaQIhEbTUls/FelzKk4d9/h+2OJuDnqwdie0osXCbKOWTo
	 2jasttMkuTAQuT3O+Nl1Eyzbotq0/1wgAhn5e7fSpmcAhmDe6BQj0CIDczRXPEc65VGic
	 NogjebA8eSh2ef+7SK6ne5iWEcJJbrVu+djlHFNHUORsKRxlIp0WpyF93v50Xve+IJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
	b=G0sLbjsGJSlfAdXHtfheJsJMPAZ7O1wNkRs4imQm+KROoY6ANGT+zL1yfPfIrEs+M3DS
	 kT1ldYDyhJSYyoyBEIzzEV/UYp12kmJ9oqqWzDmzmtR2oRy2PEC4mxHAwZCisg7fr0YKq
	 4k+ru6ppzkq1FCUyEeYQRqSh8YbnjIY0R9dmMZ6268r0GEDOBkFiZwPfEiGTbeHQ9640Q
	 8MBjyrTA16ZCBq5/LL8U6TaF1KL+3mcrwgUS/CYi/ZVeqek+i71EFfKb2C7bjl1Oeb9ad
	 RY8mcla3WXPjYQoKbQdtgomsmpMNthVOi7RJ94trf6Kgis2rfmJRRIUyYjtshsEMr+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47759606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47759606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so10478015e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797342121; x=1797946921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=E9NfSiOQzcFnVma1p9/b+7MDaOinqt737xyVaiuOt8MkI3LcPWFT13aZ9MrAOK3bUT
         uNu4dx0STqI6P8vhoKyQWJBNzgBuxl6UpD8/7++5N8PbS5gOJY6XbA6VLrq1+oj6LBWQ
         dbCNarByFicnY302QBZyKONSDI1lArMcs+8sxEZQ+I3dLYZRjJcF3LYLLVg1PK02moNv
         l5MfjxlfbCS2JHeH+UdBqcmyJy1XlDRoTw7viaqZZ0xciXJ/NIAqsU1XmMAodC9Yw/pN
         D9dcf3KoNpEeOChp3qe6WCgXosQQiZOI5vt671nL8ZS59sG50rORIcQaLVy9QarGA3R0
         5lWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342121; x=1797946921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=VY+6fD7aezwBg84SMuADi+7KkhTOWwtwc7+wGDTgc27DPxW0N6aFuINUzofHmNGLMx
         idcTnoCmPrnPgqKilLIHBpxtOq8wBmOSzkhGzPRzLlEUf+GmQjY/x1N4iBo/RLLQtZzH
         fjV+PLG89VmrYIC2IPDN8fvViHdiVWDGMoUYUnj6JDbVomhoUYpW2nMog1t6l+Pa4R3U
         l17DxOPqcLIFQACSGzBX1UGasGqEtc3HkCUuls7e+mGICSosAm2j9l897OL+CqaFRG+X
         ry7HvtwDIuhbYpf4RpvU8ZHo2o2/RWUyUNroYLf6Ucs47d5oDbUzfMAp9EFngu6YvYZC
         zpSQ==
X-Forwarded-Encrypted: i=1; AL+hErE2zm1bd25xp7h+EpW+d7zZp5Ju5VPQvofLGGcPYFHCXg5kTdTB5YY+uK5QCA3CR+AO8hk9VkKmktLFznk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ww3m3PH0SmFKj8OXx9vbSidihf928mpoXped1YywcjJbr5xN
	/eneu+Y7tOLrwbaT7InkcVy2KmTpgS9yPNXuZNvhXj1ItsFZKuFBkcIkm0vhpn5mllo=
X-Gm-Gg: AZFdTZeJoXd45U84UvpEAVjy7lqEsjlTBWOLamV6lF2Ac6rOnFeJFfESrg5aKmOogFP
	NurL8DP0hkoAUcPts4eZRFSdbrzOX/NwQW6Iih2kPSaDhDJUxZB5fST/plH9VVdiEALXCpjQyZT
	43DUnyzdHo6bp91DE3b+i4lq1qh8hzlR5BIG/tTPfaM2xuCnG5lRPBI6WfcR5Uh7rlohdZIdx0b
	+dvNE3yn0wJU/KJi1HRtjAdTq143YgD5n1mkSBU7dybPTMHTTwxuRroJZBAGCDPAcJ7Gvtn/xlz
	oXDBvQF24i4gJjBdmQIdRrYEmyj8B1M6YGGjmKLDWvt56Oi/45CEE+YvIb9Dgf4HDZJ5jQc/zca
	uSUzfdV3I0xqw2jg53DnMYDbawVSDcIPzv/QY8MHjbYV3Kcd0iliYKqY9IrkPYe0EPUfyNva91E
	1/CF1Wj1bgMvLQf4qN9dsi9q3mkgSBThiDHQHGWML5P9/LNOk0TCqcZfI7XYl+9qxUupmmmcV1N
	8IdwqDLEVA81ocaza5STeqzr9huTyN0FRUZku7Ztq7X8CAXdLOySYNFmH+Y2hLLsstncWKc8Tvm
	DR7PJhY92/V4dnimkXRqnsnQWbCy/DTu0KXROxhvWEyUwMCfkX6trT7FCcY=
X-Received: by 2002:a05:600c:81c5:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd9136433emr9092345e9.11.1797342120676;
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm71511585e9.13.2026.12.15.05.41.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Message-ID: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Date: Tue, 15 Dec 2026 15:41:58 +0200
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
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/15/26 2:57 PM, André Draszik wrote:
> +static int acpm_tmu_set_data(struct acpm_handle *handle,
> +			     unsigned int acpm_chan_id, u8 type, u8 tz,
> +			     const u8 *data, size_t len)

nit: const u8 data[8] would match the ops prototypes.

Fine by me to go via the thermal tree, but I guess it's
Krzysztof to decide:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
