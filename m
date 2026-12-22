Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=RFjucCmu7uEvyTgMGQmK+EF0a3S+m6USNL0thLAI8RM9Vj3YTEcq/HcGMIXw5oq5hXjP
	 KVrEtcqRhbGx7Cf/WCwttFjctoWzswqJiDuHtuze7gDGvpyKL+dj0PrFn20pnzS4rNVjn
	 qGB+aNOWqojLSutZlEAxSrNjjeAiC1ib342oulU1YIvDRR+jtbF+lJ/0wA3uvxHJTap1o
	 yhbIJOJnLgI+oHc6mQRHwx5oenwBEjywTOLcnc4HsJJQPAo4pGTmmT83wF61zfqdPiLE0
	 IpQAENiSc3mdhml5hsxJ7SlcYTfVmYSBeVGeMM15pv80Ks0Lua8h4RHmdru6rDf3jrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
	b=BNXwSum5QtNuqqmMdRqqEEHAQ88HRXgfW3cwOC8is8lNsLxPDnDqaMVXSv7lveLCv7y4
	 StUVREsp+YcEXbJCefaK777B7xH8easWL8JogYJbNCeGFLBAlYb1xxqNA/eqNOIJ2Cl0e
	 i4LKC2QqXvepiT96HVnVZ98bu4tNvZVYmESZE7QYCiYY4ovQqIx8b+FpTVCQh3YflzIRf
	 CvZM9hlM5DhvG2JLmOkFIxh+dY2eTbZMfwKXbd5XDl2wJFppDuUf2QwXgvl55qIKrmz9t
	 hzAEvzaufEHFPaL8Csse5wQNjFsTPmHB5ngYdvHUYGe12QOuQj+4rfsAnbZrk8d+NYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2DE60A380D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2DE60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-71e107c5b58so294870eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955793; cv=none;
        d=google.com; s=arc-20260327;
        b=T50KzN7xADKfeqzYwruQJxE2RBuveWwyM5D8XYQmkmM1Xe2npPIvbZAoFEZSykt/X+
         p+IrzVpVLS+hwS6nw0+O/4FCVctO7UTY4Wv8Irzf8SnSkTYjwoJTfTedUhBFDsx5oE5n
         UXoseMsVTn9oBQlS1AVCGX+OAZ2zgauDusQlnbs1YP5jP/day/gvXjVXTxS0Qm6LxZhl
         qLzatkg60pmmtzsXCHKAdeOSP9qKRfvOodBsujyyHZs+E5p7IdOjpE9UFqJ4/5tmUf4Y
         xo+2t9UXg9yOfJ3+nLrfPrIi9jH/Y2Ql3LeOKSyeAkrJrcf0UemTGODK8Yv53yr8C4tp
         GRHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        fh=t6I9U3KtxJm5K8DIDYXvZx6Ej+XDx3xVVRZ5/UToHLc=;
        b=OWvMf6h2vTjlz9PyL/PfkFc67wBXVvaINgLrvYDUBrlGfbVRsQhr0RSDc6vMhJZnNe
         jzjBqANsgj4dzcnKtGRP+wyahMV/v4zDO8jMxHuDQ5qVvbXIC9Oarj1bZXQHnakx4lI7
         N6nppk9G8E4xXQa2RqTEwb42i7HUgA0BqF9Y4UCAixcIsrTrkkVbinlSAbzRgLXIQW7l
         OVNvssSAcK/VaCBpcYsii8kudAJcJSWPBCB9g5voRzjhRLqSv3Vn1tuB+uGg03/fB8tK
         YRNYtr9BYKYaw9cLoI9eJ15qkEIrpdujlAxqLL3cJdDtonYHHV5XQ5rSM0PqzM69SaTU
         Sc7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955793; x=1798560593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=jL1favyxueF4/FNVvK419Uy5Po/nHzg96ipN9Q3sB7YEH4Oscaw8kO3LXd1metwVGW
         LC5DXBA/gGLjYIM7/OiHcoHf9zWG76YbfDR2Mz4KAgZsVsG3s00Al2EA3vXn3OV0H1mH
         i/WEfrLLD7vHyVqKEl42jNP7+d7gXwrtjBJ8t5WHDMCfZtTDKuwLEVOBVX7GqXgMMc/+
         wTk9q+sosDZ8Lyu4fvzc8F3akGnIQiR26uVDb2H1VsTFXYkcScNCpRfmPFOsb1o03bHa
         WOhP7AghWjfFSiQjjje2e6EtpyI5U5xZRZkF5rCqysoQIGmV0Wz5x8AuG3aVTLWE7nn+
         0Uvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955793; x=1798560593;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=Uga+R/8rxgFCzlo8TmW3bnoZKWJDdGsTCUSKRGq77NtTgg8vF5gMXrb1VbnRILlLGe
         kIJcKuACg8LjuVh0DjXizcy3fnwPf6MTWFOCBWvD8QQC2SloBdloMPyU4GuWvPEK8YX/
         8ZmhZveiSVrLsBQmh0r2bo8IJ3D+lzzVnOTXEXckSfwQoeMer2ayqy/3WTDdCUO2V5c9
         xSaGUjwlNMaXzOu2vkR6AE+3ZknxI3AsEXAcvJFbpMRACz7KYLOS6UMrr+UfJUT0gY/p
         tAJYs4eQbng5UZ1TXZ+7tzOBG9tdYOaXVKF2e9AeNY7XhQNI77JBObRCiOCGBEgyuYtn
         0cpw==
X-Forwarded-Encrypted: i=1; AL+hErFhY8KMqPWOJ3BZHM8yO19gx0DSCp9Z1RcXfxoTgwhNDF//b5OQcqZX7W0ZoBqOfRDrbDBDRmgiJBSupRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2LlyqKqmRPiwh6j20EX0OgmjYkbq+AHOzflLbcLz4/cQf+kAV
	u4TkurJVSAl4wu712B690P9dd5sne9vUbQmQtqltyowHJ4IKIq26cOxU8WWuniLVm8EHx+8cFL1
	y82q2jf+xCb9U/LtxZFAA5RsPD0KiTvY=
X-Gm-Gg: AZFdTZffBH5aYZ+KjSj/m0vz+nSEDoXH8DONOnpoMDBRjx1RfGPLZgCZvY7qseekXlk
	2T/MAQt00605jZYeAiVTdxsZvCIWpd00N2dJDcClcikEnKM9yjxQA5OV3AHqo89s8GPEmZqzX6f
	MDywL7wE0U46naen6VRG1dJDD925Wdcaeu78KOKq5g6sE25Nbsqy1/4xTr2W4QXetrAFwCTdoJZ
	V7WQk3L/g5O0iqoHZ8/dAiSampauQCYOXQZXb9nzqagqHgfDAzw+Sq+ykZ56E2xzJs42YMyLB9e
	VTnaq++t76F6WiGdGLROUg8PyvTspDZnnp/quvUyoI4dJHaDVqzGoH/7h1Trka3JvxJs/0DocKR
	G34l5akONNMdOdj6RJRvJ+VrpA7VZxtUhoCsHq9mOEbMYp/GYPoFmQjOk
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id
 006d021491bc7-73ac6678cc0mr1931273eaf.54.1797955792878; Tue, 22 Dec 2026
 08:09:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:52 -0800
In-Reply-To: <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-1-d84ae3806cad@gmail.com> <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:52 -0800
X-Gm-Features: Aa3M54qBwcvRw-u3JbJOP0GwFgHxWGTCT1PjTcoGZUg2TJDeHW7ouH4S356eOp4
Message-ID: <CANiBRxddOW7=VQ36Cbmonp5fzyBgCEPhf1VUNRufnHtKN8TXQg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: maxim,max77843: Describe the
 charger child
To: krzk@kernel.org
Cc: cw00.choi@samsung.com, sre@kernel.org, lee@kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> There are no resources here, so can't it be folded into the parent node?

Yes. The charger uses the PMIC regmap and has no separate firmware
resources. I removed the child binding and example in v3. The driver
uses the parent's firmware node.

In my held local v4 draft I dropped the dangling of_compatible
strings from both the charger and fuelgauge MFD cells (neither exists
in any in-tree DT or binding), so mfd_add_device() stops warning and
matches by platform name. I also fixed the MFD/MUIC teardown
lifetimes and aligned TO_MODE/HT_MODE status reporting with
max77693_charger.c. I'm holding v4 until discussion settles.

> For the record, the original work from 2015 was apparently never merged.

Thanks for pointing that out. I shouldn't have treated that proposal
as an existing binding.

Best regards,
Jiang Tianyou
