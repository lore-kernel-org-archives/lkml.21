Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676369;
	b=aUv0R1mzFyuiKB0k8P2+EovTrlmKW5bRR9yDolD9NdNgbYqL1vp95jpfNL+dFMMOGdm6
	 rwKI/iOa/xwc//Lq6hhLF4DrvkaRlk6JkYeP8DV1cAkStxRscuvhrli14PlW56IEHMtFb
	 63yWjL5iUvyQVysdHuyA1eldaoPYlaqoXvRs670EDXi9CW+7ubgXCppgZNNjSUP8NJixa
	 AfNMDwUmSpVDjeKC6qj9UCcGSDLWnSju8tYOwBX1/yzb1EXiY26qKbFwjnNyrA5EyrEHW
	 h5shiQ0CcFgeHdv9qwtaOAlSXkieXxj3tAFQfncplMDBzFchyOq7R4Ko1wNO4RuDbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=vtEDT5gca1lKBmgNAymS/OrmDdtBA8H9hX+tzzwm6Ks=;
	b=g60mYzYHg2BoGDaqxmIAuM031U/I2ijN4aVtCeaEqZRezUoY+s90AQrZ9xrj9HSr68k3
	 3GVzH7iDnSTLF9VVzjvwMKwM8p6ooQk1VWEl01egX3dQce8kZfxVY1wrtd/49ajm++IqN
	 uxLzF2Yg4ARdQ/DfUviWS/6/K9LTVzJ20nLmvjn3kXRRl9hGQBH/BwFDaQgDbabxd6L2B
	 8BD6hJ9kygpkZ7z8WKbZypqPiW5r5g3ohzMTzloSfa70kT4G/DILkUU9z1JQopQ2FQuPV
	 h9bR+VdPqPEsPrj8RMFbH6orf+qJlq5Z2AvFTDnjbjAdJWW8Jdm6vnSo4DkoJeKoYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxcnJazs;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F270606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F270606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxcnJazs
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f242854902so5339699b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798676368; x=1799281168; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vtEDT5gca1lKBmgNAymS/OrmDdtBA8H9hX+tzzwm6Ks=;
        b=KxcnJazs61ywcrP8o50fOfifmRRX4C21MLC+1kpxgGc7J8b2B9i42Sv0IrMInrdwAl
         fyBSWMIJ3mdh83uT4nD8zr9XGmmU7mXW1WmEU8V65D3RGrQ0F41h/G/T7XahlWnpEbQx
         kWaVuCTlyJlHOIQ6AdKj5++GjijBxaHwN9lXHPQoouS6Qpuh8DQOinJgoQHUd7/9xwxj
         CT11sRyHolYNArkA4MkMSCB0wT/59HLaEDRJMUx13LmUpgE/kM8NeduokQWfjkq2xG9i
         H9nHLOM8s7lod8TlzPQDDlKopxmmwOI7ttjKpL0fbEJ+itc5ueIeBfI2laFawGgXfvpo
         m5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676368; x=1799281168;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vtEDT5gca1lKBmgNAymS/OrmDdtBA8H9hX+tzzwm6Ks=;
        b=ToZJbTASSfc+POljzH7KlVQieu+z5msaOch+MOUsOlPx+1jZSnXoD+jUvAsJQJwfA0
         gKl0s+ZygtO4UYpH+N6dvdQKVK/8JnQkT8fcEytyjm/glcOoec5CQH+cqkzaiAuNAuGh
         lI9Iaku5FZd3IaaeK/koI/1wyuviH9OKK7DdDb13RY2TiXF8z+cLd8Gf+AMaDh7dt6ui
         p7/3kiCokHWBN8mH1PeMBrJSB6tc5cdxQ72ER533GkETJMOs9BbVvoefo6UfBrf/J5Nw
         smSPbwaMU/sH/pFE61YEZf18Y8zmQ2bUqnBIi+Rdygl9VBNzwOJP2vne2OeLV8etUHFU
         HZFA==
X-Forwarded-Encrypted: i=1; AL+hErHGhlJBNK2FHuBr2XUaWw90L4XTMSnVlkLoq34hPkr6ZyMNVx6kHkMKDGXiaAM49aFDgJu4NISnMn+orvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpVC+uKdS3+gRrhzbAQwBXnfX8HBdItMuzfSh6zHYhO583DF4Z
	+ovoBxfr9z8uIvu/3lfQ4W4omQrShiBaOXtQSCas1lHcRKlv8wFENGx5
X-Gm-Gg: AZFdTZfvcLMSEUW8fXSReYYxpfKLTKyrssutY9Dz37VNxxNEQlA2+0cSYXBrUo6mM1e
	47q1XgP9o26esR4Bp5gYG/LN6P3zbJW+Qk+lt0dp1q0J+AzIxZhhjw60BRW2OxQAjevlHOV21qd
	kBpS82/eEjKx1oM6ia41Zl7189umntW/6jrTwgzvkrXT5ht76Jy4buOIAGmECUsqmZ8mqknX6h3
	/R1GS81flSyjAvYfQ3zs56hYPtwGJj7a1jbpL0A98eMt8/BERMjeWTsI0f8SXt0vk+jKX9xs2qQ
	Ml9Ia8jMiLjo9oSaOJQL/crZqSOAoqGbQN+/fEES6b5EE+hwH9ytyobDYSBRdvKJjkbYG9T4Zxu
	213S+K/Rq7eIpvclQtsHv5RjjvuKHxlLqh9CLit7vPbkF8Mzgd92R8+yjVOrhs823iY8eQgVqlv
	uiHrtidwvBkp/ITBQ/elyw1CyUw96vDT1zbaaM7jCIBtvb01oRlxdm8JBz4Nw58z/PoHa8+OMor
	QAAs41mAH70e2G7JwJZyLLn3id8uohnNgT1pqjYDo1S8adqQPPy4/mpj3IZKoNAS6F6h73ZyIuv
	U3WNs2Q4aMi6CYvZChCo5Ot8mY1OWT2kbTu0JMStW2Ef48J3TMzF
X-Received: by 2002:a17:90a:e70f:b0:3b9:b95a:8d09 with SMTP id 98e67ed59e1d1-3bbbb44e517mr20244066a91.16.1798676368241;
        Wed, 30 Dec 2026 16:19:28 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm36166050a91.2.2026.12.30.16.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:19:27 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: joel.granados@kernel.org, kees@kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sysctl: drop unused headers from kernel/sysctl.c
In-Reply-To: <0476A899-165A-4D7F-9C76-92BD92B70161@linux.dev>
References: <20261226054422.336682-1-xqjun0315@gmail.com>
 <0476A899-165A-4D7F-9C76-92BD92B70161@linux.dev>
Date: Thu, 31 Dec 2026 00:19:20 +0000
Message-ID: <179867636088.89402.2969875864731216837@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Bradley,

Thanks for the review and the Reviewed-by!

> why use AI for a trivial change like that?

Fair question. I used an AI coding assistant to help with the
change, including checking header dependencies and validating
the builds across different configurations.

I reviewed the patch myself before submitting it. Since I did
use AI, I thought it was only fair to be transparent about it,
even for a trivial change like this.

Thanks also for your feedback on the testing notes. I'll keep
that in mind for future patches.

Best regards,
Qijun
