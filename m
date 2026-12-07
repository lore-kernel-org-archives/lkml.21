Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605970;
	b=ayIyupHtuBcM3D48i1WBLLvt5kvDLCAZAfylXGRYDcbG8ReSLzPJEFgWrKAoTPEDZ378
	 pj3jbGjwImTzJPPb46RM2CR1F5K2e0JKvaqKd+Ib8GdydlxG3NxytrSOUaDXTv3Uz4TiL
	 94xkOmg9+j/KdG3RrlPlGPI9JDfqHOVQSPB6C3Hg0Am7jpPgYNWzgNOIWULwdeFLAa09e
	 agSl7MAIR9M5+HYwG+PvWVYLSiaVx7aVaQDcUwbha0xN8C9+xdpHqgLPhmnlz8Z1ebaE2
	 Y+w94788921UTXTdRfHvBs6gulsNv4EC2m6i/6fi1c3eCfhexWHDjj3bnibHqT/Dj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
	b=kaNkVnSsdR++Kc0BqAlg7u6/tKD9BeAzM6YM+rK2+9WtWd2THhWYO8U8Rsnb0uLq/q6J
	 52LEu040CkL2kjS0jRJ9lISAXWGwSiNsUCht4V40mW4FSHayeMEJjnLKw9j1TlHkrq3Uu
	 bKw8XC279kJmP4TFpuXURsniOUTfwXJkdxZhO3VpQ5N8BnAoGX8SETGQ8sjijCqEQrJLy
	 iX0YrRYDQGIgAfS72ZEA8ksW381qB7iNWUpP0gW4zRUJWzt34TfKsY6HzxexF/JxSR8yK
	 v/iJHJ5d7Us+5IWzPUgdBM2bZc8jejpdi3KMRskaNG35HLyTm/+Ptax6c8fBz/JN4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWxTHJiq;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8219C606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8219C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWxTHJiq
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2e9ae391a05so17913465ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605970; x=1797210770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=GWxTHJiqO6N0oXxWZgIpov3WF3Q1YnyaOQYYDDWA5Ir94DijD20bayLcpe+roh2Kz5
         KqW2ki1A2sR5TXQDqyyY/7gdbhAZa4atAhi5LyAOo9Ihjl9mt7X39WYGm6CgGBxegx5I
         94hFKQBhiFbLMvhcIJemHEG3jEAYBoRD05XHG7BOUauBAXDHfLoelZARY7+dvyzDn2wz
         MVCR3gKmId30luDADQmyTK3zpryI58/9gi0u7smod21W9oxDcqu6licunZwGsC9YtlxU
         l76po2zqBMjLZJr3XpdGvQNxO5Zdsr4ChAlz6AOJox+ZYly42A82XacCXNhl1pFo5/Qx
         XctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605970; x=1797210770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=a+B/qZ6YvJmPfvpTok2Po9uooSlmlVzLZgi0z8fIRBiB0tPyHkYgnZqw5kz9Duq3s7
         7c7yIP0ffmjQr9XJ5AKIEMKAM1gWxWI5iw9IWK62CwrAA0RsE5dDMBcLpaj4o5ppnyj/
         ubKByRwjD1QVJIQqbCgf9iot7kf+wUHdw31fvW/3959kZ8yIZfiG5jIfqUNCgva32syV
         lHN1JpDjU5TqlDsFvXQjGiAO/Mgb7WK4rSMsrM7ptNBjxk8eAdQA0F+H6zhHlIPiuc47
         ZyjZBnrOU2K1oP9Cz1OqMEypjuWhzspqO8fRBplXYaA0oAKNLmAHwT57fJId/KeRd0QV
         82xQ==
X-Forwarded-Encrypted: i=1; AL+hErHzmpNeF1I3E7Qk85o5bY8dcpHm0CteAgxGEVSvZ4G1jOGx4zZVZ9QDnmbO2yPCVB0DZLfbGPqMr/0SmGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpI3WFMonIe+R7G9jvLbVRFJ9PktUVAIgDMHtBRiNZrretqftX
	1r/bqDo3Th+Ei+vK6P8PFqsCD8hl25/obXNM1qv//m9wU2EMa5ThZoWw
X-Gm-Gg: AZFdTZeUaoi5ENA+MT7gVqTCSU9KFzWM4OKNG6RalaHKJh77u270vYjDzdI4Gy9Gy5Z
	g2+FHQR05OUjugvT5ohNvZEikJ67ZJaPsKIu+YgLiq85ctHReIYh/Q7ST2isWC5dLwAROoZEwvy
	eE+nT6crrYcNzKFjH5+hM3tSJIz7t0Y+WSpolgM4j0sZi5RVF+PcUIHPW0t5iJox1JhuU+gWwY1
	JYYrLUjR1O5P43OGZiDe6K0eJ1Gpb1AALh+meloejTcma9oSgv5W1DujwqYQ5dsK3aeGd9NmJJU
	6pER6FtwzIB5nOV/bzsReARXiiQ7wssLZOq7J5KkmlCs1BrI1DCl+GWbnVuzHaGgeCXSfH7WlPo
	w91c8kuS+pOqPmF/7CDnTNn2IGRm6Fpj37xz5y7ZwxGucEJb/1HIO2OhmSWhvdfXef/Nvo/7Jzf
	ZvButemd2p/3k0SAOXtP7CvLZ81P8aVpB2WweIXHtGx0Vau01HeLAQupm2gK2sjryFEDNwAv9Yd
	Ed2tt1V1qvzXcPOEePG9Vhzt+pPhSAmJ6opAA6Pm5qfMvDpZTJOsQZ+A3PY5CPKGFTKFMZH2rSN
	/QhRjSWXNXxVcdDRwhix/Ue5PT0fkpNWii0eoR0p7+WXusgq
X-Received: by 2002:a17:902:ccc2:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f1ba05b81dmr58746435ad.3.1796605969821;
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm40918225ad.43.2026.12.06.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1/v2
Date: Mon,  7 Dec 2026 09:12:37 +0800
Message-ID: <179660593393.190466.4785475451437212946.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
References: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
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

On Sun, 22 Nov 2026 21:33:50 +0800, Han Gao wrote:
> Both SG2042 EVB boards have a PT7C4307 RTC on I2C0, same as the
> Milk-V Pioneer. Enable it on both.
> 
> Datasheet: https://datasheet.octopart.com/PT7C4307WE-Diodes-Inc.-datasheet-180988416.pdf

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
      https://github.com/sophgo/linux/commit/c6f30c2efce67b24cd9fa6a45d171e1877e301a3
[2/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
      https://github.com/sophgo/linux/commit/78d7a045c43035c1360cc5a8280a2c77462abf33

Thanks,
Inochi

