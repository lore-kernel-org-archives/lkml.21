Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890311;
	b=NBLRa1o6wq2osEBwqtOkhFqlK1VWSa39OcG7lKWi5sc6u9+tNR3nu/pKuu3Z4AI2xMsq
	 O++JkONPYlvUnlXcSJUego8JiEFHeod4s44pLovm5bzJ+/sJYL1Ck/LwkcafZ7HoAm998
	 V8wNQ9tiA8rZirpt3UoDYewXFCwR01Sz4wcnijztoEP5qdzCAqXZx15mSHtsgOySPGN+o
	 8W9KGEsPCuL52JdcjOqvCJmHWQavxpFCMzexmgqFfKVgOORtgYBgeyQOpXn7xiUo4Idcr
	 5zJ3cdQH0Z2okxVtJKQhUvkRWC2mz5lwEo3A8HIhuWE7LZicbFdEPTa0vnsTg90n8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
	b=vSaRAV1nt/4O9EoGXh4it5a3vMkHkHjWMMectVfpS4hr06wkwjr1rsG6c14F1xUQINYe
	 ofdcJtnCPlf0+pqqx3iMVNPaN1TrVuQF9RDujXu7czMkRMDALGlDh0yHDxWrX5CujGTmy
	 HgEUhgI5hKh7EcqSDHR/OCGXkQye8Ihi31H2df3Esv9TBQtURgj0JBjJi6zWdbJIRVJvZ
	 i2QS00O02Q4nAN/WiRVPsIpRVVOvMHK7TT18V0o1LMX2dCBqw5zNOa5N/pM4z8aTZoE+s
	 WMBFFZUYy0TAVqxREpMoi4/sJm24m9F3K7eyXvn8K1pjwUAKE7w7l28Vv4zv0H5ZsBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqX36nsB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A99D606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A99D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqX36nsB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef19ad391bso12461f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890309; x=1798495109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
        b=nqX36nsBGNTRNqgcocpwbMsOGdEHI2pxyT2pc+B4p2uzT+kQvBoMVjzCuE2iZ8rnry
         CeYT/R92Lee5wMHv3NZOSsi6HqsQKXRv5HdwjNZ95T2x+7QH1xbIhQFZV0pNp9SX89XJ
         iaUu0wXpFu3JnFnlXQpZCABNOXQkQSV084N+lMeMHRX52tjF3wFM6bV9uYjwvqrc8ryZ
         VHSOVv7eVzRWF32NFF3Lx1cafGX7pM/loraSpLPXZUGAFp6w9TGHDl1nAxDWAyntx7OK
         lqfxLEPHiMbMtF93PjDyQE+rhEkoKNvTfYfuLiM6JXcOESVI/jc2c3ue+Y4HpGGmrOs/
         MVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890309; x=1798495109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HckJi/mEmCUDHc5KIgAx6YTXggroy92zPx8Aqa+Pii0=;
        b=0hL8Cjf3m6PlKUFlJszCb5M6nTp56/EBDyIWdlyvATst2xNffFe3uDKdZmSy8L7jZp
         4b6LGa1uuaWKHmC5eEGTATypU2/+Z+gQGC21NiSnHBA4gCwwm175STDnH8XML2ot9ZzZ
         aAJmCFiIX2F3GHxVzMYyznaPk7v7AnhKO69+Mvl4/8B8dZc2fScN5fxia9p3l8kBPSY6
         rGDEPMCxMmxBwFj7zpB77uO+tyJMq47BceZeDQqzc+7MHc6VVZmhe54V4nRcVR8OQeN8
         O6NwwRySDrYy4WxnHnU52HARu65oZaET91tXlgSj7VrpfS7INEWUYk1oHvcga8WDZHtP
         poPA==
X-Forwarded-Encrypted: i=1; AL+hErHGXqYAtCG7LdmJt1eynScTIJBGYRa9EgfNntAAyeyzYqfpWJZlAQqMMH/8rDIDTGf7fGYn49UwgEzxS4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG3Hmee1J5voOKwzMThrg1yPDtMZz3/5hMKbgyFA4s7G3jXHz3
	o2FZuROuL1M+h/B+LrzNZttX3wk4wU64Yw30rmp9ndLAtsfN17QkkyqcL9caNg==
X-Gm-Gg: AZFdTZeXXbKKwd4e1fc2OAWVj+QGV0TCCOtguZ/7bjlOavi5EE1ANYepEV9/l8hOm1G
	n4jaR+JrVwEhGF7RJFVCspmRHjzjcNE33GcHqj3I5QMqRit+6OMCXfO6vSzOoI+wLSsnzII4lQg
	y/fV4oDUiIxKGMlhb4xmD43o2gMTFonQGzWD0+2zbZdk8Xa00ylQ+hOWxWfUa94ucfkXjZrnkAE
	oeWq6e2R1KAS6Zn+2LOOvwAzZd42x4p58dYaLF3UA4GXyAYj597LxTCRRyckZ0vZQ27e30snEaN
	kMDgh6TElCmUKj9X7x2+FnZNP6EVNhTEmnHQYVW7ZCET6X3XknCiUJAJ6Z958TZmPyI01duLhe8
	qvBogbkRLgMxXvSdZvFATzSKOtDuV/5d6Dz5YIyACmgMAEedmn71lAuPtTS7KadhBnjBg16R4AT
	qRYRHU8PbrSvBh5UU37nwCQy/1CZmW1c22XB4EN85cuK2V+qBCqzb78+wQY5QFX42/J91swkkMo
	hlYv2flMmOro17Gg9izOMQuJFw+msj6ibj39Tfb8q26ehm7G1is5OHm1XY2D80L0bPQjvwvM/X+
	twWIr3N3GoJ0ypVPt8GSkHGG50jlueH+tLnu8WWfx6zK7SPAnbmDAjPVD+a+v92XQnQN2mw15ps
	nSZwxpJKa6kbFc9lTtkkA47gZGY8MBUcq1J8=
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr2276835e9.1.1797890308682;
        Mon, 21 Dec 2026 13:58:28 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm250750465e9.5.2026.12.21.13.58.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:58:28 -0800 (PST)
Message-ID: <38cd6264-ead5-4fd9-bbe2-1bae1f1ca055@gmail.com>
Date: Mon, 21 Dec 2026 23:58:27 +0200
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
Subject: Re: [PATCH 1/3] power: supply: qcom_battmgr: set mAh unit for SM8350
 and SM8550
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
 alex.andries.aa@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119-upstream-qcom-battmgr-fixes-v1-v1-0-ca83700c08c1@gmail.com>
 <20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com>
 <aw-B3ZCYplTAPd1U@venus>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <aw-B3ZCYplTAPd1U@venus>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Wed, Dec 02, 2026, Sebastian Reichel wrote:
> You just change the default to uAh API. While this might work for
> your device, it could break other devices using SM8350/SM8550 with
> mWh instead (IDK if that exists).

A second data point: a Motorola Edge 50 Pro (SM7550, which uses the
SM8550 variant of the driver) behaves the same way. Without the unit
set, charge_full and charge_full_design fail with -ENODATA. With it set
to mAh at probe, both report 4365000 uAh.

So the firmware reports uAh on one SM8350 phone and on one phone using
the SM8550 variant. I cannot say whether any device of that generation
reports mWh.

I ran into this independently and posted an equivalent change on
Dec 20 without noticing this series; please ignore mine:
https://lore.kernel.org/r/20261220-fix-battmgr-units-v1-1-91214a32205f@gmail.com

Tested on v7.4-rc5 plus SM7550 support that is not upstream yet.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Andrei
