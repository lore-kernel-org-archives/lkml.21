Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009802;
	b=C1rXrsfh1OJt9EPx3h//axUf+An5Nhf2GLSR4z0t6sFrFhdlUGbJlYPQaN5MUM4M6Huc
	 KIjJP0vISgFMqDKGP64kOoT/Lm147g+4QGknExyUzIWzLWqVDj9YlZQu58/HAMKM3WpXc
	 BYgMalbLdsdM+VNkHxyWlyT9g/YfXJpqUrjpFv/JyslIGHUXooJg+5n+mxweNZS90VdfD
	 UfSpunixF0//dZ7sVLG21OvrAsaHDRbXQPzQilOfys34qJhik9aNbJGEXkoOljfQzy4NB
	 Q8NTPe56Fxj/H7LmuxJqv3wKirYT8aPbmpXLhlMVE7iExKiPHlJ/bDVIN9YVdJ4IAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=C8BS3whcCiShLa6OcRRs2cFJiqo5an4RT44XaDoeRD4=;
	b=PI71LOV8zap0axEaQfL510WpT5PP1VW8tplY8hd0LDf3JdBCd5vj2J1qaBNhddi2WQEK
	 gr9GV9DK6I9fdvCoFwc1MACBJhxGgrn76F61jHWXeHgji3oN7RXbYlmAC3ndwGVpuam7q
	 HPLNg1JaV87vwwbIlUliGcd/xOpInCu46d6Z4tFTudUECQIoTM9EEJ6EeRlxP4zre6WPG
	 yMNBilvcRshhyHAqRccf68SANMu3SB2GzSJskD4r6m8hasxQ/OliSJwlL+iIklbsCOipg
	 RTTMYqokSHf2tjPY6s7VrNoij4YilbGEa0X+i2RjyFuJSDnNks5ozJ1H4V/oJFRwOHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9VBvwG8;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D96606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D96606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W9VBvwG8
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so1221419a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009802; x=1797614602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C8BS3whcCiShLa6OcRRs2cFJiqo5an4RT44XaDoeRD4=;
        b=W9VBvwG8hrB7Q18rC6U9kCHxWyJKwUmQNek0fRN8VIWqnUKn4ObLlO8f++XXQqwtVc
         abbFyLwTp+M+iFdtMIvkqp1AWNsBL2X9biEMS1kTZTJRF7Z8NiKmUnBMBp+MckEO16Lr
         Y7BTsAZxwpqIQoB2/9v7s33yvqGi63t55pG5ZYqh1HN06TJ/5ztf85YOHOyVUPAazajH
         2T3icxO0clp6m17RBN3r+txZvEAUkcYqEJimLwGQ6P3vFJWKwsUzwgwbKn3t78ilNk4G
         aShsDp9zfinPY4VbHcq1tbvu9ZAQB2ErOLHhMfb5X3pKJFlG0rwddPd/jwSdB8oQv/V1
         M0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009802; x=1797614602;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8BS3whcCiShLa6OcRRs2cFJiqo5an4RT44XaDoeRD4=;
        b=isgatO2QXSbsaLhCh7PMAVZggI1/HmMyaV9TINSILWeqB1qk3f4iZJ3EdMWv5Cfnvp
         7oPHXLlEZxw3lhwUSI2Yg5SG+RJNEX7dQVAc7t6mUzi19K0YHU5Xy35f3o/LZGqZgiWA
         m90Wnne1wrw0dAlZwhbsTBWoqyRlJJUzqj98pqfZnT7AgUTmk0EdIJNPeeVlUPwBx6oB
         vSZT/rA63/J8xMAPUdY/an4E8uCSUoo1UpMUlN1VNTC9JfoRzE0XxcI7uB3rHSYG+P5i
         tEXP71bJ41PhPSaPgcJZibSXUVdGyGOm65fJGlyp8Lqo2Z7bJGWz3YrQm3jWeqdKQBgq
         iEgQ==
X-Forwarded-Encrypted: i=1; AL+hErGe9OZnbBSpfTnzSKoKL8hB80Dh5BvnWp7IVYiqk0ijYuuSqz6mamZ/Ym9u9ySOX4pzQ8YJFYMaNmHwG6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbrHs4vVv+jdTlfPwkn614piCsg056wyl5dKko2B4Aj/nIc6Q3
	c5WmfZu4MRsToM+JpKCpFVGGyZT3fpGFJ7OzBlnD8L8aDStms635MgX5TvjGecnnCivY5Eu1XnO
	4yTinW9Esn4Dn2O7mJUQbhg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pjtl5.prod.google.com ([2002:a17:90a:c585:b0:3b5:c5d2:eed5])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:28cd:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b8ba8253e4mr3057759a91.38.1797009801659;
 Fri, 11 Dec 2026 09:23:21 -0800 (PST)
In-Reply-To: <20261211162013.GA7232@e132581.arm.com>
References: <20261211155614.730489-1-ericchancf@google.com> <20261211162013.GA7232@e132581.arm.com>
Message-ID: <18f042e4c0b6b0d4.3137322e31362e3134372e313234.d8b9e.0000sendgmr@google.com>
Date: Fri, 11 Dec 2026 17:23:21 +0000
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: Leo Yan <leo.yan@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Leo,

Thanks for the review. I'll split this into 3 patches in v3.

I checked the rest of drivers/hwtracing/coresight/. cpu-debug and tnoc
only use pclk (passing NULL for atclk to coresight_get_enable_clocks()),
and for AMBA devices pclk is skipped there because the AMBA bus already
manages apb_pclk. So setting .pm on their AMBA drivers would be a no-op
right now. The other AMBA drivers with atclk already set .pm.

Since atclk is only needed for components on the trace/ATB path,
cpu-debug shouldn't need it, while tnoc could if it ever adds atclk
support. Do you think it's worth wiring up .pm on cpu-debug and tnoc
in a separate cleanup patch now (even though it's a no-op today), or
better to leave them as-is until needed?

Thanks,
Eric
