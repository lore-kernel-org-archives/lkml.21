Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796579288;
	b=miefG2Y0IMx1XnDKwIvUFlIEjiIVNSZ3BWwscTty4IIcR3hU/GrO/CYbdzxwLBBmFwkT
	 xMzwWqHv994OYbPpLhzVdLLAP6I3109TgKnlPqe03qd99/fz7OGXJZlVhHNsavU8QGQGa
	 4XX9gw1B/oOOGx/jmxEEl9Ni1e4rE8dDKdrC3vxb2Yl4tUEul0gsfSXUDjYqWwvsR/xhn
	 cWdZCsltrm81l8mUbD3r43+gUjd1+PDjY+V9abf7rP967teNTWAIzzibNDLqZrdWIvm/D
	 b60Gn2tIsC9eGdRXLTHkGPLuo+IW6jsi/ZwEafyZiby8gNd6iNVJj64cXCmDHy1bCew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
	b=U2/8RHvGlIQlHT6hbrInPx/bKOlUZnh9KGuQS0Ug9yIZzEJ1jAkIboQM/fh4IQsCuDiL
	 eVNeTvaffIXILufVffGCszXZUgkxQ+hRFkDvEHIkFz4BRTrLFq1oFwZWdIS44wQE4R19A
	 oPEh0W3gZSK1t17dwcdsUd8iZrReH8vr41yu0O2SRwu67mU1+KnPnxtDvVYJfecHKIyAw
	 JHgXzMIatzdikeWnDlrqCcy+/WdHD9GvOUK0WKQmR18r/zvYUCs3HYqTTOgxSaKyI6Key
	 oZf9L0AaV7fV1CL6HuIR/ABMKOJObZrtwt516U7K9z288bXIYKX6C+mdBQmlmxgT1YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPdmqfIH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F01C606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F01C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPdmqfIH
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-483a66818edso1396204fac.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796579287; cv=none;
        d=google.com; s=arc-20260327;
        b=QKiYzbo4QXo+/FrlmPSN0Ja02kMN6WMb+uNsHm8fuK/G+BWIWfARA7eUaeVAwsD0x8
         Ce5kUOV+9jj8LvAuPT23K7r7ySVnY4CQZWUNA0G1eB3Lhl3iDBvB9yPVnhbWGb/05x9T
         BkZu6OaNBfYSK5durkc2apk+IFgw1H0bGflhOpFx2pOtuegc/07q4Ribh4gemOnje0WL
         ZqAOLbjAh6QERitXq/B+HpksQlpVBH/VtzArJMDC6A+vHoxvKRHpY4+sdDOCIabH/ylm
         xTmap03uHdRpyCjSQmoqlKbMLtMFyvOQo2D7IBgdUdrcS7dv5wm4qTz8mUv/2klFX1g3
         mc4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        fh=ck/wwRJ5Onk8kT1yRc+Fn0GJ6g5RHT2zDE6LTuYoPGo=;
        b=U+eVO882jQpPOGkajK2xzaHXbFXMhztWMcr7ngpgN6FCRBPqDN2WqLjKWRNLFM3YxS
         y+Yrm85R9YRrtPUXfjZBVMZj3SI0bHqex0pVoB4p+GREH7KmcwIXbDZxeWfM0WS8l3Bx
         P03o8OZYuy+tA4h7h5byF12UgNzlmHjA7foQn52+sjSnJHStr0S/D0kiP2916reV7XLS
         N5aj4ZtR6Gxb8XvJoGZRWmPZYz4kflQLCsr1mrzseiO522qKEDI7kOzZiK6fpWJTINjq
         NwlJzSDjdysmpsDEIuonxFVCop+r6VgnceQj+/odESqUEPPcXHD3RXdNtMvkRue+WpDE
         hpTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579287; x=1797184087; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=MPdmqfIHg0c2fmNWRlWemKCkJ5BchznWUONqNRrmcfM5TX/U2rYGMpcIWJQd7My0zz
         +hD4PMuEO1/EBgFb2/DQ4F/eHvTjaB75pTupxPkpwDeai8UkYgUbd33m0728RDL/Yxtl
         pDioOXk8f1pXMfReCkDHNBIGk0JLtVBhHHH5Kf3h41KvOZxu4uk9Y1U0ljnBO5EqPIYW
         PZ8auXak3Jma0jJWQUIvSLBBMWCpnIKZODsnJCg3AsQ51ZvEIvw3Jf/IuTzUgW9esl+v
         Q1wy+oXzwEqjTPPu2tlAcNCrWy1pBqoxTIHuVuhLbWfrBP0hib8EPySYSGuE5jmeMMGF
         UCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579287; x=1797184087;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VOB8Nbg5nHjgKDr2DNwUlFEf3JRXR1xc/8ViKAx2qag=;
        b=IpX3t/wcEXVXr4RJ7OH+9DBNLbi4KIaw09+Si7TqDD+CufhmQCdoO+/bNzrqKVG4jT
         fGMUuCJYWkHLm6a1kxiarAERrTDvqbF+7OyAYXSSLkIWVgpCycWGvl12hiNm+bVYWqmY
         W7/idjEn9YvS/b6R+MwiHyBUuplh/P7A+pDXrGyuz5gRfIz47rBX9C8qWk+SKNJVN/tz
         /ObaPCEN5NWMe5Brd3MWPOaOtEowy2srl/Gq2ouCFq5CIRPlsFYGe/Z1T3yvhZuuYMQK
         cROrgQ9MSTrX2hfDE9qjq5VdYWUOjx8eKfeSYWtq7Ze+XuMqEECzFSpo5b+TUUHVPkYY
         5tkg==
X-Forwarded-Encrypted: i=1; AL+hErF3HSLlAP2J9yt4lU8EZCoJ/IdpmhlvF+SA96Saic+C2sYdze6iNlhHxVldiiixSEzs7SQqp3AV4XdgD6g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YP/n25ZyG9iXcrsnbv/E16yL0AAqcLiQa2RMc4WXcIkOP39MA
	pe7xouvO8GSOByEluqQNk2xTKLbUT3vhHHjmGY1WZCT4nUAHe+lm9P3dCtmYO6JAirCpPQYSG55
	yhcyXAQ6gZr4V2R6yOMYJs/+AM5UnTmY=
X-Gm-Gg: AZFdTZeQn2ey+mlp2149m0bS6/fXZMV+ynWcKp+wif5toBAkcQ4GsII2CmmLA9xoJjs
	04ydYe4luPvS631LKzZwYztFO2ZCBxj7uTEZdwrYIgrftZTqzCsVQJuj+m3Kks0UbwKVEz8gDzG
	NM76+GO2Cn5odlFi6p3LUXjvmTffCHTHa7CciXhpfIZHkenhkW9KtT8PTb7UMVUOQvwg4K4W8rQ
	mWIV+7tIOrGAwpNPHhUMAn0FJef+mooJeqBCf/hfRmW9dClWNvxfpS0jwHj46MRhI4kQWD13PPJ
	tX3mXhF+5FnOis8nnZjKiLgU3RcB05f96MWvMS+kQQ0iHnJ/Pvu+ZCjJNkgJLa5DHUGrF7u7keD
	ht/75gOanyNoJBkyQpVas7B0SSB6PKciVZjB6D5QFCDYaX8OvquXW9qALJOwcsIrVN+dmaWl/6n
	b/mwQMFZUimfNmhiEJi3bIYBgGR2b9slc=
X-Received: by 2002:a05:6870:176f:b0:4e3:7cf0:5705 with SMTP id
 586e51a60fabf-4e3d73d445fmr6713377fac.35.1796579286891; Sun, 06 Dec 2026
 09:48:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-3-wafgo01@gmail.com>
 <CAHi4H7FF6FNFumAcQYNSC2P9SuexwRp7C_08fEoTbqtZ3gp0ww@mail.gmail.com> <20261206165727.71090-1-wafgo01@gmail.com>
In-Reply-To: <20261206165727.71090-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 7 Dec 2026 01:47:28 +0800
X-Gm-Features: Aa3M54qOEFTrC3cz-QR1oeXoIw_TNXkAO6dZW3WBUwdGrH-DvqkqFguauJH4jpo
Message-ID: <CABOQOSWoMPD5YR5pEXTNnjkJg74ZS3W+OHFoq90nKWp+Z-f3Hg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/6] ARM: bcm: Add brcm,bca-smp enable-method
To: Wadim Mueller <wafgo01@gmail.com>
Cc: William Zhang <william.zhang@broadcom.com>, linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Linus Walleij <linusw@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Wadim,

On Mon, 7 Dec 2026 at 00:57, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi William,
>
> On Fri, Dec 4, 2026 at 09:29, William Zhang <william.zhang@broadcom.com> wrote:
> > This smp enable method was already added by Linus recently:
> > https://lore.kernel.org/all/20261105-genexis-xg6846-smp-v7-3-rc1-v5-2-4103df2588d3@kernel.org/
>
> Thanks, I missed this. I will drop my binding patch and rebase on
> Florian's soc/next.
>
> There is one difference on BCM47622: it has four cores and CFE wakes
> up all secondary cores together, and they all jump to the same address.
> Linus' code only supports CPU1, so with more cores I need the holding
> pen. In v2 I will send this as an extension on top of Linus' code, it
> keeps reading cpu-release-addr from the secondary CPU node, so XG6846B
> should work like before.
There is already a patch for additional CPUs, see:
https://lore.kernel.org/linux-arm-kernel/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
https://lore.kernel.org/linux-arm-kernel/20261205080738.1477219-1-hjf3108@gmail.com/

This patch can be dropped entirely.
> Linus, I hope this is ok for you, I will put you on Cc.
>
> Thanks,
> Wadim

Best regards,
Jie Feng
