Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948496;
	b=aYM6l4K5j07OcLms7+XBF7rIlaCgs0VX/pOs71vzPtqtdgvoeoGL2eNtZW84P9hlfItD
	 O+kUDtKYSzCqf0wTmQr7SjsaTGzwttxvbdDTJxLPMMrwZ1CpsgBJVJJUR2uXIHMN+Gm4y
	 Mg6dm15bRzsJrL4G7tXsHmnN2ZLDoEeXg0GE9uB1PVlxymEh54+WTrqxp9S1j8OYo3uTL
	 nl1X5C7/ShVMmfQVdF2FO4aQpWSFHg8nDjMgnFNCqnk7L3i2lJSdVQ4CUE3CC4mE2A/1r
	 S9Utcz+GJRj7OJHisov2t4ehgDgHRhUbvCLRi2YjkqIADwDMeLzgZGiUibM+1Ux0gvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
	b=L/60r4K+y+nBIgW7kZ24YiiDHVjumIfC6NoglGe9GLSqumqH71om9ALVxtm+YFKiXsjD
	 wrFzOuQ2W/tIJP8OwTe7IxadYXV+Qe7tmAlCZynMs8fv+Y7LMs1fvyRbNl+t3ibnKSUD9
	 HKWqxukTqI+CDoGVIUYK21kbrqFE3h6dolj/veuDLfwiAKW+XD+aC5ad+uk0W/nIPnA50
	 nwCR4iYGBZr/kd2MRq/3BqUoShK2lwOx3L/CBXBIPJ1DynTwsEjSNB7V+bxXqk7oISv8l
	 Ydoqf8xG19Uh3ssoW/qG5r1AHGHNdWgcJXYjunWs6x0VatURn/Tt2HllPosZipiljxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Go+L8LT6;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5201606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5201606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Go+L8LT6
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so106818b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948495; x=1797553295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
        b=Go+L8LT6tIIHLI1MwmBmOuEUakea3aVipGaNcfMJCBuUTEcIZkj/166sl3QkyU6hai
         3hjR+jS83Hpnx7Ae008IFDOdHSg/s48nJhhIitkznDh3FPcEM+n9+yaQrFChxaiol2B/
         wMzqvHt8pfLmYJHAX+NgXoF/jQiWaxZah3l+thoD40+vQDhO+lnbwrtne0fhK+XTXJ0F
         f84oBHddt7yFWxe3kgAiexm7vynhpofjdE0u4hd6qjfbI3tDf3apL2Ct81XeAgWd47BL
         tXWgc5L4YQxIvV/9N+1vxeG0eoCye7uB9ejSuqlmU9E+0fOFzNM0/mHXJYkzDajl+8dh
         x60w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948495; x=1797553295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
        b=QKYN1uwOL0EC4R8DcWF0YuS0M1GpW/qV6bqsfdEzGWZ8kN/omvaH9Hj+7isWkACCvD
         LxISzfiAAM9Tk7JqvZoAHI7XZIpy8rkOHn+X1LDeoUuX1L/A9f+ygGxoc25tn2t49Flc
         y1Eq5DxLscVr8b8+EresYQ4d1CqOgPKqFGJeBeyR6UqXKATkaDdYdKIw0lYeYinU2kTi
         ZuWOiFAtXIwbJ/1iMhrtmDDgTzE3Lz/D86W3j4hZ9KOJjZs+KABTNmNPyH+VIBiqGtnb
         HQLcDtbRw1gXZsgJo0ECwCO4oCvweovcOotPkLwKibx9QpOtHB65Y+wFDG6TCYfsn6HM
         daXg==
X-Forwarded-Encrypted: i=1; AL+hErG7K0OHQT7rE9Tj8/Cy3uBES8Pgd5/DayiTVo6/H4EhmsT3NMbaupI6IGSMQOG2E3aYIOG8OtS9wKUkrKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsQFfh/ue8X0PpDNzK8OB6RNYOFLN/T2Tm2JFnDZKvaZY3MGSs
	czRkGCh19A+i/go7FldFRRNUD7nHoRsrhwbn1VgKs4ViGWcbYvL+s3wkcOfK5gRfdL9Q7OgOg0n
	qwn9opkY=
X-Gm-Gg: AZFdTZdkeG9Tqxm+UiugPskcQ7gOEih2o/o9fldJHJFijyDM7VMoiSQGZhNOKfOI2XX
	VnS6YsXGBX5wchBbSGQBcAv9mlgGeHS3DuNGuMttGguhEz1zbH0ovQmfMU6XpbL6M3kNrci75ng
	yxp879khjOWkEC5yy8FH9ouM8tkPboFHuqX1aGRL5lnpyEjlq2ppkL9VkM6pSyE3MVKjaFYkazV
	YXea8QNmm4X2aIgprb0fGL4IkoWtT3xSNYHeXFVeoykA1RA0fGXPoqYYbWx2dnFuRV3XbNwzYvA
	T88HPZ8inYICToFps3hF1QPwrZog1bwlSE0fjyPDKrRYbhq54q94yFle0VEpxBJbgnq2LBzLe4T
	M6nKqML+1z4FXqSCjAXxFX76TXM4VDxMZYC8DQmNT7sKagNNjYSGIIzZL6mjtVY4ZFsW3c5R8ca
	D94bXR9TgZf5pVgOpyTfYuQzy5RhtzgUe80zCAJy16t15cYfnvN6qQ6eHfdltiqytmmRacxTXuh
	wiAQ2/slZwX6OXPq0vLcv192xnFmw7HFQof9AvpUDWQcXMbMJ6PNC1CCZ6+m4Y1jzrdBFS59GrG
	bh2tSe4UhsAsqQl/ko3VK8eKeRISX3kxcAHo9nXMM/TrGagnz5TsrbRtIE10WhIzZHYciphGKFc
	W5CooN7OSFqPyng==
X-Received: by 2002:a05:6a00:b44:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8e7c77cdfc6mr1142008b3a.25.1796948494875;
        Thu, 10 Dec 2026 16:21:34 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781bbsm365007b3a.29.2026.12.10.16.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Fri, 11 Dec 2026 00:21:32 +0000
Message-ID: <20261211002132.153845-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlP2-sQbThun6WQ@mail.minyard.net>
References: <axlP2-sQbThun6WQ@mail.minyard.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 06:55:55AM -0600, Corey Minyard wrote:
> > +		npcm7xx_kcs_hw_quiesce(priv);
> > +		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
>
> devm allocated resources are automatically freed if probe fails or on
> remove.  So this isn't strictly necessary.

Right, I'll drop this in v2.
