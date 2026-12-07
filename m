Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605975;
	b=h5pGBVcT8WKvQKx+8ySlcTqdFuf84vCLsHOK6ta56ULYq39CqhBcYsumblZMnZn9eqt6
	 7loFIHYa58mLt+USPAU//s7fvZJN2uNe1eF7yAwpa1qVYcht/E4go7pHWsWIN2Rgr/gEO
	 IFosJ2xxtkDIMK2rlZaT2o8svwfrFyo1bFLaaCJK3eZ7J2DRNcfy+18yzq5oEa6TtbCHu
	 /LmY9N2GBes1Ss63P/ltuo9tGMdrTd7kCxRPftEyv+2CpeAd+yzeuWzhfZSCPj1MLPB3H
	 nUqpTiv3Ev2bJanjkYluBYZ0Qz1n019Sa9hZsIzr90XypjEI8NG0qb4OeA+Mha7fPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
	b=PKjr++DIC4rWtKsn78eUBULpPVg7Ii8m72bAqSlNNVGIKuf3JMxnSFk+PhdXhKXPldZp
	 9p7jQJ42tAEe3Vce3CcUJrO/G89FDIa77vkko3RUSe5LgzZqH/IzvgAvqk+tUHXgapCv9
	 XlXJ5utzm4dPyFvsAJKeHMy/UIfkWMP0XS8XEGEfKjPehExA83IzzL2UDwcjyA2/7FNJZ
	 ZuPVS9wCpzAqyJIyszy3b9fwR5D1byfTkYXCi0wE+8tsp4CLrDoc0JAnBI34l26NGETTq
	 bpTeKvH3lEILfh894jD6U7UN7dQN0e6RRQqs3IBvzGS5rztrIPUZ4t9Y1P3wAmHJmeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgfYZ874;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDBE606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDBE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgfYZ874
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so353390b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605975; x=1797210775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=CgfYZ874cwc5NzIU8UUZDgok1tZruqHalWEcR4N2KPysHmkRAAvpQ8ntKF/5su5q4w
         wRDZH/pNFbOYv1YRYqJ2P3N+ulxA+SYFqCqPnT8fP41q7QS76GW3j5qZmDHC3na4kvtl
         5sCM6Ls83CWoqEapJ+IclNKA15e+06+BQKyEfY3OPE4FcBTeEpGrLMZfdMLwizofOfds
         mt/xhUt9LXogB5jpux7smp54Y0jjB7JGFlJ82Y4B7RRJtzUJ5aQnIpA3+slvdJ5+KXhw
         4Nj14m5QILw9l984F5rZ+KW2IrNHwSeqSL8T74NX7nAk2M/DMH2A2knQIdudmLspxoCo
         Ut4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605975; x=1797210775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=KKjl6iOStDnJ3//zzufHrCYWmR4LC1mA4ukUB5/e2kXQnwRwXa/H3eWuPhl9RqIiLN
         Q+RkW8jHICEjk8uf3h3tvr1EHji32jsUgmjxJK2tczAiWOYkzsY2UhNv5GjHlKWgn3/o
         JbKyr87gR+dxXcQPrJ8tKinugyKbDFytmjfCF9YRpsBSnxDd4lpnBszApuBwacOXkWXS
         9yhuHdS8HuXFQVQNoONJRiIzm8YiMaTJhmV7Jk9Ja1SaTAo0vMFfBz6E7fb4UwVY6uRC
         rkoQ2VOFpgVHUQsTrqP/X9F79VZ0ve7Yoo5Z38wE0X2n7pstQO9EJ0PdUt63RG4XtTLU
         0beA==
X-Forwarded-Encrypted: i=1; AL+hErF4KsZ2sdy+hboHEvypGSZpz9XoIcA2uQ6mKkB1DvFrGoAvQlBd0P6Ya8tYIYvjLCBhhOue9syH0msWBJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvZnFgChAdajRTjWifUiDwwr5SYPzUBA+DqB4revC3Ok43n8UH
	lciBFMtQa82n1j+6Zi+RY0832U3yk/D3l0ej/CkFKFvjCxOSeFeJ/Q9O
X-Gm-Gg: AZFdTZdej7DbrALGwnJPyHm25ANEiK2c5wwOYnt/1OKQ2kMo97OOE7fop+NdwxECsU6
	ZvrBKHukMwRfvZ4Zl+HfH9g3bs4txzXM9hE9oAY8kaiLRsdce6pHkomvGDwSfAMa4mVatwYsZke
	quiesxEsXI5p6MAFT5pPpt4wvA4EhPxPDcmqXFfELRjwUEb5Kqix9rd4fWSL/coP/wJIFu3N4eR
	QtX4Y60iqnc5dTuJjf7KBMlDpjabKr70dLN8CM65G1CFu25ci6pqbVYqld1rd/jmkg+8C9L9p2B
	LCmoTsFpCP49rB8zARZx74ZGJkajLo+WPwLe2OJeGKOKP92GQCO3k4h17lJcz51prdcYtMjhCXa
	8gvWqsBtSFtYUH/dVk91r3W7gm4k5ZT1gwjVuEs/9tjHMxZTlvU307pgy4qh9o3WUa8mhIKE2uE
	/GIe6fOQLX3BrMj3cWBEV4EpMxP0BNni7EcMMXhmf1+FoE4Pn7SUeBXQAMHg8Uhd36FX3b3U554
	bp5mIVdFjXma21OxRUQi0iLVBnfVRkRk7MMi1VYRJs6/3tBEYnADFajJj5Bu+MR6rH53kNBzu1G
	Qb/SN3olDh6oMsGxDYAjxOx2HWc=
X-Received: by 2002:a17:90b:5845:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b5e06492a8mr8515373a91.19.1796605974816;
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm19095264a91.14.2026.12.06.17.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen Wang <chen.wang@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Hiago De Franco <hfranco@baylibre.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen-Yu Yeh <chenyou910331@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	sophgo@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: sophgo: add cv1800b ethernet support overlay
Date: Mon,  7 Dec 2026 09:12:39 +0800
Message-ID: <179660593391.190466.10874045366777541106.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
References: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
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
Content-Transfer-Encoding: 8bit

On Wed, 04 Nov 2026 11:52:32 -0300, Hiago De Franco wrote:
> The first version of this patch added a board specific ethernet overlay
> for the Milk-V Duo. During the review it was pointed out that the Milk-V
> Duo 256M already has an identical overlay, because both boards just need
> gmac0 and the mdio multiplexer from cv180x.dtsi to be enabled. Instead of
> adding one overlay per board, this series makes that overlay shared.
> 
> 1/2 renames sg2002-milkv-duo256m-eth.dtso to cv18xx-eth.dtso. Only the
> file name and its comment change, and the composed DTB for the Milk-V Duo
> 256M keeps the sg2002-milkv-duo256m-eth.dtb name.
> 
> [...]

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
      https://github.com/sophgo/linux/commit/fd3586faa44badd7feb50e52d9dcff06cd8ce2d6
[2/2] riscv: dts: sophgo: add Milk-V Duo ethernet DTB
      https://github.com/sophgo/linux/commit/a7bae38bd696f084365425ae57cd120355fb5ec0

Thanks,
Inochi

