Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966385;
	b=aA7iaAqtFpQQL0IfXA/SHjkIH4Uw1/KAv3OUwK2t6MtYsT9y6vfDG8MAU65KEpzpcVX7
	 wjY/QqPDqWAmMh4bUUs87qIirMVcdopjbh/BCDAyWVFF+BYKoBF0C0Flkr9Fhr/O5sARV
	 v+W7Baeb9UX2wTpfdPYdp5gh2BINb5Af299w7cLJK6f4PwlnkhCrJ+g9kZAjNiSOXQhWQ
	 1bwPuTP210PIN2a6UjebWIoWBsKQI0OnJCCQ7mtbwXl1CCqaGZI85mn4LMd10VKbFOHiJ
	 h0xWSiGB6nmljwYUZBbFg0CDglqTXxeINJE/lXmeKLDrhQzDMPVM5znd74WGS7ED98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GG31t7akhBb0VMmIhheHOgwOzZKYWS1ecXAUJ1Xe5TM=;
	b=HSS9cdPPubk9XDQVnZhhOcy5OzDONrvJfQe48WJlzkZedT5G9fhcxf98DiyLmqHOswVW
	 Aly2pWDuby7Bd6Fb/WYL8v8wVs96VgVWdBcC76/zwye9kysDdQX2USbl9o2wcFMhND40W
	 dwF+Z9LGdIJ0+gYkT/les+FzgILBwrapgnVKGI5sLdOF6296sfYPuUFy7J8Efyt/Tf3Lp
	 nmevqjlBA2w6PRQHzWahzguaXQtfgAjPpjWnnByj0a9JsgQxsu95pb9mV3KZI+oi/r9oB
	 2ZDj1ZpR5xo/QX32PonUqZFfu2tsHWAAADCHtiHjRz39+gF5SDXdPLrDmOoGSXEoqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYW1uPNU;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC0F606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC0F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYW1uPNU
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56ac34384bso197009166b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966383; x=1798571183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GG31t7akhBb0VMmIhheHOgwOzZKYWS1ecXAUJ1Xe5TM=;
        b=QYW1uPNU7yFiTJrtksweMfA5SfAViHyv8STxRVoVXLxa4CLhzG/spDxoKZ13SQdl6v
         EpfF8262JuP7jL2eiU3N3f+XGvB9ARC74o3zRfjTAV9krvLi2//L/ru2Hrw5JOLeqI++
         iyuoPliLHNVT1JGVmWe7WO+0WReWU9HFXmKh/M+ZiDKC2uC67ZeOG9Pkrg3QLYCERL2Q
         28GfUvyLxEohndTsAdFe9Q+dIrTdHtMZmO0ExSmzQSuBM35pkPUhjWACXnwkcJoZ/nnE
         6hQAkbD8nyInv0V0OTagSk+hyG/jKSRz6QXm9AEIISO/prvkZUY/ezFv9/DVDUjzHdjH
         as2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966383; x=1798571183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GG31t7akhBb0VMmIhheHOgwOzZKYWS1ecXAUJ1Xe5TM=;
        b=Mb0kXOQsuTFOErtuVbW70CfH8BH0brsKvC/xn67lEOr/8hq+Ggv8lXgTH8+4zjX6Lf
         F1SwOdY3c+clfB1pxrmJeGIyEEzPMD/Li8KF5iM1M+S1R4AKvR6tHIYjIsvxIvLwAYZp
         aXjB4u/kFMbNguZbYPSY8SS983JjikZM3lKn7GrHLNhEslAyOjf4irX6NITHw/QPQnnf
         fEht+uWMPAMod3ppYHuexEIKBRxCvK6MAZfLSOJR5VcE6Ne9LgRJlkU4z1hyp3z644Jy
         DybvJIlTrNmwH3iUNVbmeJkYzg/PJQ/nKFOBcPvzCsR+kZS2Q/5M7/6Htu1Sg4f+pon5
         N+cg==
X-Forwarded-Encrypted: i=1; AL+hErHKoYLfV5xeKkgjqHctKzABzccynuHbcllkXTWxPtAZgtEb6FqGj0BYpHcUZwbB+/Cb59rH/MzT77LUuJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdg1K+pTfl/XHOlGXofZ0SiVmBmCaXU3/FTMNF0/OX/NvDd3Qv
	S1r3uj0xLs63f83IMKoIOUqcwK+Y8CuWdelfl50ujTOE/xUVNf5SBxva
X-Gm-Gg: AZFdTZc+87YZF0Dmnj3lkGbMfT0dELYaCwdUFzwJM/zYf9WuDv/HufidbapWz4qS0zh
	9Ido67/X8wD4vDn76NL636FerdP7EXORriyyigrOmiwgf0HB1MK0SJV38Ma9dsSHdVYeuBggpPd
	9nnua5wSYy8+7V6SCgVojUZE/vITV3ilC4RaVY4kM1RcItiZNy1fuFJc2M+s8KlDt5Qa8nZieoa
	K1vrkx1AnIIBNizEfV0gdCqyoQuyriQjFo3rLKbzreBo/6r1mZikGfpLnF3iz9STWeAms+q0kfF
	+et2OEp+0+PlQCpuIRXAFnnD43SCyZPxUdtqMbBmFVPag3jJklhvTY7hHjeLsNlTtVQssWrElzD
	mXg+h30+zy1DkMSo3kPeNrU7EoIAKTaeKmdFWK2KKj66gDkfEvXALknl4gBRwK3QLkXhmsswBeg
	37dclbGZxSq1KZT4yaKkpd5JPiIQWgllc0Ed7hcRCERqs22PhkRPovgvlV5ew5jCj/x99H/dS7P
	KSPFbt2zoZlljEZvRUU4ndcqIgXsl2TetD3EbuRGEKZZSo3KVAU7NfP/m5MSuEVTIFbpA9kV+cR
	P1MeVrwDDo/fcrHy/MaAId5U5Fx1GKVTvHaZbYPgUWBIYnjWu2Csx2zhXShi6UmuEcoRBGh5DzU
	kHZ++VmP7I8L7TdWJI6XlcaHDNIfVwkVnOG867ImdPYg=
X-Received: by 2002:a17:907:9688:b0:c55:36c9:5907 with SMTP id a640c23a62f3a-c59ea7f87d6mr225938466b.10.1797966382373;
        Tue, 22 Dec 2026 11:06:22 -0800 (PST)
Received: from MacBookPro ([193.69.138.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f293esm266119966b.33.2026.12.22.11.06.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 11:06:21 -0800 (PST)
From: Vegard Hagen <veghag@gmail.com>
To: linux@roeck-us.net,
	jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yahoo@perenite.com,
	jerome.tollet@gmail.com,
	brian@bmak.me,
	Vegard Hagen <vegard@stonegarden.dev>,
	stable@vger.kernel.org
Subject: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
Date: Tue, 22 Dec 2026 20:06:03 +0100
Message-ID: <20261222190603.2223-1-veghag@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Vegard Hagen <vegard@stonegarden.dev>

The IT8613E has several register banks, selected by bits 7:5 of register
0x06. The driver only uses registers in bank 0, but never selects it. The
BIOS of the Hardkernel ODROID-H5 leaves bank 2 selected. The chip ID
register then reads 0x7f instead of 0x90, and the probe fails with -ENODEV
without a message. No hwmon device is created:

  it87: Found IT8613E chip at 0xa30, revision 12
  it87: Beeping is supported

Select bank 0 before accessing the chip, and restore the previous bank
afterwards in case the firmware depends on it. Do this in the same places
where SMBus accesses are disabled and enabled again.

With this change, fan2_input on the ODROID-H5 matches the value read
directly from the tachometer registers, about 1230 RPM.

The problem was found, and the fix written and tested, with the help of
Claude Code, an AI coding assistant.

Fixes: 600a85f556b7 ("hwmon: (it87) add IT8613E support")
Cc: stable@vger.kernel.org
Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
---

Tested on one ODROID-H5 (Intel N300, BIOS 1.02), with it87.c from mainline
built as an external module on Debian's 7.3.4 kernel, because I have not
booted a mainline kernel on it. devm_kzalloc_obj() was replaced with
devm_kzalloc() for that build.

- Without this patch: no hwmon device, 3 of 3 module loads.
- With this patch: fan2_input reads 1222 to 1231 RPM. The bank register is
  back at its original value (0x42) after unloading.

I don't have a datasheet. Bank selection in register 0x06 is how the
out-of-tree driver at https://github.com/frankcrawford/it87 does it for
other ITE chips, and reading the ODROID-H5 this way gives the expected chip
ID and fan speed. I only know that the IT8613E needs it, so FEAT_BANK_SEL is
not set for other chips.

This conflicts with "[PATCH v2 0/9] hwmon: (it87) Add IT8696E support, MMIO,
and fan control fixes", which adds functions with the same names around the
same calls. I also tested the change ported on top of that series, and it
works there. it87_temp_is_visible() still reads the sensor type without
selecting the bank. Patch 2/9 of that series fixes that, so I left it out.
I can rebase if that series goes in first.

 drivers/hwmon/it87.c | 68 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 60 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index d0bfc8e..4d0597f 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -221,6 +221,10 @@ static bool fix_pwm_polarity;
 
 #define IT87_REG_CONFIG        0x00
 
+/* Register bank selection, on chips with FEAT_BANK_SEL */
+#define IT87_REG_BANK          0x06
+#define IT87_REG_BANK_MASK     0xe0
+
 #define IT87_REG_ALARM1        0x01
 #define IT87_REG_ALARM2        0x02
 #define IT87_REG_ALARM3        0x03
@@ -340,6 +344,7 @@ struct it87_devices {
 #define FEAT_FANCTL_ONOFF	BIT(23)	/* chip has FAN_CTL ON/OFF */
 #define FEAT_NEW_TEMPMAP	BIT(24)	/* PWM uses extended temp map */
 #define FEAT_11MV_ADC		BIT(25)
+#define FEAT_BANK_SEL		BIT(26)	/* Chip has multiple register banks */
 
 static const struct it87_devices it87_devices[] = {
 	[it87] = {
@@ -529,7 +534,7 @@ static const struct it87_devices it87_devices[] = {
 		.features = FEAT_NEWER_AUTOPWM | FEAT_11MV_ADC | FEAT_16BIT_FANS
 		  | FEAT_TEMP_OFFSET | FEAT_TEMP_PECI | FEAT_FIVE_FANS
 		  | FEAT_FIVE_PWM | FEAT_IN7_INTERNAL | FEAT_PWM_FREQ2
-		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP,
+		  | FEAT_AVCC3 | FEAT_NEW_TEMPMAP | FEAT_BANK_SEL,
 		.reg_pwm = IT87_REG_PWM_8665,
 		.num_temp_map = 6,
 		.peci_mask = 0x07,
@@ -652,6 +657,7 @@ static const struct it87_devices it87_devices[] = {
 						     FEAT_11MV_ADC))
 #define has_fanctl_onoff(data)	((data)->features & FEAT_FANCTL_ONOFF)
 #define has_new_tempmap(data)	((data)->features & FEAT_NEW_TEMPMAP)
+#define has_bank_sel(data)	((data)->features & FEAT_BANK_SEL)
 
 struct it87_sio_data {
 	int sioaddr;
@@ -688,6 +694,7 @@ struct it87_data {
 
 	u8 smbus_bitmap;	/* !=0 if SMBus needs to be disabled */
 	u8 ec_special_config;	/* EC special config register restore value */
+	u8 saved_bank;		/* Bank register restore value */
 
 	unsigned short addr;
 	const char *name;
@@ -986,6 +993,51 @@ static void it87_write_value(struct it87_data *data, u8 reg, u8 value)
 	outb_p(value, data->addr + IT87_DATA_REG_OFFSET);
 }
 
+/*
+ * All registers used by this driver are in bank 0, but some BIOSes leave
+ * another bank selected. Select bank 0 and remember what was selected.
+ *
+ * Must be called with data->update_lock held, except during initialization.
+ * Must be called with SMBus accesses disabled.
+ */
+static void it87_select_bank0(struct it87_data *data)
+{
+	if (!has_bank_sel(data))
+		return;
+
+	data->saved_bank = it87_read_value(data, IT87_REG_BANK);
+	if (data->saved_bank & IT87_REG_BANK_MASK)
+		it87_write_value(data, IT87_REG_BANK,
+				 data->saved_bank & ~IT87_REG_BANK_MASK);
+}
+
+/* Undo it87_select_bank0(). The same locking rules apply. */
+static void it87_restore_bank(struct it87_data *data)
+{
+	if (has_bank_sel(data) && (data->saved_bank & IT87_REG_BANK_MASK))
+		it87_write_value(data, IT87_REG_BANK, data->saved_bank);
+}
+
+/* Must be called with data->update_lock held, except during initialization. */
+static int it87_start_access(struct it87_data *data)
+{
+	int err;
+
+	err = smbus_disable(data);
+	if (err)
+		return err;
+
+	it87_select_bank0(data);
+	return 0;
+}
+
+/* Undo it87_start_access(). The same locking rules apply. */
+static void it87_end_access(struct it87_data *data)
+{
+	it87_restore_bank(data);
+	smbus_enable(data);
+}
+
 static void it87_update_pwm_ctrl(struct it87_data *data, int nr)
 {
 	data->pwm_ctrl[nr] = it87_read_value(data, it87_reg_pwm(data, nr));
@@ -1048,7 +1100,7 @@ static int it87_lock(struct it87_data *data)
 	int err;
 
 	mutex_lock(&data->update_lock);
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		mutex_unlock(&data->update_lock);
 	return err;
@@ -1056,7 +1108,7 @@ static int it87_lock(struct it87_data *data)
 
 static void it87_unlock(struct it87_data *data)
 {
-	smbus_enable(data);
+	it87_end_access(data);
 	mutex_unlock(&data->update_lock);
 }
 
@@ -1071,7 +1123,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 
 	if (time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2) ||
 	    !data->valid) {
-		err = smbus_disable(data);
+		err = it87_start_access(data);
 		if (err) {
 			ret = ERR_PTR(err);
 			goto unlock;
@@ -1178,7 +1230,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 		}
 		data->last_updated = get_jiffies_64();
 		data->valid = true;
-		smbus_enable(data);
+		it87_end_access(data);
 	}
 unlock:
 	mutex_unlock(&data->update_lock);
@@ -3769,14 +3821,14 @@ static int it87_probe(struct platform_device *pdev)
 
 	mutex_init(&data->update_lock);
 
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		return err;
 
 	/* Now, we do the remaining detection. */
 	if ((it87_read_value(data, IT87_REG_CONFIG) & 0x80) ||
 	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
-		smbus_enable(data);
+		it87_end_access(data);
 		return -ENODEV;
 	}
 
@@ -3842,7 +3894,7 @@ static int it87_probe(struct platform_device *pdev)
 	/* Initialize the IT87 chip */
 	it87_init_device(pdev);
 
-	smbus_enable(data);
+	it87_end_access(data);
 
 	if (!sio_data->skip_vid) {
 		data->has_vid = true;
base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.54.0 (Apple Git-157)

