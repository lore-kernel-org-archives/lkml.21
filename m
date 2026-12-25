Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241785;
	b=V/jrrUvWaIDwycKxCMNxlGUDYTqWRpgnVWNglyrf8SE39Vit41791SfXrNaN+W6bFboK
	 HigkjAe7hUiHRLygjgx2ikaBa6o6va9Q3p3kfkVTCDd5vS+ql4V1isWx5XbYByJz8D3o4
	 R3vMFFN85tAoF1wD5Q/4q+LeG1yHMM6gGKjNGYVE7ET8DQWCIR1KUyQIq+UKZwSLJ/GGt
	 c3Vv38Sha1jBveW3VaGrKUK+a77c/ezvQuhnXuVqyNmi+YWHv9974DjqE9ir949E7iUrz
	 TRTNSlJDTez3z/zo6W4C0yNAwDuhRzwE6S7yunk+KFQOhef6iWh4WiHl8UjgMr1htyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgwFm3jcuHNY4SrSDwfk16ZQnTMJuOBpzZcW4kSag0Q=;
	b=uh3xc5j9VYKeyfTq9C8RFlOoFg+swN718PxZq7BuEBILdVKpo+WtsmgSXD+KRMfKTBDk
	 yExs5fSOlitx66GEKdzp4SyKJ1xHpb/IOPVewY21aV4/Gp5sIg3UBbRBCXTOoEdJywWHS
	 xsbVleqDo/jtAo1AhStgpX0ke1nEYz/X0GRJcqZMTPEnzRAEFk5UJtZbn1U8UD8Qo4t1T
	 EQ159ldaLbtHbF2oSLj4zOWQyuHFVxWTpuTNrg/04KVLScJ0R53+hhG8DYpe9vM6aK4WJ
	 WRIpPvNUlvaKpqJkGQC8W9PZzRGe0U4zpKbYp/gHciPpmFz4p2NPs7mN/zAIeIVy8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IGAF/Qin";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF5E606A693
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF5E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGAF/Qin
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efdb556955so1933452f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241783; x=1798846583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgwFm3jcuHNY4SrSDwfk16ZQnTMJuOBpzZcW4kSag0Q=;
        b=IGAF/Qino65Ru661uiYSKv8qHTOoMXJgVLwCcleho0xTiXDmeN1zXvXZ2zQ5A427RA
         R9A59Pw7NMZiE9zWM3/gykN35t9hDNibr9vphcYrL7rpeeVikaTbgQDIb5yGakMKIJBb
         x6eBZnuCvXHkT4K1OEPCfMJSUoWbwgLjGaE3QsPc1nPrQhZwXv/HKeLsD14ICR+NXXEs
         BN2pztzaunarY9B0+sSaMQvs6RDxmILgMY4NRR6/GL0SpuqVw/pyMxn9ya4x/x3U93T+
         ywOjYgPoJzqZfWkO1FU/eOLiM0AOsGids0jBdXLC9HWe2iPqADuxiPbn7zEM0Hobu/9j
         ZX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241783; x=1798846583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgwFm3jcuHNY4SrSDwfk16ZQnTMJuOBpzZcW4kSag0Q=;
        b=WyIJ9d9x7xCFwrtwH3wr904V50mNCkPR/127McuZhFdx/bp5lIYne8NRj9iQ8rfAJL
         MZIWYisw+Lss2VcC+XlpNJdyw7Y6/NWZiLvWSNQ3613xEPOmPUOK9Lr7oLixbO8oCBbb
         qhhTlQhtEIcltF7ji1sfJyvWRAuFNHEpbWcWtihiu/YosWw2yibIIgKe2AiC1GyHe2gW
         /m3WYUOen/58Hqat7xu1AeV0EOj2ePwOPENpU9TI5L+07/GEPl28mD0cv5SXpyF3QTiw
         gxPW2QFZLQuh0cXa6iQnTKzWlZEoNP+SEZNXPS2YIRDOZoOu+ApEzbvYxJur6w2NvZbG
         5eBg==
X-Forwarded-Encrypted: i=1; AL+hErHuxEHKNVOgalyoydcPm+gOPmqjAqpnYP124jhRlYzKZjOu8FtZGT8wwhg7waC2xXSuZEc7UYExVCNqDlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPnUvcd9ClhgKzi9/LG5zcAvii/x8Qox/NRXGI3+D5r3vsf4RU
	nBzW0wL6iFbRJsYuBx+Ltq56HE/7tH4Ml0gJvrL9G2Lfq6Xm+YrMmTA=
X-Gm-Gg: AZFdTZftn2IPfgTqxaTrOs5zTDXjpz+bMrNiRt8vRCXjyt32PCtlYC1yjXWCO/2alMh
	1HEaRvEX0IpxiwBig7A4lHLuWVWUjn2eGhK4Uiyqt2NYZK1v328a4WYmkao4DILcs7y9b/P0E5d
	NTlhx3ujPfr5K4PjKVRN5K8ZBVRySDEx3ZXVhHU+AdbY74xbZHu2Q4ksS7JjYHOgln/nottrLbZ
	dYhNCak8YVQF/S9k1cMLIfx3xO0gPfZge02z0rykZh4eNW6DtMb9C2YZWQqx/udX4Mp4T2pWy6D
	uBRg7Qi7XpNLcRLy7LIPJyN/juJaNptF7Ppp9Xw/4+v7z84Czm3liLt/CiixeoeywYHFYQo+SN6
	GRnDM3kL870/rn5WSPjYUWO7cFO+rAY15vWEOBE4ic2f4RO/N/KeM0zmLT8ihreAfXeH1q58F5E
	YQG8djmyNvrOnWqf4g15nn6LXjUUYU//tpyikU64kGJPJv5aUQnJZburDblT8b3/dXHcQBJPUqv
	dlfLiko+YkDTLAPjZvrGSSIyFQqgqfWqFEl7QQlm7O1A/XWVGzKQ2zl4LoT6+VfNfGkJX5jbcWT
	d/abo9iF3UqFec54ogNUAIrlpWSexc24173MIMPwbDzCDsW4x0XWmNZnhzN8VGVk7Pt+ZnafcOV
	7AkQ3uJEIKhsIb3/OJQ==
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr12097790f8f.57.1798241783284;
        Fri, 25 Dec 2026 15:36:23 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] usb: typec: ucsi: glink: control per-port vbus-supply based on power role
Date: Sat, 26 Dec 2026 00:36:03 +0100
Message-ID: <20261225233603.23795-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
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

Platforms with an external Type-C VBUS load switch describe it via the
optional vbus-supply property on each pmic-glink usb-c-connector child
node (inherited from usb-connector.yaml in qcom,pmic-glink.yaml), which
ucsi_glink currently ignores. Keeping that regulator always-on in DT
violates vSafe0V while unattached and prevents clean initial attachment
with self-powered USB-C sources and monitors.

Acquire the optional per-port vbus-supply regulator in
pmic_glink_ucsi_probe() (checking of_property_present() on each
connector child node so of_get_regulator() cannot fall back to a sibling
connector via dev->of_node) and enable it only while the connector is
reported as connected in TYPEC_SOURCE power role, disabling it on
disconnect, TYPEC_SINK attachment, PDR service down, and driver
teardown.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 121 ++++++++++++++++++++++------
 1 file changed, 96 insertions(+), 25 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..5b4e069f77d6 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -4,14 +4,17 @@
  * Copyright (c) 2023, Linaro Ltd
  */
 #include <linux/auxiliary_bus.h>
+#include <linux/cleanup.h>
+#include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/property.h>
+#include <linux/regulator/consumer.h>
 #include <linux/soc/qcom/pdr.h>
-#include <linux/usb/typec_mux.h>
-#include <linux/gpio/consumer.h>
 #include <linux/soc/qcom/pmic_glink.h>
+#include <linux/usb/typec_mux.h>
 #include "ucsi.h"
 
 #define PMIC_GLINK_MAX_PORTS		3
@@ -64,6 +67,9 @@ struct pmic_glink_ucsi {
 	struct device *dev;
 
 	struct gpio_desc *port_orientation[PMIC_GLINK_MAX_PORTS];
+	struct regulator *port_vbus[PMIC_GLINK_MAX_PORTS];
+	bool port_vbus_enabled[PMIC_GLINK_MAX_PORTS];
+	struct mutex vbus_lock; /* protects port_vbus_enabled transitions */
 
 	struct pmic_glink_client *client;
 
@@ -204,21 +210,65 @@ static void pmic_glink_ucsi_update_connector(struct ucsi_connector *con)
 	con->typec_cap.orientation_aware = true;
 }
 
+static void pmic_glink_ucsi_set_vbus(struct pmic_glink_ucsi *ucsi,
+				     unsigned int index, bool enable)
+{
+	int ret;
+
+	if (index >= PMIC_GLINK_MAX_PORTS || !ucsi->port_vbus[index])
+		return;
+
+	guard(mutex)(&ucsi->vbus_lock);
+	if (ucsi->port_vbus_enabled[index] == enable)
+		return;
+
+	if (enable)
+		ret = regulator_enable(ucsi->port_vbus[index]);
+	else
+		ret = regulator_disable(ucsi->port_vbus[index]);
+
+	if (ret) {
+		dev_err(ucsi->dev, "failed to %s vbus on port %u: %d\n",
+			enable ? "enable" : "disable", index, ret);
+		return;
+	}
+
+	ucsi->port_vbus_enabled[index] = enable;
+}
+
+static void pmic_glink_ucsi_disable_all_vbus(void *data)
+{
+	struct pmic_glink_ucsi *ucsi = data;
+	unsigned int i;
+
+	for (i = 0; i < PMIC_GLINK_MAX_PORTS; i++)
+		pmic_glink_ucsi_set_vbus(ucsi, i, false);
+}
+
 static void pmic_glink_ucsi_connector_status(struct ucsi_connector *con)
 {
 	struct pmic_glink_ucsi *ucsi = ucsi_get_drvdata(con->ucsi);
+	unsigned int index;
 	int orientation;
 
+	if (!con->num || con->num > PMIC_GLINK_MAX_PORTS)
+		return;
+
+	index = con->num - 1;
+
 	if (!UCSI_CONSTAT(con, CONNECTED)) {
+		pmic_glink_ucsi_set_vbus(ucsi, index, false);
 		typec_set_orientation(con->port, TYPEC_ORIENTATION_NONE);
 		return;
 	}
 
-	if (con->num > PMIC_GLINK_MAX_PORTS ||
-	    !ucsi->port_orientation[con->num - 1])
+	pmic_glink_ucsi_set_vbus(ucsi, index,
+				 UCSI_CONSTAT(con, PWR_DIR) == TYPEC_SOURCE);
+
+	if (!ucsi->port_orientation[index])
 		return;
 
-	orientation = gpiod_get_value(ucsi->port_orientation[con->num - 1]);
+	orientation = gpiod_get_value(ucsi->port_orientation[index]);
 	if (orientation >= 0) {
 		typec_set_orientation(con->port,
 				      orientation ?
@@ -326,6 +376,7 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 	} else if (ucsi->ucsi_registered && !pd_running) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+		pmic_glink_ucsi_disable_all_vbus(ucsi);
 	}
 }
 
@@ -411,23 +462,10 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 	init_completion(&ucsi->write_ack);
 	spin_lock_init(&ucsi->state_lock);
 	mutex_init(&ucsi->lock);
-
-	ucsi->ucsi = ucsi_create(dev, &pmic_glink_ucsi_ops);
-	if (IS_ERR(ucsi->ucsi))
-		return PTR_ERR(ucsi->ucsi);
-
-	/* Make sure we destroy *after* pmic_glink unregister */
-	ret = devm_add_action_or_reset(dev, pmic_glink_ucsi_destroy, ucsi);
-	if (ret)
-		return ret;
-
-	match = of_match_device(pmic_glink_ucsi_of_quirks, dev->parent);
-	if (match)
-		ucsi->ucsi->quirks = *(unsigned long *)match->data;
-
-	ucsi_set_drvdata(ucsi->ucsi, ucsi);
+	mutex_init(&ucsi->vbus_lock);
 
 	device_for_each_child_node_scoped(dev, fwnode) {
+		struct regulator *vbus;
 		struct gpio_desc *desc;
 		u32 port;
 
@@ -442,12 +480,24 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 			continue;
 		}
 
-		desc = devm_gpiod_get_index_optional(&adev->dev, "orientation", port, GPIOD_IN);
-
-		/* If GPIO isn't found, continue */
-		if (!desc)
-			continue;
+		/*
+		 * dev->of_node is the parent pmic-glink node; verify the
+		 * property is present on this connector node so
+		 * of_get_regulator() cannot fall back to a sibling connector.
+		 */
+		if (of_property_present(to_of_node(fwnode), "vbus-supply")) {
+			vbus = devm_of_regulator_get_optional(dev, to_of_node(fwnode),
+							      "vbus");
+			if (IS_ERR(vbus)) {
+				if (PTR_ERR(vbus) != -ENODEV)
+					return dev_err_probe(dev, PTR_ERR(vbus),
+							     "unable to acquire vbus regulator\n");
+			} else {
+				ucsi->port_vbus[port] = vbus;
+			}
+		}
 
+		desc = devm_gpiod_get_index_optional(&adev->dev, "orientation", port, GPIOD_IN);
 		if (IS_ERR(desc))
 			return dev_err_probe(dev, PTR_ERR(desc),
 					     "unable to acquire orientation gpio\n");
@@ -455,6 +505,25 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	ret = devm_add_action_or_reset(dev, pmic_glink_ucsi_disable_all_vbus, ucsi);
+	if (ret)
+		return ret;
+
+	ucsi->ucsi = ucsi_create(dev, &pmic_glink_ucsi_ops);
+	if (IS_ERR(ucsi->ucsi))
+		return PTR_ERR(ucsi->ucsi);
+
+	/* Make sure we destroy *after* pmic_glink unregister */
+	ret = devm_add_action_or_reset(dev, pmic_glink_ucsi_destroy, ucsi);
+	if (ret)
+		return ret;
+
+	match = of_match_device(pmic_glink_ucsi_of_quirks, dev->parent);
+	if (match)
+		ucsi->ucsi->quirks = *(unsigned long *)match->data;
+
+	ucsi_set_drvdata(ucsi->ucsi, ucsi);
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
@@ -480,6 +549,8 @@ static void pmic_glink_ucsi_remove(struct auxiliary_device *adev)
 		ucsi->ucsi_registered = false;
 		ucsi_unregister(ucsi->ucsi);
 	}
+
+	pmic_glink_ucsi_disable_all_vbus(ucsi);
 }
 
 static const struct auxiliary_device_id pmic_glink_ucsi_id_table[] = {
-- 
2.50.1

