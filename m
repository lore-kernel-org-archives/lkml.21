Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893285;
	b=jrXQoFsxaVKY6q7w23e0bqF4rFMtbO3Ux0Y8jw4EylHL04xq0JCiTQX5nIcRC9DQjgcI
	 t5ItOewv7JARBNQogiUKILyA1WKLC4o+7CWUVlyRpdduXN9/sv41XQ+TdjlMr5b2GB05R
	 TKwUM+Qtg/Hf4eOf81bspti+23PKQoLZJsmu4V2d7ERtJd5ob9G/uwT/77+68zKDIR7SU
	 eDPs1dMqN5IUy0tpWacyxPHNdxWWbxRiL63PjW5f9pxt+D1lw++ixcno6jSx7Iog2mb2C
	 X5IfRQeWga41yI73wluWx1E96h7T4QTwPVaEZlrNX4FzzDyvziIVplC9cQKICRUYMvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XabgI4PuOeTGUID7zVo5UT05lJgz8Qxu3IH5Ywn4nYo=;
	b=bjLlgVcM3xSCVbFImZ4+qtWGx/ZYD3g0nzYceSMjFjyZkHGZFWqzuFRvO4iIWJZAjfOQ
	 q4kpaCjV9fO1FApMPW0ZqEp8MYNsg9GGCm+E4irk+kGfNOwx8KFI0aIVdD5ygAzXGS3EU
	 cL2NUVCq9wU30IeO4DgT//WUn6S6vMrN4ZZgOyyZl3wYpEz/wS6FcaZ5QIw+vaFe/PA8I
	 aLcvMs/GtHCJP13TYOR1j3NOlQBzdVYQHm3zGPWbw1I2v2cr6ntL3qPRxbfQQ2bVraZXT
	 +GabtgWHC28498BVwLj5GQMqlRzeljFhR0Z+N9aQ1vto2tcJhQbvY2lsrHtCRnXusJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuJCF6IG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BA2606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BA2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuJCF6IG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so4392428f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893283; x=1799498083; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XabgI4PuOeTGUID7zVo5UT05lJgz8Qxu3IH5Ywn4nYo=;
        b=NuJCF6IGLNVwEgNWEc5IsnqSsUe2VJpr3lSe+jeTLTw29+gqWHuvyerdxOnH2Dcvn4
         jeFVqFlzhmXLTx4chu4A9oRhYVIXWM/ewkqXM8sRyQIU4rnQ4FaFN5CmCxISwzs39JFu
         1NyQrAVBCOvEHH2yIwYSyhQe/9+rpmnLMreFdIdE44lEPNsY+JUAVIjEVD4k5dfVhZMz
         fwZASyOKnNvm7dd53zzg6cXJAYTzxQEm2PMK+EDFWzb/jTUtVfNYmi9GyE0hH+Mhevb3
         rV962j+pVwAsUj0XpAQ7+rvYHdLLnqlITCmJXVSR39KQDpHFWSfANuH5GCe91DVG0lw8
         u7AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893283; x=1799498083;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XabgI4PuOeTGUID7zVo5UT05lJgz8Qxu3IH5Ywn4nYo=;
        b=rLkgvmx0JhfHF+lGMHd466vvAYbluCZgtxuOpokVw+C6f0bx5iwDxaWB3sgaJl/8zt
         t0b8qlkRV9KY97Vg6zM/QwTn5Cz1dO7RI2PWbHzFduVjf1XNFqgxFpwjUECecHTPG6Z/
         vrQsIa6vUQxdfn02YYV8+kreB/zshdDRrokpcj9F02d5Lc07LO9CqCsg7WqY+ZCzmRIH
         hOAfIn424egaeZcUedKapIthBC0BYUP5upNzSXgSR+iBruErQX3GtbYAr9ymoiz+Z1Ke
         S+CgiU4C6Z3YEXplW0yFZ0kY7XYTEUGKRdtv6x8Tv0P2E8uFTem2tHk8u33SyPjmFKHz
         fBeQ==
X-Forwarded-Encrypted: i=1; AL+hErE2XEz8zTTC9reXxIABb4yY2n9PBQV6ZDP8aQSyXxGqqNdzhj+D9glUHQMshXxq01wepVURd4305+AimU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE37RETInXaPl0HDwO+CK0JATKHwl9sPjHRBMl2fSCRNg1+xDVy
	lwkAq9LA6zTFWzwSY3/MIOlc340hexNNDDPhwtohftjFK4czdqgspfeT8no1Rg==
X-Gm-Gg: AZFdTZf00FrHfxtL2jHCHWDt7XJ+gnhd3DKA3K6Y0SoGceef4gFhpwpAzbAVCY+tF2a
	8BKW+QmqoISOD5qo7/ArArG/mNSRY6dGowve20Jy4Zm3Tw7IIsRKR612MR6PT7daeNheeI/5d79
	vLkdO+/Zyfji5IEIH7Od3KF/ESJ+oaAnsqnfYwN5GgcGpnn7yFrgPpyjnYmoq84l7bYBttVDwjf
	GwKa65jzuNIqwflbHKoUaiLOWfDgyUcVnL6+/8pEQlTQndpbctBKbr2kl9y54hPOCU6gYq1ly4p
	H8TqdQdFwb40CqBRsFEQUQOnGc9JBpckpcUjqzGzBSgSAGoDYvWI8dy4s4NwzewS5B1ffHMwbBy
	1DWLoSdGoxThXfo2seBw+y9V8DvPxahKM72REbUJxqqJP1pMPojJ3zC+I2/n+DU/1f5Jr3G7jZH
	dZIdN17gASCn+7XWvdd8DFkgrBPtIvLpgf5qchJkbMdsJBiUaV+N2AsS0neHEETZ/M8aq8z4vIS
	X/EySb+uBc7UXBbo8GndB0M8MwBCga9kTU4avvmCIzJcWpRfhixLH0TWhLQ8smF67zJy1xKIlTB
	cUUfAprUPBggYoDq8czmzCf11XQfA7nneunGTdIKfdzQM2FDIUOcLFEkcuuHZiEqVupADqu+imZ
	TgeAozw==
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4effbcc8e12mr37556710f8f.17.1798893283278;
        Sat, 02 Jan 2027 04:34:43 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm80114907f8f.38.2027.01.02.04.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:34:42 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sat, 02 Jan 2027 13:34:37 +0100
Subject: [PATCH] MIPS: rb532: drop 'korina_device' structure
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
Message-Id: <20270102-rb532-drop-korina_device-struct-v1-1-4239b6c52afd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NywqDMBAAf0X23IVkW1/9FZESk9UuhUQ2Wgriv
 zd4nMPMHJBZhTM8qwOUv5IlxQL2VoF/u7gwSigMZKg11hDqVN8Jg6YVP0klulcommfMm+5+w9b
 289Q/XNdQB6WyKs/yuw7DeJ5/bACT2XEAAAA=
X-Change-ID: 20270102-rb532-drop-korina_device-struct-719fb94a8628
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The platform specific device registration code uses a 'korina_dev0_data'
variable using the 'korina_device' structure as its type. However, since
commit af80425e05b2 ("net: korina: Only pass mac address via platform
data") only the 'mac' member of the variable is used as a platform data
for the respective platform device, the other members of the variable are
not used at all.

Since only the MAC address is needed, change the variable to be an array
of unsigned char containing the MAC, and use that directly as the platform
data. Also drop the structure definition, as it is not used by any other
code.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/include/asm/mach-rc32434/rb.h |  6 ------
 arch/mips/rb532/devices.c               | 10 +++++-----
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/arch/mips/include/asm/mach-rc32434/rb.h b/arch/mips/include/asm/mach-rc32434/rb.h
index dd9d4b026e62..41a62d16aec9 100644
--- a/arch/mips/include/asm/mach-rc32434/rb.h
+++ b/arch/mips/include/asm/mach-rc32434/rb.h
@@ -46,12 +46,6 @@ struct dev_reg {
 	u32	timing;
 };
 
-struct korina_device {
-	char *name;
-	unsigned char mac[6];
-	struct net_device *dev;
-};
-
 struct mpmc_device {
 	unsigned char	state;
 	spinlock_t	lock;
diff --git a/arch/mips/rb532/devices.c b/arch/mips/rb532/devices.c
index a6e3dc11298b..4527acf63daf 100644
--- a/arch/mips/rb532/devices.c
+++ b/arch/mips/rb532/devices.c
@@ -8,6 +8,7 @@
 #include <linux/kernel.h>
 #include <linux/export.h>
 #include <linux/hex.h>
+#include <linux/if_ether.h>
 #include <linux/init.h>
 #include <linux/ctype.h>
 #include <linux/string.h>
@@ -91,9 +92,8 @@ static struct resource korina_dev0_res[] = {
 	 }
 };
 
-static struct korina_device korina_dev0_data = {
-	.name = "korina0",
-	.mac = {0xde, 0xca, 0xff, 0xc0, 0xff, 0xee}
+static unsigned char korina_mac_address[ETH_ALEN] = {
+	0xde, 0xca, 0xff, 0xc0, 0xff, 0xee
 };
 
 static struct platform_device korina_dev0 = {
@@ -102,7 +102,7 @@ static struct platform_device korina_dev0 = {
 	.resource = korina_dev0_res,
 	.num_resources = ARRAY_SIZE(korina_dev0_res),
 	.dev = {
-		.platform_data = &korina_dev0_data.mac,
+		.platform_data = korina_mac_address,
 	}
 };
 
@@ -362,7 +362,7 @@ static int __init plat_setup_devices(void)
 static int __init setup_kmac(char *s)
 {
 	printk(KERN_INFO "korina mac = %s\n", s);
-	if (!mac_pton(s, korina_dev0_data.mac))
+	if (!mac_pton(s, korina_mac_address))
 		printk(KERN_ERR "Invalid mac\n");
 	return 1;
 }

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20270102-rb532-drop-korina_device-struct-719fb94a8628

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

