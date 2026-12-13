Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161703;
	b=YV+DRxb3vzV0QVNKWzKSup3PIyFp4lA5yBT315eo1U2zAQ3kZze1MKsOJ0aocCTJiwZo
	 xHDh9WCqDPbMkTUxVpkicv+igCYah1DW+KDDDQpCINAWW3v+cuj1fNx7yyryfVbut9z9y
	 WIcihc7Ff5k1MuVt9of7mDz5/2iQm9+av64FYYbXP6xrqpxwPN2xTbMb7u4R3yWwzSc9d
	 bypqwhyvkDyh6SMztZqsCsl9b9EpY3Ll9x5z0qKe0Wi++iSv0uvsmbuDpa/UUqz0fk0Xf
	 qeauq3ZaxUuWTPtVg0jwUdfSF3RVan68LVj120p+ycdUcdBf70Uo1eVftr1b5+DYNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
	b=K9QyJ/X8r8UyKCNRd/4lCjJ/ObQsyfURzKAPB4cwKsZQ7ZsHlpQ+PE1Kjli8v7pE6/hQ
	 MYCDtVKlHcmxL4/jwhjJ38/3BvXDuXF7pHT1vtYGy6RJsvUSx0/hSMLAlu70PyoYh3P5M
	 G2Hd4LzNTvSpbut7MqWLKQL+2S7EMhZD1UVHxiQjlRin/078Q25bMFhNHI0vcaoamzWRP
	 qASCYiTl9kf6ydAel/1xHdT601kVi7KLiK7VH3yCx/eG/650ZoVVdiQTIfI4gjJqAg1iq
	 HX1UIU6h/fVV1SsB6AdE+KC04w51HUH2QDumA2iKeNBjgMvyiQn9jwTIlZCnUHzIw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJdXzoYu;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F86606B117
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F86606B117
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJdXzoYu
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50aaad19fbso228089366b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161699; x=1797766499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=DJdXzoYu6fuJYdrMuufwiwuo2xh3TVYvXrcpX6+BIeToqlp1iG9LPMcUM9A48tqVLM
         7u247deonNSrN7JdcDqzqyJI1FfblySRK/HT2XyPXayIK9w47CVg81YVrhHOBzSTvWxZ
         8MAhgYYjbUsMgQhWADktZufSqyU4PNEzSvoJB/YNd4vWr/d3nijkwtYqYvCbYM2azNLO
         4TZTYj0L6Zwk0NPOt0cjULCZIG4JVjAh4tqFZXRxtKZdYXVpFSemoadqTu6Dyjn63Ym2
         HL1dkdZu7llU7Bbn2maCpJLsgpANJYAsCJXjyNEJY0KGB/T9TQHtyArc2281d1j0Hspz
         ND1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161699; x=1797766499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=rnIbjZwMHxBP1HywX6Q1h/0MgWjfwOn7zRsJgVsPUvLTf1zpSlecxh/0VagpCpRPiK
         A1o5OroM/Hqr88m/3EpnvfI+fA9OJ7S8dQr7vQzSOUIla5MQkFH/OfwvCrdYzKT2kaed
         5nEs8jQgNwInBAgvjLLGMid3o5V9lnKP7927H7kATh3ivNd+gO2FDu4cr+rZZTwIOUb/
         a2u765gGmkzL4azqe6SldQqCEtHx9F+yszrVGbPA6PBVx71ryitelKCsRkQow/sPJUXK
         YzBRK+f3exeO9mjshZyNmO8gvI3KV8RDKAlkH/GMr3sc1q7xsMvNlwn648NkOfRQWA3h
         ZlZA==
X-Forwarded-Encrypted: i=1; AL+hErEvz/ssWHdyVndkl5rgc7455kghoj2heSMsyorzyKinLqVGVDPGJeCSYgTrQDE20nrjWqsWE/KhUm4tGmg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OHPRrV8ONlLP2OS3QaFdGYM25yIWvIT/X0okxtyKMmH04fgKi
	zNQv5gDzF+4Yv7IVdhxgrDLHRkhR7mMQTWj2Uopw1D8bKDSx4n1k8Jl5
X-Gm-Gg: AZFdTZf31hdrwtsdgUNPWqOUvfx24uM1t6sb+Syf9WksUX0DRZmnpGgn0Ga1QbDxFZL
	6KfioR97qQggJNdh9JglwbQG5fQVLw9zgafccNwqBtYQu/lDI6KY95guqtW5/DZLI6Bed6Mircg
	rI3O2EpcVBtTczUh7CQDWgyHN/jTuNJiy0YQe5bmKOJ/B/oAD8eX9aTj1WdU7SjO4fF8BbR9hPh
	vA1XzeE/FAaZJ51WcdrnaQcyZUXH5wifyOn5Av7mKuzr7k91h7XAM/b6c9aeVwSIXP+NHFUNpvN
	0eYh9kDvLYaHWoTGqjFly4zwJCm5WO3kQsWEcbN8T0va+b+AiGghe+X2kaaAguQqnuCqfQqg2/k
	/gO6MGN2S/Zfug4Vl8vTDscMaOW0EgSzl8g+IQ86sHaXlLEHvznv1uHdY4GoAgK5KDA7QIfHU8K
	oESUgzKvZqboU7O89/cBwVh1ipNLy2eFE8m+hiI3PNCz8iasy6GynwC/wpgN1e9F/4hmjbMNHoH
	NUvnumW8USNJei2Q/O6WEZXTOx/BAQAgQU2OWHOibw+Nhsi7yR01BegnZbNiEvsjaBYGitg1nWy
	dF4G3I6JB1n7nXBKGmY7Q0YYBQ==
X-Received: by 2002:a17:907:86a5:b0:c52:77bb:df6f with SMTP id a640c23a62f3a-c55edd7a134mr175172366b.28.1797161699332;
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm56163766b.83.2026.12.13.03.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Sun, 13 Dec 2026 12:34:00 +0100
Message-ID: <20261213113411.2139181-26-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the brcmax driver and add a MAINTAINERS entry for it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 MAINTAINERS                                        |  6 ++++++
 drivers/net/wireless/broadcom/Makefile             |  1 +
 drivers/net/wireless/broadcom/brcm80211/Kconfig    | 14 ++++++++++++++
 drivers/net/wireless/broadcom/brcm80211/Makefile   |  1 +
 .../wireless/broadcom/brcm80211/brcmax/Makefile    |  6 ++++++
 5 files changed, 28 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 9ce38a52a838..101efc7c8b13 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5345,6 +5345,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
 F:	drivers/media/platform/broadcom/bcm2835-unicam*
 
+BROADCOM BCM47622 802.11AX WIRELESS DRIVER
+M:	Wadim Mueller <wafgo01@gmail.com>
+L:	linux-wireless@vger.kernel.org
+S:	Maintained
+F:	drivers/net/wireless/broadcom/brcm80211/brcmax/
+
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
 M:	Rafał Miłecki <zajec5@gmail.com>
diff --git a/drivers/net/wireless/broadcom/Makefile b/drivers/net/wireless/broadcom/Makefile
index 1a8384daed2c..fb42a9b4c5b9 100644
--- a/drivers/net/wireless/broadcom/Makefile
+++ b/drivers/net/wireless/broadcom/Makefile
@@ -4,3 +4,4 @@ obj-$(CONFIG_B43LEGACY)		+= b43legacy/
 
 obj-$(CONFIG_BRCMFMAC)	+= brcm80211/
 obj-$(CONFIG_BRCMSMAC)	+= brcm80211/
+obj-$(CONFIG_BRCMAX)	+= brcm80211/
diff --git a/drivers/net/wireless/broadcom/brcm80211/Kconfig b/drivers/net/wireless/broadcom/brcm80211/Kconfig
index 19d0c003f626..64b275d52a3c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Kconfig
+++ b/drivers/net/wireless/broadcom/brcm80211/Kconfig
@@ -22,6 +22,20 @@ config BRCMSMAC_LEDS
 	  BCMA_DRIVER_GPIO driver, and it only works if LED support
 	  is enabled and reachable from the driver module.
 
+config BRCMAX
+	tristate "Broadcom BCM47622 802.11ax SoftMAC WLAN driver"
+	depends on MAC80211
+	depends on BCMA_POSSIBLE
+	depends on ARCH_BCMBCA || COMPILE_TEST
+	select BCMA
+	select CORDIC
+	select FW_LOADER
+	help
+	  This module adds support for the 802.11ax d11 cores inside the
+	  Broadcom BCM47622 family SoCs (for example BCM6755). It needs the
+	  firmware file brcm/bcm47622-d11.bin. If you choose to build a module,
+	  the driver will be called brcmax.ko.
+
 source "drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig"
 
 config BRCM_TRACING
diff --git a/drivers/net/wireless/broadcom/brcm80211/Makefile b/drivers/net/wireless/broadcom/brcm80211/Makefile
index 88115d072624..33c0158f3c0f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Makefile
+++ b/drivers/net/wireless/broadcom/brcm80211/Makefile
@@ -11,3 +11,4 @@ subdir-ccflags-$(CONFIG_BRCMDBG)	+= -DDEBUG
 obj-$(CONFIG_BRCMUTIL)	+= brcmutil/
 obj-$(CONFIG_BRCMFMAC)	+= brcmfmac/
 obj-$(CONFIG_BRCMSMAC)	+= brcmsmac/
+obj-$(CONFIG_BRCMAX)	+= brcmax/
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
new file mode 100644
index 000000000000..34620ca2b0d6
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_BRCMAX) += brcmax.o
+brcmax-y := bmc.o cal.o core.o dma.o iqcal.o mac.o mac80211.o noise.o \
+	     phy.o phy_ac.o radio20704.o seq.o shm.o sts.o tx.o ucode.o \
+	     beacon.o key.o rate.o tpc.o
+brcmax-$(CONFIG_DEBUG_FS) += debugfs.o
-- 
2.56.1

