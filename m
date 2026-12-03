Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326608;
	b=ET6elJZjNPrBJ9fYUcZTtTcl0e3ooNmZkHzTaIeWYMwP5eoSNTOTi9ve9ii2L5j/yrwi
	 QMbz+aM/7vaymf4QOTzJnweZdM+3ZrMy82eQHjBhm2ePDOuRtCjxAte3Dz2jz/megWai5
	 a0A+xCGKtkwDR523F7QfhGiHQyaMy2/wYanlSwKSL57SrNfEwa3qtjCAhpXmVMvPzAo3X
	 HyNx2din3FpQ4z3/+6xdrCE6BgVPQ+KkDZhamaknIeUUsO3/y/1wmSwmC4r1nbmeCWyon
	 sYssDNnrKth2fcj0hJlhBr57Qec1uUsq2XSDMnQLN0i2qVzZqKVlouYMxsQ/1/xhKqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ShKGuKQqO6ogBglLeEd2Yp2eYiG1soB6ULR8U0nVQTk=;
	b=5SRtA4gFgSAGDf8ufuYaYMMbliy0ccSND/SIU8VJLGkr1pC0SVnUyWmVw+I5c9H0i/ud
	 XYRgu1hnLFY/E7r3r/PUYHygHQpbIGY9sbu1r7PPWIGvpeXKmxiWlbvuactHNVtweXzMj
	 rpi2FwDo23fe7CMWzHcEmJIDmq2E9TiiVr1/giqcFd/7lNUbXNIe7tKrMTSDNhw1gpMEJ
	 6NogY+ovGHpxt7vss/+LbUun5NJjwqV8T2d6lc72EfUZ/Dx+nhx616GR18qAEfyyQP3pE
	 M9NHiEHMSCBbN8/WPaGvj1pKgmcrPwrii4GyYbir+Wd/y4MJxh0CjLobRsRrFfO6CcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YetN1Uks;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35345606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35345606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YetN1Uks
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb606491faso716465e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326606; x=1796931406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ShKGuKQqO6ogBglLeEd2Yp2eYiG1soB6ULR8U0nVQTk=;
        b=YetN1UksxelgaCdVSUilknonW/40oXdf8ZMHRVpgx96TN7NdSw1TulVkZgOhj4r6UV
         OH0Vhr/Tv6R07pSfOUfhsJchglTQJ5JAgt1LblJSlJ/R2WP11V43PXTKDquuSxP2sPLu
         5IyI2PW4X65KfuYmNwfpt3a9eV0i+1lW+0aHMc4Q3bzafoVXqeOojhm0NvSntKn/x6/w
         9D5/FvyP8OuDpvOM5NVpyLL21IT2MReYA7pNtxx+Kw0EfRISa5p4NAZYdrfzVYqKnVpv
         Y2xxgKx81glOKKxDm2ap9IrFPSoGpTurGLwuGexnCbQ+e2klm1RSt/kfIJzDNV3JD6ks
         1r9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326606; x=1796931406;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ShKGuKQqO6ogBglLeEd2Yp2eYiG1soB6ULR8U0nVQTk=;
        b=r3gOA1hyFSTiJBp7CmdIaj71bg4jsj6hKCejc6QrFHnpI0mz5YEqeyOAFe6eV6jDYo
         1wK6gtBAhvBuzQB6DzrKL7suawexOlVHzCWCC6N+IMOnn/GHeKlcjr3PCfcWy9Avm/m9
         3Tpgj+O91LChNe4JVpmreVj0ROUmfI2aF6lb3FLH6kvUREiaEJ2enejoyxlAOfAbEVwo
         m/tYJ4ig8v88vc+FYcyYKEKS2hAZqLKaV7MddHVziQfT7gXzplEY2BAZDiYgZslbv96N
         DkOUMt+eC67QDMrHfIDENsotH3g0svLE8kFvaUvS+NXbTxmQnXADvihSkuZ6PGP5rBjl
         s1WA==
X-Forwarded-Encrypted: i=1; AL+hErEnCAGa2Wx/8dYC0U8O5T9tzOm84ydLNauS8TIRi+6nBftYpOm9VYlLJXHC1jX1EDOYRWQj1STPlM3bm04=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7vDv/rflEQ52sWokTM73NXznh5TOnyuzSbaNn11sEMVQhhD8w
	TIDRQ9iTVocprSUvPrw4GYqvR2ICF6IOA52ZkEWYESx5wvXU9+nmsPtbCukN1FUqF7yyB6wCVKz
	Y8vTF
X-Gm-Gg: AZFdTZcDyKtIUFXExgWi6EZHzgrkDcGk3TdA5sZdzIf2DJI1G1KS2p5kYo5CCtjI5/w
	DD20t2Cn/r2Ig0IWQ9afk9xrKB2cPL9Z9GpMBC3HCjfv5w7+LH5BRCKqWeIUrWPsDVtK+sdtWFT
	PrdGvUMnsIZP9EsOW0iLFrPR5fRJYB+6fBAvpXhxyv00MOskKl+q21fNlRYloSj5CSG6a5Crz6l
	uNfJP4Z0bdp3wYQST51V3SNS5u8ISIaFeYreX1C+IXWHemLl0Tx0POBT6zXfYjrDlI4Ud6heBBh
	ybWcbnJqlj2O+P/qr63AY8R8fUGosCRFAnHY4bjvaC7OPkvSRVShxWI6LvlorjInu7iLA6zlT76
	vyYtLBPsFZEFMMfEluAfUDj6GzRvloMmm3Yp1bPBIBJlamVpV+2IQjjHrq0omQgFALl9XoREC1V
	ez04i9KRm7YuVZY+AD25aIdpsmaRu4svQwrzOdTdzF0cc9QzBD+nIyVzTzK5d/3Z+waqCcg8V5e
	MIx0eJs4UhpntrmZFUutV0BxBRIvZH/BJCuAeh9j1WWhBp38KtdKtik9j3vQ2+3aCx8Bhf6eby3
	f4ZqWxIAI46Gs8FLhyN93ZzXhRoAHfZKS0p922x+I33W00L+xA==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bb8881c5bdmr890600465e9.20.1796326606421;
        Thu, 03 Dec 2026 11:36:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261102140524.1544755-1-zhengxingda@iscas.ac.cn>
References: <20261102140524.1544755-1-zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/panel: ilitek-ili9881c: add Mingjun
 MJ070BI30IA2
Message-Id: <179632660581.1541542.3362741527145655634.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:45 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 02 Nov 2026 22:05:24 +0800, Icenowy Zheng wrote:
> Mingjun MJ070BI30IA2 is a 7" MIPI DSI LCD panel used by Lichee Console
> 4A, with a initialization sequence matching the pattern of Ilitek
> ILI9881C driver chip.
> 
> Add it to the driver for ILI9881C-based panels.
> 
> As the sequence provided by Sipeed is captured with a logic analyzer,
> some values are obviously wrong and I patched them with other panels'
> sequence as reference. This fixes a weird problem that the liquid
> crystal gets DC polarized when the panel enters sleep mode, and I am
> grateful to Sashiko for pointing this out.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/1] drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/86808ff9b455051f8f9d1191a0ef6ca12ebfb4d2

-- 
Neil

