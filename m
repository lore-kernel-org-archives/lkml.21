Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443978;
	b=HInL/p8V9Y3GWP4NL0z2Xz+HayUfzfbj/gVdyYKtMYyyEwYeX+fWvin/FTkpjaBZPE/6
	 zmaTJHLF+lJh3pVcuxL2CpEsDNuwmT4R0r2yk3Edlmh6JurKsA5C7kdziDfs+3WhZVfZS
	 HbEX/Ty2TpmL7udvvzQAEYCiAYvCNTcmSASJ2V8QenJl7yVIkaJ28LZxI2X0XdtNNgeWc
	 3pnJR180FV4TXv9SRnP99iGiQfQ8JV1qrEnutxjSzeD1UyJQ7m8UdgUR/dd7nLiWKRQhx
	 4H6kiglSfmjwI14MhKHewtdqlBXvWE4UfAvC3AZYdTT8h2xojGbFXMUWIKb1qK/AeiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7NLXDM1Q9d2gL3Xh1KK67XvnO0Jz7HxCUKK4fWauvpY=;
	b=Z1bkkM6EKWAPlf70ZYp9UYHKJh0p7HO/LTtzYRBWdLXrotwupxdtU5ki1zKnLo+YGINH
	 vkQG1zhlZo2FzwKoANz0onmoRnvjrX3p4qz+dHvzKpNAJBVMabvemKA6AMG8CYsC5AQrx
	 dHOI4zIUs5dQRdjr5mp5PIPqkCKwtt3T7BIsYmMEyO+zdJWOYCKK/i7lSOUOtmus5TPP5
	 Q+kZsKob7TX6GIMcWIQpG8WvGnNMmduyBBuf34b6E5SiW+DbcpU6fDPakhXInc/ZH0LDO
	 97+tFPYfMPd3/itPUPmeSVPBoZ9xJ01P24HQeVKasrdv8kiY3fPzQZ6WW+2dUpFQiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXvvIbDx;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B89606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXvvIbDx
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so3608005a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:46:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443977; x=1799048777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NLXDM1Q9d2gL3Xh1KK67XvnO0Jz7HxCUKK4fWauvpY=;
        b=HXvvIbDxkSA2Dx5aC3icgx2q4exrNkO1MGQxuSBS0yqVao8qOKXiF6+7p6PdsofkL1
         sqFIRvq8yj5Luy4+vW5/ui8wOHFHJA2H2CqAtTNz72umYw6lxaCjln/DvYUxQoT/UAfp
         NeXt3zlGeydAMGMLf2VxuBRnPHnor8UG/h3hVXtZ2ldWxCSjpCNIiMHttN0G/5MtnbOB
         iHbjBgjeMQFAfLwyJaSRuKWL4J7xU2wDoqRhzdS+5TxNKMZRv05kV87aylBcOYA1wNMp
         ngTvMFplP0SNnLvNXhlrvHNgcitGJWCPk/WITlkR1/wUCtDqM77XpLo3n2A9t/trI+y6
         b2zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443977; x=1799048777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NLXDM1Q9d2gL3Xh1KK67XvnO0Jz7HxCUKK4fWauvpY=;
        b=OeePUHM0tY6zzT+Uj5+KPvwmvNVrwclVBPIjMw3dMetEM8K8PTAcZsJlQ3OcZdVws5
         rMMj2pBsmnmXjgNGIs463FFcku24IrbjkVTc4SglXwNlKLOsraOfHIQJwAX/nA22d7K1
         FnMj/H/WtJERvjCedMBPe7GWhXxPI1IoGdi5i1vYwUjI6iEWfGLLUKuGaPJ8BHNAHM+l
         wJD0A/xbHbe4QIsOjWZ+qqCTRpqR8BCi7S7PdL5ZTmxsK7Z6kMluwm9SHYIX75I5uITG
         qZEcRN+K2QZ2rz5PBu9DLh7bwPdLQrVkTbGyxD38yrxNuiRtdCY5J/EoMl1kvoXxdwGI
         Dmhg==
X-Gm-Message-State: AB4q+uEAzg+F0RxcyWWTQemIr9xlXjnuI6E0za4JSqcvndA+WxRpW9Lj
	q7HqxLy3daFZHh9/DF0ievQRl5gAJZorWBMHjJQb3076CqcqVNwnPJy2
X-Gm-Gg: AZFdTZf8OWiEFfretheFMFq2hM6RJbCZkFaYb/pehjKTaWFpbDyZ2LpV7FFu12Temro
	iNprvBAdou6ERlb8s+gPMhWKB98Cm0dz6VVHnTTdDxxB55pvKXijk4Lg0U0wPcEKrlNrp54h9mc
	Mww9yhayoC8/ZzlyfnPCa9Ct9oQMPR86cjC8uApTXML3Sqs5xYLnUm3Xd8FAi3CDhHkAlG6fCCM
	0DbdW1Js1b9qljHpS1KmmdezK3ghFhZBd5GfYBNn7zxDds9SW2Bm/PxGW6nbtZf17m+Qc86P/vt
	SAvIFDTWRWUglr6A8OpOCCffmIWESxkj+eY3dCIwXkXN8ocxM8PH2gOB4Qc2uBYb83zXz4O/4Ww
	reLc+RB2XMq83PdpBBX8xBcDt0aJnuAG2M0aiWeT+5pUTzheZ7rBPe8bvdsPAByQe2dH83VBVzQ
	ONBP5ZDqCGXyso3Uig5t+lVHnQlz+d+nj6EPe7Yypj8uWWB8d7RNOyiFNWI8fc4LEjo65U8r0AL
	iAORnmotMSkcdv2VNgSlzI4kq+P119QqFzJL/y/jiuig/iJHOXddurX91Oqnk3fPxr5IAAUsy+x
	IFYJV3kPSev6plOYehTc1+TilMBoUecueGx1hFy1lfOWfgyoqltef79ExoLld3lw/Sa5jQ0SEmR
	XrFs=
X-Received: by 2002:a17:90b:3f0d:b0:3bb:ae46:1294 with SMTP id 98e67ed59e1d1-3bbbb7c6b6cmr15960468a91.39.1798443977258;
        Sun, 27 Dec 2026 23:46:17 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm43311161a91.10.2026.12.27.23.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:46:16 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v1 3/3] auxdisplay: hd44780: update lcd->height on font and line change
Date: Mon, 28 Dec 2026 13:15:46 +0530
Message-ID: <20261228074547.81959-4-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
References: <20261228074547.81959-1-ankitkhushwaha.linux@gmail.com>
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

Changing the line or font mode changes how many lines the display has.
for example: the 5x10 font only works in one-line mode, means height of
lcd is restricted to 1. but lcd->height kept its old value set at the
time of probe.

So when 1 line mode is set, a newline will return to row
that is not available to use in hardware.

Update lcd->height whenever the line or font setting changes.

Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
---
 drivers/auxdisplay/hd44780_common.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/auxdisplay/hd44780_common.c b/drivers/auxdisplay/hd44780_common.c
index f1580ea04215..c91677998179 100644
--- a/drivers/auxdisplay/hd44780_common.c
+++ b/drivers/auxdisplay/hd44780_common.c
@@ -286,6 +286,11 @@ static int hd44780_common_update_mode(struct charlcd *lcd)
 	return hd44780_common_init_display(lcd);
 }

+static inline int hd44780_common_height(unsigned int flags)
+{
+	return (flags & LCD_FLAG_N) ? 2 : 1;
+}
+
 int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 {
 	struct hd44780_common *hdc = lcd->drvdata;
@@ -295,6 +300,8 @@ int hd44780_common_fontsize(struct charlcd *lcd, enum charlcd_fontsize size)
 	else
 		hdc->hd44780_common_flags &= ~LCD_FLAG_F;

+	lcd->height = hd44780_common_height(hdc->hd44780_common_flags);
+
 	return hd44780_common_update_mode(lcd);
 }
 EXPORT_SYMBOL_GPL(hd44780_common_fontsize);
@@ -308,6 +315,8 @@ int hd44780_common_lines(struct charlcd *lcd, enum charlcd_lines lines)
 	else
 		hdc->hd44780_common_flags &= ~LCD_FLAG_N;

+	lcd->height = hd44780_common_height(hdc->hd44780_common_flags);
+
 	return hd44780_common_update_mode(lcd);
 }
 EXPORT_SYMBOL_GPL(hd44780_common_lines);
--
2.56.1

