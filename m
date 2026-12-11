Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001975;
	b=ChGOIiRB4X/m0qp8nsa+H+24d7i7MFtQ5AXVwY7eGHkKXwKOCsDW0nMAWbIlL5CxYXbc
	 RsZI+S9dyScLuFG2XQC3bUXbGgFmJWpEWpogrroGG7IhhJ6BqjCuYusAjGRrolRg+g+k7
	 UWTv3YuYF99YJ1Ih1wjWLVYP5X9g8ZUlU3jhUA3FxPhVMFF4AWQ0L6eJpmGehuzorW2ep
	 8zxRCtO4DinJ9UoP/tdV3BJgjM6TnOO4xcvqBKltr8mwxBHQGbcMqLHkWDNeW78uFPDV/
	 JeQ0/F458BKlw6qUP1IxVmNw9DTMayvNe7Q1jRwyumcEK7t5rienBnlbhUqCuXE0w6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
	b=RBvmvg0Y108izrzD2vm/bDWaGP9iEH7f3emBqhjsQ4ly/yZHk29mj/m8I/86POW/E9sJ
	 yd8t9Tkm4z1M6Bj4h9veBmbtroBJRFBF4fzpq0HuysNWUDfZ5Kmkrp2PXdbUEQ0BLN9qm
	 UTBiDjnnUAYIJCTWdZrSr7r1vsEXtf7E06klTbwy9OscV6tXaiOVZ0OmWG/43evh/17fx
	 pGKEvrKum0UJVoHbTLtTIkhc6fugSizWvDMcaHEt9+f13e4Fjq6qxOAcvLLNWCVi0wCYq
	 QtxGslj4iAbASHHII2FRXp20wkoZ+tAADMIy8CJuqmxN20ceGvizaviwaIiG1NDZgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YABdevbg;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A15606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A15606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YABdevbg
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so5605975e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001973; x=1797606773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=YABdevbgMOMUe1u4Nb+39fo6oYPqlGo+AoQ75FxU7BQbNj6I+cUF7Xx+YdCFnET+U6
         E4t4Kd1LdQNgOwxbg6ZHy6Ypab/FKCiMb7D7EGe9jZusBiEvoIJJmdR81bJ1UmkBtAuM
         /W5OUu+j6YywgQE8Qo7yFU+ZjSp8/s/iAkDjnZXB6fOMp1IUhI8yTUrEdkj1Tx/ERaNJ
         N1/pw9HpSGC3R5pB9LJ//uOEHbKoed8IdYUymupyfClNkvh+ouXvxQunVB/TEusJr3SW
         TlKDksge6umWVwVUb8qP/Dz5BZFufdvhSYPrPlkVjYkD6Ho4KmLjW/ny0uve4lZxdTrT
         +RTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001973; x=1797606773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZSjXZcDnEFN3K1fFNx+nn4GUHDWnnbZ7dn9QfDpKbjM=;
        b=2HrCPN8g6y+T0NV6YZojhjwXFHtUZwe3szXv2gUmkn7PtfBs2uHhOW26TDsKIyIlwf
         vbJVYNIV2tpLvf2OXutS8pzx4LKWO0C8SwI3BJA3rl571/EcbnUXBbr81JeEShqfajv/
         gF+nmXBbKXkX+IZMso5H1kG6rh4Q1Kcy6LUGVWhGMea0h2jtaMfGFZvTbWY6bYjFfZyp
         uGAtt39mkxry74/tjM9f6SgZn2uyBiTQe7X5y5L/pLtU/d8QYXlfr+42MtXO/LW+DkGv
         ip0uvKPSNm+G/kM1HvYT4bZUyPil8fDEsAlMer6MQan5Wquflq0BA4y44ovlvwNt6F0p
         Dhfg==
X-Forwarded-Encrypted: i=1; AL+hErFkaqXLOPRmlaKq3OhnhS6DerHjbLMCWv/W+AfQDqU+6JbA6eBFQiRisUuyRWbSQcxFWA/VmChk9cAFcYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c2mMLjW0tnRD0/uhbPn0GrNHoR5ymanQ1C/YFTxGN+3Tn7mu4
	PJA//wtZ9fgWjSQiIyBtuyQxp03sFogTQoDQtkXzAgvMjz9FB5Gs275H
X-Gm-Gg: AZFdTZevhhEVMrX5XZyN0HaaXYUQX7iXGtfCPkQKPGgeUn7SuxJv25enUmrYOddTEsl
	fUEv21SakfG5r1T6RfUI9089Iisgz6KqlYKwZCFvGcwukj0Y1j3HiPg9YkSAHy2UwB55w8QnY8d
	rY2OEpldTtvNOvK7nki+jfrAILMFODToxSDal5Wo5vU0n0YgXq+6tqis9WJk+Cyk3sa4CKen2s9
	2fgqQ98gmJnz8gr+0q4yhki/qlvJ6I5aWoXfubIXxtlI4BRZM9fdpYG2FHCDWdvojEhI1TFFEQ0
	ABWZfejKtvtuwcpIp2t7auSYBInEi9TT/FzUImtpbzCIfLEV5zHBKlLbeE+5k/xrH4ckbU3Ruo5
	c7OURYmBG0fTVJlGK5pYqYkF4aPiWlG9Sn6BRPr5/+AgDGYWFwk5KCgjsiv/uQEkrQtA5oHPHf8
	2f5vLsfuAUuoM1TCKWMbNYvVu5aXagMhcwd65vWxzvYS2f2UkHTlQNwuqlAv5GRbvLe8nOUmh4a
	nk1MdZb7LByGGj1HO0zsEqJ7u5+s6WU1IXKr2wt5sSgSkT7iycNoQYpDIPXBCfNcykJGcOB0uq/
	obRx+hkF2tkFh4XQTo/1iS8QEOn0RsqGB6xAJsXeWUSmbuL8FLE=
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc27a20152mr66544875e9.19.1797001973370;
        Fri, 11 Dec 2026 07:12:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:12:47 +0100
Message-ID: <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The MStar MSC313 and the later MStar and SigmaStar SoCs use a version
of the DesignWare APB UART with these differences:

- The USR register is at index 7, not 0x1f.
- The CPR, UCV and DLF registers do not exist, but the CPR offset does
  not read 0. Skip the port setup that probes them, and set the port
  type and the 32 byte FIFO directly.
- Gating the baud clock while the port is in use hangs the bus. Do not
  change the clock rate in set_termios(), like for the StarFive JH7100,
  because it gates the clock to do that.

Add a platform data entry for the "mstar,msc313-uart" compatible.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Rebase on the platform data rework, as asked [Andy Shevchenko]: a
      dw8250_platform_data entry with usr_reg and a quirk bit, instead of
      of_device_is_compatible() in dw8250_quirks().
    - Set the port type and the 32 byte FIFO directly.
    - Do not change the baud clock rate in set_termios().
    - Rewrite the commit message.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 drivers/tty/serial/8250/8250_dw.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e459593..5f90a3b4edf6e 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -34,6 +34,8 @@
 
 #define OCTEON_UART_USR	0x27 /* UART Status Register */
 
+#define MSC313_UART_USR	0x07 /* UART Status Register */
+
 #define RZN1_UART_TDMACR 0x10c /* DMA Control Register Transmit Mode */
 #define RZN1_UART_RDMACR 0x110 /* DMA Control Register Receive Mode */
 
@@ -53,6 +55,7 @@
 #define DW_UART_QUIRK_CPR_VALUE		BIT(5)
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
+#define DW_UART_QUIRK_MSTAR_MSC313	BIT(8)
 
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
@@ -601,6 +604,13 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 
 	if (quirks & DW_UART_QUIRK_ARMADA_38X)
 		p->serial_out = dw8250_serial_out38x;
+	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
+		/* No CPR, UCV and DLF registers to probe */
+		p->type = PORT_16550A;
+		p->flags |= UPF_FIXED_TYPE;
+		p->fifosize = 32;
+		data->skip_autocfg = true;
+	}
 	if (quirks & DW_UART_QUIRK_SKIP_SET_RATE)
 		p->set_termios = dw8250_do_set_termios;
 	if (quirks & DW_UART_QUIRK_IS_DMA_FC) {
@@ -864,6 +874,12 @@ static const struct dw8250_platform_data dw8250_armada_38x_data = {
 	.quirks = DW_UART_QUIRK_ARMADA_38X,
 };
 
+/* Gating the baud clock while the port is in use hangs the bus */
+static const struct dw8250_platform_data dw8250_mstar_msc313_data = {
+	.usr_reg = MSC313_UART_USR,
+	.quirks = DW_UART_QUIRK_MSTAR_MSC313 | DW_UART_QUIRK_SKIP_SET_RATE,
+};
+
 static const struct dw8250_platform_data dw8250_renesas_rzn1_data = {
 	.usr_reg = DW_UART_USR,
 	.cpr_value = FIELD_PREP_CONST(DW_UART_CPR_ABP_DATA_WIDTH, 2) |
@@ -906,6 +922,7 @@ static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
+	{ .compatible = "mstar,msc313-uart", .data = &dw8250_mstar_msc313_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },
 	{ .compatible = "sophgo,sg2044-uart", .data = &dw8250_skip_set_rate_data },
 	{ .compatible = "starfive,jh7100-uart", .data = &dw8250_skip_set_rate_data },
-- 
2.53.0

