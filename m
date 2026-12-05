Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460330;
	b=cPvCQnHOCN7wM8kOZEsdA4Qmpi8lD3uJf23ULB9JWRZoVSEKH7+ttTVsEU3AsPiRB9Fv
	 PxFyHU6VguX0kKHQFy12Dkr4tJJJq/kpgCrM9VS0EL9mtS1LNJaxN014FKHlCgaj4kpW9
	 4zhDfF/IhdieZxSfxjWguja7nBf22ACiANb6AU1RerM0vXdF/sGHJ1Hwp7SuGqcufuEBP
	 SP4bjA8DLarfA/97kfTAh/wz1DHt30G2YkVgtkYB0JmQ3IQ0T89S6mxz+crauh+InpVRv
	 UFeTWN2T816bwdfc7W8uHVTlXl1dvXPq4wczyZCZnMFrKFa4RTc/bewNIE4nT1sop2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjvQVWL5V/tmRvLkqx4eAg641tOc1Mq9RrPcYrNNckk=;
	b=D3wXhqTD++w/TrcRvDlmFBd9wlcr/yaVx2bd+tP2KNtnBm0TgBV9Xfh9CJ/aj+XXPvwZ
	 ORWds8rQ/46Y3kNrSMydn2Utmp7opvQbhj96pk3vl91NhizuZgMmQBXrBHTuhHkfQey4T
	 xfhsCuKUnCYtsLVhEGr9uePlU1oxAwfBGsWIlF0ULfyTTZRyrJWuKN+rfUBzw9fChEjUd
	 FL1q8qqSYIR+tC6I4IeaRFDFDEGxI25Yf4XP/ugMhbJcqhdXGuhBPVpTewmiUt9MIWN9a
	 R7TmmJle8floeB/QjSOSBXdcJLkHAv65UfkrY7Q7Mf2Uc2zFac9hDdg2Eim0JC//5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F77Gz+0A;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0786A606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0786A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F77Gz+0A
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so15685231fa.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460328; x=1797065128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjvQVWL5V/tmRvLkqx4eAg641tOc1Mq9RrPcYrNNckk=;
        b=F77Gz+0AxFE9z0D0fdxNe7pDYRi5dEPAPb6Z6n1oZAk6EQmTYqfTcq1FbdVgWFzh3Y
         aiz20NRfnQeUvSjSj3Vo3FuDIiOxH8E6ZTiJNQVNYX2n6dy46bYcZsWOI1xQEC3nIvGu
         ecxJ4VWZaz5rbtDh3bnXqVA/26vmG5AJDGIlGpS9fcwKiadr17Z7EfFcoH19XNpQ0mo+
         y2tMUbccg+V+NeDgU2VmNmayo80WMJAi60Wva8Tk8YgJfBQcjMjarNAGxAst3xIiXaCM
         UMj+wVReLes24ZeitbQrf04HHmkKkzgKAzjwMxw3SK5D/q3Bk6EI6rb/3lLw5f7bj5Sh
         mf6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460328; x=1797065128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjvQVWL5V/tmRvLkqx4eAg641tOc1Mq9RrPcYrNNckk=;
        b=LLVKNXch3l3kfKTkkdTnbiZu1YVhY9g/zmzeA4MFC1IIDUPEGMC6UJQDryhAWkkN//
         KaoYnroWqn3BByoeMegB4+39bh+XgGAvDMfm2Dnl/yW1LkQpzPK8aAxdPq5pjUgMGrh2
         M/Evrsa+kcUln6CvSE11NQJyyjPr9HqPb996M+xoHmmaYfVheT5KWzMIc5De9uYg3H3c
         PXHPmM5elLzVU9dL8Bmd7ATiNfW70saARb9trgjl2rcoVnOeMQV9k83El9irdGl0k8mf
         1XFtbK9aeiuf+QLbZyNC8Bzt0BeB99J/uHe5xkE7fwtAaBAznarPkAOGGNYTu2t54mHm
         kw9w==
X-Forwarded-Encrypted: i=1; AL+hErEv1jsrujw4W4vEWBK2MZgnDTK8Pw8oan8smYK2EENEYsFLOh5qiP3oGKdPArDQAXvmj1ks4JdA87Fb8P8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHKX3zW96cv7EUxaPcW0b2P41QOqgEwbnJ/1e4NcAERUqqbt6/
	UvY5++/k3sgmPhHmKiXKWyjhiZJX/4rnjiBb25r6YY4sNevqL8g9qpOE
X-Gm-Gg: AZFdTZejWX00uZMQJZd66JrX1DTAKCkCvMTfKeriyWim5w9YU1RuubiLoPAK8Ji8xcE
	zQv2rxV5tYyv22ySK042hXo1Dx87eCIvKgc6nHyee+/wm8C0kxLC2rVTuFhYoVt8NWUnVC5vQK0
	VdNGlQFNKW/wrjefft6l2IsTJQBPShVjYzvlo+r9LKsAL5p6aDtSyIS+Vgl+z/k4ft25JW0HipW
	j+NW2e7z3S8N6ByKQNS0L4iM9OReu0RivQNzUwI2yucMKRw7gvl+hdZsFAC2tsse1iUPiOX/Zk2
	fPyj1HXmSRrK06iQ5kfa5wmPBo+Lupq9401yyIb8tXnD8BaKHfHB8X9yR+bCFxXW+WJC/ZsRbmS
	j3lDqZ7ZWRllunA8kTK5gTQ8nXRk8QOagNqcgveWKmgF4ekx6wx3ZgYUvP1K3NdmhbJR6xaSAsI
	J5zbvz5zzRKR/17Y6QQyn7JIhVH3BbGI0wYDhwLwBYTSaBEhkVSaJr67GPhJKOW/1qbGk00NcmI
	HfZBFRrAC539beYkTdd0h7RYI5lcARaAgGQXCVtnafaRgs35X+wlUlZih0qjnSzqXElqTdh5uiI
	LbijjZjroXOEojfPnfknvLWhaUV13tcs588TQ2wH4YM=
X-Received: by 2002:a05:651c:41d4:b0:3ab:3b73:4560 with SMTP id 38308e7fff4ca-3b0043fbb1emr10829351fa.11.1796460327944;
        Sat, 05 Dec 2026 00:45:27 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb88sm15706571fa.36.2026.12.05.00.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:45:27 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
X-Google-Original-From: Artem Shimko <a.shimko@yadro.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: Artem Shimko <a.shimko@yadro.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next] net: phy: convert mdio_bus_phy_pm_ops to DEFINE_SIMPLE_DEV_PM_OPS()
Date: Sat,  5 Dec 2026 11:45:21 +0300
Message-ID: <20261205084523.3241005-1-a.shimko@yadro.com>
X-Mailer: git-send-email 2.43.0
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

Use DEFINE_SIMPLE_DEV_PM_OPS() and pm_sleep_ptr() instead of the
deprecated SIMPLE_DEV_PM_OPS() and pm_ptr() macros for
mdio_bus_phy_pm_ops.

This allows the compiler to drop mdio_bus_phy_suspend(),
mdio_bus_phy_resume() and mdio_bus_phy_pm_ops when CONFIG_PM_SLEEP is
disabled, without needing __maybe_unused annotations.

Signed-off-by: Artem Shimko <a.shimko@yadro.com>
---
Hello,

Compile-tested with CONFIG_PM_SLEEP=y and CONFIG_PM_SLEEP=n.

Now after compilation the .pm struct will look like NULL field
one in case of CONFIG_PM_SLEEP=n and we can remove __maybe_unused
from mdio_bus_phy_suspend() and mdio_bus_phy_resume().

Thank you.

Best regards,
artem

 drivers/net/phy/phy_device.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 60440b62e6c7..4730105b15f1 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -332,7 +332,7 @@ static bool mdio_bus_phy_may_suspend(struct phy_device *phydev)
 	return !phydev->suspended;
 }
 
-static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
+static int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
 
@@ -364,7 +364,7 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	return phy_suspend(phydev);
 }
 
-static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
+static int mdio_bus_phy_resume(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
 	int ret;
@@ -413,7 +413,7 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 	return 0;
 }
 
-static SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
+static DEFINE_SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
 			 mdio_bus_phy_resume);
 
 /**
@@ -632,7 +632,7 @@ static const struct device_type mdio_bus_phy_type = {
 	.name = "PHY",
 	.groups = phy_device_groups,
 	.release = phy_device_release,
-	.pm = pm_ptr(&mdio_bus_phy_pm_ops),
+	.pm = pm_sleep_ptr(&mdio_bus_phy_pm_ops),
 };
 
 static int phy_request_driver_module(struct phy_device *dev, u32 phy_id)
-- 
2.43.0

