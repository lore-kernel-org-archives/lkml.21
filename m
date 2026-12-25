Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201587;
	b=JDrbFt/rTKMg1hPKTRPPEf5jNW4ojj7azcu94tQTujefZwvssry2aGpV5b0fT0OTlLUm
	 HkAYzyji56gJbN8rqdmJ0MtzrBiwCw78bWq9pTGzSUcD41mDLwsOhdHQsRJrHvULAE1fs
	 EUq7x4yIAXY0L6lCNZcY2NDFQAryqKeW0Ri/x+19vRmKFZS43LWEFR7Mutk4gJWYj33Vp
	 i/Esw6bVRbcT31bmPQYFQTDA2DSAxKhB+TIflg+9KYBI1RoSbPo0k8nwJrru79JVigwZk
	 Ee2heZAjs9y+06TmeXopbZPTybJe7XDls3EKfVPf88gTCFORXYfruwit6hDBD52mZgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d8OmWQmlO7jqbUJbJ4Pcn+oyjrOAMAvaewCT0zrdito=;
	b=goPnhaQ9vF8VMijyLkZ3YX6adRqubsPMCq+V15duyWe+kYCn6ZxUwicc5twAKCz5lATt
	 w3MlJSp5FTYjySigzxS6bZDYXuw4G1GV6e3tdhokOlW68OfzJ+O5s7dv5RfDgymViDkNE
	 BNnRy4d1jWAH1Zp+5bt0WCsFDtxqe1r22rpzGkv5XnSusK7T9kPy2aOLFsILwo4bZXBzz
	 e5buINiCgdVyHTpFRcRmLRpgBhzV0imHk0x856gpAm3AgTDl63r73eLync4FOXu0fBVuk
	 wyqrnUoEHMMBwaawF+JS6v+pBCUyUA5m+xTcWqDcN92wDPgE8h3QQ7oKu35yEFZu95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAOG9H04;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA186606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA186606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAOG9H04
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2534032b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201586; x=1798806386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8OmWQmlO7jqbUJbJ4Pcn+oyjrOAMAvaewCT0zrdito=;
        b=IAOG9H04hDLQIDcJZ5lqKD15MIoCvo5uJgPLNUjd5XmDNtRu8kqGAU++Y9zMR9f+JX
         ykKb8mHvFQ+izHeLILvUB+rBycL2gG8snds2aaj9Pm6pslnpfPV4PKnqCQJ1Xy6cFXAp
         DPdNBR3SboAyiBiEwynN0AXcOCPoBz6NARJymBus9wTvUxwVEp8O3gua9Kfsiw0paQXc
         bvKIDfkENl84PkQZJei3n3olFFBxSsmqlthwU2sCXuJhU1416GlPUonXTtiYotzCnuEy
         vnkgkpUEuvRyh4HCR/RnD8S3wwWpBPDmcCERsZyNeQzY71ah55fNwcgHsMvf9RwRVc3x
         rgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201586; x=1798806386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d8OmWQmlO7jqbUJbJ4Pcn+oyjrOAMAvaewCT0zrdito=;
        b=Dx4CnaN1G6jE5UBWWUsdbwoKwlSA9LOQgx/WoPRaVR3VXJtBg34K8e4tsO7VcEE+k7
         jJpC7pG8tni5SjC8A2dQl9qfnY8tjYxG1zYvGUpjLPGHps1SNkFg6DRWBweEOokmBdC8
         zkXCIzZ1PeLfnyJRBU+DUM24NJIW6io9Dc1u2tJ5ayYWLTlBi/dDhotuLYSE4/kPl80x
         sD5dNsqKSxIja6T1b/nOOP476Al1WDfrTgDRz9XQT/NYaiimc70cQsO1ChEimlxZCl0W
         dNKRnsd1VxxhBNWptAlnMdzZsxFa/qarP8sdUYM0JQC8sR1/V3CTnxzkjBWJxBPHmf0g
         4wxQ==
X-Forwarded-Encrypted: i=1; AL+hErE3I2Hx2Jf5Ur8UsNoeo0y9BxhgtvsYdOhocL5tBKP9lv4/m0UTKMfY+ubVVjiXeggNrNlITtPIJ65dbEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk4GWtZ/ztOxNJWgnuvuqLivzq2vNXVo2WaDWIDVbeExFqLX8W
	sFy5LDYs3CvgnU2/M4rRqx6HTPjL9vGYLn+v0c3ieBQsUxWdvzzUXj77
X-Gm-Gg: AZFdTZeMzr+czNSshhHsDhrpe0FIkVb30UEQ5pcy86vMZJPOPY5RH4te4GAzXFLlW5T
	qBRXJLK3HTWAhlSap00KfHk4y7SV8S5kSvSOYvNSGkZyt/F3iYCVRUns0VxqZYp1b497wIvfE8t
	Ppz2Opf+RuCSTz2yl7P0BUnU9LaKMkyc/Ty+r6rSzGnqaag33cJgjiSlkcEMexgjfKkzxNufD3i
	2Rmy8qOo/BM2n3F94CUaac+HRGCwuX+MpfWgYMAi6hvnNKIZuA1w6NQpdhYyZesT/4NjTDyVRmB
	3UOM+l7MHJjR9xMwi393TOaML03ld53hsh+6MOd1D0ec9NavQOnm8BOcT8UvX9Ew5gLtlyJ7yDC
	nIuzMKkTG88M5NGSmi5a80fRHguO2SVDhKFaloqGJSm7CbRgiQRgy2n4MYd7+tAITroSnBTiDUy
	oO/nPXN7hCSGIp1fsMSxVsL4SxR8+dlbTqFTQJ1LVEpF6Ppz5hebf8cPHpl7TT3fOnS6gBidWnp
	0xk9JWqJrmwxWvTfgsUthesY+uUFyN3iOXAz+vPZYADYTSG23UIA8QA/XrtncB/lhSxhsnw442C
	sBYNiWU/nXOSlTNWF912tT8lDPPwTZEGpmE44Uvh6nKHuiYJFcJIitWbukKHm5/p2oQ=
X-Received: by 2002:a05:6a00:b87:b0:8e2:80ca:5333 with SMTP id d2e1a72fcca58-8f274e02c9cmr10591582b3a.31.1798201585761;
        Fri, 25 Dec 2026 04:26:25 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm14951060b3a.8.2026.12.25.04.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:26:25 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] usb: typec: hd3ss3220: free IRQs and disable vbus on teardown
Date: Fri, 25 Dec 2026 19:26:17 +0700
Message-Id: <20261225122617.918250-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225122617.918250-1-congnt264@gmail.com>
References: <20261225122617.918250-1-congnt264@gmail.com>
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

hd3ss3220_probe() registers client->irq with devm_request_threaded_irq(),
whose handler accesses hd3ss3220->role_sw and hd3ss3220->port. Because
devm frees the IRQ only after remove() returns, hd3ss3220_remove()
unregisters the Type-C port and puts role_sw while client->irq can still
run. In probe(), a failure of i2c_smbus_read_byte_data() after requesting
client->irq hits the same window.

In addition, vbus enabled by hd3ss3220_set_role() or hd3ss3220_id_isr()
is never disabled on probe failure or remove.

Read HD3SS3220_REG_DEV_REV before requesting client->irq, free the IRQs
before tearing down port, role_sw, and vbus, and disable vbus on probe
failure and remove.

Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP port controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/hd3ss3220.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/hd3ss3220.c b/drivers/usb/typec/hd3ss3220.c
index baa2d44a5c12..32c0839df3e2 100644
--- a/drivers/usb/typec/hd3ss3220.c
+++ b/drivers/usb/typec/hd3ss3220.c
@@ -410,7 +410,7 @@ static int hd3ss3220_probe(struct i2c_client *client)
 	struct hd3ss3220 *hd3ss3220;
 	struct regulator *vbus;
 	unsigned int data;
-	int ret;
+	int ret, rev;
 
 	hd3ss3220 = devm_kzalloc_obj(&client->dev, struct hd3ss3220);
 	if (!hd3ss3220)
@@ -497,16 +497,16 @@ static int hd3ss3220_probe(struct i2c_client *client)
 
 	ret = hd3ss3220_configure_source_pref(hd3ss3220, connector, &typec_cap);
 	if (ret < 0)
-		goto err_put_role;
+		goto err_free_id_irq;
 
 	ret = hd3ss3220_configure_port_type(hd3ss3220, connector, &typec_cap);
 	if (ret < 0)
-		goto err_put_role;
+		goto err_free_id_irq;
 
 	hd3ss3220->port = typec_register_port(&client->dev, &typec_cap);
 	if (IS_ERR(hd3ss3220->port)) {
 		ret = PTR_ERR(hd3ss3220->port);
-		goto err_put_role;
+		goto err_free_id_irq;
 	}
 
 	ret = hd3ss3220_configure_power_opmode(hd3ss3220, connector);
@@ -529,6 +529,12 @@ static int hd3ss3220_probe(struct i2c_client *client)
 	if (ret < 0)
 		goto err_unreg_port;
 
+	rev = i2c_smbus_read_byte_data(client, HD3SS3220_REG_DEV_REV);
+	if (rev < 0) {
+		ret = rev;
+		goto err_unreg_port;
+	}
+
 	if (client->irq > 0) {
 		ret = devm_request_threaded_irq(&client->dev, client->irq, NULL,
 					hd3ss3220_irq_handler, IRQF_ONESHOT,
@@ -540,20 +546,20 @@ static int hd3ss3220_probe(struct i2c_client *client)
 		hd3ss3220->poll = true;
 	}
 
-	ret = i2c_smbus_read_byte_data(client, HD3SS3220_REG_DEV_REV);
-	if (ret < 0)
-		goto err_unreg_port;
-
 	fwnode_handle_put(connector);
 
 	if (hd3ss3220->poll)
 		schedule_delayed_work(&hd3ss3220->output_poll_work, HZ);
 
-	dev_info(&client->dev, "probed revision=0x%x\n", ret);
+	dev_info(&client->dev, "probed revision=0x%x\n", rev);
 
 	return 0;
 err_unreg_port:
 	typec_unregister_port(hd3ss3220->port);
+err_free_id_irq:
+	if (hd3ss3220->id_gpiod)
+		devm_free_irq(hd3ss3220->dev, hd3ss3220->id_irq, hd3ss3220);
+	hd3ss3220_regulator_control(hd3ss3220, false);
 err_put_role:
 	usb_role_switch_put(hd3ss3220->role_sw);
 err_put_fwnode:
@@ -568,9 +574,15 @@ static void hd3ss3220_remove(struct i2c_client *client)
 
 	if (hd3ss3220->poll)
 		cancel_delayed_work_sync(&hd3ss3220->output_poll_work);
+	else
+		devm_free_irq(&client->dev, client->irq, &client->dev);
+
+	if (hd3ss3220->id_gpiod)
+		devm_free_irq(hd3ss3220->dev, hd3ss3220->id_irq, hd3ss3220);
 
 	typec_unregister_port(hd3ss3220->port);
 	usb_role_switch_put(hd3ss3220->role_sw);
+	hd3ss3220_regulator_control(hd3ss3220, false);
 }
 
 static const struct of_device_id dev_ids[] = {
-- 
2.25.1

