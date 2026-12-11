Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948498;
	b=GrGCq/OY1mrx2EIjfMgbzPq8W0wv8zK8mPiawcG6i2OS2vsNCxyFoVIn9n9E5t/O4Cr/
	 70IrvUZ1ZF0FmRB+FWKzZaqx+R5yFwx8xplGu7q/OeyYaw1u+chUrMvflR69dWQRQCgH3
	 II6uRnnwRi+zmdp4U9JU72pBTJEMuRmvGrhiJ23ZgmC67N5WUrEFuWbSRQyJVBxn/7lXc
	 QMdu+P3chzPiGIzC/Up/wYcTXkdAiv/DkhHD82+fnwru287S24FWJ9lylq9iS+D3K6MAj
	 Ka4sKFJghf+fcVbzuljJa1NvwHOcCr90CeiSJ7OKYqV24xyx5XzHz7Z4Z/RFf8O9vdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
	b=IsxRKIUf5+GlTRdEFynNB0SBeG4Sxnnv2N/vRV/T1Yrr90FcV+mtvPJYh7ydTFApWpRL
	 uQsZzLQ1YJ1RyDiApdnR5E96cZrbJ/AHkfxqJYVgY+cMQvvsJPZOcsRo7V/gim7rHL4ec
	 JDSozdHN0X4EGh1XzPeh8e+3hvF3dSV3reV7tXPmlFvLKSS/+H0nqqIeo+KdusbYm2dG2
	 qloVAqr7dc7k5K0i4FtVG5tY20YKou42m3ZtpuAmIV/Fq5NxO5LqztrXpilXqg2fRrP58
	 xlKF7NIIBrt7yMEYIEIqokoI2sJ9eqJ1GnFSdRlrZYKMB+4wdy1d+0JVkCvYo+JElkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CsG+ixPN;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B082C606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B082C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CsG+ixPN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2079895ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948497; x=1797553297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=CsG+ixPNpFBqhZvJirN8P+5bt89p86xw+XtGEPy4Pf4cfuXslmwL4glDudmQWun7TY
         f7Zw1xlfOUQDf8ElD//2n65fO7KIMMbIILSV6HgosY1t5iEi5HeHfF0xOwkNxOQwsUsa
         FvDRZQot2a7oYjvzuYyN2iMvIz2p9tIvuUytdg0M2lYIy9z/NdPtTtsEjsDFa0JnufYk
         Db68rFXudZVcdkTMku6Hbno8Vj02qCR1ZZGJUEwd0OqZ8LtzCJ3hsIeJQ0jsByuY83s0
         k87ojpu8+2FIyAW0lyTgJubl/C6Ft6tC9ruy0tVkK9SVB80XntD4cqAClmADJ88IZbHQ
         6A5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948497; x=1797553297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=QHwochuGBJi5W4uJC6DmKKumKdVVS7wq4ubvuQ3b+9LbuRQ9UTPQgTEGpdggrC6PPh
         tNRAfAcfpld28a3ITfcYlPB+w8Rlqkulvip0eJkPATGFiZN5LNkLVemBxCU/sAC8J+qk
         oR2vhDHGJJtp2sOWkQbuTbn9P/OfhyyLm+LKulgIBWryhZ28exv5TJxrb0mnRZjtHvpC
         ZpQn961kcUIapf0AkkW9we03w9VWx9sWFaGwUSv4Onxk7Vc++H66Sk82t+yob69KfuVa
         siQ5p6oyWsiU+bd1CUcsLc9HDZS2Jxx7of0n0nD4wFU0BxZj9bn1Ce4AWzVlGmQlQhzh
         ZhZg==
X-Forwarded-Encrypted: i=1; AL+hErG/y83RQa96K2CTUWu2IIxUi3p0D1UvirzGdj8RySF1FnYaamEO3xl5GdJLDQ8zC/wv03FvxJoDG69aUVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe6GPs3f0IUp49IvvsYgN7N7AyzLxd08jz5KPEqs+/wW6zWpAd
	OU1oGRWdimfaXtx3aWKzFBsXAwntQpDvOzftxEi9XZG6uRY021NyVJKsfWjnD4gx3jg=
X-Gm-Gg: AZFdTZfJbebQLLMJ2RbPHdT1XYUpzdvodXj7jO5Vqvg6yYUB8ehrZ0GjtvCSa7GqYHj
	+52fpeL1i29vQl0mNqgPuyZpNaQxmQONAXwp33G5GTzAycEIkwV0Umxa2Emg/nUoNdrcLYBOWs1
	97LbAio28MZhspC/Ki2aj6FOY5C4n2NjPiBU4tT1h3wS6X1ajQBrVfYsyulW+/0+GU3sOz+205B
	rpF9ZS3ZlY3JhUlvsRnY9FyXBYTyxZ7DVCULAlkJMPLWiQx7y3Tx98KqEdPBKeV4rD1QSnwXflI
	ZKoSMlx3c2gDc/AY0yZiOyXhtWECgMroHsKL1B4WBKI5pYa4yzvT/e/C0cZhhZSBXV3NRLMuIgi
	4ViJmVkrjARuH/HXa+xrQKeGB1fJmukPnWLNdtcN1ToKH50QQnKeT6Rgalkf5rXcvcokm7d8NTP
	1iFgch2hOdmL1PMUn8bVh88GVCY/oFttR+IPR8Dibz5HIYUAA6NweQHr4VMWYrvMDd5szjFUJn4
	qfFb2wx3QwcHP5Zc8mf6CEb7PQNxP0ILhDNejTZ2J2wwmNzntQdzPOtWap6h06rPUQFFUoxPiCv
	FED5gQv28LmgoX1BswPMqoH8qZg3ZZH4cJ/14fZURu0Gv7nPZsBvypeBWKONvi+4GBwhE0+Kp5J
	WpE6gETF2m31AWA==
X-Received: by 2002:a17:90b:4c0a:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8ba1c6724mr694945a91.3.1796948496844;
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d04d7sm3523245ad.7.2026.12.10.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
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
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Fri, 11 Dec 2026 00:21:35 +0000
Message-ID: <20261211002135.154006-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlSj8mIi4w2cTBb@mail.minyard.net>
References: <axlSj8mIi4w2cTBb@mail.minyard.net>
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

On Wed, Dec 09, 2026 at 07:07:27AM -0600, Corey Minyard wrote:
> > +			pr_err("channel=%u with too large data : %zu\n",
> > +			       channel, data_len);
>
> This should probably be rate limited.

Will switch that to pr_err_ratelimited() in v2.
