Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100117;
	b=SfhJmfh8kuOYSby/yK+NFkO1bGKOpEjhn7HcMAOIy49fZfDcPMt5LSa8Nf6NwqW3LsXW
	 hAnDoxtz2vOnz1TcksHko5wJZlw1edWXR25mqucsvnBvaQPIBYc7lDGF0N+QZFzrmBreh
	 PoxxV9NgvoCZz7BbNMvdYT1TKMeGga6hh/RkHuUeIdjwKZteG6GbdjcjFRIzUPBOgOqKh
	 KaOfdUohzPEdub+qGwyK3ftsbs6pUnpORV76zhMnFWBx9qsnO+MZuQ0vWqev4ovC7ZUWo
	 x48CRZ8/NGaPhlccAnqzELkqe4nEE6Buoew7TrQ+VDg0GRD81mchEoPYQMqlDVqos+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b7iE9ofbdER536j1PFlcsTlyZc0b1gO/4l8rvbfq9Zk=;
	b=sKtD+msp+frAUh+BVBGd6QGZeTyzdTSCiOkL742uUjSpXkBleZsQBMd97bEd68ont7Ep
	 an1+HTk5goX4epXlELMQ8YtWYCaDWqV1FVYQjCW6XoOleZuC5Zv004t45nBrl8qqAnAKm
	 KTjaRLuGurNVMsI9/muP+EkqJ2uCpKEpY6EZUOV4TUCIVBZcKe5vlnuvYi2b3EtLmK2lE
	 qSxiIg62iTyErzYQA6PZscGj7pFdZM6oLQA/BpPdkik2o8VgReEhdd0GDowUbBtw3rJA/
	 LP4p+cQuU7OSIhMX6yzCPDvj720ar52fK60HwvTkKD/EfbCuWACtbrOjr0uw9aPuaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4Gg6Y+k;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F39D606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F39D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4Gg6Y+k
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55b2b09e44so314655666b.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100115; x=1797704915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b7iE9ofbdER536j1PFlcsTlyZc0b1gO/4l8rvbfq9Zk=;
        b=F4Gg6Y+ksZbHpT/eUrw9n99YyUWK4VLBhkUc+aDKtmxJsr1WJjUgtA90Hoyd22Lje0
         bivNrik5hvRAJNYveDDs45REDsPJWpV1mBwI6NdORxitpBpfgNICu9KOOMqPuxSZc3fj
         hDc5BBfQYJZ3+yKu3l8JzaIafNx9nzNpKkzrM5AnqZ+MnaUwaiwtPg9urWMSn2ThTrpZ
         pbavySHn8+M5uNKRoOX/Su8wy0JjUS1mdPnzqo/PAdoInn99oOG4faxd8BDWjVM+7N/h
         t/GiuI8yKB7hbSWDyuJZo9nvmRfWAuHByV7aLjiIy86LGAtHbF3wsezBCaLGqf6+wwA9
         NpWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100115; x=1797704915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7iE9ofbdER536j1PFlcsTlyZc0b1gO/4l8rvbfq9Zk=;
        b=TNMhVgC/e3G4IItH+j4byUFlBTSgx/JdAr026iouRm/G6sGslwOdO0JAUMHUu8Aj0y
         nkEXmozxtDtgcs0HR+/zrweWHyeEKw6jfijZtjEEf9/5i50TO4ZsdikkULnTaRnfjZ9n
         OFGySLNrK4BQ6VPgc3cPHEGLCWyAEwcgsDNadW0bkerUv+WG3/RDjMBuDVdEMBfioOyw
         kaFi73gMPZkaTB84LySrp5qpEDaMnEeLvFuAEWgrapTrX7Nmp9I4upz/meRIlTf939em
         sTP3f90V+gfgKVkNw9pu/rjIF7M+x5LDKAU9CAEC3RIEeWjrSktc2n0gkLExsrkcqeQv
         QWyg==
X-Forwarded-Encrypted: i=1; AL+hErErB1eTa7OVwuXyUHPIOj/Lw0lGwWfn8Y9bCUGHE95xfkQJjRtNoXHCniUxSJs6QxqP3uwr7LlwEH0BfV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1m1QSsuChSaTxaFWzcz/AeEbieFvoKbLoXyvbmMPANIRLFckt
	WDZu99YdSc1/CmQH9p9e30ULh+ue3UanaFAcjWNvyfNYuOqHABnASJwIhzoh16kv
X-Gm-Gg: AZFdTZc02mcTooWw0tPQuXp1ThyM5l6H4xVkPnJx6djF9eITY/QzV0j0jyGj0OfXbB/
	aatyOf0qhXgQncR0pRBU/3Dol0Mpl16aByGqbahAAfiHzo70PiJjbStzbHcHlquhrR7ZTESzhyf
	oeaH1OOuv82QHwCYRlTA2/tOfhTIBEhGDfA98AziaPlHwdAuB4+Eja2xoKq76L7d4Joc/f1QRwW
	0l/cOmMWSZi/LV1K6Rr2n1s1mN1iLyx3H1vDuWPmQLBGcR72Qcp+P1zt8DU5wr7Dij5k5eyBpwf
	A5DnyjTF3R1aDOElavTqn5dGOgSV9zXilZIXR/E2wI411CVIhU9y8PWmJgagILWrn/p+MzHeSJB
	qpfmKjB4PrVXKL3AOeMtuW2Z7mG+jHbIQ+mL16EeDmFqOfNET/RgbrPu5+heuc74HENiJNhJEea
	BQD/P3yqFynf7lvdDzIujdDmWvWk54WTjMYz6cPf0XQZ/KM2+u7sIU0BXYWcEE8Agkog4MYOA+F
	l/W8ysSRdnU7Leryv8622bj1BRfn4h3CnGfhpM4vU6YGrUiMDEMVK8e+0t9Tg6DQdgTx2bofTNy
	dMAMF3J7TW6PUS5bQpmc2cFgGjN58E1YYwCWyERGRddFmY46XL9ii8B8/vcUF35JqGUvhSf+wWU
	I/tF4bA==
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr100505366b.6.1797100115274;
        Sat, 12 Dec 2026 10:28:35 -0800 (PST)
Received: from localhost (89-68-83-101.dynamic.play.pl. [89.68.83.101])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm213321966b.48.2026.12.12.10.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:28:33 -0800 (PST)
From: Michal Gagos <michal.gagos.dev@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rtc: ds1305: Use %4ph to dump alarm registers
Date: Sat, 12 Dec 2026 19:28:32 +0100
Message-ID: <20261212182832.12732-1-michal.gagos.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The register offsets DS1305_SEC through DS1305_WDAY are contiguous
(0x00..0x03). Replace the manual byte-by-byte hex format with %4ph
format.

Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>
---
 drivers/rtc/rtc-ds1305.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/rtc/rtc-ds1305.c b/drivers/rtc/rtc-ds1305.c
index 20c6e4cfd1df..171f0c1b7860 100644
--- a/drivers/rtc/rtc-ds1305.c
+++ b/drivers/rtc/rtc-ds1305.c
@@ -292,9 +292,7 @@ static int ds1305_get_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	if (status < 0)
 		return status;
 
-	dev_vdbg(dev, "%s: %02x %02x %02x %02x\n",
-		"alm0 read", buf[DS1305_SEC], buf[DS1305_MIN],
-		buf[DS1305_HOUR], buf[DS1305_WDAY]);
+	dev_vdbg(dev, "%s: %4ph\n", "alm0 read", &buf[DS1305_SEC]);
 
 	if ((DS1305_ALM_DISABLE & buf[DS1305_SEC])
 			|| (DS1305_ALM_DISABLE & buf[DS1305_MIN])
@@ -357,9 +355,7 @@ static int ds1305_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	buf[1 + DS1305_HOUR] = hour2bcd(ds1305->hr12, alm->time.tm_hour);
 	buf[1 + DS1305_WDAY] = DS1305_ALM_DISABLE;
 
-	dev_dbg(dev, "%s: %02x %02x %02x %02x\n",
-		"alm0 write", buf[1 + DS1305_SEC], buf[1 + DS1305_MIN],
-		buf[1 + DS1305_HOUR], buf[1 + DS1305_WDAY]);
+	dev_dbg(dev, "%s: %4ph\n", "alm0 write", &buf[1 + DS1305_SEC]);
 
 	status = spi_write_then_read(spi, buf, sizeof(buf), NULL, 0);
 	if (status < 0)
-- 
2.56.1

