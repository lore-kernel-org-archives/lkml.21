Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724035;
	b=jo24NF6S1KvZff9kRS++nVdh5vq6McNVZZaiW5CRh7MorxSJAvJ3eXoTUwKsqoVtfAAa
	 2kyzRipU4DiuA5/xkT1S5/T0Oog7ieszEMUrteJuchlHZq8DHDskOZpa+y2scmziYaSUv
	 LefYvITQntHEvOd7y6VmXcq2imEFGDMSaETF6D6Ix3v7ldk1VrzQYdxer2NuH2gj5+/On
	 +bbovkjoOCNdpcsol/rp3hsvb6HLbDzVTZpsQKTzm2+jTUxsOThtDijgw9N2kAK6oXYKM
	 i92yLJlls/LnuyCDIq24uTw4aHS5lBTYqsFR9bRSfZ4vFC7/RMY6679EcRnOs8f99gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
	b=1mSckn6e+ct6Lpi51PraJS+QssfRqXawCN87qzoE2c4efyml0WNdWT2JmAkdM8pSJl29
	 sYmMWal5nhtwq8vvB8XU0CIVwCsRx8B27cbFgnBFFjm3XSRnn0jo1JlYey+hRcNI06z3D
	 tR9d1QPfEakEF6IyTfvixE0CGGUxrQcGs6+qtJ7cW5sS/KUOzOX4i2vuctYUwo3AzMq2G
	 XH454lIGwosZROodb4VJxV/mxrfwoTf5tp/kbJrDKC+0jKMZzAHz67ebz1O+nB41RAFcS
	 /wiUCDGa2SlefuAUw66rxL3R4Pd9/80vRuXHOOlUGopvtx+7GbvpfQPTcKP37aNfu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ZrYwBTQj;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2096C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2096C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ZrYwBTQj
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2860275e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796724033; x=1797328833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=ZrYwBTQjiJDQ0Hp4ppOm6eXnXtlimE/y4xYkSFufMGhxb9Kk7mocBfDn9gPHJaOcbs
         wGM1ckD1WZxnicqbT2lAUOHNmJcmc7LXGpiemvCGcsTAZnVUsC+EuA4eQN7IkAAgUhXC
         dsTshOBB/lzeLaRraH5pTCAXgUuhSTTlyFsF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724033; x=1797328833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DGA3uq9SCoDVG2fvdx5kjUvvSPfYho88FfxrZyReWY=;
        b=EC504Ti2UgGsbcaoKOv7thQGL+BNuQMHGxOCfjFWzzb5TOLYhgG03OhdRv+sCEBjl2
         rBF8POiwSpBWsOcOr82o6JYzwovlxs58Es5Wp7PnyYsMfDzb+KTbbq06LxxBPARgDDfn
         1uVgoUhqvZ61jRkL73UxXL3LXto7gdHIBLOez0ENsdqW8HJCbbjw8kGnB/685IMiPPvP
         MDtCc80wgEzp7X57/MmDyLZ8ABT4LX2oBJj3kLs/CN1daJ4zw1vk7vXmODAgGIwa4ACL
         lk26f0rka6jK7oKs5TPPpxoOuKiuI76K/tdZO/LIVXtUpmG80KD+qZ4wWxLVZkr/ut0b
         6JAA==
X-Forwarded-Encrypted: i=1; AL+hErHB0lpPjyuUrPNH3JGKm7cW/jGCpCkwfwUlQDOcJ5q/U60pEBjaMjnDtYSWgIN1u6+AHcMN/j82S8IkzSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DYJpgn+e0i0t4Rd/izjDVnBVhNZNbItW1aF0Zzx3laE00e33y
	t0X7TKGFQretn2ek6cyYFrBGnlV4yaRUX6vHdoAMJKKmeWMfwAscC8kyvanvxLwdbx0=
X-Gm-Gg: AZFdTZdz3c2NUKvniSSaaBE1rSSh9IdWmrGvy940SYi48Ofqqj3hbcWqfuqRwe9NEtU
	SEHBf9H29IvHGlHZoRWYRgiq/rA9R9bwcpj9SEqgIkcDxBNJBoK/5smoi86LML3b+DM0nZhnpQB
	op170Ci8o+GS82G4/D2DjC0G60f+E+JdJfe41AR8puS0D9ouzsaOzm/qxmdpAHdcmNunJ23X/zV
	AUD7grycoB9o4kUqSQcD98uIRcnJjTZ/PQuRyIFNxMYPiBON45w5n3ruFVs2DgQJB9NXLgSj2LJ
	SsioAi6Z80mEKDWsnFlah5qzjA1Hh9UnqQLutfX2J7OoVRsJNtd1raJDAigqRiIGMW0i0a8JCf7
	Rs1u/uoEn4dPoXD5CF0+8FBUf/f7GCASES314Zgbj+3KZnNsp6BlLd8nvsVlXH+DtwmYywOzEU9
	5CZt9b4OsOZofLW5wALtNsMYMZ6T9g907plbeSpDtIUola9j1lqbnGiyLfzPj8f3fU6jdd+DWsp
	WoYBDGXOZomiT441mIssfO8ocUqnsONbf4k6rzXbXchHdIwsYAq/FAPn1+jtKtmwhCqBDgx5m3j
	9ZhQa1L+jTDu8yoaujqeW3wlwKy/lNsR3yKieGwxBsNyQy0GJYNS8uSR41lS7UhE/Gp5Xm/k18b
	P5h1zTrHmx0VgNp/L4scYBwLmeyQfQiAwRDPLdTkAx8FBgui9YxzzMwcIyhcCOUp1mrloRBjR7Z
	nQVdlE+woQbqQkZA4OUbfalYuklNSqxZtX
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr257133235e9.11.1796724032228;
        Tue, 08 Dec 2026 02:00:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm65668905e9.6.2026.12.08.02.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:00:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Marek Vasut <marex@nabladev.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	linux-phy@lists.infradead.org,
	Pankaj Dev <pankaj.dev@st.com>,
	Rahul Kumar <rahul.kumar05@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Christian Bruel <christian.bruel@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	devicetree@vger.kernel.org,
	kernel@dh-electronics.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v5 2/2] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO PHY
Date: Tue,  8 Dec 2026 10:59:18 +0100
Message-ID: <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260902141312.649406-2-marex@nabladev.com>
References: <20260902141312.649406-2-marex@nabladev.com>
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

Tested on the STM32MP257F-EV1: USB host through usb2_phy1, EHCI and
the onboard hub.

Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Marek, patchwork (linux-phy) marks this series as "Changes
Requested" and the only review in the thread is the Sashiko one.
I can test a v6 on the EV1 if that helps.

Thanks and regards,
Dario
