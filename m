Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955805;
	b=APo5kpx0BM4W0SSK5VyKbV5AOC3sQ9r0UK3HObv3x/LlBvLbid1Ry+JQBXQE7AYyeSCm
	 O2vW520JGRYtzpp/KZzpJfDFSWpUYLPBX09ZOPwDcDY4OGR560Ce3vmx0Js9ZUIQtgiY3
	 uvCWjvXxOCeEAVvFEb9FOk4RPZ8x5O+V79Io8f+pfr2ISLacRj6FomhTB1gxmz5lPOPg0
	 po+5N/yA6LMka27dXger+anGytHfpkRiziIGpCaYjsbtLNRnp8HxBulFxD8rILTbofnMB
	 XgJX9nXaeAjL5ry1dRhUuUxGiqODoAXmXOxW8YFSh8Ka/4hpC61fqziGQj5kOTNxb4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
	b=zRFuAl5oTE892qOGBiGvPkpCDbbJhqqVqxMd1MiNPJ8TazfIoSODRoUWhYiZpm2FEeTt
	 FgO3bC1T0FCfcLlBh6IFeMsfrdwBIqwoyPYsgpoI/KB+LegiVqNs+7qZ9wGyTAHQh0qoE
	 6CaCSXlb3BwzjefR0fRcGZYAEz/ePPfny07IM/Ioc+tKR5JEtK8zzcNdAikK/Ckxwa/M7
	 qk+GzjRAHApqQUz+8w63I6Ne2QDQ25jEKW2xERNiMA4OO64RO9EZGnzeq9wvOH6FRx8Pr
	 CVR8s6UWRZuC/jWBh9y8HJ2zMk2dOaz1WEBZfVDLVDDdg7Lt3JNJ3OhxCeIT7IGasEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xilkEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.65
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0210C606BEB2
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0210C606BEB2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+xilkEF
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-51c286c19c3so78636fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:10:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955804; cv=none;
        d=google.com; s=arc-20260327;
        b=V4O/siyOcyA9VBRzN2LP2NDjlqoGPJ+tp5pYUUHznPtAo1a/K1/dLiYKTgLl5t5kT/
         NhMr3QX6f0qWyX+fXLYtt6tdgylfsG1ZNIcP9b/0SHdTAEafu7g9XdFnGVt8q59wa4my
         8N6qhirla7SeGmcEEMFcjMd67xxNzTGdlnswmgFzu0RApXp9yQg3g7lJ/5Q+gOS+g8Fu
         2FfEe0Fx69NVL07DX+jM77xabTo/Kf0UjpceEwkD0ip00KPKvsuWEj+Pb5Km2L4Ouh78
         aiFdlI0LYTPFu7QFljKaSM/dip50Rmcd0VqI8tCm756EL6Ai8nzqYd5M5hUGoIyak2hH
         Lmmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        fh=lk0kEPykhvLb85eS/Jmu25HZEuhuqPx+j33MD3KfXcA=;
        b=YAf8oGEe/FXFFVDq6BGln6LKJ/gj9BFcOZ7j1sCFzbwLqxhsmg11OWGmFz6DOG2ykp
         9kWHepi8OEF/czLAwrr41EUqPKvot6qJpEoTqmS+1gF9v89F8Zu9sKXMWIlaninlhwbm
         q6JsoM3SvoHG5G3byPspVe2wON1eXT8PdFRcLvFbCwxT4MruS65+I3fdHEUp6ss120jS
         6bmqRgYHGFWTNGjEtdlBrwa1wz8C7f+yWBtIDlSaeDzUs6bER1jy8ENJKB424wgxFjnQ
         5qRU16zX/H37kFXA4pB1QT7UowY5zFO9XZmzaLGdATBFNgb3gOanAXWiEyyS8+cIWNzY
         DCMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955804; x=1798560604; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=x+xilkEFxufWF+tFINlgNElDehCfEV4vmnlyoF7DenIqGazS3ZgF5C5D2YXTur8Y3W
         HxHLWMhgE2O9SUF1AEjRAEaCR9DPiIyJKR9tL32FmSovcQ+ShSlbBFWR93Z2gh8DK45z
         vJdandu7kley8B7Yd1Awb2wYRo+rHGCHMFBUMCAY46ndIEP9WKbklRLW146ZCMTW4nY/
         ZW1EWqzdZcMh2LxYbYkVxvVvnxOhbhDmJA0VDsd1fsdINIDxPdTt8nsrtPohk8n859MT
         tQ3f4BdgjPPUsz8t7B9Lv0pXNG4hMPCK8rLPg1ASFssWkm9EbhLbyq8xCeXNDkZxTBcU
         j7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955804; x=1798560604;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kLc7VhILmyGzrMUP3ZOQVM8ikfAZsyM1L4PXLzya3f4=;
        b=cPRke+zoeglXaLmDo3TAVWRZyq9eAnBVStKINtnT7Rvwt2Dz7x0yhyDz3E3NPXNVNm
         6MGMO5nkGIvqaELdc7ey/wpbJvN3gykd+5wWvvnjjsAHigO4JvPtem2vpcTzqAxWeKkL
         /oIaApzJ4JxMCjPZ6onPseCgib1QfG8F4BTOz8aTCj3S+IQ2iKzxSrgBJR76PKs7lwQ3
         z1mMJDpqkO9pUFDrm8JJETSlYNNxs0dQ03SF2sFbqJUt6iUDtmswuU5SFyHUtQybjgOw
         ah9dj22VItM/tJqQT9VLaXkuJdRGY4kqcTLoCgtIuz0WtmCSE4ZRSa6XhyliKS6lFiyy
         3GuQ==
X-Forwarded-Encrypted: i=1; AL+hErGkpQi5DXEWQrf4ibsN7k1Is8PHmobeawErFKtQY3Bk/TDvzDQ44WXB+wGE07RKJhi5AoGIK0baQ4EZkY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ixugMhGJ3EHu9sOS3mFikYNOM9AncgC1op6NS4D0145daOZv
	upnJVhHqu9pulnkylcwcEnMDPPrlGqdpKHEESJkOVJedGl3dj43z5GxNID1ma20CFmCskMqIiBD
	GZLjZO7F9ZrY/fLVurHSnAgO2nQdVrWo=
X-Gm-Gg: AZFdTZdKbbqBO75GjywYoCdEYFVyWbWK2x7ZzAWz8WU0d285hUjpRMx/lCSC6uvE+Vb
	lCyOyT0ufUNnLBnhXuVDgTzMg354ogqp4Ug2ffoxOj9vGlXFpb0cp0QXNYD8O5vHP1PXA+Wum3Q
	RQl/9ER1lFawGC+sOxXn/JmwbXRuJuwlweFje1G9ZqGtuVC3zbp7BTYbRne5sIYNtPebCrMqvzS
	KwsppBWEzxjBVrIO39vki3lN0nOrYoU3WHL4x+fMzws99fJPlhZVPNYQIf2GViUubxc3owbh4zz
	LO1+jJjISpNxyJWCy+Rl1Mfkukx3MvzlrP4gerW4p0/yIgRIar0cIWWssAhxR5CYgn9RM5qzErR
	8NsNiOhh2/jGS7r8783YvgQFU+jibo2LLPIPM54Po0TReY7pSpinJTVDfcg==
X-Received: by 2002:a05:6870:ed8e:b0:42c:49c7:a499 with SMTP id
 586e51a60fabf-51a72b898fbmr2060063fac.3.1797955804059; Tue, 22 Dec 2026
 08:10:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:03 -0800
In-Reply-To: <20261221-didactic-naughty-bettong-89c3b4@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com> <20261221-didactic-naughty-bettong-89c3b4@quoll>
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
Date: Tue, 22 Dec 2026 08:10:03 -0800
X-Gm-Features: Aa3M54omrsXS-3p1Zst219C81yjVQ192cOrsEVyKCWq8UJ1yNsYshIS6m1NuJwA
Message-ID: <CANiBRxdfM7xzq60Z4=WG46vSdSp-_qtGHmRwgoWp0TxasKRbfA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You are doing here way more than new hardware support.

I bundled three changes to the common driver with the SoC code.
The new power sequence sleeps while signals settle, the additional
clock paths need their own unwind handling, and the internal HSIC
link has no VBUS supply.

I split those changes into separate patches in v4. The locking
change affects the existing PHYs too, so I'm checking their power
paths separately. My held local draft also fixes HOSTOVRCURCTL
ordering relative to PHYSWRSTALL and clock-rate rollback/restore,
but remains on hold because the split doesn't resolve your question
about which clocks belong to the PHY.

Best regards,
Jiang Tianyou
