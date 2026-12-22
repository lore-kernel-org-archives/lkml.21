Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955712;
	b=N4iovxLC61ktBuBS6wUGsYPUJL7gLEWQg+Fu+OfpsLT/ICp55FZInoElX5hd7yAIREpO
	 rbLGaBqHqIMcnNDX6s4ydkMI+QB2sb+5ZWtRJ4lfCH/lApVMgDV3y36GCC52DsmV1J6zH
	 ryGlolLso1x2ga78W8i7KpP5/GNX+sh7NRWAIgGRYh4bEUL1kYS4G868J94n/NpSGIx7D
	 5EZY2uivGay0RixL7xF6usGpLpTQ/yFMuOmz09q+YGdseG4HF65QgG6lrHnedMUVgbc/S
	 /3dNjX4PsRj2YlSk+HPGlrasjDK+UfqTbJvY2V1jT2ltSQTHOlymSU9j9t3tvHwHYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
	b=qeU/o4kI6pnKdi3ImWSNCcw2DoD7Js9lqz9jigfGniXXqN8rFJtsu3i/wd59N4Thtkgd
	 wM33LHYGZ2t7bNXh53btxM8c+j87q6TWSYF73kF53hiy6OrhjvVg8xbRsPbdzg1rOJP16
	 UZx5rwEF92T/IkKM0tWj9aviivSS7gM83UEPc4qZKZ275hgKG9KZPXroMi8hOS3yyVOEa
	 q/dZY7slJwthIS0ngwL8XCIlAxVvmJfx/Is3IEWYBkAq9FifCvx1GfIVXDPz/SLuia4U6
	 h7VeS0ip4q7jnWJvoGKjPqewP/1IUECz6Wb09r4xoOXG8M58ylZT9hwqO8q6wAn3wHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sp3pYrgR;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6478360A5BD1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6478360A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sp3pYrgR
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1026190a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955711; x=1798560511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
        b=Sp3pYrgR1yXqDnbZiGuRghtJZtjx0/SLCw2565+JkSnzIl5Dwlsxq7ZeopVxOPEYLn
         pJDlEF52rIFfqucYFRpxBEwPqaetYnly3ZYAnzCwD1w9YOsPP0y7GwOm2/US8/IJBmwx
         4KK3A7fUwkToDmCYQIO5OhPEXJ/IQSLK5NOiNWVC4Jh5iirTQYWPjjt1QfcW3i3+kFyK
         5wMb0qOAe3rmK5ZrShRsXKTY+xhIOebMRBVOexoGTL1inE2rrsfpmuIlTx//F3YO0e+l
         kxD8BUt94IcxYkdiTPkgfcpJCw/chibwNLqmbcXjOQx0Tr35MdTmoO9S3ZelGk1VLCYW
         xXng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955711; x=1798560511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XDawZVSZXdiJH8tbKsEGV1fflSuiXraG0rRwty9dlU=;
        b=aolNTsslgSG5mYI5NcPFJi32XSZ+FG64fvCnnEwN+d8g2HWWVzOFsRhXu9944GisOR
         nyL+99ODwyJyuqEwokuapGosb4t4EBXPkoN5nZmVkp09m7PS9TCYV5EWhJ2v4f3ZP72H
         fpTzpvYe/dEV191T0rn5nVneK3gRZALjKMdzIcaHetvswDpJuaM5qSyts6cmSp707kPu
         sfu7Whu7AsU/E/7KjV3qRrny0dMysz92FMPXggHovg7bu3n665OiopvQs2ZFYK8qNH0L
         qP2OkEt0l4K8SlCQfHyO/5yr5joXpZlgIoNfgeZeRCFtmph1hrxxHHfMBGQxsDgHCII1
         bvxg==
X-Forwarded-Encrypted: i=1; AL+hErGnuWIIM6whapZWXpe67eNnI+WKoRSX1lnuuhh2VA+2o26d1IhYI21Tg7q7yjRcJcGpgkO61ElergatNPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaVQY+x281TBB+RrkEAnOd5TAF07O3fTY5CITdybG5TibdDeqV
	P5zASDpsqLDP3zvae1UkXUTIS1aNcvdEp2r5k67NBMshR3GiUCnNN9sm
X-Gm-Gg: AZFdTZepDFY3Ki8DkSZh1IsJqKaOcVN43HMMrAAkrvwjcWhXDb2mFMCEkpe1PjnEidH
	9nWw3KgFg+8fuKzVBnVJL92t0Sn/Yxz7OJgEi6iKmji8+Cxo2i1VQREZIIWz/sUXa710o9PCdbM
	qZCiqRSiGq4rOwh9SraIWycHxgn8PWc3Ln9OhVQLvhts0uWx4NTffFB6QxSrsdv6a7ZemOh876U
	zY1Ebc7euiGSvt2albtO1I8cKNhgdfIrzU13ZsqkGsnbrRiip2FNvgsl9CCd/Z4vZ0NBtctAJ81
	5+fhnaLwkQTzBtER5+J1RMyHAM2QLRdBMJ2r9bc+6hDpJu3E2eVoAGvvNjgKAv1MMxxbK3zoaX2
	mkWMTY+tHjJhxB0uq9Z1ZLCLF/irIXMGKuXBJ3NyzFbigM+U9B4jHz4pl4m20Ormdlz9lVdfXvV
	Gq/1v+TO2VtKaJtnn81xcGbq9qY9DsUrZdwfyJxOy/GQelWNYnLmMr9RlZok11xRyBc6PPF0Pr5
	mXPRYr4yZx9rxVHo0BkV0v46Mms36tSvopaJtJsRX8c+9hXJvufTbEwiPEr33DrxhlHcZFLoZKC
	Av3jHoaXH2k7FRRk9hKEeejbWpYuWADhh/Nnynj3X+6fdDJnQV0jP2WrEO04F5H5FnetWTJnl/Y
	M
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr1310632a12.39.1797955710831;
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:30 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 13/13] wifi: brcmfmac: pcie: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:16 +0100
Message-ID: <20261222160816.946121-14-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

Everything the BCM43684 needs is in place now, so add it to the device
table. Both radios of the TP-Link Archer AX6000 v1 have this device id.
Broadcom's driver knows others that depend on the band, which I have not
seen.

The driver needs the firmware as brcmfmac43684-pcie.bin and the NVRAM file
of the board as brcmfmac43684-pcie.txt.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index cc4bde5236b5..40986c83764d 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -71,6 +71,7 @@ BRCMF_FW_DEF(4365C, "brcmfmac4365c-pcie");
 BRCMF_FW_DEF(4366B, "brcmfmac4366b-pcie");
 BRCMF_FW_DEF(4366C, "brcmfmac4366c-pcie");
 BRCMF_FW_DEF(4371, "brcmfmac4371-pcie");
+BRCMF_FW_DEF(43684, "brcmfmac43684-pcie");
 BRCMF_FW_CLM_DEF(43752, "brcmfmac43752-pcie");
 BRCMF_FW_CLM_DEF(4377B3, "brcmfmac4377b3-pcie");
 BRCMF_FW_CLM_DEF(4378B1, "brcmfmac4378b1-pcie");
@@ -115,6 +116,7 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_43664_CHIP_ID, 0xFFFFFFF0, 4366C),
 	BRCMF_FW_ENTRY(BRCM_CC_43666_CHIP_ID, 0xFFFFFFF0, 4366C),
 	BRCMF_FW_ENTRY(BRCM_CC_4371_CHIP_ID, 0xFFFFFFFF, 4371),
+	BRCMF_FW_ENTRY(BRCM_CC_43684_CHIP_ID, 0xFFFFFFFF, 43684),
 	BRCMF_FW_ENTRY(BRCM_CC_43752_CHIP_ID, 0xFFFFFFFF, 43752),
 	BRCMF_FW_ENTRY(BRCM_CC_4377_CHIP_ID, 0xFFFFFFFF, 4377B3), /* revision ID 4 */
 	BRCMF_FW_ENTRY(BRCM_CC_4378_CHIP_ID, 0x0000000F, 4378B1), /* revision ID 3 */
@@ -3642,6 +3644,7 @@ static const struct pci_device_id brcmf_pcie_devid_table[] = {
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4366_2G_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4366_5G_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4371_DEVICE_ID, WCC),
+	BRCMF_PCIE_DEVICE(BRCM_PCIE_43684_DEVICE_ID, BCA),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_43596_DEVICE_ID, CYW),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4377_DEVICE_ID, WCC_SEED),
 	BRCMF_PCIE_DEVICE(BRCM_PCIE_4378_DEVICE_ID, WCC_SEED),
-- 
2.56.1

