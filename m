Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615333;
	b=YnJ88U+zx+xBdSHhMsmI2tH5n8GH0Dd/HG0ltr66BnYTNJddVckIj9+AANdZjstiUqVg
	 1OvdNBVacuJq1Hyz8zzlqTlDsNYNiUCRsM/0E4TheaaB+ZOrZ09NkPuEy7E+bH42uuYe+
	 lDpI4JiM3LFcM/+uhC98GlgMEb7KKi0Mrx4BP1/YL6xhDPeC75kGx33orpG8zQb2t5K2K
	 g6QWW6KFcqjggddSgvQaUj2eZAu72QGemv2Hpwq41pzGRYYULgbjvmPMlKDZZRQoHn6Kx
	 prKfQrHI4boutyd9y/mD6C01XQKVGkVPjvHVJNc/S+4aY5mmNWPNii3Fuz65WlMc81Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	b=Uk21mDDSNolrJ+bcK982Zf1q6BF/QqGb5yA/Yt1rT5eDLGfAaucHnlkfsASOq6NnFCHy
	 9riH1Ba7UiK1bHjKn85StW1xncFrgQgGimw+y+cJfRS8MG8nqpDDptjWifWwm+Sq2x3NX
	 Oht9jNLBZE0GL6PASSnsaLPKyqiHm8h7Av+oLkrNEG3RU58HkHYllvXQ2Jz8jfz+8d7mQ
	 4RgaDLK+13gxcn8k20jLYufAjvJ04pPJLKLTFLQR2LCosx3FrUdZapCuoBU5789bnoaEF
	 QZyIJ+y4mPliox4ynFV91MQslQQiN7KOaqPkaUYkt4AI52Gmzla8AUKLi3Z+JmXPYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55E9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RmLQGsPq
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 0EA673F7BB
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798615330;
	bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
	b=RmLQGsPq9YXCXpHGrvHB0RAVjkdDrG4CTS02Aw3N+I6iCInSdB2+tWC6sM3h/BRoE
	 B0KKC07vNSfuSX5FExPzd5gtW9Jk5cAWw+662ttaZxT2hIPVgl6QfSrzvddms6YP2m
	 yXluGbeDH0JREORJ99HFnIcAiBhfJnHjM8+UWOhaeV70oSJYMooZAkSftkRyOINMtK
	 kWcuylAkdZcD2B3dyBYgOJoDJKN7TENL3GOdDydkPPwp70yEPCCVIFQlZsWP/8iBch
	 ypNfB7htOBa6u4TZt7W26akSMXKDJO2bbfNukKY5BImojs6A0gUPc+zGAcvP1SYd9H
	 8L+BDsUzms7SE8Yo3qC1AcgkW+kyOADADyM80SEeZNpV1NRt2bu4zise3WRkkAPkkE
	 TQNBWt0J+0WBunuAxEJj844O+yhKJiiRsSTLBnhnP/ZBo6d6ARLY79tR8EjqOKlnWy
	 1UcWMhI7ikhPXvREMhIFGI8aYjGuIezNiZ9/pZV/9KM34C9rvm86csj1ltXwSoFVn5
	 yjwj/2G654FbE0tVMrLK6u6ZosdJFZkwywJJf4WcplfEdsFMN9UPT5mGgDMHKaMYzb
	 PP6AuZ07ePldRCP7uEZ9ZC+DAlkcJdgQRh1y5Yp2+w2egDRLFAtr+MYDhQ3RXuxIOO
	 FpkaI4t0sQj4H73aM+fKch1c=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7160c221dso20442545ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:22:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615328; x=1799220128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCdUIHjodjCi6Af3yY0mvQcWEXFiZGMIj5+7S0VZdmQ=;
        b=xxyDWkDstHU49EjJYG5CoxZBF+eCGv2EFCTALc6bTYuAvDWPLMW+tECCH8U1SpmW8X
         CX7rmr2VYP16qVnU+QKQeEJIEM1NPLKaPPNuL8BoycLrSkhIdya+u4R7+OwxdblNVMHr
         WOWypS8CHW+kEBJ+ue9qezi97kQ/+TxL6OnylRemcdpRYxil5HATeJpWPnw98sas1HwQ
         aZLTibWWdEDiWO5PL43KTSSQZmDAwfVqVp9lcyjwnH2+tp29CSVsVe94e+lZuQZUsNIi
         usFtHNW4D+8EXnmYtOLTkOkHxJ8uUGKIRlnsD7NVDCKzX7H2ShfZx/lSbfTWCfFRXTcS
         UkEQ==
X-Forwarded-Encrypted: i=1; AL+hErECD21SViPxD3Grc3twcu+QNUkpWIYZOO/9FDC1l7BGTj4UqoxA6fSG1oq85NR0lZDpk+cnE2UsETnoPuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCAJDQseKPOgSvmMTDyBGwgAyOqtO9QLfnnpjX6NrUu7N/ZIKZ
	gJALbDRBmuBtLBQR6/PT3C1UG/lartuy50kWun0/2e+2+tm+CPXp0nwEYMs3uZ5xOoSXsbk1SvV
	U5RiZvKspTTMAea/miL1wSPK0YfxkJY3CSICC2r/+Ze0MkdovbqFeeQXuwAylJT9IvSqoz8ZB8n
	ggnUWI4g==
X-Gm-Gg: AZFdTZfTT4eylXtfeUivKjgC8gJMNsf9d/z6BXns5BrHrD2PCEJf2L9n2oF4ro7BbIJ
	ErITBJtcqx5NKAhB8rXng/Hb3YvFs5Uh/cbCNZVs+4iXTxQzb2o1E6F6LKiVRn/AbBNxR/wIA9y
	caS1YmTsfXnWVvSMJxrNqENNE9HLlCvDGflEElAouAT+9ilhlhPL1u/2S4Lm5TzofVfYtMGtMOQ
	tgWPX/M8kGhvoB7qj9Q+GPLUwxzz/qcjzH7O80InL6ya8Mv8H9hUkIsy0ja4jSGHB62cj16rErG
	OX0YKkaEl0WFVVE1pPQyjotDgtgU6cKbA8qlLcrcs50MMyJLTZ6COUU/Pgf9IXR88l9ifqdHOaC
	hbp8TgB8w0EG8h+KrviBzsbydy5jBjZe0oN4GGffwgQmtstJ2W0+JTgoUte+W9GJBX5hKAF2dKx
	b8hj3TEbXSd8fpbiKP5AmvUf2MzSyNx7rGorlFtZEAyh8L2YvLSa2NgDCEJYP7K+O2uUGw6Lef2
	mBihtmZl6HYnIV6O8uy/Yg2g0jmAw4JujBN4bNrOY91s5oZT6NUiUTkjTHgSkJghSBHai+Sr/oi
	sLg+SaciYK3xfhtfeDFty36e/Q==
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f771ac3733mr332302805ad.0.1798615328585;
        Tue, 29 Dec 2026 23:22:08 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f771ac3733mr332302525ad.0.1798615328155;
        Tue, 29 Dec 2026 23:22:08 -0800 (PST)
Received: from localhost.localdomain (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm222029135ad.11.2026.12.29.23.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:22:07 -0800 (PST)
From: ChunAn Wu <an.wu@canonical.com>
To: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: Vitaly Lifshits <vitaly.lifshits@intel.com>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] e1000e: add more Dell Pro systems to disable K1 list
Date: Wed, 30 Dec 2026 15:21:24 +0800
Message-Id: <20261230072124.2122449-1-an.wu@canonical.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout
and re-enable K1 on Meteor Lake"), the following Dell systems with an
I219-LM do not enter SLP_S0 during s2idle:

  Dell Pro 5 Tower P5T1270
  Dell Pro 5 Slim P5S1270
  Dell Pro 5 Micro P5M1270
  Dell Pro 7 AIO 27 P727270
  Dell Pro 5 AIO 24 P524270
  Dell Pro 5 AIO 27 P527271
  Dell Pro 5 14 P514270
  Dell Pro 7 14 2-in-1 P704270
  Dell Pro Precision 5 14S PW514270

The CPU cannot reach the deepest platform sleep state and the PMC
hardware sleep counters do not increase. Disabling K1 on these systems
restores SLP_S0:

  # ethtool --set-priv-flags <iface> disable-k1 on

Add the systems to disable_k1_list so that K1 is disabled by default.

This is a workaround until a proper fix for the underlying problem,
which appears to be a handshake issue between the driver and CSME on
I219-LM [1], is available.

[1] https://lore.kernel.org/intel-wired-lan/867b03c6-258a-4b0a-a79d-c67f35f60876@intel.com/

Cc: stable@vger.kernel.org
Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Signed-off-by: ChunAn Wu <an.wu@canonical.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 6f85dab5c..38abab46c 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -74,6 +74,69 @@ static const struct dmi_system_id disable_k1_list[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "ThinkPad P14s Gen 5"),
 		},
 	},
+	{
+		.ident = "Dell Pro 5 Tower P5T1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Tower P5T1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Slim P5S1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Slim P5S1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 Micro P5M1270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 AIO 27 P727270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 AIO 27 P727270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 24 P524270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 24 P524270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 AIO 27 P527271",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 AIO 27 P527271"),
+		},
+	},
+	{
+		.ident = "Dell Pro 5 14 P514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
+		},
+	},
+	{
+		.ident = "Dell Pro 7 14 2-in-1 P704270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
+		},
+	},
+	{
+		.ident = "Dell Pro Precision 5 14S PW514270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
+		},
+	},
 	{}
 };
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1

