Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728660;
	b=SANYcQQVSfj/Ldz0X2V8S3BwbkLeLPpkmUEMi7OnPTkB3WhXlrqRYApFkSMW5to52ljc
	 NeUSY9dzb4G2mAs4tOmeXbYrTT0tKRJVfe9/4Rp4F1eL4Z9sWLPKVi0+e80ZJd6llRY6s
	 1xxnmaeanKkJ/Hu4J75VPa5lc5y48cO+IYkuGMKnnjUCH2tzZeFltddRRX6pPCmIc6u9I
	 dfwGWbq0u89RelrN8Cu3Q59C9HZ68hoj1syaxFfsestszGx1ckkjsRklCUfdVmI6eQrqj
	 J0d1TYRAkVAMWIoF0iHe7WDdHUh5w4eIMPT8bHTZWCCBPQ1FdCVAzqR1qMhvmw+1ZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728660;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EVSGhjqqhkIOujbfHRoMpYnyQ1ilIOaY+fUYZ92Qfwc=;
	b=UcVMBeJ5b1MbtjYzcG2cHy/dJf0u85QPrP6Kd+ATeJbD/7SMnywn+G+s7TbIu9rz3u5e
	 nIYnrz+uf9NtGDupRdBaBlrleKt2UbRaHLypCOmwJBXAD0/oAIbMT6Guk3vC/Q99a+tKy
	 lhBibP0Gtc1a8e1/e1NUMvbY5wsWXxvqv3khDwhwCbAVG5ZakZem42xOk3eRbcTBrGj6Y
	 2avFK2eHoXqK6jj3aSMqPxPg0pGx0Tk41IZhm1LoFW+mA18Ph6mmmAieM8tZyf/SwR4k2
	 FWYIYagcEPx99x8cVb6XyP2w7K4ZpY9ZLliU2DEs1jwBs3PPhAjkDvSw6CntEsuSCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=NWFZ931w;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810C6606A689;
	Tue,  8 Dec 2026 11:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810C6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=NWFZ931w
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7028692ad;
	Tue, 8 Dec 2026 19:17:35 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: robh@kernel.org,
	saravanak@kernel.org
Cc: pantelis.antoniou@konsulko.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] of: unittest: Remove populated child devices on driver unbind
Date: Tue,  8 Dec 2026 19:17:34 +0800
Message-Id: <20261208111734.2421614-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2555f8d9203a2kunm79c92a63f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkgZVkMeQ0tNTk1MTk1MS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=NWFZ931wflLtLqCJNyeku2kj8GHez/v44RjwSKqvKBwnhKdpBs06g3XfeHGjBEhgqoDGx1SqO41vKmjr89nLc7faKZEV+aDInhpjsC5D6WulIe2wU7/J7iOLUPVVeIPbnB11EF+QmRahY1HVf/p8R/hVdq8slYn31z5X5qyAgDA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=EVSGhjqqhkIOujbfHRoMpYnyQ1ilIOaY+fUYZ92Qfwc=;
	h=date:mime-version:subject:message-id:from;

The unittest driver can populate child devices for a nested test bus.
Unbinding the driver while the bus node remains in the tree leaves
those children registered. Use managed population to release them on
unbind and propagate a population error from probe.

This issue was found by our static analysis tool under development.

Fixes: 6b1271de3723 ("of/unittest: Overlays with sub-devices tests")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/of/unittest.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index 3b773aaf9d05..22b41fa0581c 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -2079,9 +2079,7 @@ static int unittest_probe(struct platform_device *pdev)
 
 	dev_dbg(dev, "%s for node @%pOF\n", __func__, np);
 
-	of_platform_populate(np, NULL, NULL, &pdev->dev);
-
-	return 0;
+	return devm_of_platform_populate(dev);
 }
 
 static void unittest_remove(struct platform_device *pdev)

base-commit: e7aa57247700733e52a8e2e4dee6a52c2a76de02
