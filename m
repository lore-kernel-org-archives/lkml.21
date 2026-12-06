Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525109;
	b=Y4Xysfc//KEZufCP2WkfhT/Fc1rYvYSf9I3HF1Q51SaK2tr2HtwLBpp8GZkgLcWMdRMz
	 L0N7RkB214TyrDiAtygM0uoe+QK5SZuacQ8RUE7/9wtiKu4b7gnwE/9iBpjWxdG8b9XZV
	 JFDjg+zhKUq92Tw6vrZWyLqptB2yZ1sPYy43E7tvoPv9FS2gnJL8Tzc8tx+nRWc9hou4y
	 fpkqEFZtJv2BkV1xcF2edvk3db+jQPVpeZvv7XLQCXyBEXDe9MINr1/KyhQQQV1sn6J8V
	 WxtfZCB8idT3vd1KaxmVFrOqqTsvCwo1RQMLUumXh2AocLVCdfWCh2oxZUjWC4yHYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aM5sE10A+eMO26TEJYWYlMFA9B0tvLT++TfGSggFkT4=;
	b=ldMiScEMcLoTGo2uCsJ2TYaxOcwxKmWeL2JaiZCbF2FaY8aqNRriJPE/4t6pFLp/+NnV
	 zCyp4v0QmtYa1Wy0U7MLPtaeNK86UU+QhDlzkWcLuZZe9VoiJgVIchYfpsBwDQIPu64wQ
	 vYm9hr6FqP9jOIFJgtKmZUJyk8VHmNCT7PcVEd3EVghi6gqohLMAsP40mszu7yK5bNYcy
	 1A0W66ExojIzbGd6xpmAkUUPLCODjQLi/lDRDML/Y8H/sPLI6pADryArEJjrfTwK4xbSo
	 n+T2VjeZ3bmgwFzgPDIANSr+93Zm+qsa2dt8LpWd3bBzr5Jus0o3Ljw3QynbKxrLccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoLjb18M;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD4F606A681
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD4F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YoLjb18M
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1215681eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525108; x=1797129908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aM5sE10A+eMO26TEJYWYlMFA9B0tvLT++TfGSggFkT4=;
        b=YoLjb18M1x7x+IOlD2hUBNmi+/816bpLHi+KXc9emruaAVCXUZLM0t6SMeFvsbuchR
         iywYDCWsDYpH+O1UgL7mbkJPkvL8ScSusGY3mOK4U75+O748taZ31UCklGUcy8rFTi9m
         a5STjsHKPWjByrkbk8u/IyRXlr7cwq2PyKQubgDwjAC1/z6VLurh6GvMhFVyYW4snSrY
         M+QT+XMsTyyL0F71CtMYLrttc6Fdw05yghGWP4TNf6V1x4hdZhxK885rl4YORPcYrf/8
         VAmypllBly233e7OJvpZQM5iTWJpH8xdk1b7oeiRqRt3KNl5QDOn0pGqqhP6d+C4wzah
         +SLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525108; x=1797129908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aM5sE10A+eMO26TEJYWYlMFA9B0tvLT++TfGSggFkT4=;
        b=vb3NRPlCcZVDR2NN2jiadtjF6eracZhQw0bYo0uXrQjTgHbWkl1yNCq376zBKeCebx
         ZUzQsfwdlYIC6RqOQkluY14MaBOHcHzHjBx8yi1x/tOdUVwmfaWQ9BLOYQhrEO2ANMmf
         7Kwlmk0OvlkpPt0utQdCvKJUrY5glw2A5xYSjD88HydtORzziSFkVP9Pl0d4/is6a/0R
         bL9D+tC8tSmH7WNkebFAJAVLwcLYq3c67l9MhFl54QsVId5pPpTiCVAdhkMhw31FEK5h
         USh7f8GTRJ+ca5bK2aLCTgj/rtzRR8YJu87HspJs14mV0FjMFzYVrzvDIMzcBbm64n/D
         9QJg==
X-Forwarded-Encrypted: i=1; AL+hErGm4DoBe6nbejHnoPLAJcJkKUCNADzlRnlzjlnMRPnL28959/QsELLcpVyzBSDcXyaEnowwGmUp1vEr1cI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIJTyJyTmLc2pfAm7Lxo/AF2HxOTRJEAEWJphIoqsVA8csKf4D
	VTO3XJNhZnoUkI6Uw3J7KDgJ5ElGuL5XcSh2d9kxFgfuGgOx3wB5MT+Q
X-Gm-Gg: AZFdTZdIooKSI+h4rb6v6DSyvSh+4+qll9+X/RGH5Wd3PXtsuAkT+6VFiT/jTSiHO9X
	8p2vrQYck/FkcDAA4e8gS6fkhM+shFgcsmmg/kVvFv5rTIYERwfqtxzmzZWiqcpSKFZLu20zuNx
	K70mCzj/k7pIatVComAz1PHpnI96zbG44jRtVLO0f7v1O9uPmHm5ZzHSJheazTUxQ4U40TH6I98
	bKcV/uZnPc9OyPoQf0ide8q7nrkX8nQR/Yz65fn+hUi+iXBoK35lkSJ+7fkLa3YL81s/GnL6uTB
	LOKmJWvspnvN4FD8fVGzQJpWCS+Zw9jXPuiGl7TBTQkJQrrZD2NKCvDQHCuPc5cvcFCoR5TD0qu
	1s2BtREywWbkmS12pi4qziafOKDtbBI9wRNkjYVzvVPWLlOTEhm6FuaeCMaGts2JrbIE0bEgLpO
	4ssXcsRIn8d6dwBB4hlaGPF4b4/WlRX2BnamKPjXpmpnYRMcy9Mu+fgVohd+VBUtOAv/fQ51UAd
	O96eXJEzlANTQLI59zFMr03Isg3l9+NeQrY42s1MPFSGkwWtPVSwQyNNerFyXfTpu/ASmWD1XiA
	1TE9EzCvyO1sAxWcA7tsowK7Br/3J/cp7tDt/xc5dQ7VreePhpkLF9pMvdqzVktNzJEBzJ2rIIC
	RlygcHLF1QN5Yiwjfs+shbNV4ip/Nbn//aOFbYnTK76HUmjeysnpKezuZKao9NDL7/daY91Qv09
	KN2goZz2lA03+x9zkXK9u4Wrrn
X-Received: by 2002:a05:693c:6009:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-38752190b2fmr7424553eec.34.1796525107881;
        Sat, 05 Dec 2026 18:45:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:07 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/12] usb: apple-mfi-fastcharge: Convert to devm resources
Date: Sat,  5 Dec 2026 18:44:45 -0800
Message-ID: <cfe9bf3def4e942b0bb9d1211ce65e8f9a837cb6.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Use devm_kzalloc_obj(), devm_kasprintf(), and
devm_power_supply_register() to let the driver core handle resource
cleanup. This allows removing the mfi_fc_disconnect() function and
the error labels in probe.

Remove the redundant mfi_fc_match() check from probe since the
.match callback already handles filtering.

Also fix the module init/exit: module_usb_driver() is for struct
usb_driver *, not struct usb_device_driver *. Use the correct
usb_register_device_driver() / usb_deregister_device_driver() calls
instead.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 76 +++++++------------------
 1 file changed, 20 insertions(+), 56 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 02adec28d9e6..133dde848dd1 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -43,9 +43,8 @@ MODULE_DEVICE_TABLE(usb, mfi_fc_id_table);
 /* Driver-local specific stuff */
 struct mfi_device {
 	struct usb_device *udev;
-	struct power_supply *battery;
-	struct power_supply_desc battery_desc;
 	int charge_type;
+	struct power_supply_desc battery_desc;
 };
 
 static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
@@ -155,16 +154,6 @@ static enum power_supply_property apple_mfi_fc_properties[] = {
 	POWER_SUPPLY_PROP_SCOPE
 };
 
-static const struct power_supply_desc apple_mfi_fc_desc = {
-	.name                   = "apple_mfi_fastcharge",
-	.type                   = POWER_SUPPLY_TYPE_BATTERY,
-	.properties             = apple_mfi_fc_properties,
-	.num_properties         = ARRAY_SIZE(apple_mfi_fc_properties),
-	.get_property           = apple_mfi_fc_get_property,
-	.set_property           = apple_mfi_fc_set_property,
-	.property_is_writeable  = apple_mfi_fc_property_is_writeable
-};
-
 static bool mfi_fc_match(struct usb_device *udev)
 {
 	int idProduct;
@@ -177,67 +166,42 @@ static bool mfi_fc_match(struct usb_device *udev)
 static int mfi_fc_probe(struct usb_device *udev)
 {
 	struct power_supply_config battery_cfg = {};
-	struct mfi_device *mfi = NULL;
-	char *battery_name;
-	int err;
-
-	if (!mfi_fc_match(udev))
-		return -ENODEV;
+	struct power_supply_desc *battery_desc;
+	struct power_supply *battery;
+	struct mfi_device *mfi;
 
-	mfi = kzalloc_obj(struct mfi_device);
+	mfi = devm_kzalloc_obj(&udev->dev, *mfi);
 	if (!mfi)
 		return -ENOMEM;
 
-	battery_name = kasprintf(GFP_KERNEL, "apple_mfi_fastcharge_%d-%d",
-				 udev->bus->busnum, udev->devnum);
-	if (!battery_name) {
-		err = -ENOMEM;
-		goto err_free_mfi;
-	}
+	battery_desc = &mfi->battery_desc;
+	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%d-%d",
+					    udev->bus->busnum, udev->devnum);
+	if (!battery_desc->name)
+		return -ENOMEM;
 
-	mfi->battery_desc = apple_mfi_fc_desc;
-	mfi->battery_desc.name = battery_name;
+	battery_desc->type = POWER_SUPPLY_TYPE_BATTERY;
+	battery_desc->properties = apple_mfi_fc_properties;
+	battery_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
+	battery_desc->get_property = apple_mfi_fc_get_property;
+	battery_desc->set_property = apple_mfi_fc_set_property;
+	battery_desc->property_is_writeable = apple_mfi_fc_property_is_writeable;
 
 	battery_cfg.drv_data = mfi;
 
 	mfi->charge_type = POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
-	mfi->battery = power_supply_register(&udev->dev,
-						&mfi->battery_desc,
-						&battery_cfg);
-	if (IS_ERR(mfi->battery)) {
-		dev_err(&udev->dev, "Can't register battery\n");
-		err = PTR_ERR(mfi->battery);
-		goto err_free_name;
-	}
-
 	mfi->udev = udev;
-	dev_set_drvdata(&udev->dev, mfi);
 
-	return 0;
-
-err_free_name:
-	kfree(battery_name);
-err_free_mfi:
-	kfree(mfi);
-	return err;
-}
+	battery = devm_power_supply_register(&udev->dev, battery_desc, &battery_cfg);
+	if (IS_ERR(battery))
+		return PTR_ERR(battery);
 
-static void mfi_fc_disconnect(struct usb_device *udev)
-{
-	struct mfi_device *mfi;
-
-	mfi = dev_get_drvdata(&udev->dev);
-	if (mfi->battery)
-		power_supply_unregister(mfi->battery);
-	kfree(mfi->battery_desc.name);
-	dev_set_drvdata(&udev->dev, NULL);
-	kfree(mfi);
+	return 0;
 }
 
 static struct usb_device_driver mfi_fc_driver = {
 	.name =		"apple-mfi-fastcharge",
 	.probe =	mfi_fc_probe,
-	.disconnect =	mfi_fc_disconnect,
 	.id_table =	mfi_fc_id_table,
 	.match =	mfi_fc_match,
 	.generic_subclass = 1,
-- 
2.56.1

