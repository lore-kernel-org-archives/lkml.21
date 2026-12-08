Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723228;
	b=oUZOY4XSvfDRUvvpgffxUatKiuZozUk44UZ2FGI1xJI9sP0ISkJdMRFd+OzQNZK5ZAZX
	 qvV8EAHGuHrxiRCC9TFGDMjtLhLiXP12hDZAya4dUwNDBjsmiJpKlq+0mlMAKo6+HV5VE
	 j+LPF+7/aSIekFqwRg2nqbiLF6CxHD/gtizBIZP+Y9WHx4Vbr/8co/IzANo5M2mZyBOmT
	 0amoD03ZPGPbZyAHNzAkJ0ewGmtedqqFK3LRFqjLcg72FjSDysVjwUSWRF/pFDek+ELvU
	 qo+Gno1cKQUXFcjtRt9Vr6YwNV6sJ5ZW+QKNrS4PKOz8ApKOd5ISKLqZGKeSDfwJVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
	b=zYO2ZNVtTm9OrGqsEC2nJT1NPSsLUnt0pcy/PkXC35n4N81MgmFvfdDOJQF/dW3lmMYz
	 Go0oj+gwGjQIU86TGji/NwoELiTq5DKXKpDsY8yFOyxYCrl/8UrucYp0y/e4h6lVICM2v
	 o9qVP4KpAqYqfgHy7hyG+pp6jIcKHVRWYWMefE/tnd02FqBgC4F2HA2jPEe+ZMVTvGXO7
	 jcchM48Xlaf1SnjQMHgpyJ2bn1+ODXZxfdULH58NN7ouRfY4RSunfPA0eVtLQqkvBz04U
	 BTnXwJfG8A+E7fX0sIfmEUisyBSNu/6nA+MxjTFo+/YzuQL4a0eBqwRW2E2fYVNXJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m+zHTNKu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C686B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C686B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=m+zHTNKu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so7466855e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796723225; x=1797328025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
        b=m+zHTNKuhTB0hC5nRoyEW5de4JSlNIWHk1NPNYY8KeL6IhmzvN4vbq8IAeRuqSLpWY
         Ja462InbMvEQIGhyeYo1E1GtuDQJL+8rCe+1I8NFVxwZtE3AZy2u9xw8BbKETut9iMcs
         +/7lHpATEEXnpjYgLowI++AiWT8JrQW4NmHn0ANrHlz9lRY2d8MHfVXXkTYvp6CN91S7
         jvgqetSd+xW0Dj92g1AnMhDO43NNAAJ3IoIDhQo+jNMACjPGxOHnLmGwKC9wdyLpt+V7
         SVHgDiR1Nre5fJ+uSFJB1JNH/FC9mgs8dOkYqL8r6mRBU47s36ajkPqhEpaf4PgHXz6P
         3vow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723225; x=1797328025;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
        b=04LsGQrWDqMWfRElzQE3zZnwN4Tdje/FUcPphsRU/ujsYvuLtskRlBGMzlrzOZRIwM
         32lfXuvXcgtxwFUmrXCA+B6Xva8dMz9xdc8Zwm6hVQt9kRW+dP7eepKTORHFtyLDnNVU
         BFHiu5LycIXOdbAe3LMT+xxPq/P3WnF7FeMzcdDfT/tiipiK3OPNJY7g3lkS1cfS5HZZ
         +mjQ730HAA857gbluz5q4q2KxloF6WRqzMoTXYSv7uorhaiXJDeICM74vXzWPCvmjKmg
         X1z2V8bcl30P1TLEomTtokpijqU4hrCxwV0QhnHHMdZB8gYpahJf/V7GKOD5OUXym7+h
         Y6TQ==
X-Forwarded-Encrypted: i=1; AL+hErHx3baZgJ1Wmn0gmv2WGir2asqYg+ty11H7jhD7uCT45RAiZx+T8EuTOEvc6Tri8gkgjp43nj1A1E+xYLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mMBKkGJr22QUw1JVxMlKCidFvs27fU2g4kcgJ8Pb7QtSSeoHQ
	garV2XHTrpCfReARZrXwH09ipzyd99NPHj7DBV9W2nVoKgRD0bOFJlQ0WZetCNHn+F0=
X-Gm-Gg: AZFdTZfI5uCBxHpv8AjZbcH/YS8NqYkZuywpPGYtZx7jC25iZefhUtxLY3x7iWSRMF4
	xIOzlZqLbAOV1HSAhJR88EKeFPI1Dtv3wrhCEV2ts6trRjHObFwCh4Px/2/IgZJaXRRDmuaVlsM
	nXhcPDHh0kYBGCAZLysZmdB/3E+0jrnZxorfrxtfJPjXnUjuw/XC0j4RzUw/5/BZ6W3gERmVTbC
	VBNgGXaAbgikRDTp+DCyqoROYsEpkDjk/Wwyr8JyU9fyKA8ml8/oHsEKCFesrmNo8FXuVQ2VsP0
	eq41bDNpyOhbTdf0LADi5EgJ/K/gVEHeQCOwApaCzVqXlqBknQWEm55UE7BHup4GCwozDB9vb0a
	7I0SNVcAcEXit+l3YvQ5MpWm6Ol1Ms0oblTOo50jlNpvINcsNJn17PZeHowrdIoPv82LDmUDa+9
	MdH6esmXKZs3uur6tK6Kyko5+reaF4RUiU1h9LHdYUOVfpv4yKxRp/ndWjCfzJ5ZaqECRXQopm+
	MwKouTdo+sxkJr+HhDmwjzHi2IPm85zauAiKii97Ty29AdcqEys6CE/1AATLHhtBgF9FkomrVsK
	BM6RAZ8sV8Iu9Otvl1RaNWkNNSvvaKp1sqFfLAaSMrzl0AOi469qB35Tu/kQgihigmHWcqzLfkH
	nkqCamdRIJw==
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bc06ba0276mr44843265e9.1.1796723225053;
        Tue, 08 Dec 2026 01:47:05 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm22726205e9.1.2026.12.08.01.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:47:04 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 10:46:50 +0100
Message-ID: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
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

This series adds Device Tree bindings and board support for the
bytesatwork byteENGINE AM625 System-on-Module (SoM) and the
byteDEVKIT carrier board.

The byteENGINE AM625 SoM is based on the TI AM6254 SoC and features
LPDDR4 RAM, eMMC, SPI NOR flash, and RGMII Ethernet PHYs. The
byteDEVKIT carrier board exposes interfaces such as Ethernet, USB,
CAN, UART, I2C, and an OLDI/LVDS display interface.

Note: The display node references the "youritech,et050wv05" panel
compatible, whose binding patch has already been acked by Conor Dooley
and is queued via drm-misc.

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3 am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 351 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 322 ++++++++++++++++
 5 files changed, 683 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3

