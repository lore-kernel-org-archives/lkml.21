Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607376;
	b=o4bwmN/RO/rmFpOhkpPhU5axha69VwC/h2pMvdmjjB4YhgQ5gwaS+3hKmLK8UkzICDDY
	 4PdH8ujxwMIMyJqt4hPvdYTO7/N/2X/6lqWpGPIiM6YQCP3PfGnHhQpPsTqCGHhbl+yxu
	 DYF/sKU1bQMwehRuNTQLHJfpvI3CJEXQKvxSc0XGRM0t0JVyCHk0AWtaL5PSn9k27ry8g
	 vHzWE45sSUWGtbDx8m8t0seaMRg9IPx4wYXETiFSeBcZHDaFu/ggwx2EWe1aTbCmdx4y7
	 TiFy/UteP454mK5fJHo9mXd+sJhnC0m936sP/JW17UJIg/hVEynv1Op/JBnWgg9K4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
	b=E32eGkApEbXKHAzSPH4VFq8us0FUfx+GVkOR00ybov+Q98msr5s1wBg1Lxsa7BihI5Cy
	 A99PHaAlpoFUc6EBgwfAhwfhdlHGEOEIWc32Jp8F08rWCRuEK61lbFYMg4zchkvO3SzR9
	 l5Qo2lbZUHM8upV46hSPi6YLxoRMB45gg4E2dh9yUkoMsUZLdMehgj+MZzmnos/3qWLUM
	 vvxvZ3TEstDAG2jNI3ylbFzyvUlNGATbETnWv2JATo4mrNacLs09RjEuns0tm9L94EUve
	 meBopoSS54MyaOkSk2cJO0Mef+3XiWbbParC8GTp6kacbNyqtifS2T2celJ2SrWFi2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgvvDHWq;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD5A606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD5A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgvvDHWq
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1769517f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607375; x=1797212175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=PgvvDHWq+UMaZI/oa3LF+i8ZvqN9c7VcgJV3/fOPsepUVqxwWiFpw1ZTK2qqTXAogO
         SX1j2sd+OSGqTlzMhXBIED5fwZEJEE3KMa0O6SZxpEfuFkHLjYj0ClhiDoP2DMqjgHX+
         /xNNBbKGef4HP+MQuDMFxxTsDARiQldszqJYlgSmEtrT6Ydj2giP6wxSOTD6j8UParlZ
         Pk3AFEchkbyalyxdSmksymEyy6FJKYcLM0Xnf3AOVsY4naiBiD2iSBGmc4EBuJTgoElH
         iL0CCS38oJGZZgv7JJlXuhThKocKDTXrwAmpTS410wC9J5L0BCQ4ZVRBessc7+UVxitf
         i3dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607375; x=1797212175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=PjIA2ihsV6H+QBEi5Uq968eDj5DpTXa6s47Yl50wIYqIid7EJuZb1u/nx3Y/nzbQRK
         qQHncxwN1LqO+2ys0kxDD5q8gM5p0MeWLkMCNAyXG70m0fXexWpJxaG2hZwsBjv43zuV
         veLhtbm0s53JNxt/co4nAjcJMmcAW065PCzWNAzruNQYhSQuEDNia3YSNK3qd1oC2ZCW
         +HbEvfEFY1hQMT4YTUnrsitTlD0bkrPQ5GFmY63X6wLEzgToRux9Mll71HvXIkkNFtKx
         GOLE8u/qHmecPzE2r2R/gLwIgicQfNTnVbCZbpwik+DKm60FRKCyRgmpoGe0+7iJIT1t
         qW6g==
X-Forwarded-Encrypted: i=1; AL+hErH/3jWw591xG5JXceu16fYfK9fazlEfgiXaVHPXu9Pp+2aIurTZ24UtHFrRNiqYudXbYL00CoPLNvqDiZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8gNW6YM07GSNDmqHl+RaiS6jyfRxgCjiO6E0t+beS3SL3KGz/
	CNSXqmc1x5dttVE7ZTMcM/DuDY+qZvAfC+sRsANJOprwM8nNohTdDixW
X-Gm-Gg: AZFdTZcrkbTDi81EHPSI679Rh0flr+511LaYuNvfQM/63BvBruRFoQCrDnUUZM5nqcr
	itiP7uS801YMuGwZicq3HWlt4H9XNiVAd6UKjBYci72EqHb7KNeDihRXGmoUYoPZON45qYK42pK
	tNBq4wpq3KB3DRUTUpVj6l7gjy40jO3lYE8XrvYBrJ1dl9Q/QExB3hvjf3SlqgIG2fdEgl8vfI9
	uqEYQTt2ZddmrsqsZj8vWbfdyzVGSfQqgXa/HZtiUP/bbb1VDowgBeA9varN5nbJzph0fqeM9Fm
	Gaus0296BLsvOvXwV0wMK4LlJ/CthP6bH0PDvu0y2CYwQurN97r84rNslukQCm08p3/NMnUqgas
	tBuE/kW9UcR4+E12FynAVwz93Oso/ZFgP6bJKja3S2AtuDoLWJCiQzdGi0Bz8ntSBTOY8VDjt2W
	hTGkSUwdDKoQAjsveVb9gxNBx9JX2fPmb0TEOmwSIdCZescv6VS4pPdVTca3vX2B7Ev20JaVk+3
	wG/6X54as08t5qnGrDaTBiQYrJyYRpGFch97LHMaZLZOOqT8EBIeWBXbDAfDOm8zG8tFpLEbPFk
	haIK1GT1A7OELc9BkL9qVbHiL7oEAUMfbUc5DP10/yWkA0e35tRiFJlEl9IOQJFjy1jIqBWVG2D
	U8o/d7sWYKrISAbB4wg==
X-Received: by 2002:a05:6000:4b1e:b0:4bb:ac0e:51df with SMTP id ffacd0b85a97d-4d1e9c1551emr16173295f8f.43.1796607374603;
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Mon,  7 Dec 2026 02:35:33 +0100
Message-ID: <20261207013537.329845-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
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

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0

