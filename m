Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142520;
	b=LD9JntUMN+oSkisZgE+I0qUfYCnI8GIebMHljvNaAf0vtuBa7hzwbQGnOTIG/5C0j5S2
	 kJKvLcXJZXF6eGCqRdFaVxF/AJg8ihOvUU4NA+rtVJnoJeYR7aShOH+f9nvUryfxN6HbN
	 ApbKXbKITHqiI1xX1pHhl2yalHyI9hHkOeMVc6JZaF8MomWVkKVyFjs6FhxYa7sUzCBb6
	 yZXmq3i3ZiYd913mTV6MK+htlZXrPbdji/qbCcBd8bRen6kGU30PGCywvKMtdBtQSX+e1
	 VexHCwGbDLf8PRlkdfh6q5O/hq4E/ney2TEQ4CMK2hsoX/UhYbYFxaxKJyWzMW4n+MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
	b=MnWh7m9V9ZIFj54UOJJxHGiMcuw/Rdf92zkF7SZ0+PXVjpszUYNZGooxNEpJGgHSNToq
	 hQTqaq0VcTJ5tHmmV/h/PiRpZ3NI1zDGSzEyY0uo643OCBJLLdqoh2rXJjUDdPK0nhCz1
	 Q/fbVgMtwiPDe9zO5yrvBx+63huzL+o7H3lYE0j/+tAUv0aBEt8dUAcy3Gn98rmZOcW76
	 QU/LK1BoCDR/0GD6zGG6thTAmgDTtR2ixlizKP2v//eUO+O4EfQxACv8et3qZ+bEnWyUU
	 TFSd1iFCFEetW8y4btXhpfGaL/RiCh9k3bjLo7z+j7GNQ3Mq3Q0lhxlYEkAAYr2L37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnojfZR;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AFF606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AFF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnojfZR
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso2416459eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142519; x=1797747319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
        b=egnojfZR4FSJx5fcidEgW0S1TKesV4g3XfSZXejWBSfwcjBbzG7jB40oA/FDZteIPx
         v35qV57odxaPip3Rjv/gkJcd9N/mfN3lB3rcgpAcz/0YuT068r6gDChyPuqQoulaD0tS
         AudIS7m8eskfZFQPYgfZFROYRmWKDGt8o0dSmvWN9OU28vdRpiQDB7gadE36Sui0WY1e
         2zmJ8seInYJWWnbJBoSTXCoKfy5EnbGQ/2+N6mEzRTCjSc5r2EZyx614vjIWC5jh6Hv1
         FB5uGg01NFyDOmBW+pngsFF8LAW2xneln1Bs01r3DZTfkvZPJ7B5dgza+1AuoUxhMX+a
         VKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142519; x=1797747319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
        b=XbxOErHd7a0R6Q/d+nm8wnAIvlZI3Chr7zy/iAAEQc+ReQtWefPubdygTuQc7KI1QN
         j6EZYtd7o4dargeZWtiZosRhzAa2SG1BInYNigr9auuoAQguseTLgsgZMQVg/LeX4oBb
         Lj0+gVC4/1x1mp7LVXnL0hq/7fjfDJWL8mR9vcDsFAhra91sNHQK4Rac2MKoZWuz4/jW
         Im36uod25U92+iIiRHVOWdxaxsfR0zbiPR/BlbKC5nI5hQTpuiqmDRJn00UxSsDJkQml
         GAlZ7oxE7YeQC+grXKaTH1aRQ+VBUbKXYqaTSGNaBTl0DLW1hoLX0kH2z9DGTlaGDZl0
         jbNg==
X-Forwarded-Encrypted: i=1; AL+hErGUyYxWGpxhMgKEaUC4e8/YyyvGIt0v2kkGNGfGMplTHYLUWUOr35nVvWNAzjT4bvKh6JDYAKTi9PSmOYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxoQDhwnSwJvORRXXcpSsJWoq3T67lNEAq6dtuVu4XGguON6Vt
	PVorfr0yOqf3UPRoa71YzCNHYEzSQ/wDRMOixquar0vv3sVgYldmFHzq
X-Gm-Gg: AZFdTZejxWOpa79ZxGBU3XJ8J2+HtAnVT51YAusObPcXY1O/7veZTIU+yIn76uCmmAY
	Ymi5S6Vo31lr1AxPoEwly0cAlbvtNZDpnKs66y69bPknlZ12R6U1ZdFOOmjOnfDvKFKSI6T918n
	nlNijl5H2GBErSpoFNhpL89UBJdvuwTCxLlFJXQbdo4S6PIuqUhRbaTz0OcyoDw/tNXN4vFPlBj
	xQaqgv6kkfU4MKjR8ahj/hoyaGsVnt/ForFQU43HhtVyZTGnArrNutXyo1Gmop2x4O3r+CRt7JE
	CT8AuZIBo5wdKdZ9g7gQtQ3sPkUlbxpzGlxFG9PgO2vcdmQZ85j5rGsbxBIX2GMsTmTYKbetJT0
	6p/zwyRpIAPBO99Te8/Lti+dRm/OxUlUZGn+ul/FwWZJfRFTGAsaBIDGdExJTADQ3ZnfyipMZmo
	O1ncbiP8dDrhoQS0kgloN408VfKOTHl1Rk7T/29FbqXbOv7vWMGrRwuwGEelsYuh51WROWwEFZv
	28uNiIzLAKQx9eINVqOvJcYVvzx/xB1EXJr6x+byr0hKoiUlfmyVo416cmsV1lIha6xsTrEXZIL
	0kiHqifZad1JZ4OGpbRraStpr4aKEusSTwdDiw1MVTuajp6ZmQC9xd/pkAZ+NpkHciUPJj5f7tB
	CsZJb60Aw2i05586abQ==
X-Received: by 2002:a05:7300:72c8:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-389fc945249mr3115149eec.20.1797142519136;
        Sat, 12 Dec 2026 22:15:19 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:18 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:53 -0800
Subject: [PATCH v2 4/9] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-4-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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

madera_pin_probe() attaches the parent MFD device's firmware node to the
child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 1d9481b17091..ad49ae87ebce 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
 	if (!priv)
 		return -ENOMEM;
@@ -1049,6 +1047,7 @@ static int madera_pin_probe(struct platform_device *pdev)
 		return -ENODEV;
 
 	madera_pin_desc.npins = priv->chip->n_pins;
+	madera_pin_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	ret = devm_pinctrl_register_and_init(&pdev->dev,
 					     &madera_pin_desc,

-- 
2.56.1.987.g2ec0ab4260-goog

