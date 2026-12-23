Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025944;
	b=EvM8XQAehbuOs97/uZd9FuCuCW0l7CRgIq6fYkPUXtOIlkcvZfJIsmV+M0joEZIjbMlW
	 a1VSbbL+4INpE56K/zSkM1VQIjWz3fsenbPMLZzlwOO7OPyRf/w33vNiKJojVl8GtK49+
	 PyEZmdHIAQqiHv+ytpGCMjvLuyFv7QgM9TgdsBaGmBQGS43cmLSoKHE20tDdMGqLtn68C
	 /XBxHnVsvihy4pE885CdEagmcAokWSRp8vpq85CcslYp/1Pp00MmobJwiNWOzPJBuo+Lp
	 JupMDiH017GS4rayrnEy5NE+p29HMtYJTWhtcjfkRN2slNg3Da9bgdylI+CGdIqzfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025944;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PeLosGy+rNbmh2xfm2er4qeNaOujrVUyTKOpUaY0j7M=;
	b=C5pLCx6BU8z0ALYCR38G4pzjYU3B9AgGPPoOzn2+xa2DVJniDgL1UNglQRUe1tXtpDSn
	 Chde/IaF1o3zzaCg9gIiV7JHOu4FB8Zr/65CWAbBfyxsKaoo7eBlNLssQgaW/GEtUezKU
	 3npeML/2Iv8rRDCCbYgsF951ZTf7xrBSFyp5O9z4KglqIWFzyhSXGWweslz2n6CQoyodf
	 8VPwHfywfwkkC/g1PmKazAxXbCzwHEMh4GVN+gGViZ29ksY4OtZ5QAsQSgImRDA2nR+sx
	 kab+f2MAbo35AbcttNSdni9cwQY4Dj7Qy55k5X5iWh5R8Jw83dxbJ0Oz+RLxFbtn2TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b="Giq3CD/5";
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=F9HCipuN;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EEBD606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EEBD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=Giq3CD/5;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=F9HCipuN
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025929; bh=PeLosGy+rNbmh2xfm2er4qe
	NaOujrVUyTKOpUaY0j7M=; b=Giq3CD/50u7nXF/1Cxt5W4FFfjwhHpgPFlI/RkW2hT2TpUEMOK
	Xu9S9HC/k2caKDEMM986y9fQY1tPT8vsHbDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798025929; bh=PeLosGy+rNbmh2xfm2er4qe
	NaOujrVUyTKOpUaY0j7M=; b=F9HCipuNGnD6lvttpB7M0XxSsGjsrxchbnH4NC1U7czS2v3NAn
	jdNhX0OLtUSqDbZAXtMI9liY00Vbvp/ye2vsaRI2/UTC4v5qWg5gm6U+vqsz1YRlxWWthn3QRsy
	jA5d89TWfor6rDtR4KGj48/zzyeTqZen34byEndcxD3ptJdsfiffeYp+J+aM8AnYHFOZ4epwnzy
	DVzFoocgzK/z8rAvlmmUY8guqT/xckr+yWFRrMbtC7HXq89DEij/+RYX1SuLrHDjAeLxyipF/oc
	+Fa3wJ4csiPVUcT0UEI0Jjwmra041yBey9B3mB5pnP8dwbOmC0LZMTEei3zk9xysx7A==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH 2/3] w1: w1_therm: create therm_bulk_read on every bus master with sensors
Date: Wed, 23 Dec 2026 12:38:46 +0100
Message-ID: <20261223113848.371527-3-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223113848.371527-1-manio@skyboo.net>
References: <20261223113848.371527-1-manio@skyboo.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number of sensors supporting bulk read is counted for the whole
module, so therm_bulk_read is created only on the master of the first
sensor found in the system. The sensors on the other buses cannot be
converted in bulk. When the last sensor goes away, the file is removed
from the master of that sensor, which need not be the one which has it.
Then the file stays there, and opening it after the module has been
unloaded crashes the kernel.

Count the sensors for each master separately. A sensor whose master
could not get the file is not counted, so the next one tries again.

On a Raspberry Pi (5.10.88) with 16 sensors on 7 of the 8 channels of a
DS2482-800, reading them all takes 1.3 s after the bulk conversions, which
take 0.9 s per channel, instead of about 15 s.

Fixes: 57c76221d5af ("w1_therm: adding bulk read support to trigger multiple conversion on bus")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Mariusz Białończyk <manio@skyboo.net>
---
 drivers/w1/slaves/w1_therm.c | 131 +++++++++++++++++++++++++++++------
 1 file changed, 109 insertions(+), 22 deletions(-)

diff --git a/drivers/w1/slaves/w1_therm.c b/drivers/w1/slaves/w1_therm.c
index f1611514c9dc..877da99499d9 100644
--- a/drivers/w1/slaves/w1_therm.c
+++ b/drivers/w1/slaves/w1_therm.c
@@ -18,6 +18,8 @@
 #include <linux/hwmon.h>
 #include <linux/string.h>
 #include <linux/jiffies.h>
+#include <linux/list.h>
+#include <linux/mutex.h>
 
 #include <linux/w1.h>
 
@@ -44,8 +46,24 @@
 static int w1_strong_pullup = 1;
 module_param_named(strong_pullup, w1_strong_pullup, int, 0);
 
-/* Counter for devices supporting bulk reading */
-static u16 bulk_read_device_counter; /* =0 as per C standard */
+/**
+ * struct bulk_read_master - a bus master with the file therm_bulk_read
+ * @node: entry of bulk_read_masters
+ * @master: the bus master
+ * @sensors: number of sensors supporting bulk read on this bus, never 0
+ */
+struct bulk_read_master {
+	struct list_head	node;
+	struct w1_master	*master;
+	unsigned int		sensors;
+};
+
+static LIST_HEAD(bulk_read_masters);
+/*
+ * Protects bulk_read_masters. The callbacks of therm_bulk_read must not take
+ * it: the file is removed, which waits for them, with this mutex held.
+ */
+static DEFINE_MUTEX(bulk_read_mutex);
 
 /* This command should be in public header w1.h but is not */
 #define W1_RECALL_EEPROM	0xB8
@@ -179,6 +197,7 @@ struct w1_therm_family_converter {
  * @convert_triggered: conversion state of the device
  * @conv_time_override: user selected conversion time or CONV_TIME_DEFAULT
  * @features: bit mask - enable temperature validity check, poll for completion
+ * @bulk_read_counted: the device is counted in struct bulk_read_master
  * @specific_functions: pointer to struct of device specific function
  */
 struct w1_therm_family_data {
@@ -189,6 +208,7 @@ struct w1_therm_family_data {
 	int convert_triggered;
 	int conv_time_override;
 	unsigned int features;
+	bool bulk_read_counted;
 	struct w1_therm_family_converter *specific_functions;
 };
 
@@ -979,6 +999,88 @@ static inline s8 int_to_short(int i)
 	return (s8) i;
 }
 
+/* must be called with bulk_read_mutex held */
+static struct bulk_read_master *bulk_read_find(struct w1_master *dev_master)
+{
+	struct bulk_read_master *bm;
+
+	list_for_each_entry(bm, &bulk_read_masters, node)
+		if (bm->master == dev_master)
+			return bm;
+
+	return NULL;
+}
+
+/**
+ * bulk_read_add() - count a sensor supporting bulk read on its bus master
+ * @sl: the new sensor
+ *
+ * The first one on a bus creates the file therm_bulk_read of the master.
+ *
+ * Return: 0 - OK, negative value - error, the sensor has not been counted
+ */
+static int bulk_read_add(struct w1_slave *sl)
+{
+	struct w1_therm_family_data *data = sl->family_data;
+	struct bulk_read_master *bm;
+	int err = 0;
+
+	mutex_lock(&bulk_read_mutex);
+
+	bm = bulk_read_find(sl->master);
+	if (!bm) {
+		bm = kzalloc_obj(*bm);
+		if (!bm) {
+			err = -ENOMEM;
+			goto unlock;
+		}
+
+		err = device_create_file(&sl->master->dev,
+					 &dev_attr_therm_bulk_read);
+		if (err) {
+			kfree(bm);
+			goto unlock;
+		}
+
+		bm->master = sl->master;
+		list_add_tail(&bm->node, &bulk_read_masters);
+	}
+	bm->sensors++;
+	data->bulk_read_counted = true;
+
+unlock:
+	mutex_unlock(&bulk_read_mutex);
+	return err;
+}
+
+/**
+ * bulk_read_del() - stop counting a sensor on its bus master
+ * @sl: the sensor which is going away
+ *
+ * The last one on a bus removes the file therm_bulk_read of the master.
+ */
+static void bulk_read_del(struct w1_slave *sl)
+{
+	struct w1_therm_family_data *data = sl->family_data;
+	struct bulk_read_master *bm;
+
+	if (!data->bulk_read_counted)
+		return;
+
+	mutex_lock(&bulk_read_mutex);
+
+	data->bulk_read_counted = false;
+	bm = bulk_read_find(sl->master);
+	if (bm && !--bm->sensors) {
+		device_remove_file(&sl->master->dev,
+				   &dev_attr_therm_bulk_read);
+		list_del(&bm->node);
+		kfree(bm);
+	}
+
+	mutex_unlock(&bulk_read_mutex);
+}
+
 /* Interface Functions */
 
 static int w1_therm_add_slave(struct w1_slave *sl)
@@ -1002,21 +1104,12 @@ static int w1_therm_add_slave(struct w1_slave *sl)
 	SLAVE_SPECIFIC_FUNC(sl) = sl_family_conv;
 
 	if (bulk_read_support(sl)) {
-		/*
-		 * add the sys entry to trigger bulk_read
-		 * at master level only the 1st time
-		 */
-		if (!bulk_read_device_counter) {
-			int err = device_create_file(&sl->master->dev,
-				&dev_attr_therm_bulk_read);
-
-			if (err)
-				dev_warn(&sl->dev,
+		int err = bulk_read_add(sl);
+
+		if (err)
+			dev_warn(&sl->dev,
 				"%s: Device has been added, but bulk read is unavailable. err=%d\n",
 				__func__, err);
-		}
-		/* Increment the counter */
-		bulk_read_device_counter++;
 	}
 
 	/* Getting the power mode of the device {external, parasite} */
@@ -1051,13 +1144,7 @@ static void w1_therm_remove_slave(struct w1_slave *sl)
 {
 	int refcnt = atomic_sub_return(1, THERM_REFCNT(sl->family_data));
 
-	if (bulk_read_support(sl)) {
-		bulk_read_device_counter--;
-		/* Delete the entry if no more device support the feature */
-		if (!bulk_read_device_counter)
-			device_remove_file(&sl->master->dev,
-				&dev_attr_therm_bulk_read);
-	}
+	bulk_read_del(sl);
 
 	while (refcnt) {
 		msleep(1000);
-- 
2.47.3

