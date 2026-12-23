Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042149;
	b=UUKdoe0LiTVb4lP3CguofMSsQKXeexnwYXjMTs4S5EuZEVIqjH1IGzi8cAUKOQsQOvlp
	 SKM8Wk+JRv+kNqOPsUu3mMdrbmhx1zZY1uviAN1yKIARYG90UkSXZ/MeBC5rzrln+dNWv
	 +CAfRXvIiouro11+IUZrziIIjtYBEMzPJO0NO14PHoP7EqiG3RyqORxOaVABcSFdapgP4
	 ZtMMZJwWMpW3t1q7/GuFgiZK+7y1LnN3Q3daVN9JsJV2jUgFZam0roR72uskDyMcfiAJD
	 2h/uuS0luAIA76lz6MeJpgaeg8mPt4zs8z0txyS/CNXRpgVy5piVnMj8JqD4UgUwZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9kiQibuqhZ80LO/+/wBA+Ntcy+KX3KXgD743HPJ/LqA=;
	b=KfxpzywsDYduSGi2ceX4c+uCBkr1FhQLn/IQ1TpEocmqrVXqNRQKd4fONuxUGUL4PkpN
	 QJC5PwNM9Sy7ftt4BY+nyl2KDAp7QzhhMDB9gyVI+cAVBzTmhy0GB46WxcAILq+tCVtlA
	 8HNuGBbK4oUiaEqdfOdGj0f+f7KQpATUqsrMV7G5I1+OjMnnVVqPKJN5Jc/k7bwVYcxKX
	 UiHRu5uEPqntdESfu2IZJGUs1UKahUeP/OszH5jKUR7KZ+FG/akWoxjtqdXEIm5oxINjX
	 xHaKv6BlWzaQ5DsOKyabhyVpS9jSCHxIp3p/C3wsPdGtmum52zKI+hSAzN2V8uhajog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=UCsWNjcE;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30B9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=UCsWNjcE
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so3198427a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798042146; x=1798646946; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kiQibuqhZ80LO/+/wBA+Ntcy+KX3KXgD743HPJ/LqA=;
        b=UCsWNjcEtXGrFNYwWFFZ5M43TnwlPz3unU9tEgv1rlNBRgA+mL9Jph8tkAlqngLDiH
         CfupemXMrn5a3iGt/WaJMLUIn7H98BbR0CAY1yf2/qUkHPGYcjpXOv2d+R29O5ZcuHDo
         Jliv6ujm+oKlaU5/ULhzAYQwvlsXsK+gRY/VA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042146; x=1798646946;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9kiQibuqhZ80LO/+/wBA+Ntcy+KX3KXgD743HPJ/LqA=;
        b=s3YgndjRfuWDQl5lbyj8piEjf4kZAh4wkTTvKeAD+i3vEi6+H0xl8g+n6nqb3DoSE0
         /93ux1hEfdNOdCDYx3msW20faIz0E8ilkBt4hW65otr1y5r3V1o80z0VIFnOviV1V7Zy
         fA3wKhkpHiuIKwtvt6CajOYIbqZkcVQ7HyTWU5rag4D2jdNLOrNBezlC/mM+msToFEoU
         GWxdi79uEegAWJohRv9TzrogYkRbV71db/ZZZcGjV2ROsspS/l2ZmZcfwFdtzo/f0ouY
         Ynrf2y0IvSiqnScvw4Xe2w2KsN2egilDPd8nUTppYS6IOSaZCMAsC1yg0xBFxQuONWz6
         ZYXg==
X-Forwarded-Encrypted: i=1; AL+hErFHeVVADxZlG+s6n5uu5uEus+4njo1uURZ2cIScRjYPrItH9MsZ0+CDcubb/UW/khgHP4BMTVSaCMLUxhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEbKndTONDXZesfDlHFpUm46HIAoeNH/XLB1bjumN/vE0cEv8q
	0Qi82ZCv9kng88cERrYw7Az3QjB9gF2y4Kon+Dq8ci76bTD3p1JmZzIw23tHtEwCs3qTj4kde3S
	G9OWvRTM=
X-Gm-Gg: AZFdTZcli/9QSP3LzjVmbXnF1Zl52k6LXFTCNB248BvWYk4S3r0S0aZeu/H/As/gAVK
	aSsBAzllGqI8JcKOgb3caqqjLHpfw6qsbVaiq7JUfMI0tJB1n2i1IeEZ3b1hJlOQazs2Wtz2RIy
	CX5g5na2qnth4ZqcJ0VXquLlJ6WuvEbqwLmTeyp0f7l3mqGR+4psMvEvo1deWDo/1r/9mLs7SFi
	oWRoBJLpUu7m11C5CVZwTabJFICJeQcN67l1eLaBPouBoSdKllVXeJs5Jfz5G/mlR8XBsyT3bL2
	vNhhLCDj0APsn7npnx2DqdvLbX+LI9QuqHyDMzQiUEM/iTNZW97bYGsMv8mFLFGrEfy96893ZwY
	LYunTmDHng+jYrUrx3++v6wj3aByX82nliQa+t75E5u+gh3v16aezNc+5JUmdQueCVc6DAahTjh
	NaIqGFPT0XdBgCryPHUKSRn6QeDlPGup7MsCxYXvgRUfhM3AOs/jL80LtBYyE8Wk8OSNNtGC9Fy
	TO70vQAkhnJIFZZCZg5rLyxCDqf4rmx6gEJv9K97NhcFK3g0KFOyuDuwhqVtxSclj0NVecQHiSn
	l6VxPfyc4Q9lrIwWS56DkH2iSgcT0x2ZGIrVW2kTGhYferYFy5ZJK6AQ3Q0tsMhQY6rHjGz8BFU
	o9Mj3kW2xspqb3Ki6+7vnuTlj
X-Received: by 2002:a17:907:7904:b0:c52:590f:5919 with SMTP id a640c23a62f3a-c59ea803c29mr422213866b.13.1798042146145;
        Wed, 23 Dec 2026 08:09:06 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a77407asm345969066b.87.2026.12.23.08.09.05
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:09:05 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso2563580a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:09:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFg/DTNVp1UA7eeqsFlgXFwzRxjfFK/I1MsSyNK3TRCFcep/0ls3BRS/xlazajcSYENxbAaaMbfg6S/uTg=@vger.kernel.org
X-Received: by 2002:a05:6402:2811:b0:6d4:55ba:6443 with SMTP id
 4fb4d7f45d1cf-6d455ba6786mr1869809a12.20.1798042145602; Wed, 23 Dec 2026
 08:09:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219165855.4e4afaee@foz.lan> <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
 <20261223071809.3cbfaed4@foz.lan> <4d7fa59c03c5464894f3134bda970210@ite.com.tw>
In-Reply-To: <4d7fa59c03c5464894f3134bda970210@ite.com.tw>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 08:08:48 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh2aqTOM2CECreZxhD7JH_Yr=QJyZcndiH1ZE59-4T33g@mail.gmail.com>
X-Gm-Features: Aa3M54ppuqTSA0LZD2uDGe4vqe2KdGEW_teY6aGo64W9yD4p-Xs38ZT5PRhHClM
Message-ID: <CAHk-=wh2aqTOM2CECreZxhD7JH_Yr=QJyZcndiH1ZE59-4T33g@mail.gmail.com>
Subject: Re: [GIT PULL for v7.5] media updates
To: Hermes.Wu@ite.com.tw
Cc: mchehab+huawei@kernel.org, gregkh@linuxfoundation.org, 
	akpm@linux-foundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, hverkuil+cisco@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 23:18, <Hermes.Wu@ite.com.tw> wrote:
>
> The driver was introduced in v7.4, and I'm not aware of any application
> using these controls. So I don't think a compatibility mapping is needed.

Good. Let's just keep this in mind in case somebody complains. Thanks,

           Linus
