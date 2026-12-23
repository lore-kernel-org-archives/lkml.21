Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.252.110.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041384;
	b=ALGLNgXPu2X1yTg+tiGOonSbnqn7RSb+VXsnwixIvTccB0m5pBOayAxIXyKK9prJ8xsX
	 Ej5dfLQfgNo+wx/XVUwtOec1x1B3fJIUkWmrSBEHt9BAcd9Gmk0xkWmqVO9N7RDmm9wDM
	 5iqqnBtShcHjo+Yd5WdVhsX+MsEKA1itt6FpFK0wOdRbB49uObvV5zqoqbLBBSE+KRdE5
	 fAThVz1K0xkIgThTB0X0pc+kXW7garOpO/P+lxctuchaLXlnTLo1d3zv8VOLa5+rgIesW
	 gSTFvg4T3fR9/AGhkC6bWgdiG/drX20wfvK5SF1RmAcKg+QQh84jH3S/tpUOD0sqeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041384;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RpY10BiJEWoyGaYHeeCDbWS5slqxNri3OeoGjZS2gSc=;
	b=EWZ8EGTsFkM9CFJmYAQq4tgMYQVMzmWIQc4Ip8khTL5Ghue2Ycu1kVeD+oMuqhaKRlhu
	 mtPa9p3d2lZAeoAvhnynK0otDNaOmiq8eW/v6/ZsY58EndMQ4n8CXnDooFZhQcX9mSaT6
	 YZ53vodcDh0OsHM7K4K8G0AloaerQGDji491h7eHqrZnYm8UTvb8IMpVIjMaQ9J5WOkMC
	 vnxm0yrh9b5lIkp6HorlMNjdB8oIVG/SBf8pYpRZeTMvuhskEGVfUWyVG9DRRJ+5gCYSn
	 FqFbATKoy4mNb9wU61TKnMjQkDq+nvv3TwsyfhbgB5NHO+e7uob/nmwuK7VRqduuMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skyboo.net;
	spf=fail smtp.mailfrom=skyboo.net;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=UdimrM6U;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=MdLH4Pj2;
	arc=none smtp.remote-ip=5.252.110.31
Received: from mail.skyboo.net (mail.skyboo.net [5.252.110.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42E9606A685
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42E9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=skyboo.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=skyboo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=skyboo.net header.i=@skyboo.net header.a=ed25519-sha256 header.s=v1-ed25519-20261104 header.b=UdimrM6U;
	dkim=pass (2048-bit key) header.d=skyboo.net header.i=@skyboo.net header.a=rsa-sha256 header.s=v1-rsa-20261104 header.b=MdLH4Pj2
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=RpY10BiJEWoyGaYHeeCDbWS
	5slqxNri3OeoGjZS2gSc=; b=UdimrM6UBeFqGmQq9aY/+scngQH9Gv6DadDLmDUYJbl8qIVYYa
	NT6l3EX44WG3MaHyNYvy3GJ/adNhmtfPMgBg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261104; d=skyboo.net; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798041379; bh=RpY10BiJEWoyGaYHeeCDbWS
	5slqxNri3OeoGjZS2gSc=; b=MdLH4Pj2sMETS9nOu0SOoDnRgQn85s9u/K5q0lzwOANVRCqRuS
	+vSaqVaBOCfNTkA/lEmeIyOJO92HhW3yGjEVhy0vhGvA8Q1hd9vGgMdr1uLs2UvjPd5IPrrqd51
	U2G03om3TLlrDDBoU+l/qrqY97DLtftls01EdONcL7xpSY9QCGhvpsaFDDfQEV29oK7tmo8hHl0
	KtxmHitBa/kmeGAek5ESGn2yshYZ8XPT8HMGsOpBBV3UXobLCqBZSBQ30c9S+fQMfiL51j21jpw
	TN6VeRZTRa/2J896uc5t5j8QMsJeePi2ZqWEddtTKs7mYksoRxqVJWZfK+gtoeB31hg==;
From: =?UTF-8?q?Mariusz=20Bia=C5=82o=C5=84czyk?= <manio@skyboo.net>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Stefan Wahren <wahrenst@gmx.net>,
	Josef Bacik <josef@bacik.io>,
	Akira Shimahara <akira215corp@gmail.com>
Subject: [PATCH v2 2/3] w1: w1_therm: create therm_bulk_read on every bus master with sensors
Date: Wed, 23 Dec 2026 16:56:16 +0100
Message-ID: <20261223155619.577569-3-manio@skyboo.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223155619.577569-1-manio@skyboo.net>
References: <20261223155619.577569-1-manio@skyboo.net>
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
sensor found in the system. When the last sensor goes away, the file is
removed from the master of that sensor, which need not be the one which
has it. Then the file stays, and opening it after w1_therm has been
unloaded crashes the kernel, e.g. with the search disabled:

  echo <id> > w1_bus_master1/w1_master_remove  # each sensor of master 1
  rmmod w1_therm
  cat w1_bus_master1/therm_bulk_read

  BUG: unable to handle page fault for address: fffffbfff40470b9
  Oops: Oops: 0000 [#1] SMP KASAN
  RIP: 0010:__asan_load8+0x48/0x90
  Call Trace:
   dev_attr_show+0x1b/0x60
   sysfs_kf_seq_show+0x109/0x190
   seq_read_iter+0x182/0x730
   ...
  Modules linked in: ds2482 w1_ds2433 w1_ds2413 wire [last unloaded: w1_therm]

Look at the list of slaves of the master instead of the counter: create
the file for the first sensor of a bus and remove it with the last one.
Sensors on the other buses can be converted in bulk now, too.

Fixes: 57c76221d5af ("w1_therm: adding bulk read support to trigger multiple conversion on bus")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mariusz Białończyk <manio@skyboo.net>
---
 drivers/w1/slaves/w1_therm.c | 46 +++++++++++++++++++++++-------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/w1/slaves/w1_therm.c b/drivers/w1/slaves/w1_therm.c
index f1611514c9dc..a5edd6d056a5 100644
--- a/drivers/w1/slaves/w1_therm.c
+++ b/drivers/w1/slaves/w1_therm.c
@@ -44,9 +44,6 @@
 static int w1_strong_pullup = 1;
 module_param_named(strong_pullup, w1_strong_pullup, int, 0);
 
-/* Counter for devices supporting bulk reading */
-static u16 bulk_read_device_counter; /* =0 as per C standard */
-
 /* This command should be in public header w1.h but is not */
 #define W1_RECALL_EEPROM	0xB8
 
@@ -919,6 +916,29 @@ static bool bulk_read_slave(struct w1_slave *sl)
 	return device_family(sl) && sl->family_data && bulk_read_support(sl);
 }
 
+/**
+ * bulk_read_other() - check if another slave of the bus supports bulk read
+ * @sl: a slave which is not on the list of the master
+ *
+ * Return: true if therm_bulk_read is needed on the master without @sl
+ */
+static bool bulk_read_other(struct w1_slave *sl)
+{
+	struct w1_slave *other;
+	bool found = false;
+
+	mutex_lock(&sl->master->list_mutex);
+	list_for_each_entry(other, &sl->master->slist, w1_slave_entry) {
+		if (bulk_read_slave(other)) {
+			found = true;
+			break;
+		}
+	}
+	mutex_unlock(&sl->master->list_mutex);
+
+	return found;
+}
+
 /**
  * conversion_time() - get the Tconv for the slave
  * @sl: device to get the conversion time
@@ -1002,11 +1022,8 @@ static int w1_therm_add_slave(struct w1_slave *sl)
 	SLAVE_SPECIFIC_FUNC(sl) = sl_family_conv;
 
 	if (bulk_read_support(sl)) {
-		/*
-		 * add the sys entry to trigger bulk_read
-		 * at master level only the 1st time
-		 */
-		if (!bulk_read_device_counter) {
+		/* add the sys entry to trigger bulk_read on the master once */
+		if (!bulk_read_other(sl)) {
 			int err = device_create_file(&sl->master->dev,
 				&dev_attr_therm_bulk_read);
 
@@ -1015,8 +1032,6 @@ static int w1_therm_add_slave(struct w1_slave *sl)
 				"%s: Device has been added, but bulk read is unavailable. err=%d\n",
 				__func__, err);
 		}
-		/* Increment the counter */
-		bulk_read_device_counter++;
 	}
 
 	/* Getting the power mode of the device {external, parasite} */
@@ -1051,13 +1066,10 @@ static void w1_therm_remove_slave(struct w1_slave *sl)
 {
 	int refcnt = atomic_sub_return(1, THERM_REFCNT(sl->family_data));
 
-	if (bulk_read_support(sl)) {
-		bulk_read_device_counter--;
-		/* Delete the entry if no more device support the feature */
-		if (!bulk_read_device_counter)
-			device_remove_file(&sl->master->dev,
-				&dev_attr_therm_bulk_read);
-	}
+	/* Delete the entry if no more device on the bus supports the feature */
+	if (bulk_read_support(sl) && !bulk_read_other(sl))
+		device_remove_file(&sl->master->dev,
+				   &dev_attr_therm_bulk_read);
 
 	while (refcnt) {
 		msleep(1000);
-- 
2.47.3

