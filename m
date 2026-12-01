Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135123;
	b=ugzYh8NASLpMdWv6T1Bf0Wcli+3mnxG3opuE1X74OmddSvzkvJiuVLBOgmbvI8g0HOiT
	 8LZ0QSXcg40oAsPew7v1IP9XlV8NTYXoh8myzbt+6/EjVLzc22ktJZ7HzyJaBddaAXOCg
	 0uRApnkdTkQfc9xular6X8bZbuHItogMuFaHIZXQaoJzyoXqi5p5bFOV7l0khbxMeI40m
	 P0hicXJpGMett+hYM/vPNngmXjDFii92O4rgWTXcYF8TDl1hkwksNtFD6Oxjhe0rUMHq0
	 m4UmrmGwaRd3SAcyEERDBQU2/L4hBbgMmrc1UX0dV1A4GOMtQ9YE5Faxrus+pX9Fdvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135123;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
	b=4TIqN9IO8uxoiVWUnGyOWNOCeVKL5Ykf2aWkqSJ12lwK12yeX8+PAj7ONMbo5F/WDjQC
	 dZorTOva556puWur2JCAfoxS/LBPcSoalp/bvKOaLo6Ih86tu48qfjLGn4nYeOCLc/9dR
	 mNbbchM16sbrl5RXHx/CcBUPjTz6Ri9linnmOlmIxFdFQKI8sPgFjCM8KEdpnKe3HvT5w
	 4a7+It5maE8GTPGjTm7gsE8MKDskp0skd8zMvSXLyIa41N/RYUCINEg8PfBVJv9s0JlXp
	 tlM9pN4tXVp5gl9Wn/BhPJ4WQclC2cRJ3WnyUPFXODicgaSwoo4IDDf6cMrDxqpXezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WtCScsGo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tYpDOROt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF898606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF898606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WtCScsGo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tYpDOROt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796135121;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
	b=WtCScsGowj6q2QJ4gk4qizv++swCC6jTR+CwNItmllp/KbaBy0bD+ilnP9qLUueTBskbIg
	q5Ih6wiyxfU+IXelraYuBSrfWf6fHdV+E485Cf04e9Kz70CP9jkDcKE1kl3IBVapxrWYSC
	eFc5Dqc8VYampWtV0FE5YiNat8hrivQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-624-tDelqKwGPi-YfqpnmfjmmA-1; Tue, 1 Dec 2026 14:25:20 +0000
X-MC-Unique: tDelqKwGPi-YfqpnmfjmmA-1
X-Mimecast-MFC-AGG-ID: tDelqKwGPi-YfqpnmfjmmA_1796135119
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb8da397aaso79075935e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796135119; x=1796739919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
        b=tYpDOROtuMetYovSmPRCSodif92gRuCXa/2mkcVpSYZszxU49rV5Fs+JR6o4GTH46i
         39OVuWGJoZiIKwRQLYnnbiUWH3HYQGijWwS+w3T6j+vRaqDUYnd3ZtG0nk2GrlYuCeh/
         PT0Y9qYsMHpiDG2dssFWPqepNcal2GsDHgEIQa5zbFY1GG8d9tucqEejq1APaKMzKSSD
         j/5MoKulrb33ECZ2elZti1ywA1xVTxXfZsEz3rkYGeYsvT6ppWN7ZgGTGxu/UUyKy32c
         NzWIGM6FwznenSh8LGYunT30cnw5xtRtnp7+OHNNeeuUCC9RxFFRpPwP9mKNSJCIEMiu
         qzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135119; x=1796739919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Li+3uM3cKSn1BEWGL0ROvo9RRJtoTAYy3XZ+IUb9jWg=;
        b=TsdY/2HPmJ6060FfzAxudLNXWqw//jEdWzKGhcr2wC1cyCQSqWBD2LB8YwVFBkvdFV
         2OxbneDnn7ZGNWZQsIOIl3zxBTLFa//NqTmhYTTedYhozl9Rnm/Dua13sSWHwze87R/I
         Bso1kkgm59PA9hRtL6o/7SwOZa2bI1w4r4s1r8L8Vw02Vdd4a17/yGtnI0ydR+CV4zh0
         ZoyuOnfD16GdqUJy5H04Pezl1ZdCP5AyZMCIGlesBOaIF6pOlNt9ZdFg9jCZ6mna0HoV
         6ukLz5LziBNMHOntzS/+QdZdX2WinYTLPrVgTPqL+kOl7W1DMMsihC3fgQVammyEY2Sl
         71FA==
X-Forwarded-Encrypted: i=1; AL+hErHRv+Yj0c4vLw5XFBWuUwQ5iyseDOhxuWXoPeHB7TyfpFpY/kP4lCU/zoJp1lo3eqxb0N3L45R2RiV/Icg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6peC2TlPIyVSO1sCf3EoozHtMq+fPbjT8i2E9ILWlvsMUgGLI
	lB9qITt65e8PRoURnjQiAqdhnWrEslVs6Ju6nq8+GJInQkhh8b3iW1Hv6Q9K5QgmM72y+U5pGDo
	xdgrFg6BbWJr6DOKkA91DFkpcrhzx8enXBIt5zA6CRChCzPw3XajWO5fkp4LqIqmj/giwc/79mA
	==
X-Gm-Gg: AZFdTZeOkrQLDxAodpj3yCRb2UZQhECFcCoEsJqiy9GYBh8LZQiwP6A4W9zDeOYgKZ0
	gQs3TjIRQkRLmhfe9W+seOQBUQuXwSeFmW3pQ2cTi/Vk/nrR00HrjeOtKFqckfnI0OGcqU/JBUl
	U5kkVHVt5oxhIwGnLuPhrVu759Tb1F6k6i+gT8OrRYhIQqOlgA4MgsIBoiEoFD9ssKeKjxu5fZT
	sEL655zQEoDPlkGDYL5nxcMBT6L8lmYmlQv2zHhyo44HlIBubfpjvggIffiItq4LTgvGBbSL09d
	E6pHeIIILcCXRc5z2s2emliuY1OQZ5gEkBMNof0OgYOfKQUPJPvsoGP6YuZcKdj9RE+mGoy5mjM
	B8GvapjGd37YZ0UjWn3s8bdJZy1f8CfUv8l+7uhmK+MNIlACGnuPrEV5JtXlEZklfMyHgD+DcBw
	8SF4yrmeQIZIabRMOx+2KroPA0n3Tbh3TypbZFgSJxTtw=
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751180055e9.3.1796135118661;
        Tue, 01 Dec 2026 06:25:18 -0800 (PST)
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr751179475e9.3.1796135117995;
        Tue, 01 Dec 2026 06:25:17 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm546775405e9.4.2026.12.01.06.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:25:17 -0800 (PST)
Message-ID: <3995193b-ad07-43ec-a760-4916856ec7fa@redhat.com>
Date: Tue, 1 Dec 2026 15:25:16 +0100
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
Subject: Re: [PATCH net] qede: Don't advertise XDP features on VFs without XDP
 support
To: Suyuan Wang <shyckless@gmail.com>, john.fastabend@gmail.com,
 davem@davemloft.net, daniel@iogearbox.net, andrew+netdev@lunn.ch,
 edumazet@kernel.org, hawk@kernel.org, ast@kernel.org, kuba@kernel.org
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, sdf@fomichev.me
References: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124-qede-vf-xdp-v1-1-6fd99227d178@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 05:28, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> A VF without XDP support gets qede_netdev_vf_ops, which has neither
> .ndo_bpf nor .ndo_xdp_xmit, but qede_init_ndev() still sets
> 
> 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
> 			     NETDEV_XDP_ACT_NDO_XMIT;
> 
> for every device. The devmap code only allocates dev->xdp_bulkq when
> the device has .ndo_xdp_xmit, but the XDP redirect paths use
> NETDEV_XDP_ACT_NDO_XMIT to decide whether they can call bq_enqueue(),
> which dereferences dev->xdp_bulkq. So an XDP program running on another
> device can redirect a frame to such a VF, through a devmap or
> bpf_redirect(), and bq_enqueue() then dereferences a NULL xdp_bulkq.
> 
> Only set the XDP features when the device uses ops with XDP support,
> that is on a PF or on a VF with xdp_supported.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 66c0e13ad236 ("drivers: net: turn on XDP features")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
We can't push to net, even less to stable driver code with no H/W testing,
even if reasonable. I'll apply this one to net.

/P
