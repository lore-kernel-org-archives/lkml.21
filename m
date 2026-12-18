Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593178;
	b=JanGdJQJgrbaDMW5Iby1BtvEer5R+udLJzkFdoCHxqzjx6n17xmG351DQGl+RF2Uap9t
	 UsomNplQoJOdtgRWMwgWq5fAgqmc7N2pr5kNg7Z3Q3qCyWGMe2lFD+E1jIo1khIqg8AU+
	 SOvhfT7EKiAZ7QmRKep1zh6U+zB7bXWqw2LUS9gYm8IaRuTa3kcqhljF2YM0pAIlsJ8xh
	 +sRCjgppEwu+7yAdmrM5WtcGEDeAtfun2SG69R0u+nV0MXekSBe0G++OFDDucj7cY0lpz
	 /hTdE50jeH0v1vg6KCGfiheWhE5G6DeWq92yYern0jZSC6We+KoO2nT4KRQlWGXYIiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
	b=xu1+rwT3Q1ycN+OXdWnqkyB7/U/iXHPMUjHSohyxmgWMs1xCGGuz9FETusTRCOtfSduc
	 TDK/dUmDYfZbDdjXwY8IlnIq6+Do7aXG974fFltEp6wUBkb1M6tafGg4iOlxfLlWezyL/
	 6Hws4jiVZyBYaze+BDWyJZEFxKdW141ob1i3v1tGPPiRh7SFrZwutiS3Q2K3bVME0yhBo
	 qiQ4umn1dQ85SFonYmaMpqFsNZ4RIYto1YAfmV+pYhr46q2S56Zl2rgATML9h6yn1UN3p
	 F/WcCa4KkQ1CQKEA+MrsaQVPuM5m385M7sx02lJPXKQOOA3EiUWAPq/u3D+ERDPU4OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNHeAiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA0F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA0F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNHeAiF
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so589555b6e.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593177; cv=none;
        d=google.com; s=arc-20260327;
        b=XN3l9FqmcMeZ2qLcIVNuWCUNv1UPTVfpKHxc4MJQ5eZHEYEo7l0GQ1m8DxqffJ1lqC
         YloqdqM0soSAvd6WfoF5g6SOS6k+RJau1e/nvFYn94IRpWMAqfAF5mPxuUZe6oG2kAzp
         PXILyp13dYmoXCYsDwWM5i4ludwICT3IzSn7rLbaZffiXm0pFr7I+GVmAeIPAdG7bH0F
         l6UN+8mBqqMLfZxkcj9ua58I4dbGHF4xhu44ZDpK2s4vgWKrOnsv5ZH/crT7A7olhhQV
         riiO1glexb0VHnGbeUZxYSPx3LDrhSYSTMWsprq0cZgtwFb4r+K8gnIWKG++zyBKDs/9
         4lOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        fh=7dpDCrj0snKwqfRUd+MOSTAq1KvKUKgZRmRXT4WOI7s=;
        b=QSg4nCpnJvCUcx+9T9PH+nQBv7sKwVP+1H+gtoKbaGqERp6YvnLSgpvgBU6rYDpDdX
         DOps61VCTK83p956S/DSssQhNzyIpOSN+K5BOmwFAMC8G3Nh3wXw/V5N4xJ2tYlq2xQy
         P5mQR6+AIVI3I/YAGMEadYk14RNTO0pwtZM0kkI8cvIzUbaOdpaVzafc15Z5EKLIMHfB
         dbnMp038+R3C8mI3kw/VqJmNIK4Fn4I3K8vm25nOwhap5RS/NjPY2CNzqf/gk37f1Ovx
         4t1j6JXYpOMdw/XVVWchIXZGJZstzH1cIJFMsLxKOpEC2fIpGsMzeNj38U7AYHuS734V
         eiag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593177; x=1798197977; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=FoNHeAiFNMhL0kak2ja/2kktffSZjE3+sbCOtMIicXas/5Kn8bCzasRMHMsV4vRowz
         Xdmr+awpB/jzspK/5hziSdfcxKUx6xTJ1EMEE7CgOmJrBcZuDpXTvzPT5xkS0YnYULyq
         uVXG6b8vD7M8VXud9eJy39XColZEZSmLfiECzinHYXUpS/ouLRrcAQt2vQjAje1uWXvn
         LVYsXeX1nYkF7c91uWvs8BDhDiaV4gUbxf+vXX5sNGej9cmPw2TdEflmh9hMO1UEeaBL
         zCytCCieQR4qjtn6vhaZqC4j5ExwrzI05F3mzVSzbhAtIKeDJsdsUaYTQkq+5uusmwzu
         OpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593177; x=1798197977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=W0/4Mrj0aRV9yf0P2LQ7uaBeVoHsHUqZccAbpaLs16bZyX82dWe2txCT1hJFLyF0uS
         MvN2Y2NhY3ICr/YrrIkVW1Ear0U+7Yc9H26kH4huphqPAs0nMEy7ufmXGi5/ncyJyrWY
         tLM+NBUDk48Omvxa9Jt2e+KT8gFv0xWQx9tRnRNrBc539T2sNhkikRkFrAOXVVbj9h19
         ie/1f/50dvd3kHNQSSzuz8633nHAmHasrzOGjmy//bKd9LJg3IKLL9lYLcYmU1OF2SyR
         fL5d5cMFKtqzlH0504G8DLdf1rqVLXLLBPshrXKsslK2kdNTS6zC6BwyJDLhsQBt0UXl
         zTGA==
X-Forwarded-Encrypted: i=1; AL+hErENcx57AWqYMCXWg7JXSmdq6oeo8FYIb6iSsmo6cIdKmbgj4UMqQLyUa4Q/ythMGj45RZgDI2jjWVVIbBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH35lksgoorNvjwn7Avo9V1Bs3FZ5V40YwTzvkOv+63xekJ9Cai
	U7xHerrGIa6+mBH24CEwYySSc6AmT7Cn0mh71wEC+veYXa3gqb9/eMd48EEull89vsdW11wVQbg
	Auh57zzHc+8TUJdSFe6t2c37AfjrCpxg=
X-Gm-Gg: AZFdTZfh7vYsT/9gqZA6uj4kRnYidT/qTzmiChboUqzeWkKdr3jd+3bfMYiK8bZ0YVf
	drkQ1TUHsVZ7WPD+4Z+NvVoDbapZmqe9HZRe+gVTXbsiIrh0UvSUmZIFPHkDbEyN4kLa4rk1poz
	yCP00/7iAe3BCvsXN4smdPzJTLrSbml3VMLOm/iYitFQ/3ZXwcnSdef9fF1OXFpBgN0ESjONLnc
	d6HOhKygbzCaj9WutFG+GLfcv8XqhkVAP/0L2thLt9vcSlcLulmzN2O5suuWZThWbt0tEU/Mmtl
	eU2Ayb1EDUub7by0GDPGlfhLXcCutBisND5abqeUd36t3vKVXqx8vpwCWSw41NvbLA5+NaoFjAE
	5pZRWPeqBmT5tmaXrIEaTgLa6wUI5i+RmvjeU+w+svSoxAEUpjakkezRMH7widLi4lDPS2E2yON
	uRSQaQnG6RN7Yo3yTM49gBnp/dXhRFvzWKn8+dnhv5RiOwg3Sto76LSBV795QOdrrCP/+s/fny
X-Received: by 2002:a05:6808:2388:b0:53b:87e5:8c95 with SMTP id
 5614622812f47-583c05caf74mr1356640b6e.37.1797593177294; Fri, 18 Dec 2026
 03:26:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:26:06 -0800
X-Gm-Features: Aa3M54qnNCDzzyD9H8Yi_eurV05N-dCthFAWzw60Nh16sIi52o1JDev8j2d5iTs
Message-ID: <CAGEkeHcrskQrb9hcZdggMoWBTwz0sXnN+i8ScnAVtUN2qLDXfw@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
to next-20261217.

Could this be picked up?

Thanks,
Hungyu
