Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959863;
	b=a8IUpwjqdephYnOCkHCDfi5Q4ZY+F54QCDfmo04abgZNlD3LubZmIBXEbAmJkIbIicTw
	 3mLbDT2ezdMvL5DWbqq59kwxFp4UQcFIQgmh4AStcJhmPdBWWFZswyEynhh3TtZaC9mbg
	 sTP8yawvtudc2rv/LkowXT+4Xw6ixMQDCYANjrKueey4qvDjmTFZD5XgU/zXFsD+0FHYc
	 cGGxqK/dv7ya+xFKw7cPN5eD/gvPfxBbVmt0wN8jAk3TCPiUpGpuyIjon0EGkrQv156H+
	 NJ9EhwWfeqaXUFwuWit1WbxoIC+2Hj1BzKPWEj7ryMIotK9fy7EdITwXWLy/HIv9Hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959863;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jByQMGmXjCJYMLyL62RDDglVrMPciymS1ZmsLA8K84c=;
	b=vvnk+h8bD55D3nc1QCaT96U8fGonUll/e7wLZsboPedUnf42f1P3EhH2bdIwqEVmE8fO
	 b/U6/wJ7lDvOFtoynv8CgY0nQD2G/MUE7SVjN4VZasMJ+DHujJGByL5qvzApL/0V1j8Zi
	 EiV3wmpBhsiE15vWWQz7N41BVbHMQisjTMasFXNeCWjkK7ZWM3aNWB41Us0jhNdfWxd7+
	 FmyFUxPZFzhLJYbY8uWidNkC2F0z8GldCNog6iE9CuD95jQnpswHiRs0lD3OvoR5lc/P3
	 ENkSnsfeQkDInxJWh7sKkZjLYOhh6HruQ8s+yb0hK9M6LHScMK3kdnQ1UvTlELv3qGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NhufuWWJ;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CE2606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CE2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NhufuWWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959858; bh=jByQMGmXjCJYMLyL62RDDglVrMPciymS1ZmsLA8K84c=;
	h=From:To:Cc:Subject:Date;
	b=NhufuWWJq005tinY5KFrTaceWTRrwhsuF2VUW0tXe8V58x8dQoQDL7yr90q2gugXV
	 TiSEwbSye6ojZ421J+Iuit5r+tKCUDdCEbZz92WPaKUdDK3U8r4uw6rv2YAxjtUWoc
	 5qi/uCRX8F492Fz38WCIWWEWjl1ZzcMThIdu/HJ0=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id B0F30A8A; Sun, 29 Nov 2026 21:44:15 +0800
X-QQ-mid: xmsmtpt1795959855tgfq13r3h
Message-ID: <tencent_531ED5DB1555404EEBA239A1010EFD02560A@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r7Bx6+tgYqiKWB5WwjN4vfZ6fuFkxLLtQy5iRbSOuWxGFyR/TsQ/
	 AyPXtRdoya9f8ekHNyhDdTG6MpTGwTHECtMI9fVRFX9q8KgEn+dDeWiWWb1bx1Z1/9Xfh4d+YtPM
	 aAgU9PKiUodWSv4yHokZJi2kJOUA/Z0pgKxBrPYcf0S+tI/Lc9WC0Zxn3ttP8PHHf2mSTRBdr52E
	 DeGqYQ+cGsOfTc24Acano4ZaBZRd6DdZmjgW0dKRV900aNsgiXrsc9BJB/7z+RFvaJAUrx/GvKe7
	 epe/a50Yn2OsbOpHIGL2+KF0KItecM0HmX6r8ItfzltyKVMpkr8a2t1xuT7STLTRXZxLoUhPu/GQ
	 3IoCht6XwiD1nbPftvCaCNAKBmef7bb3K2qAWmzC3t1kg5UdvtHGB+/R4vcgWz4cILj9zT+82OkQ
	 LzWFao8ssrD344Z7+GTYcIeJl/ZRnmzuffzaCHMZIfjrzJApVfdD5iBcOsyhr7WKu+snhY5x9qwl
	 Qkq0j/iWIRgf9gcDth2e9OzScyO6QUNFcBUb3/Hi6JXEjha6SLtlLFPYbKwvim/kwz79l6+dBo3M
	 aYsXONM1NbG+M9tWvAzpBfIJz1q10tZvYDyWSommshqOAbqX/8YY52+tAAM2MVu8cyxCk9T7MDdG
	 KBeq/oen3f9QHXxosVksgErK4d+LyIcuBq9cARYsfTe99/vyeMBl4BhedQwbgt9CPb6yIsIL4/gU
	 /IqMM5Jr1TImFXZ0hTcuZkFR/brVoeDEdnwnf/dWvRMfju89YVHuJBjeUg+A0UvHSH135pMgE68H
	 QdHe3O8eWuwRXnVbb9Thtr05wDisQ1E0uOEBl5tPRlc2jPazCovJhApizGMfpVPgieqCysdL4qXJ
	 75bY+d6OWHM9tJHs0Y8ZjlzXup1jut+TNkhBXLIFelvz43REJo91j5rz4K1qFIsgI++Hsin8Bjkm
	 zZ9Odi6obHUe/9/VJldepoiu6q40Rfdgto3lllaIpCZ8Q7SOvkEnxyzYeEznxmaHgGE9MZsviwvI
	 wznqTPi+sMCw2dGRWB/AnLJ6THSU6Ssws0Vb7tzIt7cRUt519lXJah6LWlGX2uRAg1aCZsJQ==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jiawen Liu <1298662399@qq.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] memory: stm32-omm: fail probe if runtime PM setup fails
Date: Sun, 29 Nov 2026 17:44:14 +0400
X-OQ-MSGID: <20261129134414.1554161-1-1298662399@qq.com>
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

stm32_omm_probe() ignored a failure from devm_pm_runtime_enable(). The
helper rolls runtime PM back when action registration fails, but probe
could continue and later require runtime resume while runtime PM was
disabled.

Propagate the setup error before configuring the OMM or populating its
children.

Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/memory/stm32_omm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
index e5d646e0a13cf..2d0c8fe7625be 100644
--- a/drivers/memory/stm32_omm.c
+++ b/drivers/memory/stm32_omm.c
@@ -337,7 +337,9 @@ static int stm32_omm_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, omm);
 
-	devm_pm_runtime_enable(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");
 
 	/* check if OMM's resource access is granted */
 	ret = stm32_omm_check_access(dev->of_node);
-- 
2.34.1

