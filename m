Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126633;
	b=BBzXeFWdcPdrwVtd9FsUCWkUkRC06pK9/uQIOm2MdM8WFE546SbIeKg+rKaCZ3yrgmRK
	 Ky5DBsECRxst8O3E2+2lzs8uxiRTNGp5k31Crwuv3soDPV7W3zdVTf+n9FSUgQSuFDI1m
	 7NNZ/HEMdvnFPDCHtJUfdo967veIvLOZAq1v1adFUyG7Zv3wdZ4T5/6Qz2BtfTLFMuQhH
	 VAl9zxxO+r2/TsrAwfwB/bScffy/hJl5595Q0J5hmB2+7kqcjanchRnrgExDJ/gjrEG+k
	 6DjmB4BIWjNwro4w8gqxUPc6mb3MT+nTmlaqs0/GwfWxkQXgArAzpx+2psMkvfdA3nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
	b=m8Qv2WR/VzVdJ+3p/fH1h2Z2g2LK6QdwidpxD7V8w6bCtfjRqAOgyDFViOmtPiF5mJTO
	 NtFj/8fX7HWURUYWogmpL8GGZ3nsqLndZU+MOqlwn9we8dKcpBz7Kn0/Iqu3Ps2FceSLV
	 mtbx5JAb5oupWJZqK7s+beB100TPV/cZf0rMMXDMoq7NKSZOkbPBYiwVLxhfeDHXWWZfA
	 QZdMjeA3Ea5WZDoeYW4nilpb250NH/Su8iPTsddYF5Xc7uTFqPxV3QxX4vKc1JJYgdsFB
	 6TxVrkbHfgyvGvh+Rjnyow+37IIqoKBQWTs+0hbBPoc7GARMnGBcOR2kvrKm5JwrBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKDCBvaX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKDCBvaX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso20916615e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126631; x=1798731431; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
        b=BKDCBvaXNXJxulA6ZmEbr+5Mpae62UY0zWVwCd0x0gTq5ffMGkqISfLUICvfbtvcVE
         9XWHo+qg4TDlV7ztMZdJMe6fbgprO8TyKRAAY8Is7ud7p7iEQZIM0bTOz85FxdCCXlUe
         U4Ho0uV2ElcBlMF9HAxfsPc/WcO4Mn4XcXDKvPJNiEwjkKfApoCaAaV0Pmvz1ynU+Hnp
         OuVi5E5Gy/ZjkInpjDvbF87SDeJPdcrfAqb3wDpkAvdqlpUnoVpt8nayXlv+1l5/nVZS
         vLMz2XArHUNrcBP6Y5NQmD0O+6u203jOES/awoRcGV4F+ihSCezbOYIcUPh8xWI8GngR
         kaEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126631; x=1798731431;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dj618/PH3CPPVMopnbV2QlGjfdaqLmdx90GMqVNbIwI=;
        b=xcX5ATNCRK9HCNxkr7g0wwQqYXhH6BHNtqYMrCfaRANT5zGLFNzJzVhZ4OUhV618nd
         fwlXs724XTLapGBtSG6o3cGJp2fr+1n5t5pYhzWOeHgkyVfxV8/b5JpC16DatohfLaSI
         RRS6KIicoqcvDCyP4wvwZpmE7hbKLXo7OQS3ARPj+XbQDhdmOKj+8HcQfspozM6ljqKj
         nvprMsUSR2cZ+JLYTClg/itkGMMhj8aH1QgU6d7rYLQHOlSvqXL65oo9T3VA2jZLjaQ/
         CiKY0JcqYMl/JUe7stUbmssEHnIOHKvh+I2LnNKw9WzXI3co8dLgTyFUpESoP8ZBtXQ7
         4BKQ==
X-Forwarded-Encrypted: i=1; AL+hErHuJ/gRPH7Umc2fW03V2E4S9aQIgJhaNb0neUYjIJy7tCGCHDWw4z17j6tN0A7r7kd+oZFTl3kstCSTEbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0U8M58dJlVr/uV7nvplwGrj+JM9fLj5ne/cojwYUSWNWirIsd
	X7vjcoctprftZA+Stk+1UCVcXV4FI6I/iJa9X+BXmNPayCJGyjBidEuI
X-Gm-Gg: AZFdTZfqxZ6QPFiWD3WXZ+kr1V6zHQiDjMZA0SpzUpvCCA1zmgjfqiT4WergiE9VQtu
	6fcmDdv2SFQ0T3GG33sqM5rdX1pLBPP+aplQUEwcpjitbGKG+iPSwOgm4WeGxK9Ym+rHsqi/YNc
	jQ8j3uE4yT0phefGG0QzkK5HAXpkahJ3JoIV1gFBzdyx7pUtyZCz94I55AExhmXwO2FDkiyMbOe
	0ihJUvQxFcVg2e/lYlP3VtRKYZCmMtp61/9xPMI8x7QSqK6K1TWsqwppHcbGvE1+Sawe0UrN/gL
	gsyUgaEEMlXx8c2gaCvY4CfaXWSc8vG5/sKZ5+UItuYTInlPcRU/RxmxnLYctoh9LyaXO006hAb
	D4H5g/7XegcI983YEeDDisgO3RS5e8w+/RAGbuJJeoZUDmN0fg0GQ9BJ5dlm32xAAANjW+PIl5r
	T4ro1sOWSuqmSHi3l2OdbRxh4P9UGxaOfJPbjb9I96tkTfzpwvpADL52XsE+CD4jvAYzrCCxobR
	Q0/mlR6YF5afrIU2dHcwKzcJhj4p0npubT6FZV1M2bU3y7mAluKV4Gct7npJAOXX/m6/ygZPjNR
	F4eiPdOF5vnAj8lw6D22E8c5eILSMQHqYEkurA1vBAzXKR/kLeKbNGLHEZE3Dp9kuUzbS5mmGMx
	9W7trAcaxH9yIodwXvU9+Rs+FGw==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr154119795e9.30.1798126631198;
        Thu, 24 Dec 2026 07:37:11 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm417507335e9.14.2026.12.24.07.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:10 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Thu, 24 Dec 2026 16:37:00 +0100
Subject: [PATCH] MIPS: rb532: fix RAM base/size detection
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
Message-Id: <20261224-rb532-fix-mem-detect-v1-1-78cc15b01cde@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7bsE269BXokPqWnvQQiMC6e9Jx
 4GZKZA5CWeYmgKJb8lyxApd24Dd17gxiqsMpGjsiDQmM/SEXh4MHNDxxfZC7bxRox2U9wQ1PRN
 X49/Oy/t+S0Y/LmYAAAA=
X-Change-ID: 20261224-rb532-fix-mem-detect-4dfb06c50ff2
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Phil Sutter <n0-1@freewrt.org>, Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The RB532 specific prom_init() function tries to determine the base
address and the size of the available RAM based on the actual value
of DDR controller registers configured by the bootloader. However
instead of using IO accessors for reading the DDR 'base' and the
'mask' registers, it simply casts the remapped IO address of those
registers to a 'phys_addr_t ' type and uses that for calculating the
RAM base and size.

As the result, it always registers a memory block starting at address
0xb8018400 with size of 0x47fe7ffc (1207861244) bytes which is simply
wrong.

Change the function to use the readl() IO accessor for reading the
actual register values, so it detects the configured base address and
memory size correctly.

Fixes: 73b4390fb234 ("[MIPS] Routerboard 532: Support for base system")
Cc: stable@vger.kernel.org
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/rb532/prom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/rb532/prom.c b/arch/mips/rb532/prom.c
index 8c370eb180ef..e27622b097d2 100644
--- a/arch/mips/rb532/prom.c
+++ b/arch/mips/rb532/prom.c
@@ -113,8 +113,8 @@ void __init prom_init(void)
 		return;
 	}
 
-	ddrbase = (phys_addr_t)&ddr->ddrbase;
-	memsize = (phys_addr_t)&ddr->ddrmask;
+	ddrbase = readl(&ddr->ddrbase);
+	memsize = readl(&ddr->ddrmask);
 	memsize = 0 - memsize;
 
 	prom_setup_cmdline();

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261224-rb532-fix-mem-detect-4dfb06c50ff2

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

