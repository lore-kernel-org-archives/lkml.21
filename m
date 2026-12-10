Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930930;
	b=hSYkp/Keo0Z08ZKNyIwMaeCfE36YfTKsBv7Q6uzNQx3P//+eBnMRDMbRb20XBihVTlf4
	 vMQp8ewyXdGmo/OFiFffDmYemqzIvek7NOaiLB3OSx/J4W+6tNjxSo9Ef2qoDL9ettfqt
	 ggffxlNIyifiOcTTYe456ACpyNGCGBrg9eXcxuEtZwrkTlQKCs1GoDdCOag5pVKiEwXLm
	 K02iF3Oh2vt2JmTYfPyr94Hs5dkigdHzUYGM1au3/dGOpzKZunrLb6vbz8h5ITxfjFZaC
	 xtm93n8M3vszYjO6sQyv1loADbLYtrCAMwVJY5i5hAg9OIngG7xzrAkqEl4MhYfSzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=n/ZYTcpfCn8WsjBZsVCp1lva8KRGLl8KtG7E0TPaVT3dbQrc47w1Jf04ZDUZjr99LX/U
	 jcehRuYZUXubNc/FRJolYvdI09s1dw1qKSYZfu7Ck9XoxgViHLKYjmoM1WgDBlHwIpzit
	 YcbBYDmcVSU/AKr+8ImC3gWxmmmVDqnWoAviRv//wmlnDPLBE+6y4u3RTmhUS/WiSd4fm
	 aZNoRWbE6IVxOFvExwGAowH2u0cdXbmXb3hIFyuBTsW0QBEZW8ZPoSUUZwrYYFna2RUW2
	 nvBd+52y0D2kJItHDFlYVcXd44c8YxmIsI4oGeh6kKmyHC5Vles1Eq/nG7X8l14CtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B1060A262F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B1060A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4adf4431ca0so3345fac.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=EGUqM2lPOECoUVJPB2k/urJWmrR/NQFpwTSfAW7zhd2rjtN1mysbLj6D3Bn06a+kcf
         S+DqXncpeV6B091PTEiOVg4zRoAJQOE2Ru3nBqFCku04ERSCCfHEWXj0KiApYu+eKW89
         NE9Iqk2eK5RJ6IsPHmqdVi1qC92lEBcfzoJssOcqn7bpdaJHMAqJapOn/d1y6tiGA4jC
         v22Pc7RLejLs1bzknNtmkFTpj5PmBcD4a2L+UGWS2ia2L3TFJjS7ucpPvNdbXnRCqkCe
         9pbR6+HGUVkq1KTB4Xv4WJBJkjY9PbSxFZzoHE6qhfhmqh0hVTgYuZ6IXXj+EElyohEo
         SdSA==
X-Forwarded-Encrypted: i=1; AL+hErFVEyywOfQUEFakCklYDKFFS/m5Xv6dogK1+178xI9OlPbL2o6Mz2CG9QJ8fkP7YDS6ag9jYFBb/oo6YOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nbb7Jd3wHdqslEqLsiIBXs2KK0dGHzfI9f3jlHnEgx7d0BP/c
	2VfMk5Ofv7Q1a9gj/7LLdtFLqkYKxnV5D20myyS39Zho8av+Cs46et6s
X-Gm-Gg: AZFdTZe07X/CuPzIwpJnmck0g6bSP4Q62mxDp80RWDFblt/iKwAjltML9Q/tif5Sgn5
	VXOwvHmQEtRRx9VIiv2oqL1f2za6zyxHQakdBLa6L1fq5SIvURCdkKk/QykWNBRkxdH3OsJlifK
	My5F+8B1w/2XBr7bWb6H8w5JpFLvI011CjrkfzXMs92I/hoUd/CzSXOV0DL/YIYC+DIQmkeiqiE
	jbT9IMo4pb3AlMeX2GAwD08kPalR5YbAlBQh32pRgga8LSL6g/4vFvBS8oae/vD/R1RfA2cLvB+
	m9jKnD3wHhJ9z31RggY9i7EebjOKRIXsvqKpGnQDjG7FssSARgvlNZ1a3ugeRvmAYUrEKjzbjNj
	Ng/82+K7dqxvocTKoLzjAIkgnILU8L7/Hum09p7LobENPmTuky7LViIWjPRY/MS801wW+iJ3xEw
	vVwH+3sHw2kJuhLE7cstj0lbqWRZtJAWN6nx4l0n74/LtH4ro/67VU/lNPAiYvwBBNXm+7BsAcL
	ntZbrrmH7O8y1khrMx2Yfd/uRAT/ycPg3sn5hkxpfBeWHL4g7VL79dhnkOLTH5orYi2IZzLu5C1
	PFAKwSFf7+8n7wEQkkXQACO9GDWLYjP1YPfEX/KL31it15bgP1lR+NcmU2DuR6y6Sa+PZA5kaLE
	OSKHg5cAiVBsqhb0uJH7cnpmE2QKGPujpqZXiFjAVKjzNqK5Irlzo9bOVTrw0/QRQ/A0BYQm8Qt
	HNRVucoZwvG5ynWrNJdHx4vqk6Dcnk/oMjoGJ0+IuCzjeNV8XDp4gWjNh6r8ExN/ZDE7wdbyllS
	VssVA==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

