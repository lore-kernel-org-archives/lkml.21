Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452766;
	b=xjL1CAFaKW7GpqTmZOOcamvI7YVt1TMWnT5ioCsFNnMHV5wox5L1vWcw8SNUltyp/yIF
	 uzaigrpInb+JMQ29QxULyn5vQn1mx7S+amePjzcbOG7dmdPcmA48oDd7jkz8pWnK3YsbF
	 k6udcdc9TlA6MMBof/6Te2X0qxC4Ht8A31KTjtFmA7KGYcXNuuaCuzQhHpyb0zEUGWsUJ
	 Ylsm2qeYJN47KgPO4Of2eF4iLkaiyER1MOYRTIzMckWUov6LMT8dfPX1Ebx2JJkGch8H1
	 kQ6DhITfKO1woXYHGj0Ixr9yXI9nBuS3KoLEexq0Lc4k465Bce9NJmG4038LuRTOKXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
	b=nrshPnBXvRqZ6IVfNpjzlRu7YLmbNjDLtnEH7+Pqn9IBEoad2T3TNpcYpeeXlWBkndoX
	 zhOT/vsrmIKubgw9/t00hfwwSN5CAaSmGBRtdqun7kQGsbRNEYbrMvkWbr/E2IwhLVGLc
	 ZO3/SQaQfimMURUvz0G6y6NohYkAgqDP139Fee9aRvKLLsa1AHFOL6xhjbKlZzdO3GFLB
	 53aHBNLu0sjSt2TwhYyTX0ibSk3XS4aTFTHdVGwMHybp50m3YhJJ29ClBoZe59Z9MlIn5
	 KVjMWhn0dTNb78dLqj5hCsMG+leXYuJTf/j2QWWw/IbtMOc6JIpSHJ8Lw/XiwQVmIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1CXaQJL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE40660A2602
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE40660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1CXaQJL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so2761824eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452765; x=1797057565; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
        b=i1CXaQJLfYcvaOLD4R7YpQiAC543Ctwj6PuAGHMBXW2yYGFgo/QJcGl6UDgevjcpYW
         VhtZ2tpO+fvE4XHhlLbFEru2BhYUqtTZEvzVx6YrwY9pF5Ar4cQGPscoLSY8o5iLMwUq
         nrGNhNXy4xam658O/jRaFKL8P2JOLhB4XeQN95h35kSYltcFmwxJ8GSNODLqlkxY6d7r
         VfrZfnwwmQzypqn9cSLxAZ9JXZgOAft5Wqw3M2rkzgh9MmE9QwlOqFZvj9Z4Ac4lNIIC
         fZzm3uGi37jReMi+mLAMAd/DUO4U7h5jbyJij/zlxpvpqFz6aUGtJxMxGcU3Wr0xNOqe
         u4Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452765; x=1797057565;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FgwEI34YtVKm6XF+tnDCdIW3aOv8spS8kUfjMDgKKX0=;
        b=iYEG+ie9AHGbd7WwAVoimJZTJGjtwN/N+KhraYL9XCNB5QDO+6lEljW9F+whh3tae1
         lJVc2IgM54b3sLKphl4YXlUAyBQWet6YIKyT4hdOqC7CphJJuGDl7mnacVwLA5WJrp+M
         tgz/AIiptc9b6nm2ZvbtEhW1zDtJflvMWdxYyX7/AHKHeU6kfsAaa80d3R5HVxsiG1l6
         7dnMoo5LRat0KdAUPf52tIKpgQSMUsV/CiVG9HsvPYwozzJCmg13LpQ/n+k1b6n9pIOB
         E8VtVjF1JdKAZ8QFeOtXL82Vl5eDeRwb/7S+U6F73ot0s4DwFWzk9ZxQww5dS2Fyg95I
         iv4A==
X-Forwarded-Encrypted: i=1; AL+hErGD3kOxB188Ki7z681ncwppRDf5LCSEF7xCguAbM+pobS6ZcgNlisLH/NKd/+NE5HiFfXZ/FxPhyNH/Rcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFujNMoQ2J8Ls13saatVxYwSubzUohpw42CU6mOqdCbDg9nSIxP
	7jZE7ezT+A+pMCjumCck8/gywL0NsoSRDd6CIXRMvGSZFS+ewp4dByJk
X-Gm-Gg: AZFdTZcdqG62es12iIEGCf8bJs5qud41dE1oTMfxC+u7c5dGtRZfrulMo+yXviBaGFo
	PLSlnCwV1bOWGhaCnCOB788noooK2HNYG1nJ9h8eFYtXz50wQbvUeTOeT5XoDiTot4LVXnrpOn9
	8fo1117Qdnqy/dETmga85TIu1hxHThXCuoY5WqY0aC/YbKBjkbGCp/9zIkU0r3h5bBJC9HkHPvp
	gtJak5uPdh69RFXLP/P9skowPfXEBFKno0zVKbv8m40Al1THgp9GtbjhUCoKUFyG1Gp3hvunx2U
	yKd3CCMRdASZWGl2AeZnE4yaESNHJHix7NY3ZBbw94K9DIDmVq96WS8QbFvF9+1Pd61GCrZoacK
	FztIYA3mROJ4CwPGfdRL9BPQhqbx4TUWzX+QnJ2ln0ICKU5wMhakJeXEZS6u0VdbyZHJ4Zgad8r
	IDRk2PciQvAUWQnJM4VZs3ZH7wduFOc3WhQd9E4XW/9beoZR0pc3bzlW2CaKzqVQnmRddkmHPMQ
	B83+GUQky2v+cdCQbUMU5r/WpGdoljIjEU0IiO1uboLU3ju6fdBUw0OozU1wM68JziDeqPkkNxx
	hsWqLh8iayWp+xozfU9iVOt2iyV54fVcdoSuV7Sira01VrHFmRHcbahQDTiYQSRWQBIqx8/3de7
	d5A0vak6rmM7JNTkrug==
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr6203593eec.21.1796452764884;
        Fri, 04 Dec 2026 22:39:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:33 -0800
Subject: [PATCH 05/12] pinctrl: as3722: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-5-8589cbd35fb2@gmail.com>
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

as3722_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 08d1b55b014b..470d55b86072 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -542,8 +542,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc_obj(&pdev->dev, *as_pci);
 	if (!as_pci)
 		return -ENOMEM;
@@ -558,6 +556,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
 	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
+	as3722_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
 					     as_pci);
 	if (IS_ERR(as_pci->pctl)) {
@@ -567,6 +566,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

