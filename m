Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175629;
	b=1T9gKofy79RxHWa/4ZotzoeDd/ZJYpsFjHUOCgroqiddcxEKXMRFBpspibbhqu7tfPng
	 oEaGane+Jrj4OJAiQvkBP0QSU0bksscgK9r+f/8t/0/uwzQFrAb2Mg0gSdhkwD41KE/vV
	 VQfOrJ2NPWw1dkIo2Y3v+5/oxlRJz5Ks2YlsfNi5NxqSFe80dG+Re5YwVvtDYlmB3cxbn
	 D5q2jJLlM58M4ELmUtUjPaTHOJPMF3z6HaHV/aD6/cn1OsqouqENcwOA1LXb5MLh5xT85
	 3E7lhAxYj4qlpZIIZ4lCZ2lKl2VSjGmfm1rCiA5p9bhSpb9GQb8AT66joN3Nz0sRB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
	b=QZg6nRxD7jgMaU+8t8BIjuLWIrx0qZFR2Pu4ALXMRV5486qI7s6Op1f51Y/TeaNjmrR9
	 jXiH6UF5fai1p6DkiSQDcCUaGMokJ3gb/6v+X3tEkMB0WkoLeeOniApCHFPIMOGyP8UVy
	 /CDQE/521IXqSZwUG7Hy+6Db49qGl0VccLAAzIQNddQxJ+6VlmHMFBzxQSFWTgP95QiQg
	 BxpIrBEnC7V4onZGEnQ1g1F+pWSKElIiY+bsJuzo4fXyD2pYR1en7255Y078b7h+AtO/w
	 Q1zp0p2lWVgAWMYZSw1z7mAq0t1Qp9d5Fk6AYv1KibJEMMxEOeBnFPakGkJXQ837F0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSsQ76Mx;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75FC606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75FC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSsQ76Mx
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so3328811a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175628; x=1796780428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=JSsQ76Mxcyp3h400ImdRn6KHt5SfC0TQQ5MAClLQIOfqUzoncGkUGLgr0o8qI6pcDu
         MtrcnUAKlMJG8bAoZcZRriIh2tDeOZIjfGXlVe0v/jxYJxW4oBbEQd+t5IadedAbZYSP
         Wb5nYGY0pjNsBD906HmBwzwO0OdNOmR6B6pQfQGhIkbr3NyMQ6tZ6u5trJDS0ydTsVnM
         GCVvwzYL37VmNtgeJ3kqaKX3Ml7mMqPpkrccAYkr8WTOkqgENMS4WudwIky9OFZTciaU
         3uylc5AAKDmbM2FdSZTgrzjeCW11FzNTUZs8SpGnhp5oX4moVRp1iyyGwMHwySDa6xVc
         p62w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175628; x=1796780428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=UBwZhzEYlhexwDxeY60PKnoLDjdV4KtXMNN0OwTEuhxB791DIJac8D2kyWjvLpEv9z
         TkqPjFXUANape5ZMuJzH/hozB9axCkM7RLafN++R0hGSdms86iDFiszcIQM/e4K2jlOB
         /2Wz7ztDIfa0TcDM1jpKsV2kmQ8DoIkUSapRISeXpGGOQNzqXARpqfQDhU6qtulRQKsC
         gw9W67ZJ39eqQ7p64rH4v6BbYdXT2dvhyAmLO/pD6qdAG//sUKU9IKNBfhbb4dcEVQob
         TfDHiqbTHED2ik68WRDUDszskSdZDJhgmneJt1vGIesiP6v524m50CQFfe/VBN0Iv6VP
         aKJw==
X-Forwarded-Encrypted: i=1; AL+hErFQsI7wGwOUa9s7wJTDKNzu1IrHLhxg6Ev7qZEq2FLwGc5o/JyhpMAZlYa+SLBW6fQCH6ddezMtEZYAmd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z81EbyaP3/1rmUhPU0aE5VYtnZVsG+mYUoXZz7Oarsfly24mFx7
	42zEh7/+MzIL1SZiTikt/FLiGRnB/g3/4r/HTKclJNY+OQNZl8DoDikc
X-Gm-Gg: AZFdTZcbmM+c9Fh0sOuYBjoUmNXyTYH8ZVPkr4KU9S9Rul3ijjilpmRJZ8wAF0Svsks
	gyk3ulK3NazANtvT34XQKkHIBpOCMTUc8dqsy/9OvA5nHhaaBWC26JiQthK1+YcXecUkJ1PSXH5
	a2Dh9X6F4aHvx4t0uD9cbGnYajS8ts+AX9MlQCEqtgczsgqPXMStU1ZY3GK2YEXk/g3OXsoXEMR
	LnEh8RssIO1GLYMl7aBn+7ySSv0pxcK/gpVfQMeCG6vlqm/OFOxA6nzoiuxJ6z45rNg4qj3G+im
	H0Y8VgGbeqXSu3VTmhu3HnA7ahXzbeC8zTuEHXnM00W78p44CUdKSYKqSa0my2KlyvfDhUBHGO6
	z3kbVNGKI7K8oloxVoaYB+gA88aqascctpweuwO9oTH08IOsrrPVGN9EyeqscIC7U2pq51TFfTN
	Eyc418Gr4yHsvuKOHdZYcjkSW4wZBMHrScZNFOx8R/NxkVyEMce2jkYtrENur8opEbYcBZCNvtd
	dwGiF11cwYCWsuymkZiliMTgnf9zcaerycXrmxdDBT0Gz0p1jYwyWEOhrs5Iu2X/H1zhoasxbUf
	hiMMh5I7OsVHNEDvRO74IM/5JvouI3T61mA7jwbKecsEgMYifPs23XrO3fMOK/P/qvA700cToqo
	S6zTyUBS5YBwJtlY4Fw==
X-Received: by 2002:a17:90b:4983:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b41caeb091mr36508463a91.43.1796175627976;
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused linux/io.h include
Date: Wed,  2 Dec 2026 09:40:00 +0800
Message-ID: <20261202014001.424366-4-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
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

This driver never performs direct MMIO access (no readl()/writel()/
ioremap()/__iomem); all register access goes through regmap via
syscon_regmap_lookup_by_phandle(). linux/io.h has therefore been
unused since the driver was first added.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
---
 drivers/phy/nuvoton/phy-ma35d1-usb2.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
index 9a459b700ed48..0b9976fb15c17 100644
--- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
+++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
@@ -5,7 +5,6 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
-#include <linux/io.h>
 #include <linux/kernel.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
-- 
2.43.0

