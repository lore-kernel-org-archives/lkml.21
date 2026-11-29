Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972296;
	b=T4Pndgsj/Mgm74Jpnnvq7xNdSKGv9cZqC6CjFhLWWrRKxv/A2Eqtahs1yHG68V3L/tFH
	 oudZrJPYs5+z0XG6vxqS4k/IPe8UzhCQ/W4sGm9pmhWl5vS33GK6wKGOU+ZeGWdQpXEUV
	 ky1uIbhE4J/u76CE727zeFuTHKasC+gjush1kb47uYlsRzxfdkGG5zuBIywg1v2dNJ/Me
	 RFnm9LLpS/FGK6IyUEXOi6dZD6WaKupHEmJ1T2kK6dOUF89sPdKRZ36GHpfB6mTAuuQi5
	 eJ1jTgBlYhZDyZv30OyKEVnJWHBL/mgfm/AV+mJWzcrqD6MxCjLVqG6T1f6Lq75UaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BeWy5wErF/Ag+o/GKsDX362UkoQYfi6PRmflFzgss7I=;
	b=VhyX5mb7O0bdPCJFUU1mimXgGndro6zhwAqAeA0ypPVAup86qVB4pvi8KZzd0dGX1hgh
	 u8ob4Qxnuk3UjIdelLYGrdpqZf1xDXGNxd9tLzsH05lG/v2yt+8DQl4MsDv3EmhwwwcG5
	 qTVVsfCHJPDql4LVW2HQ7CwaX9t++xc2GnT//DUTq7YOgARjUMzHsSBYzVRu3KCmr2NV4
	 zfKrDu8pUtZjtuDdEPPCHCDxmmTMQIud8S1PnzipF23Vax8JaNXa5icA//IgoCtvdLQ5z
	 f8iA8CBiIboYsbo27uIqLZDiwxhFWrzmlG8MdYVYoowS755zBin+rPAOV1V3CoUDmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQYlZCIO;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC19606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC19606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQYlZCIO
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so888171c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972295; x=1796577095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BeWy5wErF/Ag+o/GKsDX362UkoQYfi6PRmflFzgss7I=;
        b=AQYlZCIOXfJLylN7F2aVPxHpSO7FATWuLWW+jmt7qR3VEBh4VKB5BsH0bEs4S+Gkgd
         K9Ml/pkzomybt5Wm3Xb/nFshP12edBGFXnkwPFyvSTN/Nl36cT9/CySrR3p8DeOTwTqZ
         nz4kIZ79IEsuiZ4DtgfUe5GPmuIivY9b0/dCe1Dggya0524CoqApW+LLjWJLP/b26I9+
         qqg9/oNlNPMu5+zvtzN9sjfKVlasudGa3PzEKOjVLPOfoZhgndde81NT2GQ8x1zoNpCO
         xQ3Q8019w+rHJgwkL119QjOQWJl7M2+6laXAA3fxjGm6rZLEeKrHVs+mdFYpH8VgGatk
         W7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972295; x=1796577095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeWy5wErF/Ag+o/GKsDX362UkoQYfi6PRmflFzgss7I=;
        b=v8ojgM2Eth1lFpT+7LyGL4fdk9bdFmylxk8lIXjtYUeiw+4MdSf6JbkCYz8HY+Ss30
         85atHMsW/kXR2LxdgIUKfY8vgXF0GKLgcpntRMc9ypzT0bznqDFcILJsqJakc4bZ3Cg5
         uJIKnfpVeotwQorXk4BFP7QNa9pt/c2C7hu2sdwEDKD19F35QXFBTTZ9B4aeerZb2vzU
         2yol6QzCMDyXMpdGDqBWmgr3/UfnZJDcHmJsC5xBKnnzgFG3riJ/Bt5DWIK60eKJ2s+I
         PecajkL9jwNZ0/CIM8fIKguskyK6j9SRrqjMWa9EOf5D77zV3+gPjwId27ys4sFP4A88
         zctQ==
X-Forwarded-Encrypted: i=1; AL+hErGTzaGJqfPBsMfAmA2j3L/cOFQnxbED/CeyBeDlZSSRhxGlYlrIELmkPueUxIDBWG8sxA+GOw/siNK/03U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fFkOrGb+7HaYfTGgMeZAhCBhYsN5CYsRzsLwHYdYG3wvBy2DJ
	1QTdWmx+mazyO+BYXjKcEcGl1RFSViZEju8x0n4eF/y7zWLXHEczH2+/
X-Gm-Gg: AZFdTZeWB7Wfy/N713u0pDM4j2Kz/DXjamZNqjlq2GuA+t6vyrV5BZmx34zyiqw1BYY
	Q1oRWoJbpf1A93lDAUk1EWt91u77xyqS2H3QDW2MIld1RcFIt6VrIs9oMBkB2iqstfGhWzwOFxk
	uc9MNdKEOiUZ/r0XdKlTucYOm/XJj8WfDCeIqqJRPxDU42ELhBl7zrS9u7wRKpy1Q497G8oEdDe
	NVvuJ3KH2LPH9eNunlbbAo7kWn0ZwY1j1N0Nz+QVdJvLdVbwr1GwUnO3T+zXWCGpXpv+Q3su5Jj
	0036Cs3y0Fx1rFgYnPmeckpjwy090VFATYGL5lktR/CGIAhn9jB7A+eVrShlr13Y4rltn3dK53/
	deN1mYgs0/7AUQWOxqvLn+TlykDPpWFt+pJ8d00Te+2L/pnS4GQArxkWWyJ+6WvplZN2EUBWbiB
	MOJP0VphyYoeVSJ0mEyymEdSVmkaD2UcNyYxdKFMJqzI2TFlwu8ed1VD465FrgRxQdQ2aQszkr1
	HckkW18Fom52vtPi1MxFWPdsnNX8GuJJNJgqfiBaGBI1beFOe7vv2AiqeDyPYj+nCShmxsPCkeA
	UvuK+j7qgzMBxx8gCEHvvs8tg9OXdCiYELHzag1t+ITYlAQ=
X-Received: by 2002:a05:7022:3d14:b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b55687f17dmr43344570c88.12.1795972295051;
        Sun, 29 Nov 2026 09:11:35 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm18139277c88.7.2026.11.29.09.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:11:34 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: ubi: nvmem: put the nvmem-layout node after the check
Date: Mon, 30 Nov 2026 00:11:28 +0700
Message-Id: <20261129171128.468311-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ubi_nvmem_add() calls of_get_child_by_name() only to see whether the
volume has an "nvmem-layout" node, and never drops the reference it gets.

Put the node right after the check.

Fixes: 3ce485803da1 ("mtd: ubi: provide NVMEM layer over UBI volumes")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/ubi/nvmem.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/ubi/nvmem.c b/drivers/mtd/ubi/nvmem.c
index 2dade9727cf2..05bf71f66b34 100644
--- a/drivers/mtd/ubi/nvmem.c
+++ b/drivers/mtd/ubi/nvmem.c
@@ -61,6 +61,7 @@ static int ubi_nvmem_reg_read(void *priv, unsigned int from,
 static int ubi_nvmem_add(struct ubi_volume_info *vi)
 {
 	struct device_node *np = dev_of_node(vi->dev);
+	struct device_node *layout;
 	struct nvmem_config config = {};
 	struct ubi_nvmem *unv;
 	int ret;
@@ -68,8 +69,10 @@ static int ubi_nvmem_add(struct ubi_volume_info *vi)
 	if (!np)
 		return 0;
 
-	if (!of_get_child_by_name(np, "nvmem-layout"))
+	layout = of_get_child_by_name(np, "nvmem-layout");
+	if (!layout)
 		return 0;
+	of_node_put(layout);
 
 	if (WARN_ON_ONCE(vi->usable_leb_size <= 0) ||
 	    WARN_ON_ONCE(vi->size <= 0))
-- 
2.25.1

