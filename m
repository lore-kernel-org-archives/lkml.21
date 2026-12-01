Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098776;
	b=E7uaYjW4peu7V6eJUI4b7knX/VTIIC03Led48Ju632K5N9PKFvt+xB1e9ezZ8dne65Es
	 t60wZZdIeA8hzlkkXxhwvCy4oKJDzSoKY7VV2urpOTeQ20/Je3S/LpQIW7ocRE+3JYGNi
	 MCBiM5kevtdQResyOlOMUZVtniU3FZVgYSGv1ZhAgOE+TvCCdD/Kuoi7JmoL1LjfIkeZZ
	 etklQBhE9/901K3gIbr3IPAzKGyq8nISdrfxmy3pC2EQn3dGurc7RULdeRoZUqwZt10wY
	 vFhI+txOdfU5vXbhbbw85sUT9YeZI3y14WbVffnARGT41MWLdbllSIxZvGRpxL45hIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kRC39BuigG9FG5V/UUuMl7xliddc44quTUNp8b03qiE=;
	b=m7rqASXDby32Y/Wk348AML5PGds/s96/oxHHo/sGNURlSVpGWh2xxRKnWS5eJz0aRiNh
	 HlZXnuoKc4xhNYtZtqO7az5efj2fg5xRUA7ZjXMFBl0va4pIypQjlj6VEUNCS7ihQlu/F
	 QkRffxqLjJu75mRBaXtWEAlOpz8rrl6/hyH38rfejkHMkoYD6e+20iHV4Uqdekhv5DpHH
	 9uQfPjMVNVdxy4akrhEaw9Lvu66aVh7vihNnFt465gRTKpkwoJNnPO16mCIJjHK0i7kGK
	 W561nIgNrG7dKTtgUxuVNZ7xkhKvORzGw3Ohflt3U9aEr/nMae/RFRJittTLrG/+0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xswC/YAc";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761CC606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761CC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xswC/YAc
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0634667aaso43688035ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098776; x=1796703576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRC39BuigG9FG5V/UUuMl7xliddc44quTUNp8b03qiE=;
        b=xswC/YAct2Srr2bw4SP3aPZ3hmp0gxeqoKBAKEke20JXvg2cnAWq+B/9ol7CweMd5+
         KJZDl5/31BoO7zSudg1hGcshjuU3nEcbX2wPgdb5lGEKo5s3JMZ6Qq6lfwD3XUBdxatY
         Mq1J+GLnLPXCswg1VpkkfQ6qC5E4T59cp0WO8ZQ9+i/SnkMFHZavV7p9L0svOfrcVNZv
         0t8QAO/HeK7//kuEkWUi6mcJjHJzGjHPe+3YjVDi+GuYJNPcVIzA3Mn6hRRDwbhN8VCg
         D6pS14ouSOf8vCFaK9xRdjWT/AzXo89gnaN+vsJFTG/PzWbxTh8rf66qGM/LbZxa4bqo
         KFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098776; x=1796703576;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRC39BuigG9FG5V/UUuMl7xliddc44quTUNp8b03qiE=;
        b=EId3CcBbyn3nistHKorxQKv9VPrCv3gjKbqaOLgAnmHBev/PhvubImb4VrIO62Qrr+
         t4rYwsnJGLXogrXt8ykrxVdEwTe/IphUb1wslM1FKlrFHirS5fvqWdFcR+iYlfu9VRZ1
         s04pVH2xpXnQiTNhXaS8cvdV0H+BZ87EKYP33JxCv8YhcvBgLEbj0zwKh3eUZzXNeKOH
         +v0FiEt5MM+HuiyqBpp4pKDTfdC40JGZxXUDZ4KRsU/cyTRrBCkFQDbFLOaPU4v+MEoz
         8pzEDmjqY2XNLoC2Zp4tqoiu42LUD0dV5yxDvOJgiAMQKaKHxWwrl1ffLtrN8ob+Rfic
         I4/w==
X-Forwarded-Encrypted: i=1; AL+hErHMwCGXzKmMS3PQN14ac4kthYnzmc12h34wFdmSX2a8oPPZoyk1G5cUMTnmL087bGevN+xMVubUlmdGmwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eOkjhFM+kNSpq2qizA30IiogCteqhNGrVoExsCL5LhRyQbngM
	3bzvl5wZWmQn/JmPYOH70jiy5AhL+zfON0Y4ozrmzIecgySpkbPb4LVw
X-Gm-Gg: AZFdTZcxTeKdsOT4Qwc1HxKNbe590yz6CbYY80Pv8VlpK5hNB12rI1ZII4qvyUr9W2a
	bYELiCHLhtCZtlnABUHqxwccmhw4S9kV/Nd6AhJwej8tRl8DK6xg7qk+UdT+3TFqFHDnt+VOV8q
	KcMeq82hW0FXC5rgdhsS0OHiBTprccTEvvEkOSlLzP9gNne471CJNEfe24ljtD1DETfCsh5xSB2
	ewPpluZNm8G4OdBZ6gC9Sxqx4PbiKF0/ugzUM5hDxGglmVcm72GPKjNPEqqopGx2V02Hlpm3qVI
	MF8xXtbWBqZDjolhCcLKHBMoAZY4mUjYudtxqfHuCBwICOTleREXMaHfVetGJ70gqUtN+GZtdS2
	Su/dMYRHwqiKwZQ1LbkzXEC4xOBryv0heKsZF0oWN3dswuqGRPkdEpedC+5EmeTngF16GusyRfJ
	MUG6BSUcfaU7kFM2BM5NunEIFRfCNxQoeluvMHfZpNTLQ3IXMa2pBlt/MxH48JkRZKLoEZG1XOb
	woU0/xQRgWlgK/leO201b+eCofnISCtmI3ffXxPvDcfUA1ENXa54Mc9dyFf4Ik71+GsEYnuLgK4
	WyVlsPxpLxVLLv/5Bnhl2sFfquI49SEOHBOcm0d48uL88Pg=
X-Received: by 2002:a17:902:f54c:b0:2e3:643:279b with SMTP id d9443c01a7336-2f03f1ed636mr265654625ad.31.1796098775663;
        Mon, 30 Nov 2026 20:19:35 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84364sm178067075ad.5.2026.11.30.20.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:19:35 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] phy: mapphone-mdm6600: cancel delayed work on probe error
Date: Tue,  1 Dec 2026 11:19:28 +0700
Message-Id: <20261201041928.3163542-1-congnt264@gmail.com>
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

phy_mdm6600_probe() queues bootup_work before it can fail, and the
status IRQ and runtime resume queue status_work and modem_wake_work.
If a later step fails, nothing cancels them, and they can run after the
devres-managed ddata is freed.

Use devm_delayed_work_autocancel() for the three works. It is set up
before the devm IRQs, so devres frees the IRQs first and cancels the
works after, and the IRQ handlers cannot queue them again.

Fixes: 2ad2af081622 ("phy: mapphone-mdm6600: Improve phy related runtime PM calls")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Use devm_delayed_work_autocancel() instead of cancelling by hand in the
  probe error path. The devm IRQs can still queue status_work after a
  manual cancel (Sashiko review of v1).

 drivers/phy/motorola/phy-mapphone-mdm6600.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/motorola/phy-mapphone-mdm6600.c b/drivers/phy/motorola/phy-mapphone-mdm6600.c
index ff364a990187..cbe05f8984e8 100644
--- a/drivers/phy/motorola/phy-mapphone-mdm6600.c
+++ b/drivers/phy/motorola/phy-mapphone-mdm6600.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/interrupt.h>
@@ -561,10 +562,21 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 	if (!ddata)
 		return -ENOMEM;
 
-	INIT_DELAYED_WORK(&ddata->bootup_work,
-			  phy_mdm6600_deferred_power_on);
-	INIT_DELAYED_WORK(&ddata->status_work, phy_mdm6600_status);
-	INIT_DELAYED_WORK(&ddata->modem_wake_work, phy_mdm6600_modem_wake);
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->bootup_work,
+					     phy_mdm6600_deferred_power_on);
+	if (error)
+		return error;
+
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->status_work,
+					     phy_mdm6600_status);
+	if (error)
+		return error;
+
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->modem_wake_work,
+					     phy_mdm6600_modem_wake);
+	if (error)
+		return error;
+
 	init_completion(&ddata->ack);
 
 	ddata->dev = &pdev->dev;
-- 
2.25.1

