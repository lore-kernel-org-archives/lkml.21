Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544390;
	b=dVfUgjXS1tX1dU8B0pCcGjyUs0W5WoaGBqo6nU4MuTHIwN2YD4taPwciW8QqfV2mMsX4
	 ZmNBC7fLXWnpjTjMCocIyKnmGDyVjwQYGufXS+QmgU25/4i6mjKMuGIFMXHYmn7es4ahN
	 DyJyIY0DVf9QpQPDMsPMQaLvdnx4qkL2JQbT0mxsPozsUV5q42U87EomLg7wOOOWqu1Kv
	 iWifQnDh+5wT2kpFQC2BIhbe7SY+BfA/ygncKSlB2iz6/l3+iVioajMgdALz6FtjT4cCw
	 bmeOZbZErtHX/I57fHTtswwlLLow+f0dVmgh3+/PW0lKu8QKQ/6pkavzPN2i41rLtbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544390;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GkdVLfa0n7L6iyLuhXtGa9fNe+L9bf7hmj118mbrl1w=;
	b=z+zpQsZG4+R9beHJHMrxkasJYNXlqtbXX2g0RGaee4awEA89W/Xx6htaGOAbNePvAluA
	 rUaceK9SMPyX6yaSd6gNZd6xJ8ROMt2bHIYW7DD0obcl7bq/Hya0bWv1sxYtZol8imbUU
	 /Hn05AYzXERMrotMK9nSD64H42UfCHDbSMCa9U3d3LPilPmjGELw/jAhDcXEUZmJY253Z
	 /EN/DHmKy7G17J5GtAI5dHCiOTtpNWkA1J7oGOLsEykr+JC7JsiHtwqYom/3xlnMljp4w
	 KTGKuycsBj7tHKvT7LAJ71lqqegnF9983IM98MPvTpfzGSWoBKn8haKT0xxZbzw2CEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NFMADA7H;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A64B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A64B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NFMADA7H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Gk
	dVLfa0n7L6iyLuhXtGa9fNe+L9bf7hmj118mbrl1w=; b=NFMADA7HeJeAqqe4A1
	vKZppSbfvwZkxdSlGAw33CMlzYkzAf3KYbkNY83UDAjKDvFy4qXuFwl5iQN2oyJX
	wtnaABXRCKYwoxDloxAoT8qclWJsAKMdpN02T+leKgUiVfWReSwkRIiJaAf9JS5t
	rJIukQmG1ds4bRbN4IxNBiXMA=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDnjyHzmzNr9v8dNw--.43966S2;
	Tue, 29 Dec 2026 19:39:32 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: gregkh@linuxfoundation.org
Cc: arnd@arndb.de,
	linux-kernel@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] misc: pch_phub: publish sysfs files after drvdata
Date: Tue, 29 Dec 2026 11:39:31 +0000
Message-Id: <20261229113931.943564-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PSgvCgDnjyHzmzNr9v8dNw--.43966S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr1ftF17CryxGr1kZrykAFb_yoWrtFyUpF
	WfGFy3trWDJw47JrZ2y3WUK34rAr4Sq34qgrZ5Aw1rAwn8Zr9ayry8ta42qFWxtrWkJF1a
	vr4UZrWUuF43GaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRoKZJUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RTL2Wszm-Tv9QAA3a

pch_phub_probe() creates the pch_mac and pch_firmware sysfs files before
storing the chip pointer in PCI driver data. The callbacks are active as
soon as each file is created and dereference the driver data, so a read in
that interval can Oops on NULL.

Initialize the chip, set PCI driver data, and then create the requested
files. On failure, remove any file already created and clear driver data
before releasing PCI resources.

Fixes: cf4ece53460c ("add Packet hub driver for Topcliff Platform controller hub")
---

Tested: KASAN x86_64 synthetic callback test: the baseline pch_mac read produced a null-pointer Oops in show_pch_mac(). With the patched ordering, the same test device returned -ENOMEM from the ROM-less callback and produced no KASAN/Oops.
Reproduction: https://gist.github.com/shaos26/0cade1144a32651e674368ae542a5e06

 drivers/misc/pch_phub.c | 58 ++++++++++++++++++++++++-------------------------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/drivers/misc/pch_phub.c b/drivers/misc/pch_phub.c
index 5d3c5a298ba4..0fa5937bc1f9 100644
--- a/drivers/misc/pch_phub.c
+++ b/drivers/misc/pch_phub.c
@@ -531,6 +531,8 @@ static int pch_phub_probe(struct pci_dev *pdev,
 {
 	int ret;
 	struct pch_phub_reg *chip;
+	bool create_mac_attr = false;
+	bool create_bin_attr = false;
 
 	chip = kzalloc_obj(struct pch_phub_reg);
 	if (chip == NULL)
@@ -577,14 +579,8 @@ static int pch_phub_probe(struct pci_dev *pdev,
 						  "intel,eg20t-prefetch",
 						  &prefetch);
 
-		ret = sysfs_create_file(&pdev->dev.kobj,
-					&dev_attr_pch_mac.attr);
-		if (ret)
-			goto err_sysfs_create;
-
-		ret = sysfs_create_bin_file(&pdev->dev.kobj, &pch_bin_attr);
-		if (ret)
-			goto exit_bin_attr;
+		create_mac_attr = true;
+		create_bin_attr = true;
 
 		pch_phub_read_modify_write_reg(chip,
 					       (unsigned int)CLKCFG_REG_OFFSET,
@@ -617,9 +613,7 @@ static int pch_phub_probe(struct pci_dev *pdev,
 			}
 		}
 	} else if (id->driver_data == PCH_ML7213) { /* ML7213 IOH */
-		ret = sysfs_create_bin_file(&pdev->dev.kobj, &pch_bin_attr);
-		if (ret)
-			goto err_sysfs_create;
+		create_bin_attr = true;
 		/* set the prefech value
 		 * Device2(USB OHCI #1/ USB EHCI #1/ USB Device):a
 		 * Device4(SDIO #0,1,2):f
@@ -640,13 +634,8 @@ static int pch_phub_probe(struct pci_dev *pdev,
 						 PCH_PHUB_ROM_START_ADDR_ML7223;
 		chip->pch_mac_start_address = PCH_PHUB_MAC_START_ADDR_ML7223;
 	} else if (id->driver_data == PCH_ML7223N) { /* ML7223 IOH Bus-n*/
-		ret = sysfs_create_file(&pdev->dev.kobj,
-					&dev_attr_pch_mac.attr);
-		if (ret)
-			goto err_sysfs_create;
-		ret = sysfs_create_bin_file(&pdev->dev.kobj, &pch_bin_attr);
-		if (ret)
-			goto exit_bin_attr;
+		create_mac_attr = true;
+		create_bin_attr = true;
 		/* set the prefech value
 		 * Device2(USB OHCI #0,1,2,3/ USB EHCI #0):a
 		 * Device4(SDIO #0,1):f
@@ -657,14 +646,8 @@ static int pch_phub_probe(struct pci_dev *pdev,
 						 PCH_PHUB_ROM_START_ADDR_ML7223;
 		chip->pch_mac_start_address = PCH_PHUB_MAC_START_ADDR_ML7223;
 	} else if (id->driver_data == PCH_ML7831) { /* ML7831 */
-		ret = sysfs_create_file(&pdev->dev.kobj,
-					&dev_attr_pch_mac.attr);
-		if (ret)
-			goto err_sysfs_create;
-
-		ret = sysfs_create_bin_file(&pdev->dev.kobj, &pch_bin_attr);
-		if (ret)
-			goto exit_bin_attr;
+		create_mac_attr = true;
+		create_bin_attr = true;
 
 		/* set the prefech value */
 		iowrite32(0x000affaa, chip->pch_phub_base_address + 0x14);
@@ -677,11 +660,27 @@ static int pch_phub_probe(struct pci_dev *pdev,
 	chip->ioh_type = id->driver_data;
 	pci_set_drvdata(pdev, chip);
 
+	if (create_mac_attr) {
+		ret = sysfs_create_file(&pdev->dev.kobj,
+					&dev_attr_pch_mac.attr);
+		if (ret)
+			goto err_clear_drvdata;
+	}
+
+	if (create_bin_attr) {
+		ret = sysfs_create_bin_file(&pdev->dev.kobj, &pch_bin_attr);
+		if (ret)
+			goto err_remove_mac_attr;
+	}
+
 	return 0;
-exit_bin_attr:
-	sysfs_remove_file(&pdev->dev.kobj, &dev_attr_pch_mac.attr);
 
-err_sysfs_create:
+err_remove_mac_attr:
+	if (create_mac_attr)
+		sysfs_remove_file(&pdev->dev.kobj, &dev_attr_pch_mac.attr);
+
+err_clear_drvdata:
+	pci_set_drvdata(pdev, NULL);
 	pci_iounmap(pdev, chip->pch_phub_base_address);
 err_pci_iomap:
 	pci_release_regions(pdev);
@@ -699,6 +698,7 @@ static void pch_phub_remove(struct pci_dev *pdev)
 
 	sysfs_remove_file(&pdev->dev.kobj, &dev_attr_pch_mac.attr);
 	sysfs_remove_bin_file(&pdev->dev.kobj, &pch_bin_attr);
+	pci_set_drvdata(pdev, NULL);
 	pci_iounmap(pdev, chip->pch_phub_base_address);
 	pci_release_regions(pdev);
 	pci_disable_device(pdev);

