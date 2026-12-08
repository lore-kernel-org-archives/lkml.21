Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756907;
	b=uQI5F8ptuv3dt9PxwIitDFvCC4QKtHpb9lxMR9VnCU0I1F+hGetnQk0JPmafWeIMgQCw
	 ObISBg46Y35WsWRIwgji1FieyzPUoBTTzlaoRdwkghJZBUZcXoOq0/266b5tLL6xuVYY7
	 /5+wWGXfAN6gc4wnyQJUYaH3yE1uWes0KAg22kJiO0ZkAMFq6t32PEPu07WQQBts9epHM
	 kKr6oFK2p6s+wkOsEtmVlkfGgJgjyPeW+/C9NEaiyZiu/DXc37VueWZsnTaBJlB2UEXca
	 lKMzK2jUehP2y8QicwLzWn4Mwq4z3lzeFalSEGLWPyj59s/6a/sRnZekSJA7/q+21Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756907;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MJXIQ/yqUVJUsPxho9UhoVrJFNw0bEzsxihiHvCxVLs=;
	b=tcYJ4UzR+WjjrWHRZ+nJG25Qa/08eDhvPzWlU2SoR8eK7LXVCM1m7qkCSSoO6LzoUFX6
	 U/P/CX9/WwWCjJg8AwqmAaJKd5gtAnRD+hdPdtOYVpzTmOohDM08aaA4SioPCFTw9wuSa
	 cT/k40/0pY0whSulVQPxN8uEVT+4HQd1QQOQQrPqtv2aOb+OYE+NGaMItPwluDYn7AVxA
	 1lU5lBMN99EUEAIbez4E6Y2pMNwo6J6yB55T/bZyDq8q7+p5USm81BdWuejnaz9mA+Tdo
	 UaBebp/0W5ASq+HoyarWphhNdut/gZyrFzOy3V+pS4fcrcCNzzlgBmdcggW+yPQKgQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="A/uBQ49l";
	arc=none smtp.remote-ip=91.218.175.60
Received: from mta0.migadu.com (out-60.mta0.migadu.com [91.218.175.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930C3606B4D4
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930C3606B4D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A/uBQ49l
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M+Qd9AQ35IR+vVa+5yrN+D5nEuIOBFuRNj5Dtg5rie4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756903; v=1; x=1797361703;
 b=A/uBQ49lZZsCw7dd4ek6s5qtXflrmnADV85Ci+p9j3DH8ay/8bEwoiv1US3HBcHK7RPyzm70
 26UrKOZ0bRA9VhLymXzNIGYwLksyVJBMl4P+3of11xH18UjMBDLYVnHE9aXLmyvFKkSBlspT72X
 aJtMeGBpW43fGJkbQDALWaFs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19802e53dc62fb9f;
	Tue, 08 Dec 2026 19:08:23 +0000
X-Mizu-Trace-ID: 19802e53dc62fb9f
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:07:38 +0800
Subject: [PATCH 1/3] pinctrl: k230: Select GPIO mode when a line is
 requested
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
Message-Id: <20261209-zehuang-k230-b4-gpio-v1-1-f9689c56d2f2@linux.dev>
References: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-gpio-v1-0-f9689c56d2f2@linux.dev>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756879; l=1620;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=M+Qd9AQ35IR+vVa+5yrN+D5nEuIOBFuRNj5Dtg5rie4=;
 b=QhUcvbre/4a+hiraUF27bWETI16Sx2YQf1wI5BTJ0K30/Gh+uc72ttZOTAXCkGKxPF0yLDzwM
 GUhTrMU/pNbAALXwxvJX+3NjMB+YNFoQRQGMkMnZiipT3a917pO4q6b
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Select GPIO and enable both pad buffers when gpiolib requests a
line. K230 uses mux 0 for GPIO on pads 0 through 63.

Report unsupported GPIO persistence as -ENOTSUPP so gpiolib can
continue configuring the line.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 drivers/pinctrl/pinctrl-k230.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k230.c
index 668bb3c4dfbd..7fcbd9ca2fc8 100644
--- a/drivers/pinctrl/pinctrl-k230.c
+++ b/drivers/pinctrl/pinctrl-k230.c
@@ -356,6 +356,8 @@ static int k230_pinconf_set_param(struct pinctrl_dev *pctldev, unsigned int pin,
 		else
 			val &= ~K230_PC_SL;
 		break;
+	case PIN_CONFIG_PERSIST_STATE:
+		return -ENOTSUPP;
 	default:
 		return -EINVAL;
 	}
@@ -458,11 +460,24 @@ static int k230_set_mux(struct pinctrl_dev *pctldev, unsigned int selector,
 	return 0;
 }
 
+static int k230_gpio_request_enable(struct pinctrl_dev *pctldev,
+				   struct pinctrl_gpio_range *range,
+				   unsigned int pin)
+{
+	struct k230_pinctrl *info = pinctrl_dev_get_drvdata(pctldev);
+
+	/* Mux 0 selects GPIO on the IOMUX */
+	return regmap_update_bits(info->regmap_base, pin * 4,
+				  K230_PC_SEL | K230_PC_IE | K230_PC_OE,
+				  K230_PC_IE | K230_PC_OE);
+}
+
 static const struct pinmux_ops k230_pmxops = {
 	.get_functions_count	= k230_get_functions_count,
 	.get_function_name	= k230_get_fname,
 	.get_function_groups	= k230_get_groups,
 	.set_mux		= k230_set_mux,
+	.gpio_request_enable	= k230_gpio_request_enable,
 	.strict			= true,
 };
 

-- 
2.56.1

