Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855565;
	b=rtPxYsmpBKmv6ZZGbaOCWgmqXpoM3pwOA8OatsFf0ZXUG8ANoug7IpVxuRoNY3Vu8inB
	 SYWrB9bierF8UewsHjCT8aMs/hN9DqAI0zYEuWEaNhEHRDuqN2D19HVNL0goWI9YmP3p5
	 HtptZyXnHDIOMOrcmVEKsr7PyRZe5022g/uPsdJ9F29LPJYqhnQ0IYBl6WaO0Yrbqd9rF
	 3u4+EAk8IFEHsEKPUJXpYxxVpfWL/NCEEo9eHZnYEo/xZSF+dmore9kVEIXR1tsTSX41b
	 HUD/v0faqiPHf1CKOQJ2WjyPOF28cEytTmBvrhG9c1rb+E/kZzIibqARhL5lKn12TBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
	b=okrgJX1iGkiP/H0AbpHlEQp7gYhd4ZJXZ7oLySydltS/5ps6BO9lsOmrYjLnIBS7+Jts
	 +YEbsAOofzWPMewdsWArh8Qnv4js6K4rn47cJErXymxviQM+g3rexYCAk18CTpDw5/ANV
	 CamWTemduCln2QHbdMxVR8/0GuSBGkQIfbAgrE8nn1dJ80Lbve9msGkVQYm6shhR9PBDL
	 BLtC5GDEObTbv0dNgP64GAZqnU6ll/r425zuqVyEx2Y54pNLLHErNMY2uiuFscWfH9kEP
	 /B2y5rsP1uX3Bpu+k9+9tQFFR4QPi5R/qAfNarsV6FfzvyAiWpGP39cAPA6QsK03wjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGd9yPDb;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489B1606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489B1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGd9yPDb
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1811656e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855562; x=1797460362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=jGd9yPDbd9gvqJtmqn6ij4BYAPhnNUukGjy09kin6POA3Q3Z9lHigZgLudKRI4b1HU
         +0SBiYZCewdZ92WSGyof5FGPvyF8DRhl+r2aUrXLqzl9Mn5zv+XLdKF6X7BJlm+p4ewt
         k0oD46ZOYFlGODwxVnEMNcX0Q6ADb0hnMEGABPRj3iIKYbCM5NMLk51rI12uZq6H67ve
         XeiXbJvQeG9xtyVeuQHsZYwiyHYcy+5PJxZuIS7hYw2YQwFdExlEXQu0Cj59sb6xTeK0
         kRmso7cvYz56yWg7f0ZOUJwKbpDOd3pTCABnPWEWtsnW4jH2HCr0QVQ1dTaI6f386p4l
         FpBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855562; x=1797460362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=UENGMqsskVzJyDQ2EtYvUMn3oKz/b5c+l23r1rm6yA5IUvb2i3RiM1fvFGbD8/+FAJ
         Dnp7HY5e2Mb15bhcF2zbnMjxNC7jM0KFNmgTrLmUdtDa35aUOiRyX8AqtV9QgZLhH8hC
         GHcYDKQaDV10UKTBK8y0tuVJSXTQFulXRJEOvgCFuZVAskuTRrFT/k9oyzXZE8Wxb3/i
         LJPez4+lwfV//8abTg3SKPxIzNCscN0vIAl6pBAR8ai0Ejzk3uz+F3LSHs5IQBqOKvQN
         vIPzZBrS7PeOoQwYbgBa+3rWqUkxnGljLkJbnVrYgSUwi/GjJCAJm9x/rYyBgdEbVt+z
         gzqA==
X-Forwarded-Encrypted: i=1; AL+hErGkauSG5AH/qFDxEkP6H3lXCu4TPws8qZhjc+a+o5N/ecMjSQwGDjzD/PjdlhamqlIed7wHJjGKhefGp44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGew5TmLdb+bQoF3B57p7HredDf0ou5LT7HlRFa0BTzPaHcUEpc
	D/87rP2RElnsVf8MK3hn7mrsomHNZpaFu7ePCX9V/xG7v7R23TIVWH6Wa4e+CgU=
X-Gm-Gg: AZFdTZcdoGmMT8QHqI4xt7xJnNGOGxA8lUiLs1CCMZY+isR1pASPo6ucjLpgJmWwcOR
	kfvrM8cGkT5X+3VP/6Jq5UVqaJfxHBDo5HEWwho80bQIA19gfgsW/aJdtTDYtztRiClcY2HkEDT
	kR2/lXGnq11O061N7wmP8r7iRtILsVHWIsVVrw9+ecFUct9qOqxQMjN9oDrPnW6g03FbmYxsZRf
	7phskn5r8e0zqDRC9QDiYrbUb1tNwnG6NmhhIEXVNafCvLQhdrMdqart0nxfoADsSSCPMJ/ZiPy
	BlDByo0h1fpFwmTyIVMOA0i+g5YXK+C+y39R5kOEiNgIUe3EOBruIASbFjdJ3MWLJMx+6flSUZk
	bRG+9JxiHD3lDvC7NWDEH6z5Qn4Jw0pHMom2YZb0z+JH+tpYEu/H1k8G6qo3h0en5WAx/WIejxm
	aEd+vh6xaPxcXNj6bq80V9FzeCa6aTYF/kGrmoZnDJjxO7a1zX1F1XxrWO2fIEasTxpkJyNOCh1
	/xc/4JVvPU50a91O8J6gI3agIIBDt+SrDXboaPxyTma80TXst38dJO2f0SHMErQYnL6BfQmbfpf
	6TVQLonslTm1fCRbVYSXkQkJr+Z6pKl+zrdSuPzUAAczeRkfeeovCA==
X-Received: by 2002:a05:6512:304a:b0:5c1:4a42:fb17 with SMTP id 2adb3069b0e04-5c3b4c1b405mr963272e87.59.1796855562452;
        Wed, 09 Dec 2026 14:32:42 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:18 +0200
Subject: [PATCH net-next v4 2/2] nfc: s3fwrn5: i2c: Enable the supplies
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
Message-Id: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

Get and enable the optional supplies before the enable GPIO is
driven. Boards that switch one of these supplies from the SoC, like
the PVDD supply on the Samsung Galaxy M52 5G, no longer have to mark
the regulator always-on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 drivers/nfc/s3fwrn5/i2c.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nfc/s3fwrn5/i2c.c b/drivers/nfc/s3fwrn5/i2c.c
index 783c87425..c13cfab8b 100644
--- a/drivers/nfc/s3fwrn5/i2c.c
+++ b/drivers/nfc/s3fwrn5/i2c.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
 
 #include <net/nfc/nfc.h>
 
@@ -144,9 +145,14 @@ static irqreturn_t s3fwrn5_i2c_irq_thread_fn(int irq, void *phy_id)
 	return IRQ_HANDLED;
 }
 
+static const char * const s3fwrn5_i2c_supplies[] = {
+	"vbat", "pvdd", "avdd", "dvdd", "pllvdd", "tvdd",
+};
+
 static int s3fwrn5_i2c_probe(struct i2c_client *client)
 {
 	struct s3fwrn5_i2c_phy *phy;
+	unsigned int i;
 	int ret;
 
 	phy = devm_kzalloc_obj(&client->dev, *phy);
@@ -160,6 +166,16 @@ static int s3fwrn5_i2c_probe(struct i2c_client *client)
 	phy->i2c_dev = client;
 	i2c_set_clientdata(client, phy);
 
+	/* The chip has to be powered before EN is driven */
+	for (i = 0; i < ARRAY_SIZE(s3fwrn5_i2c_supplies); i++) {
+		ret = devm_regulator_get_enable_optional(&client->dev,
+							 s3fwrn5_i2c_supplies[i]);
+		if (ret && ret != -ENODEV)
+			return dev_err_probe(&client->dev, ret,
+					     "failed to enable %s supply\n",
+					     s3fwrn5_i2c_supplies[i]);
+	}
+
 	phy->common.gpio_en = devm_gpiod_get(&client->dev, "en", GPIOD_OUT_HIGH);
 	if (IS_ERR(phy->common.gpio_en))
 		return PTR_ERR(phy->common.gpio_en);

-- 
2.53.0

