Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676012;
	b=rYe9fKgMcbQc85YcKE86EGUXFgD2WpxPx8y5eKfHdc2stFQLw2HCDLgRDejfe28ZnSV/
	 qwJss95vZZP9j89V3T98WNpmVL82NRjIL/zdTWC/UMdjjj6C4acvpctT79tCsab/KBmPu
	 2h3sstfQgjGrTFbiyf6snR7zJDUppT6MmEvgXpiKj8jStvszvCvXSgoRMABsra8vJ/pC8
	 LF+MrV0ngzXvGBiG+8BB9IehI32FSOnolAI7X7IkHhMAgZB4K60zTkis0ZQr99lTdcgk8
	 U66ildvf9XKojSleuJ123TKhz9bdP7fjVw8RQi/7cJIiXSw+R1rcXbskJ4toL8ccBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FlhPlylLyrxYGStmW72D4d+0sayOFd+QE4Q/64e9MnE=;
	b=Ixm26ng2ZsXz3M2vzVsf0G66pzd+kolt6YP8ZWgVaJoaEYWNR+C7t92CWflvZT1863Pq
	 DoQB3SHtyphE78dmakMXKBw2gLuQr5Fiu79PIOXBxxvvrE1hDQEOen9VZ7S1IKm6k9RPL
	 YFTwYvT6shb7E+58k3eT/NmApaH0rXxx2AEUiuGL/V7sMyQvhkPWDotaJzBpYktptbiTQ
	 OTthIOekFcmejT1C/E9u3YES1vzsMpNmUuy3eKpiL1lbIZK/jfl5sVmN/0fYLZWMyfDbv
	 8u6ngd9nf//oQKdxj3RQh0DzuJTYLFNkCWcP0plKTUXaPShEpB8iBXcMIjtes8+ikVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kodfzIgA;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A8D606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A8D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kodfzIgA
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f59f770a06so378755ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676012; x=1798280812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlhPlylLyrxYGStmW72D4d+0sayOFd+QE4Q/64e9MnE=;
        b=kodfzIgACWtJjYnBEr8m/1OJGupXKqtWaK+yVtVvKQrgTztwNrvn4i/Rayat44jcJb
         kCkFD1pirPGVMGfUwWds+H42Xh64mjGhsRumitOKYtZqUHiYhkYfuSmGJR7ZFGLoGweA
         xutavkCubnf8EEO/3clXI8GY/78VmP2r9ZyRzehQ9474z63p4RR/jBUD306+neC7OyW5
         f4136IJDxK6VbDSX/9ixiGj2xLEws7Bli269lYoT4eDQ1PFuEPyFruRQeXw01S5b1WjA
         PVQquwUx4JxYUE0mQ/dRZYlKFV4zYfAueu+NkAppFQH7Eej9OtF/qi0cAL9imNxzcL12
         Agow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676012; x=1798280812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlhPlylLyrxYGStmW72D4d+0sayOFd+QE4Q/64e9MnE=;
        b=R8ReaBCv5ZDQptoVO/5IYijQG9mooLTdAdH0JQij1FfGFFS0nax6r+vNxjlDUTX9cz
         xnH3ABbjJl0lQ175o+efhOX+y2P4MOtrVw2PIrvDQElFOmEbOwM53VBnumGK02ZTXZsn
         VwBEhZFL9xQ0km8cJDt7/ub2MdQz5v113fZgv8LahSP9fkZYbjPi6n2lvFgG0GFe6oeg
         WQZn13PhwSaZjZif64mYmICiUW3xMkUkata0tiK+VZrdWk9Qi3BH6D/W6Ofck481wTes
         A2iOGhcHDf0AvdCxPcbLh44USgLE/k56psZ6HkYAYCDIHCdsxnfQ/Ed+0DFAzbM/W+mx
         uCvw==
X-Forwarded-Encrypted: i=1; AL+hErHewmqKi8xEzce6m//gHTrmCZmg0am1uRB397AWM8Cdn+E372UuA3yuAyeqxGFheRAA8A6wCjb2GAYXR/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQfJn7tx3O6cLF98pJEJfxfPofJ3BAuYSjZQff5vORRb55LjIW
	y7yb9ZxUjYyUctWkVDbbZyrE2QHLjM86DOcsWA9G3ALMvifZ2ZFgppZ5
X-Gm-Gg: AZFdTZdjUhKT+CkDAVL9vxW7aQi6QnlspFC8KK3w7AoNTBZa265VPUElZPq/z2KnafH
	qLdolipDV+Ca/Ex0dn2RXhfx2ifpS0iT5fdjiyFwzbscI4ojnmcFha6zrIRdtj00We9oh+ZS/2z
	oBbwW+3x4HrGjbq3QTa25RrDhCVvjrJfBoQ/ddggGEWYEVd7BXdG8+cZTGgCTqWfH1FckY5+yqj
	xy1yQZ8um3NZ1nioyr6EqqRgNIwC4WtqoQgt4GeaRM+C/yLc36k0VlnEvgOWP+74iNzD+7JVtS/
	YowbB1j/JgSmjvNEPr25q3bQLp7sXVmP3oCmd8lVzkKlmmarhxWEQHcP37CbJWS0XgSssraf/gq
	U8ai5rKIGpOigIe1WaxWTJYOcC5EoHFBvfxpVKOwIV/7l4qkHsMLNkLCGDPuNWD8ImPfVf6lla8
	JAH4FmwvZapKVAxQoVnw3CbA4ef+nwIXDBDZdp6ZEmGlebXNPneHJNzDK/c1yugNjUToqbSQJGc
	4Xg33wLhWrU7q6vKyma0sf30FctYbyQTAWLz1eP61D3NlpJueLifsDrVBcb7UIoyZawib5uqQ6y
	z3icvTHHOp1CfxkGw47sRkzrZc+UDtMcRKzrl8qsqYSisWmuKyUON7pLb1TAAD11/1R9n7vyWLZ
	DIjCH8d3C9f80m7gtwTKvkIjcV8USRjPsNU+WzMT6LLI4+T/14CHgnKuHIKUg9NbIxpuwgw+quq
	k=
X-Received: by 2002:a17:90b:2d84:b0:3b9:73ef:d3e2 with SMTP id 98e67ed59e1d1-3b9b3891b32mr952212a91.5.1797676011660;
        Sat, 19 Dec 2026 02:26:51 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:51 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 4/4] leds: is31fl32xx: Register LED devices after hardware initialization
Date: Sat, 19 Dec 2026 18:26:32 +0800
Message-ID: <20261219102632.120327-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

LED class devices were registered in is31fl32xx_parse_dt() before
is31fl32xx_init_regs() reset the hardware. A default trigger activated
during registration may set brightness before the reset, which then
overwrites it.

Split registration into is31fl32xx_register_leds() and call it after
init_regs().

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index d031a86c66f3..601318bfe30c 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -54,6 +54,7 @@ struct is31fl32xx_led_data {
 	struct led_classdev cdev;
 	u8 channel; /* 1-based, max priv->cdef->channels */
 	u32 max_microamp;
+	struct fwnode_handle *fwnode;
 	struct is31fl32xx_priv *priv;
 };
 
@@ -440,7 +441,6 @@ static int is31fl32xx_parse_dt(struct device *dev,
 	priv->pwm_22khz = device_property_read_bool(dev, "issi,22khz-pwm");
 
 	device_for_each_child_node_scoped(dev, child) {
-		struct led_init_data init_data = {};
 		struct is31fl32xx_led_data *led_data =
 			&priv->leds[priv->num_leds];
 		const struct is31fl32xx_led_data *other_led_data;
@@ -462,21 +462,37 @@ static int is31fl32xx_parse_dt(struct device *dev,
 			return -EINVAL;
 		}
 
-		init_data.fwnode = child;
+		led_data->fwnode = child;
+		priv->num_leds++;
+	}
+
+	return 0;
+}
+
+static int is31fl32xx_register_leds(struct device *dev,
+				    struct is31fl32xx_priv *priv)
+{
+	int i;
+
+	for (i = 0; i < priv->num_leds; i++) {
+		struct is31fl32xx_led_data *led_data = &priv->leds[i];
+		struct led_init_data init_data = {};
+		int ret;
+
+		init_data.fwnode = led_data->fwnode;
 
 		ret = devm_led_classdev_register_ext(dev, &led_data->cdev,
 						     &init_data);
 		if (ret) {
 			dev_err(dev, "Failed to register LED for %pfwP: %d\n",
-				child, ret);
+				led_data->fwnode, ret);
 			return ret;
 		}
-
-		priv->num_leds++;
 	}
 
 	return 0;
 }
+
 static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.channels				= 36,
 	.shutdown_reg				= 0x00,
@@ -621,6 +637,10 @@ static int is31fl32xx_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = is31fl32xx_register_leds(dev, priv);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
-- 
2.56.1

