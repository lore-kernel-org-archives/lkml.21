Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796348428;
	b=hzBKbLislWXq+hEsiQwLZU14ZWyWQ4Ge/gI5nF+qvpUcpHcN95UDGYwkbef5+ckkiGHE
	 ZZZqE+s5VazYvRHVVzRZvInnTgx/FzGjMwXwavle0i+LqsBJCduoGysIxKA0zJ/GcQv3t
	 lR5YfNTsKtPo8hQljNzElSY5l6zx9WT58tHBivWykoTFKfBJ9s5RI2mI635o4EVvIMAtY
	 J+oD5yBCYnLAZxrwpDakMFIvk8/intZCeC9no1Wk7W0K/AVzNynU1JxSr4b1fbjCPAQtO
	 GfcO9y30qAiw3DUs3IEMAsn27GruKR25YDTbO4UakrfUxy0ujNJMSMqv+lb5VIAKQuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
	b=obqHSc89GTX1Uqq7PLtLNHTt5YrnunUfSRtsFoVs6vFlz4dt0xFVqzXAGuvaJC07snmi
	 tcwmrssue2r9Et1YumYrLd9mDZ0X90JJK8TTN9A15EokcO/tcJW1ORdcVD4U7EYnS30sw
	 gWDkj2NdUrRO7VVCFi62KHy9b/o0J6QALQzS3ywySWbeK064L9AnhJjkd84fbRnyk02u7
	 tpFywWaPWzBs1UFPO+GL79qA8bI6ycftsP7LNIq6RfTCNd3ZEVEuYXIy635B7JPw/YfIq
	 YWYxTh/l+RetWpf7+fVlkw78uyXbYtExZ1H/CRpuRWjXkkKrCheRiIBZSp1gBv/zoyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmz5Qfyq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BC5606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BC5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmz5Qfyq
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a50e0f92so99386a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:40:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796348427; cv=none;
        d=google.com; s=arc-20260327;
        b=URZ+qsqvRcLfxy72F8zrqpdGpSzDhPUwycxD2VR9LzUcNhWMNDoslQarxx9+So5zg8
         wFIQs2MxCV0u4w2ZBinih7WoEkXWNMeG4Bgm3CZ3GFkCkRbTZvMjabkzJyNlcmj7pvu/
         5IdthssJLznVmqFGnpk0IWLmtRhETvz/5ZX+xukUWgDGss0ANX3uLy1YYZc0lkiuX6uc
         Was2kk7l7is1D62CkLGiOshGh8Crg5iKtxXCJkmCoj6VgonRG8CL1Vh822pKWYxmcF8K
         AikUviOdj8ZUAKEeG+vkgpXm7QRS2KDDVpeVw+42cHLPiBPQjhJjH1ncUuLEE862RMNY
         VPVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
        fh=JHHxAqnZUwUA40m7XAZNXVly2k8WlL8tBBbHUlQ8QPg=;
        b=JgyLOQfuchJ3vvn8OrWvZ24aRBd6aqlefQxNF8fsel97c8tbCJZGphj+NPgvYW500Q
         gOTYSArJPJJMIJp8fY2789GSb33ubXZYcWZFfypE5Ja7DIQVpy22gRQ/PhfZnHW6QChR
         rYZovNYW0Yb4YPCBq8rhIA1jEKTidZ+Qq60cbYN8vU6LZcGu7lnIhPEaVWzMVpKim0yW
         duJPLVJF4mRWsNr3SHqDYCi6UrWPNx62MU/v+W+W0CRXxnGWtvEeUAVYcVrGBpykVcaS
         0TrUnX67KDxZDFJRdlQ29P23yTO4nlLY+nr5fS1gAprgGHgsQ/J1S6DfQnvso4CzADlB
         A81w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796348427; x=1796953227; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
        b=hmz5QfyqRg6X2sqfLGC0FMA/v5jKIDSojZbHgqNrKLhmUxrDuBdLJTbOXFaKACadId
         GICiKkm717l4exDpC0+zg4GfXmqD36EzMrjE15KCzvXneDbavA5TUXlINZLFxwygiJB7
         66I8arEmXafa4i/OlbaBbR5y5Th+6EzPlJPd+rNqDPIc5YDXPTyBczAyoa3gjBMO9EQe
         zC1XfjxQdL/mfg65o29cwGqs3D2dokHANTBscgudts6bv2hXhb0WuoIAj5Nt0x0yDljr
         DeceKaU6bJ0IDDnG4CtPItJzOhWGXlF3rpsT7o6OtElNND5APBE/5+WMQ7s0VpbKeQou
         PnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348427; x=1796953227;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GTDa8XBbI0ev/5wnDc0MV3+jOaRZ8YVNSalNU5epduo=;
        b=IOQF9R194Od3GrCTksSfzczFmQXAjjpl/0KYjb2p7mCN8rYmKnozZGbru+qJvd+x1t
         aDR3XxybBCk9SYm9UPCSLOm+CxktDPibp7qXgA/8ahQEI9XZVKVzsKszpYR1sAR/EuLz
         ummQgwl+I8kcF77Hw9Zgi3vg7XPM2xiQpoJVYHLG0YDIMlXZ/GQd2lqxTLAIi2Rtyoht
         y9bJ7WiMZALLG6XfMF0KSSHiXboXOYtskME8BHCkJbcBY+/8GR+POGklGPzCyf1ilC+t
         9bI/bI2DoqUkBRLBuvzDZ1S2bY6LLOfmATV5E/JCkdSp5tUveBsDWP7bgwRVPyKCsxNu
         6lTw==
X-Forwarded-Encrypted: i=1; AL+hErEp/R9t8QuFpcIR65wtDlkncSB1fyRjxxeqH2NnuMgwD+uVb3AFqb1b2NVECPj2pLC8n1wWJ3sQn7eit+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nXwrDCoYFW0d9OXDxqQXRGUFey1D45OEejJA0Y5s5qOSAlfh3
	6rEoqzGyqmPxZZMuKj6sOT/vktkSooIUyz7vGTfeLuC3weK5nwQn+EaBDnrFsrmpCAekbi5jBeE
	YavepvHvORNVfygyv91lRy2c+gu4bSBo=
X-Gm-Gg: AZFdTZeSNSb4x2K7p9dokihxQJS9TIt/Snx9wnW1mpltBB96o6SW5gEvmPwRuupehj8
	CfVP/QAglXE7arOS1xyx9Ae0p6poO5LQuYDyjByqN9ZcmyS2hPf4TBQneyZYipm9qwHL9mhMts1
	AKSsQ1Mw28w25KmP5Q9DXg77rVClbxedTHEVijUYViBAPn8WsHuO196br2CpiZac9DM5KtU6LnS
	XnyOi5z78kVBRDwTK3HriX7uSX/L/aaIxXRpH/eSj+zBBuirB3x0rOTUu8PIuWDncW90iyy8jJE
	kE9hCUKnFYhyWEmNl/CW2FR0OHps1YwG7/j03la/1fusFmK8z19y0sCmAfhgWowxJUKkR1X27Ky
	QJBAVqHAwdG2e/ppn3HK/u6XHNmRrrHG4dvUupuLdk1ONsztD8k5qcg8bobzi8364uuDi3SvQED
	IkbjozJXXiwIo2UIkuOTNgM/Hg6ikfGngOtKfsfN13cc9x1LACFcyX3bQqGj2GTJGysw+s5s9eX
	Q==
X-Received: by 2002:a05:6820:c7c4:b0:712:c751:22eb with SMTP id
 006d021491bc7-71bf1ad69e6mr340990eaf.11.1796348427091; Thu, 03 Dec 2026
 17:40:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111125304.96354-1-dennylin0707@gmail.com>
In-Reply-To: <20261111125304.96354-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 17:40:15 -0800
X-Gm-Features: Aa3M54oHEhddGjr4kvtxUvxfNnNHsBV5nEvKu-BuHlTldjDGPM-oyYtN53C18Xw
Message-ID: <CAGEkeHcG_cPirksbvhvuPg53Vum7gbRukkOOueA7iWmGGdU3MA@mail.gmail.com>
Subject: Re: [PATCH v2] ext4: report sub-block project quotas in statfs
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ted,

Gentle ping. This carries a Reviewed-by from Jan. Could it be picked up?

Thanks,
Hungyu
