Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199923;
	b=4Og3Fk5ztEbRHo1w1ZB1zLt/mUnwZTNMRd8DIYyOh49UAIPBTuvyzYCzLrs/tYl9k6ic
	 +lpn6eKSjMecC7cn4O+mgscDMfxy6QXDtCVUgnM1tpmeGiwqvn/iT/Z27epDlsTwNnPFN
	 Ii8jwpmIyzOxxVNEHoc4PqK3kWMeAR/rjmxTt50RTcaQkWNFDmD86JJdBDVAHm4kmG11L
	 nMwNTVqA9sX9TTks8Q0l9EDpbcKm+fXFLBbe+0HOBxb9llW4/BC1WAgytoWGLXP2iBXMU
	 x5qon+za5OJRT22VXS+NbqSvzU2VE3a7nUt/d/6DmcmBbve7RWYCmSMQkMPlb9WVGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9PujCsZH4aeM7ofyT/iRR4bDH08rWyYjpPX0MwlRK2Q=;
	b=I2MDiB619yP7a+PVAfBD00oeQ7VuXPtB0QcTeTAvzF1mAnCelQx0MZpxjuZLIIZ9VjZ0
	 CLAaOwqiQh9bRZk7Jg6JGrcXkkj89xaeIJDUy1V+OPYtqzssmOExU1HQCsCPDaHXevnBZ
	 gXBuRnS8YXQGAGoReSrdEPPlaA+Xl//iYW4YiWYI64S4C5vVfIOAnCAS+PPYO8zzqliAj
	 4dlhV2fmh3AHIDLXFvNW9QqTirAw8yrYxJZ///YJy1d0JFBlKPUbDJpfz8lnaj//i2rLb
	 g6c+EzbJ+nQb+qvnKlZ0hyqQ8g3gFpv76SGvmZbmoIJCIGXI4yVGIDjoHHNra4L1Bnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBvJS99O;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1188E606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1188E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBvJS99O
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so4213348eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199922; x=1797804722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PujCsZH4aeM7ofyT/iRR4bDH08rWyYjpPX0MwlRK2Q=;
        b=LBvJS99ORkNACuD3n5Qsm9sp1W8LNDDJKJLAXhl+zZrDkpRr5rO4VEDCnkkVreyzRQ
         AxvAzE7NciHfxs+kqtPXaPzpdZKy3BbuQIY5VpW/pwRWChZIQgEwXos5tnNJEaXL2QWa
         vXxapz4lFrPEIlVlvIn0SdJokAldbjVLd8MaAHPfnJl5GD1PPbgrtW+KS8HVr6xKnL2R
         Rsk5CX7ytL+V257qMwvFZSWCFJtTWw3iHgL3WVw2QnWf8gBYQh4zDSZ/MB8oBmcsbkMD
         Wt25Kr/pxdD0xh6VZUG0GhsiWo81tv/lvKcUMukYlRKGY1ruZpuXgbOXFwTQUeqXsijI
         MH8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199922; x=1797804722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PujCsZH4aeM7ofyT/iRR4bDH08rWyYjpPX0MwlRK2Q=;
        b=byIqlhAQQMBwMM9rwCMoLI0UfTQ7XPQNJ4J5j59ibuJMq0e5H7keNpTbiSDKdxDCG3
         RkmLm90x/OuOej1kE2SX/2RdnYKMxEHq+ecrNDLpxd4428mIUQUR65vHgbFPlXuUZgfd
         nrDzxHgTM3RQVQNw/hvt6eJlIPBr8LRP4bE8ELjkIZbblqV4hjugt5wXtpq8Z66R3LRX
         2jckp7mRgttirASTi9RDt0hGi43eJi3cCdwW7NPhEcxTQv28Vqray18WQPDsfmn41E4F
         2vmh95Fb9AtbVsyIDd5gRwuRStZgGa+FqMAV2BZyLAr2rzqlNp5pxkZVY0Q51O+TUPRc
         xlxQ==
X-Forwarded-Encrypted: i=1; AL+hErFFgQEdyCZxg3M8IrnNMJdT5UJDR9b7bEcmVJnkQH4UaC3FBQas4z4+UVB8KsMsCm1zXVSYYE6sG6NlUQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjnBvs/IL5MbSP5LIMKRew1dxGli8Z4oL7lUucnPIX48tLhjgg
	P0xLAwg6Q1l+5k87sIxYBdZJxi8yIpMv78XLsYSv+W//MOfLSQJ6/+H2
X-Gm-Gg: AZFdTZdVy+lmBL65Qr4Z43h9TFpuZDiTJCpC3p8DMGToI92yTPj+1pee+HaXiyWThfT
	OVIxnSPquZNzuPJnR+/S5saCXzCt5w2qIgPq5FiQI9EH0d2XoQGKICXIuw5h3Tl6fcZdnvwL7v2
	Wd70MX5sVmLwzO1LpS2kdtSvlp4z6SaQevBsixakbBYOH8ZTgAvwxX9o7I/Vjcdz29FHJBdL8AU
	53DdmOLZdXcqISt4h5Xx356dV9Z3W3eiOyjw7J17qrgrMGfAhHhGM25OSYsQTRZPQsW8k5Kq3VI
	j3DBiSPD3hiSfPe72tWajkOWLY4781iuyUfrdvB5JJVd/vkj57sVx59V1IGKsQtEdlyygTsT3vo
	nAw0ecKhiodnq7QpOvv1Y/9R3uXACMv0nY3XUJVPzf5peNvFP8gu655SxD3HW94iQYykmG+HYfj
	dl5qiFQLxbkJfGivb02km5b6AX8Ve5JC/oqfROrPCt7DO2QPbpAl5Zjrx0zxcUvicn7zCcVddK9
	1WwYgdhOQeOMDb5HW6RkTFUE9rDRlw/jlgOgTS75IRUXfzMfuiGOpxhYgHNm8TxtSnnjFpW0sOu
	hD1OYoDmJJx6DHodVLHrGJVIN3e2h9BVgvql8jkMrBmcC0jugqKGEOhcph4KWBDFSlHuuczd2jp
	yGXUlvrnGBCGo3ZWYgoeRNOQtIAAryQ==
X-Received: by 2002:a05:7301:9f11:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-389fc968239mr4987379eec.26.1797199922139;
        Sun, 13 Dec 2026 14:12:02 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:01 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/4] platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
Date: Sun, 13 Dec 2026 14:11:58 -0800
Message-ID: <179719980519.5549.12529939946814478355.wujie-hpt-v7-1@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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
Content-Transfer-Encoding: 7bit

The driver assumes every laptop has three fans and a CPU temperature
reading. On my WUJIE15 PRO, MIFS only reports two fan speeds.

Derive the fan count from the label array and make the temperature
input optional. That way all models can share one hwmon channel list.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 54 ++++++++++++++++++++-----
 1 file changed, 45 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faadd10c52e21cc4e19d362c2c2c0aa41..e03f98c87344ff3e5f20e8971e56ea5c333f03b8 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -94,9 +94,16 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+struct bitland_hwmon_config {
+	const char *const *fan_labels;
+	size_t num_fans;
+	bool has_cpu_temp;
+};
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
@@ -596,12 +603,39 @@ static const struct platform_profile_ops laptop_profile_ops = {
 	.profile_set = laptop_profile_set,
 };
 
-static const char *const fan_labels[] = {
+static const char *const default_fan_labels[] = {
 	"CPU", /* 0 */
 	"GPU", /* 1 */
 	"SYS", /* 2 */
 };
 
+static const struct bitland_hwmon_config default_hwmon_config = {
+	.fan_labels = default_fan_labels,
+	.num_fans = ARRAY_SIZE(default_fan_labels),
+	.has_cpu_temp = true,
+};
+
+static const struct bitland_hwmon_config *
+bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
+{
+	return data->quirks->hwmon ?: &default_hwmon_config;
+}
+
+static umode_t laptop_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
+				       u32 attr, int channel)
+{
+	const struct bitland_hwmon_config *config = bitland_hwmon_config(drvdata);
+
+	switch (type) {
+	case hwmon_temp:
+		return config->has_cpu_temp ? 0444 : 0;
+	case hwmon_fan:
+		return channel >= 0 && channel < config->num_fans ? 0444 : 0;
+	default:
+		return 0;
+	}
+}
+
 static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			     u32 attr, int channel, long *val)
 {
@@ -647,13 +681,15 @@ static int laptop_hwmon_read_string(struct device *dev,
 				    enum hwmon_sensor_types type, u32 attr,
 				    int channel, const char **str)
 {
-	if (type == hwmon_fan && attr == hwmon_fan_label) {
-		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
-			*str = fan_labels[channel];
-			return 0;
-		}
-	}
-	return -EINVAL;
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
+
+	if (type != hwmon_fan || attr != hwmon_fan_label ||
+	    channel < 0 || channel >= config->num_fans)
+		return -EINVAL;
+
+	*str = config->fan_labels[channel];
+	return 0;
 }
 
 static const struct hwmon_channel_info *laptop_hwmon_info[] = {
@@ -665,7 +701,7 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 };
 
 static const struct hwmon_ops laptop_hwmon_ops = {
-	.visible = 0444,
+	.is_visible = laptop_hwmon_is_visible,
 	.read = laptop_hwmon_read,
 	.read_string = laptop_hwmon_read_string,
 };
