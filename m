Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452773;
	b=pJxeehtWjcDcDt6kPdjhRj7vK8VVwJ48J4mTjyCqNqVU/I8+F1+4bE5X3HXP7DfL96kF
	 MkipTkcRHR5qyWAhPctWNmcyK/VhutC1DhwyTIJ9raQh0NhIsMuIxJIjOgU7KIEySOs2O
	 O3VW3Y2/qqynbC7PHYICks3npo0VdlzR99JrlzCc6rm3PHViweIpDvMGfJRFDIk5CYvTJ
	 GVO5Q3UyamBZbTrXS1R2tqDsfSxbNFeM3ZgdtBHaggPCzGJUWpZuLSTWaSxg5M9FXJa5O
	 0+6t6PbR0tEQYvAayRBWv2eMhh4P1BYJeTzOOLGvechn+N9m/2L1ipUzRDQnehaLLAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
	b=3/qKHzsJaQg+YcoA2l/3ZplwcLg60vGwZnGjKphYb+iC/Odxkdn5jXqI5NATK2dUyH9S
	 n9r6Y/nXEZpkpLIRlwcxAKPEGC3oinaMRucKHd5l2uQ8xriiYdBuUZMHOL7ddnzb7dr8F
	 AyZe3lmkDlZjNFul2dWSIdk7ZwQgggqkBP9q7loI6R8K5txn3Cyy0gYcuZu8aIvCWTeUj
	 YJUvEi1VmB62OwjAJChbK5BBvXP1uMck+lDK6H/7X5PZaevwo56pXeAuThHZGwNmW80Nu
	 v3SUAc8EWUisiDntIS0k5P48LeWCh48m4rUfJ1/4NFgPBM02CBR8IUXL9wtIVwngV2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LwbC/btP";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A06860A263F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A06860A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwbC/btP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso2280295eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452771; x=1797057571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
        b=LwbC/btPZO0UNEUo4qHvXapGUlLDekKSwP+zNEw26ZXQp8+zUJrEfOiaIC5e+kF/lz
         vXWf0YxOgGhilMZW0hNj2MuSt+8pHGzsS5YqPoGfCZHRb7SOCkDmu/MUMc1QpRAMG1aF
         cCzLk8g9j9n1A2JotdLMMPo5PAkhoAPccHiMnsyWQtFauODNOqhaK7iADOJ40H5zlYD1
         3W+vtwUgNy10cIFx75SBX3lE/8DCNAlRoXHYmJd8e5LRb6VbxleKoOYa8JRM0Xhf/Bwt
         lPaQig03TJjhf34m7CH9wvBNTeO+/tEpl5aQZBE9TWQkASsYi8bBUP1DFiWJnFkYShSq
         ts3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452771; x=1797057571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
        b=BO2VhW1wWfUzPMo80tts+/YljaIO+pFyGwd8gHVJMxBPKkvajuAHCug53Lvn2AlH8v
         bBMX/feUUIqvS2CWW0Db07WooFLlKuv0pEe/8RS0X8bvViOgexbYgZiaJrl1v15t/Jz3
         fyKMRERfzgDiJ0QOpEAo85UT8WccXCfS4Y1J4TkxJCfygImTJJAiTVfhZy3hQN0Uhp61
         c5tijMvZWAFcOAecgqZ96CCKuq7S65YfKISoNiTHtMpgiaGyqHld4dlNehjdyIcrwabO
         pe1iB8qB+GWna4peJC6hZPFnYfMZk3H2ykLFl8ceiOvbv6arYdQcLyCahMot4/HJo1Us
         Tz+g==
X-Forwarded-Encrypted: i=1; AL+hErHnbJ32VXafilhdhWEU+kffiYFRwQfRot4rMAIbefIusIeKQpZqT1Rk6eK9kQTXax1z4wweMnznpMQ2Rns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMVN2BfAa0ZK0S2rxdMwonCogWU2SOTSxViaNU/sCeiB7dJz3C
	oJvESJXhuyQPHKi68EVtAig4XjS0pqB3NPx6Ulm5CAm2tv60tXhqrVxW
X-Gm-Gg: AZFdTZe2dckNu8EGu+Rybyd19a+fiNeygQxNhL77nPa3NI+3V3AJ+m8ClDLCA7aHGva
	23EwQHyoZp3YgQ/UCZbZ7mmVSe2NjWnPebQV0L6FP8c7TIuXT/ZoqROtQGMJ1LKkSew2oYjyFE0
	C2AeXPw8Jm9crqyb7nbRGDoMEYbNpIl8m2jBmcqhacKam1TKtY5nH6pCI3pCQXyxkQmnLF/ha1n
	xmMp6SMogAPZ9mvJd7ysPcshTUUU5ooUibI7M8nM9VZeLHCL0oNAH7ZC4hKTlxAGzJxfHpMAIF2
	OTcTWEail3QZ7idBn2+uDQhRmbWCOaAGV5pX618RisFtF7dvoAh0yKcU/UV9UgFUaiKmwVwVBqG
	1MQ9MyGrpIgsUKImMfjQg1FUpWF2P0LwClFAD8dlaxINMCEizSsOCIaQg4NfqOIdsvoM2liWuxp
	vLp5cuYwHR1c35VenHRrxPf/fqev/iNmZDgp3pVWAGo4BHCQABFzjoWiYwwdXkPuiK0P8t/9S/u
	1xIyhIM1gaArc4EApZO7DmCZDoN+HC3Gm/ZEpBs6YlqUnYDhgekL4H+0EdVnHpH0O6w3qqExz5n
	I/cj9d4lVwZ6lcRFdnvurb9ketbX5P1LZOppUMj5mqmqh2BKfRnLEd6+Tj9xe+kLGo8SOqFBGT8
	slFp0ny9AAo5G9ezCVBn+BoIymBp1kXlhIoX3OjE=
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr4360577eec.17.1796452771313;
        Fri, 04 Dec 2026 22:39:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:37 -0800
Subject: [PATCH 09/12] pinctrl: pef2256: Fix firmware node reference count
 underflow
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

pef2256_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 37c646dc515a ("pinctrl: Add support for the Lantic PEF2256 pinmux")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
index 70101e3757db..53e64b85dfaf 100644
--- a/drivers/pinctrl/pinctrl-pef2256.c
+++ b/drivers/pinctrl/pinctrl-pef2256.c
@@ -15,6 +15,7 @@
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
@@ -277,6 +278,7 @@ static int pef2256_register_pinctrl(struct pef2256_pinctrl *pef2256)
 	pef2256->pctrl_desc.owner   = THIS_MODULE;
 	pef2256->pctrl_desc.pctlops = &pef2256_pctlops;
 	pef2256->pctrl_desc.pmxops  = &pef2256_pmxops;
+	pef2256->pctrl_desc.fwnode  = dev_fwnode(pef2256->dev->parent);
 	if (pef2256->version == PEF2256_VERSION_1_2) {
 		pef2256->pctrl_desc.pins  = pef2256_v12_pins;
 		pef2256->pctrl_desc.npins = ARRAY_SIZE(pef2256_v12_pins);
@@ -327,8 +329,6 @@ static int pef2256_pinctrl_probe(struct platform_device *pdev)
 	if (!pef2256_pinctrl)
 		return -ENOMEM;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pef2256 = dev_get_drvdata(pdev->dev.parent);
 
 	pef2256_pinctrl->dev = &pdev->dev;

-- 
2.56.1.987.g2ec0ab4260-goog

