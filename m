Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089563;
	b=49Yrl+7z/OrhDEKzECX4XIG9o5j7fykzVUAX7ej2XBaGAfa74xO9+xk3SzMfjenwL5hf
	 ivoTvbd3S/yiZYXw0u8XL0IH1aDFutOt21O47iruhCp0NJKPw7K2foU7StniznEF985yi
	 lIPhDxUJKZ7n8awJ7QsVRDlk2uBzu4wAaOIOTN6gzeQgob++3iCwLtF02IR88BPef21JA
	 oWEmVwfRu/Nw0jjbBUwCKFAYUBj06Y0Cbx5XaF6I6DPFbQFHtDgef8kStcI9eF0/zqXzw
	 hDxFmWokkCbAjaYDRlIpXmxgQ5eJf7PEUTw3j3Fl9RG+tPXqMsnhIlk4US+wkP9MLZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
	b=XINn2yBcXnf847tyj7cmugf4wT2SmAqEllBmzjZE+Tlybja3AH4FqxRlVRKcRpiOOPFt
	 Nf/D4rjV47Nwuo5y/JTZNMA3nZ7A1z7pvtAHG2ie83wh9RiR4wQGty46ooi+zMIRWTOMW
	 ggnZkXw7pqToxHN05Fk1/dPXz0m5Li+0kcaLH/zvphKIfqQ46LBIaixebFrP6hSYP4UOI
	 NpRwH+9/geh0X6SIXyMdGQvl9SyptvZO0h7AqAKgd78BnPYp51W13Hd+0MuyQIBS+Pu8m
	 MLVcNXYOltWUF0MElld6LgZleESGmf6cNPZ2NKIgG+PZmjEGzJCsAktMSShxxmkPB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1960E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1960E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2265427e87.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089561; x=1797694361; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=heUK1nUy07qSKaeBc1FgyISmx0iQxWXku5lcfc8vqfVz+mhTNiDtQvoP4J29SuJgVi
         UfeZg6MY4TzGb4znr1zbBTn69WqYSGcCoppySpj4TW7cxOajS4u2eTTmHugmTJpR+Kop
         6h0QuBblZe3BxMqhdicw1kecXacLhQd13pc0oG0+1RubWDgqaDpRnog9HK8ArDiD/dMP
         w9Vkrt4Wik42bccD8PaC8SogUPof/17u/jcNJ4BlwOl3qfrYuticneZugupo0nJ7K0Aq
         LQcUOpL2kNfSlIBaFXEKWrNNXyVdu7/p1bB5E3Ew8yf4+NFSK5wJ6IJOLwxjlrOxzaVC
         KxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089561; x=1797694361;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=OmV0QlM0HLJJ2qvgW4JiNlX9/9qKxyiNP1hDB+nbtQpqKNH2scu1v9tFfUnIYv0/N8
         jBz6p+KwcdeWxzSCNZU17q2wrL8YlsqeIvg/0xd5Zao7OqO+Lj7zvf/0Kl2+GrXZ/iqf
         pAJJNMbq6wQw+cwgDHyGtH0eJzvuW+7KZGf58JjQYyDyyhjmtQvOwxlarvcWY0o36lOU
         +QkTfeUoGdPr/zBnlXybuKK1xhA5qUlyvLMEAmYJ6ICqBdgTx+j+G+kYzZmE0qkCGG6Y
         sA40rsJtOK1Gjr9mTn1XxiFOcwzVGFWL68HfswSEkai9L/bTDEisRM1Q1al4Gw+gp6pV
         1UQw==
X-Forwarded-Encrypted: i=1; AL+hErGUqofM7LeBU23uE5JOWWEjwZoNFvFU/V32eDSnTqO8Eus8MzV8u4Oz5Eqsj6apKWYSxcVYVWjFjgwgrbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB2wDZq2CSYnUqzH3LhzRw2TCFAmNkHvGIE643uJg6Rf5q7Kt/
	lxFhwTKD7dS9VjSKBxXppAYnjwML8GDUz0vGGnj+xT1CppqtF0IPL+1R
X-Gm-Gg: AZFdTZfIgQsEHfLS+dBXJHxizbER80HMXGaetK49PBbG/oyQqHa0anjf+YaTZji+iRS
	94FlRA1FtWcuRF5LF48YHafQDAp0zlNwohq2wb6cWOm7o9P13rwIEQdZeW8YzwKZLdjyZ82+loE
	mCT1tNbBZSktt1rdOOzV1NTmiEam4mlXPXeZybMU8u9qB7oUydyFWKlcwhukBojqLS/HgCjM0+y
	YPXrl4j+zekjuG3TQAkp+kYG6I9bunVKX1EHRYN+muHx4/j/LSLlLCAnMukgzIf6boB5EZOwG9Z
	0F7TLmFe55zqmj+pEs+LvkEFznAYUfXk0DGAa6TGlSAJHhZ86QELKwPfe2eZNoNED6Zvs9bOzq+
	OTUFNCifH6IjPW9Vm5G5qCzjeDGRJSWb9kv8l7CFm/Z/CR9rnrBpLMVCKcM2SWZWyrs8S20KsTn
	+4yKxg/cPGW2/PvHgfLwGq4JcIziYwlpRSyy9nHkY33+HgcuPCDRm3uBH2AiSTZKTTuImQczNeB
	zuQDTaAL0pGAG/9WUGAI+/ZnC/pB3luZ2u+p8T+seaBOBdhwK65x03DAeYZ9uRfCSN40QNt/vSR
	prVfLsiQoCHu9ZIXjrPWZ7htOwLrwO0Hc3ZrLlwlO1CEdfW92Oh7W5c2GwBhtVH4IfixyTyX8yh
	A
X-Received: by 2002:a05:6512:2c90:b0:5c3:9d02:116d with SMTP id 2adb3069b0e04-5c518484922mr318391e87.3.1797089561125;
        Sat, 12 Dec 2026 07:32:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a5bfsm152131e87.18.2026.12.12.07.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:32:40 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To:
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
Date: Sat, 12 Dec 2026 18:32:09 +0300
Message-ID: <179708952929.5.17479795124274054889.cs7542-pcie-enable@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

I tried your divider model on Almond+. Registering CPU and APB early
and AXI at subsys_initcall time worked with the A9 timer. I'll keep
the PCIe enables out of the initial clock series.

For a follow-up, I measured serialized reads of the local root port
ID (DBI) and wrapper status (APP) on all three ports. These are A9
cycles per additional read including the interconnect and a DSB.
The AXI ratios come from the firmware tables.

  CPU MHz   CPU/APB   CPU/AXI     DBI     APP
      400         4         3    80.7   144.1
      600         6         4    98.6   186.9
      700         7         5   116.6   226.0
      750         5         5   117.0   226.7

The register path tracks AXI, but the enables also affect the link.
In a RAM kernel at 750 MHz, with both Wi-Fi drivers unloaded and bus
mastering disabled on both endpoints, I cleared GLOBAL_CONFIG bit 10
or 12 for 180 us and restored it before reading any PCIe registers.
I left PCIe2 (USB) enabled throughout.

Over each 192 us observation window the selected port counted only
2 incoming SKP ordered sets, versus 37 on the other Wi-Fi port. The
selected ports counted 19 and 20 TS1s respectively, versus zero on
the other port. On PCIe0 I caught Recovery.RcvrLock with rdlh_link_up
still set. I stopped the test there. The subsequent reboot stalled
and I had to power-cycle the board.

I can't tell whether each enable gates several clocks or the AXI
latency comes from the interconnect alone. Is there a way you would
recommend representing this control in CCF without claiming an
unverified parent or rate?

Thanks,
Fil
