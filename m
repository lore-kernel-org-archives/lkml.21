Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357225;
	b=OkrugOwv1L+b6fISw2Qv0QB+Xr+iYfY54KUq1yrvLdFnhopdFI8JC9F6rNp7gWrjTnBN
	 5Vc8daKygIy0FVLOW17B52BpZZrYomYVhUUSR02p3SfABr9zwVlFvKX9WQxbYIHKx0jlu
	 h7uKji5iFan4QKliVMIUWUT3PwqGCKAhxUQaPWko9htUil+mhrp5u7AhmvoulDEuycz4X
	 /ai5rNwaOTZAz7rAT/sKLj2og9EQGMNm46BBNz1452TTzvmDN7g8z1J0g+N6F5XIqkpET
	 myLQeEKzR5WnJd9Te3UkpQhXmliKn2GGxVUzszo0S/PbuJcLKJ2ZH45nErbOH5jN5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357225;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
	b=o5h8npLUpAAGjimbKdaiRiTWNUdjBmV0pCW4HgEy1bdUWWFA8T6F+zX0JMEIJuq3mb/m
	 DUQD9knuwScWtEIQYLZViXkDpHxyjxeB52yNKiMEYdyXIMSlb4qn8et6RrvoNRtOrRIkF
	 yuzofWsjgEfnbNX7yihXgHaSwQFt/1uAiCDU52Moq3VyFvISxCglqWg5QxXzrHvvIhnrh
	 v1E+9kvn/T9m8v0TipefXRWrzgcnIMChwjSlQKspRi1yWZmZllkdNhjs9z3df9olgaNFc
	 vlu/m8kTXQqkk0iANISMTHeG9y4DhhGVk+bknReKPh5OEcqRBKtRmKbivn/FI3k2xCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0100606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0100606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so407594241.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:53:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357224; x=1797962024;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
        b=WIu9W8WEtLVgdHnDw3HmbaW1b07plANHfDdkA4PPOuRxiiPt86lNIsZ5oH0+JGX0Xn
         hzCBFCnn4yl7IIfLjTQnThPBuL0JPwefFspHoI78YrI4TbvdIEe/Hex1ahW27ON4SUek
         ha8YkX6HSgxmHfhTY0e2+DOj/CXFK5hffiNC2w7BBDiVjdFhxZeQ3sDEyrQnWiGqCgk7
         xdO550Z7zlmt34U9XQIcqWaookZrGmlKAeoiwZUjfMQ/STVBOTl/MkU3YZWU2Uzvo4cX
         41N9/x6BWqtyMnYhdQbmxNv2+d6HvroToJ0VTia66kCtm1xloyyEEPdTziKhCBbhOtvW
         j2Lw==
X-Forwarded-Encrypted: i=1; AL+hErFqiUTKwLdYLEgGLhJLHWtlDGH7fMX2/1tlWEC+J0qmh9qc/74uVwoB2vhypf+89myXwBVT3KPUmoKDzGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl8gJNBIRsAJafzMVCUEf9VYkziiIof24wzGjTAYbP6GAMCBCz
	XBGU4Xy1pDav0d0aZhCI2KizU5jbJVxUJvsZ0SsHcXhi/Dk7DqsIw1qwlOKxZvQT
X-Gm-Gg: AZFdTZcd+vC6t3z4vLFMr0GNC+dQL7SceRb1yci5VYHKDDIdZOR97RZlTGaqytv8rzY
	qBpAJc8pbaKN7zYtQBgk4gVnEGhWUjTfw4eC+bl9HiiMcpAvvXeKviAoFow8JqFw2PwC1EdqFb7
	U+btACVns5ENO+AACrD5Sm4ypig7mApshaDzaaUry3NMETaNyLVcarX/kmTAdd4f6BNNcRwVBHJ
	CJWtL+Mp1ktZ/+ryv14GPW+iFR9ETgRqPkBiH/FXShGbTmbinQ0SWibpWqknrwhIceY68aV4/pq
	/JINxQhkkunnMsXjjnviAYAMb03de6P2cwT/n6x3TWlL9kSyGjsBiHMYXK6fFPJ6dFdVmpCe8c7
	xTnrplBPHzxXtIfGVDDYkUzeSlkjp2858u6z98YhcIowG2bSJKwyDEXpxJAFyjhocCPerL40Alx
	G95l+ZVbE4nMAWc4j03afGAeRV5iQ//WI39dLgw24lg9zn3wxSwKHwbZ+6QMej205uFqZjCeRxO
	1lle4LD1NH/w3i+6U3wgGVZlWmX3zdp/XHwi4RfHfhcoOUgDn8q4g0vICU1RYcm454V2g3qlLSO
	rOlns0ikdihshUonhtUGUdMYx9dRevYJcAjjHboKURHhLV6fLWvb9AfgBIzdpQsr00JN/G5gTSs
	6w+rbyNQ8wvKU
X-Received: by 2002:a05:6102:6885:b0:7db:2e75:9d98 with SMTP id ada2fe7eead31-7dbd02418cbmr160685137.29.1797357223705;
        Tue, 15 Dec 2026 09:53:43 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a170204b17sm946414241.12.2026.12.15.09.53.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:53:42 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db1ef651e3so541845137.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:53:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtDfuYSZGwkhb2EE2RIAJbe6QSfZcNQybcXuh1nipjUl+SFPuOikKXwtg9c2MlYMpdyK5ed5AgBJViVTE=@vger.kernel.org
X-Received: by 2002:a05:6102:5490:b0:7d5:c1e0:2482 with SMTP id
 ada2fe7eead31-7dbd01a0f30mr175036137.11.1797357222525; Tue, 15 Dec 2026
 09:53:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209141839.1235590-1-elder@riscstar.com> <20261209141839.1235590-4-elder@riscstar.com>
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 18:53:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
X-Gm-Features: Aa3M54rgRmWjPYZY3hWKtKtDQT5XzAKLzTMlNfGxx4g3av--TcujzoLl7yQ7P9c
Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
	alexandre.torgue@foss.st.com, marex@nabladev.com, 
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

On Wed, 9 Dec 2026 at 15:18, Alex Elder <elder@riscstar.com> wrote:
> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
>
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
>
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Thanks for your patch!

> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>         help
>           This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>
> +config COMMON_CLK_TC9564
> +       tristate "Toshiba TC9564 clock support"
> +       select AUXILIARY_BUS
> +       imply RESET_TC9564
> +       help
> +         This enables support for the clock controller embedded in the
> +         Toshiba TC9564 SoC.  It is also required to support the embedded
> +         reset device, which is represented as an auxiliary device created
> +         by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>         tristate "Clock Driver for TI TPS68470 PMIC"
>         depends on I2C

> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -574,6 +574,7 @@ config TC9564_PCI
>         tristate "Toshiba TC9564 PCI function support"
>         depends on PCI_DYNAMIC_OF_NODES
>         depends on PCI_QUIRKS
> +       imply COMMON_CLK_TC9564

This conflicts with commit 50116671ec4397e3 ("irqchip: Introduce
TC9564 SoC MSIGEN support") in irqchip/irq/drivers, which already added
"imply TC9564_MSIGEN".

>         default m
>         help
>           This enables support for two PCI functions implemented by the

Surely all these TC9564 Kconfig symbols (TC9564_MSIGEN, TC9564_PCI,
COMMON_CLK_TC9564, RESET_TC9564, ...) should depend on some common
gatekeeper symbol, so people who configure a kernel without TC9564
support aren't faced with a bunch of question about it?

Perhaps TC9564_PCI can be that gatekeeper?
As that symbol already implies the other symbols, perhaps the other
symbols can just be made visible depending on COMPILE_TEST?

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
