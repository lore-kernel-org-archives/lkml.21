Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286525;
	b=EIVmMmkaodJF3YL1VepBapK4QZS7FIlicWjo0fRE1rxO6tBpj3s+GAsuWo6isYm3IDk/
	 UajVva20JxWbOvGeMY32hbTNCdyeEXtoiVzQwnyHQNFp0OZTAYdEiNvRjgdPhuvt7yNvl
	 vpcbjE5acwjKmQBvj18E7w/4jPDyG/zPQ/Ya4jXC5JCndEVldbMhR5FaLIukMqCvPxjGi
	 5Rh16yZZbKpuxe4HteorXN9fLXDMABRWKiJLZBHa3kLVmz416t8qBIz1/CT6a/VYBPdQO
	 pMNktYZnM/e/hjX6UcBVHps3HqoaQ/l9H09Ah2gqBQem/vgrmI56LAUB8qaTsK7XVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
	b=EQ4jseVPjNE9fnFyX/HQGhWHS8OpwVOlZmL+lDRDFQFOv7UFhhHi+dq4RP0332S6nMJu
	 MzpoUTpcHUE9BMOvL4YhX1UIFPe89qsRG0S5jk7y67/txDgS4MfW/IWalOWZQkuPM00e0
	 d+U6V+WD0G4saqkN30KWOpUsDkipQgKgvqbTu0HB0zytmRIDsUhc9WJ+oips3/auL3n3a
	 U/UgBgVqyQEypgyQoCZjcQMakb27Txq2ZkdPaUrb45Zxvhra0IRUwpxDQlwqTDkPWXyqs
	 yaoOMBlkp+nBhyuLTOSsa5HzbC1tZPVD0cpXh5rfA+BgaQj5mnHFNH09Fpx5rEFwJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3LGqMHw;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0CF606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0CF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3LGqMHw
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso641139766b.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286523; x=1798891323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
        b=f3LGqMHwsQ0syTU6XdY0MH4bzWnu7ChkzKOW0s7X14SJxX9+43OjA02XZPSxQ65Rbx
         3jdaqWNHkl31IlNFIvb1B1FP5jX8sVIKf1zM+xmC1h+WX1WVLelyVd9qPJ+vt67MzVoE
         NKvPzQgLELl883MUQ58SwJk8VFyzXgtxDiRmY/tnXSv2AQN3dNnw721/fFmlstDMr25i
         pkDf8/+M4pcm8xz9NIZk/myaxrkfVoa6pXg16LA5ROt6zRehi5zT9jZym8Bz9fB9lQii
         TdrfX0ULgRO6V1qdeXlRZv8xedSptoYhLfb38JCT2M/KSTikRr9/uyakLgIoqUS8a+/k
         qB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286523; x=1798891323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
        b=IxV4yi9/9XSNY0PjenW8YHNyuhFEkOBQ0ngHgfp1ZjMEO5jJezfWW1aN7Ofsf7EX64
         x5nWjMg0SVyHxDkoiSpLj2m5FC7hzDhyZ15DSR9gCGDYMW6xJEG0nihmy3G+TJwA2gSb
         VUBUqoWc1aEXfNnCkBHo+SzYpKVecfqwFKVt2HpxSNPr0BbiHuBeif9pF7aAdQ7Z3ImF
         pI6i74Gtcq++4iaGLXQ4YXfBZuJt+crdwHeOgHhvhX8y+TCmOQja0lfXf2i9m4ufxx6J
         MQgaMfP5I7OV2VyJwU33aiD1sv+WELEN+ODWeTUs3w3DW7okk/D4o//GOv5hOsk3ctvA
         6gfA==
X-Forwarded-Encrypted: i=1; AL+hErHQYZ0bxBtTDlOBB/WS2BnwX9IeAuMse4dKda2tK963k6fsMR148MJFn8etiDq7Nf9QgB2ofIENZ/S40iU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHleElq5BVkxBSbg5O8WSW53AFPottVMTq+gFbJH+D/LQ1Ij0+B
	RVR9sPmwbw4vVH8+O9tx7lvCiw+5iBi4OPg/TAb8pdlUNvrLi2sC3gvw
X-Gm-Gg: AZFdTZfwhtQGF1WKL6JjXk/uZVon0LwPZOnsI5ayrobfhwjHsNe/P4gy95LS6NTP4Wm
	HeKwYaT2FEJl+8/g6bqk0xlgoYh1DKGTCN9sLWqpO223KQRWhcdg6Y1JY3g7gRxsEclvFVxNEgP
	9E2i7QnxnB8bzvPcj/lHaLqSCu7V2YALyxCfUfVqyEDp4hYtXZJEckOZ5MrPQ+tpiAsOtSC3HUG
	27Oy2KhdCdz2XOUNuU8OkO0L9YnznLwloiLDLd325Xrrd1Efqh0LPiJXSpFJ8nAubwWeZCqcRl6
	LNJNYRmEfIsTmHK4U5nruNOru5piVHfi8it4FufRPX+qt062q1d6Y4Q7TzaPI0DFdnVzbjKxM8U
	1+jQAXJ6aegB/K+Ldmt0Y/fR3dr1OfTBnxViKyoxlyLCkMwbB6MT+Pl0kICwP1cDOJZAJaP0h43
	Qbwkv9UMHzTGT26zv1aoFWlRZ05XnbyJ6YOUZ1xXl7JDCKPJZp+b3O6AcdJoRYA1aJ7PW89U0oz
	tU0kgVqUFiuOC/yLEsI+Uwd0kAfWEjhfcfs/fROYy7BTXye46SzyJzp0T981DmrzsgI25vK8Vm7
	e78NeZBUx6ZGg630e8vfiRPk8qH7GLGidEAyTCPOLwQv0PwoF3MIzQ/kbOaUMYw=
X-Received: by 2002:a17:907:d1b:b0:c56:81ef:ac40 with SMTP id a640c23a62f3a-c59ea7f881fmr788507566b.26.1798286522730;
        Sat, 26 Dec 2026 04:02:02 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm595902866b.54.2026.12.26.04.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:02:02 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	hayeswang@realtek.com,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed
Date: Sat, 26 Dec 2026 13:01:39 +0100
Message-ID: <20261226120158.260870-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <179808678947.179043.17110703851828288771@kernel.org>
References: <20261221-main-v1-1-bf62a9f34be7@gmail.com> <179808678947.179043.17110703851828288771@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the RTL_VER_17 (RTL8159) case in rtl_ops_init() get the same
> treatment? It still sets 48 KiB at every USB speed:

I left it out on purpose. The allocation is the same, but I do not have
an RTL8159 and could not test a smaller buffer on it. Support for it was
also added much later, in commit ad2a55b63b41 ("r8152: Add support for
the RTL8159 chip"), so a change there needs its own Fixes: tag.

From reading the code, 32 KiB should work there too: RTL_VER_16 already
uses that size, with the same descriptors and the same maximum MTU. I
would keep it as a separate patch, tested on that chip.

If you prefer the reason in the commit message, I can send a v2.

Krzysztof
