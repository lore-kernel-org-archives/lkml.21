Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955705;
	b=2/HLXtFm+4CTl8wd77NYM+Q/FBymTIqssRMlf0WrszVgSQD/+1IrT+2Wv2RJJiQn6TOu
	 tNVA+YqoI0JaxlAB7LDl82SOogyz7mgGv4p21xDX9olgx1vNBY30iUDyTxHRaHB3ZNB8t
	 sFTMeP0uOTENSHhicqXFx54Yn2f24fuji0E0QbWUEbcu10htSIu5WwnG+huMrKGoAG4uo
	 uk8SrzOPH/FMyhVl+5ehKerjLAekGmK2ZZ+jMRetgwBjw/hJdKJcBSjUYpYxH9ihyDaFD
	 SYPTQEEAK5/23WpexevyN0pbMlYH7uJqsJHwmN6+Rji09M9oy1S+nusxk206srYCUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
	b=02R58TsKzOg1ORnAHxS8A2qK50mnk+vdARO88kJlEGkV8uqL9BqiBPOjVGoF+M/B0YR5
	 0sWi1hJUOHIZyGfLuTsJJKT9Z+8+/uZ8fAjazMj77BUuP4KL+p6uXewgv+wO01Zn12b/O
	 4fy1g5NjfHsnDe/z0tpjlMp8hT7uf3hAdd7gstl3Rxp7kF9SvEmygRRVfqOyj+gNVO4JC
	 deLaqvP8YefP+HRQAPmSmGZtWMb1wRiQ6ffasS76+r1JqHaSX/YNtR9wYbVRTqX+CRHnK
	 wl4Q3E6LP8ocS0PtRXL8qf6jagziLGZ5GEjdChJlC1J6NtbYVxZ9/NgXZ9XXeyOitkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6TYJOYG;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CD6606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CD6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6TYJOYG
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso929367a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955703; x=1798560503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
        b=r6TYJOYGvnOFSPelBIwQK55TWlqXI+JG4bNJ/8gU0fMft/OOJrZbXt8gzKBhXbGS9t
         E4+mSagMV6vNxcR9owIYhMmYK4Lk/X2v4xOqD86qQvD8GK6+ZzAjkgp6TkY5fxnD+rcJ
         UXk7gFETYKzZWKJHqomtW8Iw/CiEJGc/Wsti5topLG9ULQZcSBpnIOyXB/zXgAMtrEqt
         N+0Gy/6W5t8Ks/pac9sbgeEZSjibc+wi0fy4jhV+E9yqDTB5gcRsYw4z41ntejli9iBJ
         yiGWPzugqsbCNX9yE7wwKouoFu/tKEaIpkJS14yBRRxYRhkBs6q/Oiv8wAPpjEeoXvMC
         W6ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955703; x=1798560503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kyACc2Vf8Cwdc0cznLYyFRiibVKZXrCy2sAhXDLpzk=;
        b=ZmM5wIl/YIklmcYIqG9bS/aewImaIqVtVB4qepWWhJqJST5/vDvs4zu4oW3zKfRI4k
         adfoXUPLO9C8sSg2g3XT/zmibHDSsL5x8MTygmMw3scyyStq84opaXTmmCbwROzU5Rd7
         8sh/yJ0E571Yeec98qHN47tqffJox3Ll21hh9QHDJgmC+Hit60TuTkybiNNY/8DoLI0y
         eNiFSyMh4ET6NKqki0J29Ra+T5tpmYvCSD67KwzD14FXo784tGqEthMTjEchLIjhJnpH
         jLqFgskMo0CyukOctHXCXjRNeD2bqdQ/KebCmZFiLdPGARGIGycqq/b6m4LVEf3j1gai
         rTkA==
X-Forwarded-Encrypted: i=1; AL+hErHNr1pYcJU67hQy9CWW4iCAdOgFqdLFs5T125gH7ysAhQIMzqsLrdPR17rgGDsQAE/cBWgxrw+QZAH8sW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjdRj3bEtu0ikjx/y+ZSz/pW8xqyJsyJPHZZknOVYPSstYPvgr
	EIjqohxRXWkRvAvtK14KzBQnJjTNTtMdCSrxBjg60kDkbVEOSj67awRx
X-Gm-Gg: AZFdTZftaWx7tIJeb1ygLgNbCdDOA995K01QWdUcmFQpCZ1Q745H01Y/e2625kzTMOi
	GF2bS3hjmI3Q+rj9cPzKix63JQNt0f060+l4IK2aObTXcB9erDyxHuBq7otW0gqKp5Cqzigvyjn
	arecTsczKbMq28c0aGHWq4jqdfLdz18KZk51MlgLy5Mbhu3jx9aDDmn6LBjpZWh1MY9ovftchQQ
	UqbdD7R3sghiRGY/susQbAJoDjeuL21aCm56Ma9RzGmIz7zmuiAI/631IvJt5nMt8G/rX6FH9VW
	ibqNVbWRmWfdIM5a7iuXI7A+psOZ38hhqKJqle13JOdbMJ/BEQzQ9Yap5X6id13QtND7tlSsZFY
	Hpeh2TpySQNirx/Qw7zmEblnzFtHs8oV7cLZ49VKDVOc5jXDvaMUU+XR0q5d2PZ5x0wjdQ/mGb+
	6I8SEvTze+fd/BF/l5FRveMtMlhhQEDtjVUVL0h8Cb82PcuMfEv8oLSPLXY/Qpjldbn9CGECue8
	WwakIdu17miaes5/DIUk2mDQVa2d2kkeOJfaHtL+a9sH/dT7AxcRHNB1EYJk9C2ClkuBmLQ71xl
	WPP6s06WShUiMbDQu4Fbl12YrvFpDmmeXQ+dlli+HU66GyiuJHAx9D/aqP5liWZhJmn1lkyCesd
	h
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr1458592a12.18.1797955703313;
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:23 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 02/13] wifi: brcmfmac: chip: add the BCM43684
Date: Tue, 22 Dec 2026 17:08:05 +0100
Message-ID: <20261222160816.946121-3-kudzo51@gmail.com>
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

The BCM43684 is a 4x4 802.11ax chip for routers. The TP-Link Archer
AX6000 v1, for example, has two of them.

The backplane addresses of its cores start at 0x28000000 instead of
0x18000000, and its RAM starts at 0. The RAM has 28 banks of 256 KiB, 7 MiB
in total, which is more than the 4 MiB the driver accepts. Add the ids and
both addresses, and raise the limit to 8 MiB.

The PCI device id is the chip number, 43684 is 0xaaa4. It goes into the
device table when the rest of the support is in place.

The two addresses are in siutils.c and sbchipc.h of Broadcom's DHD driver,
which are under the ISC license.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../net/wireless/broadcom/brcm80211/brcmfmac/chip.c   | 11 +++++++++--
 .../wireless/broadcom/brcm80211/include/brcm_hw_ids.h |  2 ++
 drivers/net/wireless/broadcom/brcm80211/include/soc.h |  1 +
 3 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
index 411188010f67..96065fb93a85 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/chip.c
@@ -91,7 +91,7 @@
 #define BCM4329_CORE_ARM_BASE		0x18002000
 
 /* Max possibly supported memory size (limited by IO mapped memory) */
-#define BRCMF_CHIP_MAX_MEMSIZE		(4 * 1024 * 1024)
+#define BRCMF_CHIP_MAX_MEMSIZE		(8 * 1024 * 1024)
 
 #define CORE_SB(base, field) \
 		(base + SBCONFIGOFF + offsetof(struct sbconfig, field))
@@ -756,6 +756,8 @@ static u32 brcmf_chip_tcm_rambase(struct brcmf_chip_priv *ci)
 	case BRCM_CC_4355_CHIP_ID:
 	case BRCM_CC_4359_CHIP_ID:
 		return (ci->pub.chiprev < 9) ? 0x180000 : 0x160000;
+	case BRCM_CC_43684_CHIP_ID:
+		return 0;
 	case BRCM_CC_4364_CHIP_ID:
 	case CY_CC_4373_CHIP_ID:
 		return 0x160000;
@@ -985,7 +987,12 @@ int brcmf_chip_dmp_erom_scan(struct brcmf_chip_priv *ci)
 
 u32 brcmf_chip_enum_base(u16 devid)
 {
-	return SI_ENUM_BASE_DEFAULT;
+	switch (devid) {
+	case BRCM_PCIE_43684_DEVICE_ID:
+		return SI_ENUM_BASE_43684;
+	default:
+		return SI_ENUM_BASE_DEFAULT;
+	}
 }
 
 static int brcmf_chip_recognition(struct brcmf_chip_priv *ci)
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
index f749337a0694..bbc5db6abb70 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h
@@ -51,6 +51,7 @@
 #define BRCM_CC_4366_CHIP_ID		0x4366
 #define BRCM_CC_43664_CHIP_ID		43664
 #define BRCM_CC_43666_CHIP_ID		43666
+#define BRCM_CC_43684_CHIP_ID		43684
 #define BRCM_CC_4371_CHIP_ID		0x4371
 #define BRCM_CC_43751_CHIP_ID		43751
 #define BRCM_CC_43752_CHIP_ID		43752
@@ -95,6 +96,7 @@
 #define BRCM_PCIE_4366_2G_DEVICE_ID	0x43c4
 #define BRCM_PCIE_4366_5G_DEVICE_ID	0x43c5
 #define BRCM_PCIE_4371_DEVICE_ID	0x440d
+#define BRCM_PCIE_43684_DEVICE_ID	0xaaa4
 #define BRCM_PCIE_43596_DEVICE_ID	0x4415
 #define BRCM_PCIE_43752_DEVICE_ID	0x449d
 #define BRCM_PCIE_4377_DEVICE_ID	0x4488
diff --git a/drivers/net/wireless/broadcom/brcm80211/include/soc.h b/drivers/net/wireless/broadcom/brcm80211/include/soc.h
index 824921191366..77c7acb253ff 100644
--- a/drivers/net/wireless/broadcom/brcm80211/include/soc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/include/soc.h
@@ -7,6 +7,7 @@
 #define	_BRCM_SOC_H
 
 #define SI_ENUM_BASE_DEFAULT	0x18000000
+#define SI_ENUM_BASE_43684	0x28000000
 
 /* Common core control flags */
 #define	SICF_BIST_EN		0x8000
-- 
2.56.1

