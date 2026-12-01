Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154170;
	b=B7OnF89KutIUO2XSsvIEZyN2TbrBJCdVNrdv4+CcO7exZAxjL0ogtKT94faWuqNQkw7D
	 edSn1EKU1pygdVABc5FQjMoG1eAKNk32/1qhgaaw+wyUFz5Szx7MlXWJMw2svqo9fcav2
	 zn2zhnxmcrwGriAM2364r5vVz0VU+cVCGqdAADkTlLwbgSLHrXVCMBrGguJ5PwTyP1f8I
	 +jsr3Ici9+Sv/gwoOQ/YS0ZJ5/V15ABIgWtzac3f5jnujQ/imuyicp7kXRUFr047ie1Km
	 vOfvS9QPLsgja++snBuwRkS8bc4hS5+rzAhEYHa/3wFZyxrfxy8rxJFZtULvJnOEkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
	b=Cc7QBsNS/HXB6U0HvZQCZKdRF88Tua4U1m8Ei9Lk0YmsKEgudToQHpWuDQ0MIPw23iYc
	 CutTpU5/+9JLBXMpM60oOG+JThf6VDE8gMHD2REJFYol46Yp6rIVy/t/JL2mkrHDJoZfn
	 fxBTzrTtTfozopy2LHCrnChaW6v5918WTl5AvoIST44VpjiXyO5oPB5TJZxJL5UckUxoT
	 asbndjBshU6Baj/+nqcqtejNMcek9YTNtOeW8j849oeoZOGZZWzAUjbB9MvGkPmKhfJWa
	 WmD7IPK+zoLB7Vf6yi2APFYsyFpZqju140HHzWvtxe04dmifxmGFdMZ/L0PMhVwlUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLW+Y2kx;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE17606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLW+Y2kx
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so155025145e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154167; x=1796758967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
        b=pLW+Y2kxfeSFhyCXsa2owYuugvhMgLF/gDteo1bsgIF3URM5rcGdjSmTyGjnm/lXGs
         JEGSUWadpw9KyqeoPkFKD0hiDTabFIM1/XEjbrVY4vdxfUkE9B5wokWBoMHARgV5nIga
         O2ZNjK2haqkP9bWD03dAQGN9tsdb7UihNm37C4DJvAtFUec1/Dab7Klwu9gfjE6GxHEY
         6pNpqWnxHqihOSqmK+v25TAqo/SrhqZVV6MfmN8IZhIESG1uTud372UT1GAn+HVFbI2I
         H5Qd9Rt1nzYHhSFNTQ+rwZW5je7Va3gKoSoGgYkwB9RUdEntVgChpQr8SDN5YZXLXncB
         0swg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154167; x=1796758967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olKUPkmP9hW+2OU0LGHbC1b+2ehB4A8sfMtAfU1mQEY=;
        b=VMS3uFxs7jLw9P1kGEacHm1HeaB96s4bDncytx6zZ2z+rOOuJ3qcqWElTzilOt0E4o
         aWVx7YvKt93jefPSu1S+8EmxnhJFV+6suYKVuwvBFr9KIB0H5evaIdqeGEARKC69c//9
         5/Sm3dEag1PiSCp2OH7tb+WaGPhyKmdRLCVtAx9NoU6HZdL37+HGxhfg2XZ4mzKaFZoK
         50tGj0e9f3W/vF6S9jEMP8k5rKekF3ckGt+gEg9Fd1JN2MgWUMqQU69bkynkdv2juZdz
         N4YmICet5zJDxJyruirkcxadkpHlM53T37xpGdGuwooyk7vhDVktDjIk9eUheFrYrrwb
         4ugQ==
X-Gm-Message-State: APuU4Z+x0pMXKESGRzPMEsy8EhSHYvSHWSOriQBK08xwr6rvj5W5HBpU
	dH33w24Adg7HHCBRliZKBsXleP9FMJmnrtUwIapk23KRzVoM8XIoogVU
X-Gm-Gg: AZFdTZfBmkYVd2G2N2UKP61XD3Yqj53OtoiXyAJtyjZCz4fh07R+XIgmBwRkFfQ0wpS
	3q+agv/oWwTXNugxSH7tOvwLkphK8dBAS6dmW3Y7x2k5m3ERBpYc6fzKoY8shQGp5sYD1cm9Dq4
	s/xbRKNoaTqc1qUBngj4806VBM3BCQ+WGDiJ5lLi3xlNqf/cJ+YpsXH5LInHPqGT4wwN+XZWDYs
	Y5K04YrfMigI6o0OU+BxlEDahYOB1zmHMIgCkYmEpxL+ZPao/wO+Eaq0JCTJmotneMsxQUbeeG2
	SUR28NjbeLsU9mld3t85f/8Qspvu2arkfwrDr40iIKL+XtDwnBRCin3NrHR3JnKDTKdB013pebq
	OIeDdPpj8Bm70sk6EXefu8YeFewqLrnn7nGCe7C1KhIeFNyu6oh+mrZpv6mPvRZEeUewgD/Q/fM
	kTUdimEiTGd+HEPeJdghYx0ePCECE8SE52LLoMxFLcdlEvzGpXb09DqrpoDZFnKa7DCI2TjnELB
	nVsW5Mf+kxJ8C1jz5W0+6gyI07eNsfWRjNZ2EScO2sS1dwbPy0ac92TMlcD5Dw++LA8jyPMt20y
	oADdhsDNTA+nxLb9MS8Y2sx5BQpBLc8xcTMF8yYYtibCSrvSNpPlxcZgULK6pcEzWpW13Me7qqn
	gm3RoDXcqaWsYuxY=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr702272515e9.9.1796154166766;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:52 +0100
Subject: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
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
Message-Id: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2395;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=uHB47Fau/QRuGU+5Domc0vMVEMqFCFcEi36XjbvJ+W8=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDyM01X0CLAv2nbldE+w3sXpkR5yQnnPuX4LeY
 +UqF2QDjg+JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw8jNAAKCRB4zXhFDAXI
 Z1jQEAChZlcayVLXs4lPtOCn0srCp5Gl+2yNFzA9lzHQOrtJaaLUqktygsHEl/10TmhUbn9zAbr
 F6enzbY7SKkLRWwytckEl/HQKGQmpqSLypV5u6fYtur3vM2u8+OjNPCbtynTdOAXmq1PU2X0jKo
 U3r1B/YgbZbZ/hT7uCNxrva2lkapXnnioGl/dDD7rMgDusNV7qILnfcrxQB7HIehH9I2ozcfo8E
 LSLWjOIPXay59QyVN2n4ktWzgWCoGox1DBuxuOalEYYWUcw2GbJzh6J4aJxl4gE205IQAVE91j8
 sK62C3rYpMZS922DBCSUJFulQFAlHlYcw+hWrY50NLUHuW2cmO3dFDpHTAj3KGILFRdDjLhvaPo
 QxB4WfNtxhYcQLvgcZBrmbNrgh4VbpXXYBuzh3RESMEBMEyWYom7HToPLXB6kNxPi9lNcba6XOM
 dFJ8zxHi9jgdQU0rrVMxHzn5ojstWhE9hYTUrDgzLYyZ4H5B5mQF6Wbw4ACWLdwkaDJqDoZx+wz
 p2M3q9IBYqL5eay0uML85Cx55Ui2ZvvlyjSDQcHF1Tjz4wmTqnNItL+l4gzlKFklUwonsz4NBjx
 3gXH85R16u+DPxwcP7xT3c3oDNJfQ1f21oAaYVzbo13trtR4ha5kRV4XG4GFzSfDqJqAevMO3TH
 lKXrnQeE0T7MhCw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..96bca4aaaa10 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -34,6 +34,7 @@ struct rpi_firmware {
 
 	struct platform_device *hwmon_dev;
 	struct platform_device *clk_dev;
+	struct platform_device *pmic_dev;
 	struct platform_device *rtc_dev;
 };
 
@@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *dev, struct rpi_firmware *fw)
 	fw->clk_dev = pdev;
 }
 
+static void rpi_register_pmic_driver(struct device *dev, struct rpi_firmware *fw)
+{
+	struct platform_device *pdev;
+	u32 packet[3] = { 0, 1, 0 };
+	int ret;
+
+	/* Only present on Pi 5 (bcm2712) */
+	if (!(of_machine_is_compatible("brcm,bcm2712") ||
+	      of_machine_is_compatible("brcm,bcm2712-d0")))
+		return;
+
+	ret = rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
+				    &packet, sizeof(packet));
+	if (ret)
+		return;
+
+	pdev = platform_device_register_data(dev, "raspberrypi-pmic-hwmon",
+					     -1, NULL, 0);
+	if (IS_ERR(pdev))
+		return;
+
+	fw->pmic_dev = pdev;
+}
+
 static void rpi_register_rtc_driver(struct device *dev, struct rpi_firmware *fw)
 {
 	struct platform_device *pdev;
@@ -371,6 +396,7 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	rpi_firmware_print_firmware_revision(fw);
 	rpi_register_hwmon_driver(dev, fw);
 	rpi_register_clk_driver(dev, fw);
+	rpi_register_pmic_driver(dev, fw);
 	rpi_register_rtc_driver(dev, fw);
 	rpi_register_reboot_mode(dev, fw);
 
@@ -395,6 +421,8 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->hwmon_dev = NULL;
 	platform_device_unregister(fw->clk_dev);
 	fw->clk_dev = NULL;
+	platform_device_unregister(fw->pmic_dev);
+	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
 

-- 
2.56.1

