Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582753;
	b=Jnz4Dl3rPr1qGh1xszXnLqNTWE/WToSeIGCaocjeo8zw8NFFUqB/+6GHNUH2Nw0hbh40
	 1KUfqkHkSj8q2PdMwqd+uaXoKkY077o8lJX88dwDWn3XA4BOF0+mB8sPIVJZCVIk+LS24
	 mxQfiBOcN2iEn5QuUQmvYwT1ah2/DpXMK8X81BiCWuVMnjX5Uz5ZEsfX3hJEkKmftQjyj
	 3uqkcmllf4Uod0cdp/FdbPIYIxIZvPklLbWTZTL/A8ZIVce14glsolf3fj0c/Ir5fnh+/
	 Ry+Fcoo+jr4v+T63zBEHOE8FWiUMmGPZQW0LLEsiBTQ9unCEdhkfHIZM0MdfbiIMfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
	b=l6OtYAFeIVz1ofiyvCPpArAxFdnkNGSMmSxF2steOHGjAn4GUd6CU/Sex1t3HW09XpFm
	 ENmC8KwKHZJEYm93kgVAw3CKQ7fX7XhChMzO43E1jHKoypIg4coMKvAOrY3AMLx3vrroS
	 0YYkockwlT1maBu1BCrBW6vV83b7b5DXUJTAW7WazAWsAy1RWT3bJzm4w8Qi7F6eb2nVZ
	 TPldlUvpXe/MEb7yOvvE/zKes/R/QJPxLbZEThicGlvUge0YKU2gQVvGqm0/TqI3liFq2
	 p7V6juDXttcHmwc22k17xNRdIU6i/+yzRypLzEHJt86BB+4Sx9NT7Mf9AZmjNlp3DIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrlfA1hr;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2702606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2702606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrlfA1hr
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so8478445e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582751; x=1798187551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=CrlfA1hrmPfg1cmVrPEe7VERaANHRH2P1xrzPPOq8m2qy0T04B5GPaD8uw/9dpNfb2
         LIhDAgeHfuMCTBYxRy+HWBbGLjJpcvuHDdVYLbjGnZMRDt34VU7ogNO27Rs+dWDo1IB+
         TYQxPSUA2pyiJddjqWavOvDQMLl6GgwsKRfQPRZm9gyecBzVT1B3z7GVf5CNMdpjxoKR
         KMK6FqQrboIs8wWc73eCMZppFXvccNsCoz5uQ2log+1KK24xAPFCYldJngty5XX6woRZ
         1sLoN+EQNA19/huLH07ukcWEcsUJkmjJV5agNzUz1zLvjXrKYJOGWozcHh/cT9Sx2Hge
         xwTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582751; x=1798187551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/WkWMSf5yhobUjATr3Tx0VY7sYpQzqkqXyTDVn6Pq8=;
        b=p/XGjhvHR6LYAUFBGw1zzhWwNQ8dLKaosbZijKHG0oMShOqZMX71eWBS3Yo2BP+tD5
         k82vuqITU0nDc/PAIZjCtGLjeXczO2SSPWqI1vbZDpDMmzsQ2NjVHF+EbCk3YrwQXfp4
         Q98gMCZZE6msXB10cGKy1FoufIE7vpYfj8PQw1oB/UTWcpexNTUHyqRitCShvaA938IW
         3V5iIDxsg7t452DxkhjcqUKsTveEV+7E1/xRzOckyFu2DtwoYSDwSdt5jKbw99lWOc8f
         rsWflc5T3j3Myk3YwuJcqdeGYI4kL2c6ECDMFZ8YdX1TDy5kFhxbjxzbjydXvkVGzkhJ
         g2iA==
X-Forwarded-Encrypted: i=1; AL+hErGK5SvhjX1tN9V3LUPZ3UyqeLkns4rlDlCh7pJAmSCaa6aVqMfkE4eNecNyVcEKdvddk294dqJ8DNBpdtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjQYUr5gUgSCToRqObTFS7O1bMKaytGu04wY4/8/SOvwl4OEHG
	FHo3AclldjDcye4ZsHK/MHGIfqTuLgytIBpmQNK7z/0RcyiHrfhr6+Z/
X-Gm-Gg: AZFdTZfbRty3mYDnPEKw0RC1uiE6wAgMOHuG/TYhUH9B02gFopHFwGJTRMJ/ZHnTRTQ
	Ub0MKfL2IAoTusi0mARHFIp8K3rDT6l2Azy7pmanNeJXH06wAKf1PVjq/EsNJCbGD13e8wCnfgY
	egPSCXort4+kC+4Ttn37Aju2b8JoAo4eqK1QRhHZoMKQos6uOnHaAYj70Q8fpsFbeNy8XiconKD
	/KEHqq8tuZ+6IwAP5TVVQK4RR5sDCNh1kOCa9dkbRc3EKcidwS5vSI7io5I+vzybNi6XEBeFSgJ
	/7MT40iwfPXCwGu5oB9nW29Xt21X3blVwYxe3+jIiLYIiP5x026H/GaKJvzN1Ywrf+SKO16hKeQ
	0ucix6OC/XfEEBqysQ/9MF8ZjwIiT/xopIIxXu0YMntlPBg5XDm8rsGD37ylgxlEH2W1OLbqKSB
	IjiMzLPYC1ZkcaqjzFOjunr3vFH3rWAUiLPV4f6by8HO5e51iugUM+XNdgfcH3sQKVqUVCMkFAd
	za8s0g6hG63G3Zx+5tZNTlIj/jYTqm1a8oDSaOQLV5ATUsRID1ZM6uEx/m3NSjtBtc+Mh78R7em
	EOE8j8pP8xF/GV5zGjs2snCiU06ZZ9rmOJA63d8fkM+Oems83fxBhhepAedhhYiGmedyTEnR
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr18375125e9.26.1797582750933;
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm31147615e9.1.2026.12.18.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Fri, 18 Dec 2026 09:32:28 +0100
Message-ID: <20261218083228.1748816-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com> <20261217100130.2445917-4-angelo.compagnucci@gmail.com> <2ba04577-fe7d-4f9d-b859-b3417d3c708a@kernel.org>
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

On 17/12/2026 14:57, Krzysztof Kozlowski wrote:
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.

I sent this patch again alone, as v3, for the sunxi tree:
https://lore.kernel.org/r/20261218083213.1748415-1-angelo.compagnucci@gmail.com

Patches 1 and 2 are replaced by James Hilliard's v15, now in
tty-testing:
1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
031a3d6de3fb2 ("serial: 8250_dw: configure the Allwinner D1 UARTs")

So this series can be dropped.
