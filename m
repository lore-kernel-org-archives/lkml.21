Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374340;
	b=ZTvORRu1H/1aoPDOQ4y0FKSD3QFHD+pa2k+sOn6ByU/IlxqtjUWpySAJU9m51BAi+732
	 NTH90ha+Fscpu5hrS1rfXd6TDqagQmgqC97AxznDIOQ2FHxf69r1U3A/y++ZAA1mkp3Ha
	 bd2elnQauFWG2wenFizquz8KkGrsmvOwSNrgCApbN/mC0kaidNyg5+jWENcyBh6LsGGr8
	 xwcMZ63oGD6PvE16mJ44p9wErteABDsziN1qrU53LZ3Fum3e18LgJXA0jScs/EBgK8z1D
	 9m0Jr0QE1RFEZ1Lwf+teMZAZZh0hJIWDpDOdu2cGPP65cdLTC3vmmDJU/jCJfDPvVaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cnJ6YwbzqX5jLXG871+GY/nEDNqYnMKi2U0ExkqG7fI=;
	b=0jfnOl2ZhhSGH+3ILQUX+n3DWBW58iqVxwfrNuGVvZM4gVwSVWdwyg2Uc85DGFk/p+vN
	 ZSVF2MiKAvdBN6fKji0vaGso2n/05hnJbq/pz97c7jPxyNtY+A/snfKpWbq/lVxmPdfjH
	 Jy8iB0/Wk7ih+/elvHuHf5haqJU+6J9B//O1EmQbxnE1LpGgqJgBTm63clrn64fL70Dip
	 CLQdW3cBX5A8yiKKMJO0HWHEj2kR5KuwDG8137voIRu3cEJPj4Bqr5A5wTvtT1ZcF2NL6
	 sLT50pJ4mgSyhNQvVGT0Ng5aXEfcBxuQ0MLysShjqvcZfq8oxR3kGWSzwOoFgiNJg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2kxhuFw;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D21606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D21606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2kxhuFw
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa5103so833860f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374339; x=1797979139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cnJ6YwbzqX5jLXG871+GY/nEDNqYnMKi2U0ExkqG7fI=;
        b=C2kxhuFwuhWqFlBw+Yq4DB4S+ovaLTbWK3Qk0Wn4zStO/Nv2EuM3C+xYbxY6aLn7LD
         5XXIAXJnebbNG7T7vOsyttL3snvljbAyvugMbZEJ+lfPakCeE77NG7aVHP35Ss9hAjCz
         BbnJSBmmxdSWWUHQiMfOgwzSt8p6OUV9f2s2v2800XLqEasVd009KiGfxJ4sVhubZFj3
         bbrB0q67IgO7eNbM4uspI8K84eyboVYZre48a84mkavKDaQa7oDGoOU3ctrus3ZKDEdy
         AWlU4sUBqo7fdFPCt8oRD/GUKsDnkJ8/7DeMmZz/NXcv1O0AYwFX6cW1pyGqpw1b0hpi
         bAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374339; x=1797979139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cnJ6YwbzqX5jLXG871+GY/nEDNqYnMKi2U0ExkqG7fI=;
        b=AiRSLMpqcYyu5iatIGk0xAkUe+Ge95D2fhTSmLKEag3lpvdkrPKQL/IBgYtnMO2gGr
         7Q6mmSim1aNGmY/Zp4uTosPYPO3PhNQKQwkve59y7W9EtW7FIuJLqnuMKPlgBabS07Q0
         cPgLJyG/QTszO7IPgTXea6ypwnX/TKaHkx/3udsELSVFek+urHZgGEkwZk/glf1WhTCQ
         ZIhh8yyTbNIfySPhzlY1LXlHfQTlDnLGHbFyMgCM03Wv0MdmnXcBn+hRXPDS7POTCZNW
         t7fUUd4/FmJH7bqv4KVSu4aWefx+ebXSB3bHlrmP9wwzwJ7O4N1amNmXvqF3ZhMs87+f
         m7xg==
X-Forwarded-Encrypted: i=1; AL+hErE1Ko4HBPPqFckl9fCLGxSl6N51OnvHS0gMyCOzzLt2UTPfK/nBzJTWMIvUrbk5blM3Gc8ysjZGhuQpso8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaGlIzunxE5vrF04+rt1qrgnRHMj95L7Ch2GxIChImOUD5Vx/+
	CCzSmbD2Wyr5P13NgHQK/1HELApVYIFrrx27fBfzXSU3n2OQQSpcMvZ2
X-Gm-Gg: AZFdTZcJgLWgakyCc0TG7R66V/TZFOHwXrI3YtOJQYaazLnf3JCPsgEdvAPdiuXolhw
	GnlK0LnOEwnS5Xhw5VYELmbCiMUizX92Nzsof66ySE+YXMShl1eTzfaCrwetxVg1lORu2rmJ8FB
	iY0DN24cnr4sDHtYi0U8sa8lcLBbUYdMGRi8ebbSP2kOvAjHExfOXVHF8T+7Cj3cbO/IxzSk+yC
	WgEYQ4iUhW3S4JIvjCevOeqoa6yeT+Gcy2WjMpOjGRZUTSWlHTEsS10YVIYUTTjQ370fsAYPqax
	sDhiyhdaxzfQTA6N7Q3JRcDmMPQHTOT7gWVa+4AGBxdHkPA6gl3vjCrq9l+Kld/nJmrFlKY9VNP
	CI4P8X48iU7zsIjGBXf6b3KVsuSAUgO4jIolX4PNVKW8B2RGHBxLQfUFCare3IwzMQQovnNSbe5
	ojY0IdmFclqz7oBwSh7IoaiXkpGenAGwUJglHV+5CewTNF3C6IcQ2AgJrvo4qPgCgog1LuT3oeE
	oMybRHRT8OsTv0WskDto+b3B7mIIcNAvV1DkN6xTTwjVFT4vrug5b84c0FtL0g5mBfTwr2+PilG
	XEDiM9iVxIsY0yO/ldYpl5R+cco=
X-Received: by 2002:a05:6000:2dc5:b0:4ea:8875:f632 with SMTP id ffacd0b85a97d-4ea8875f675mr383752f8f.51.1797374338693;
        Tue, 15 Dec 2026 14:38:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1253113f8f.20.2026.12.15.14.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:38:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 1/3] pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
Date: Tue, 15 Dec 2026 23:38:54 +0100
Message-ID: <20261215223856.177803-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

Newer SoCs like the BCM47622 use a different PMB access path and a
different BPCM register layout. Put the domain table, the access
functions and the layout offsets into one match data struct, so a
second backend can be added.

No functional change.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 98 ++++++++++++++++++++++++----------
 1 file changed, 70 insertions(+), 28 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index d074c8cf2038..d43e3ea5e758 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -66,13 +66,7 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
-struct bcm_pmb {
-	struct device *dev;
-	void __iomem *base;
-	spinlock_t lock;
-	bool little_endian;
-	struct genpd_onecell_data genpd_onecell_data;
-};
+struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
 	const char * const name;
@@ -81,40 +75,71 @@ struct bcm_pmb_pd_data {
 	u8 device;
 };
 
+struct bcm_pmb_data {
+	const struct bcm_pmb_pd_data *domains;
+	int (*read)(struct bcm_pmb *pmb, int bus, u8 device, int offset, u32 *val);
+	int (*write)(struct bcm_pmb *pmb, int bus, u8 device, int offset, u32 val);
+	u16 zone0;		/* byte offset of zone 0 control */
+	u16 zone_size;		/* bytes per zone */
+	u16 sr_control;		/* byte offset of SR control */
+};
+
+struct bcm_pmb {
+	struct device *dev;
+	void __iomem *base;
+	spinlock_t lock;
+	bool little_endian;
+	const struct bcm_pmb_data *data;
+	struct genpd_onecell_data genpd_onecell_data;
+};
+
 struct bcm_pmb_pm_domain {
 	struct bcm_pmb *pmb;
 	const struct bcm_pmb_pd_data *data;
 	struct generic_pm_domain genpd;
 };
 
+static int bcm_pmb_legacy_read(struct bcm_pmb *pmb, int bus, u8 device,
+			       int offset, u32 *val)
+{
+	int err;
+
+	err = bpcm_rd(pmb->base + bus * 0x20, device, offset, val);
+	if (!err)
+		*val = pmb->little_endian ? le32_to_cpu(*val) : be32_to_cpu(*val);
+
+	return err;
+}
+
+static int bcm_pmb_legacy_write(struct bcm_pmb *pmb, int bus, u8 device,
+				int offset, u32 val)
+{
+	val = pmb->little_endian ? cpu_to_le32(val) : cpu_to_be32(val);
+
+	return bpcm_wr(pmb->base + bus * 0x20, device, offset, val);
+}
+
 static int bcm_pmb_bpcm_read(struct bcm_pmb *pmb, int bus, u8 device,
 			     int offset, u32 *val)
 {
-	void __iomem *base = pmb->base + bus * 0x20;
 	unsigned long flags;
 	int err;
 
 	spin_lock_irqsave(&pmb->lock, flags);
-	err = bpcm_rd(base, device, offset, val);
+	err = pmb->data->read(pmb, bus, device, offset, val);
 	spin_unlock_irqrestore(&pmb->lock, flags);
 
-	if (!err)
-		*val = pmb->little_endian ? le32_to_cpu(*val) : be32_to_cpu(*val);
-
 	return err;
 }
 
 static int bcm_pmb_bpcm_write(struct bcm_pmb *pmb, int bus, u8 device,
 			      int offset, u32 val)
 {
-	void __iomem *base = pmb->base + bus * 0x20;
 	unsigned long flags;
 	int err;
 
-	val = pmb->little_endian ? cpu_to_le32(val) : cpu_to_be32(val);
-
 	spin_lock_irqsave(&pmb->lock, flags);
-	err = bpcm_wr(base, device, offset, val);
+	err = pmb->data->write(pmb, bus, device, offset, val);
 	spin_unlock_irqrestore(&pmb->lock, flags);
 
 	return err;
@@ -127,7 +152,7 @@ static int bcm_pmb_power_off_zone(struct bcm_pmb *pmb, int bus, u8 device,
 	u32 val;
 	int err;
 
-	offset = BPCM_ZONE0 + zone * BPCM_ZONE_SIZE + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + zone * pmb->data->zone_size + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -148,7 +173,7 @@ static int bcm_pmb_power_on_zone(struct bcm_pmb *pmb, int bus, u8 device,
 	u32 val;
 	int err;
 
-	offset = BPCM_ZONE0 + zone * BPCM_ZONE_SIZE + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + zone * pmb->data->zone_size + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -174,7 +199,7 @@ static int bcm_pmb_power_off_device(struct bcm_pmb *pmb, int bus, u8 device)
 	int err;
 
 	/* Entire device can be powered off by powering off the 0th zone */
-	offset = BPCM_ZONE0 + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -221,11 +246,11 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	if (err)
 		return err;
 
-	err = bcm_pmb_bpcm_write(pmb, bus, device, BPCM_SR_CONTROL, 0xffffffff);
+	err = bcm_pmb_bpcm_write(pmb, bus, device, pmb->data->sr_control, 0xffffffff);
 	if (err)
 		return err;
 
-	err = bcm_pmb_bpcm_write(pmb, bus, device, BPCM_SR_CONTROL, 0);
+	err = bcm_pmb_bpcm_write(pmb, bus, device, pmb->data->sr_control, 0);
 
 	return err;
 }
@@ -273,7 +298,6 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 static int bcm_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	const struct bcm_pmb_pd_data *table;
 	const struct bcm_pmb_pd_data *e;
 	struct bcm_pmb *pmb;
 	int max_id;
@@ -293,12 +317,12 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 
 	pmb->little_endian = !of_device_is_big_endian(dev->of_node);
 
-	table = of_device_get_match_data(dev);
-	if (!table)
+	pmb->data = of_device_get_match_data(dev);
+	if (!pmb->data)
 		return -EINVAL;
 
 	max_id = 0;
-	for (e = table; e->name; e++)
+	for (e = pmb->data->domains; e->name; e++)
 		max_id = max(max_id, e->id);
 
 	pmb->genpd_onecell_data.num_domains = max_id + 1;
@@ -308,7 +332,7 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	if (!pmb->genpd_onecell_data.domains)
 		return -ENOMEM;
 
-	for (e = table; e->name; e++) {
+	for (e = pmb->data->domains; e->name; e++) {
 		struct bcm_pmb_pm_domain *pd = devm_kzalloc_obj(dev, *pd);
 
 		if (!pd)
@@ -333,7 +357,7 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_data[] = {
+static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ .name = "pcie2", .id = BCM_PMB_PCIE2, .bus = 0, .device = 2, },
 	{ .name = "pcie0", .id = BCM_PMB_PCIE0, .bus = 1, .device = 14, },
 	{ .name = "pcie1", .id = BCM_PMB_PCIE1, .bus = 1, .device = 15, },
@@ -341,11 +365,29 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_data[] = {
 	{ },
 };
 
-static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_data[] = {
+static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
+	.domains = bcm_pmb_bcm4908_domains,
+	.read = bcm_pmb_legacy_read,
+	.write = bcm_pmb_legacy_write,
+	.zone0 = BPCM_ZONE0,
+	.zone_size = BPCM_ZONE_SIZE,
+	.sr_control = BPCM_SR_CONTROL,
+};
+
+static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
+	.domains = bcm_pmb_bcm63138_domains,
+	.read = bcm_pmb_legacy_read,
+	.write = bcm_pmb_legacy_write,
+	.zone0 = BPCM_ZONE0,
+	.zone_size = BPCM_ZONE_SIZE,
+	.sr_control = BPCM_SR_CONTROL,
+};
+
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
-- 
2.56.1

