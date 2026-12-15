Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374345;
	b=r073S38x8OhzrJZxg9GOoTI0RHsqTNXNSY6LTYufnX22rNLOg2GHVmDEljuDxgud6Yly
	 IVnB6Nb+S1/Y25pm6zsXQitzjacHa3YuZMBf0AI4nugqcMTPsYTmfUZclTxfEnjVTxjwv
	 LJZrttewvJnEtgv5rCbAv5pzgZJIr+YHAddQ1qaIZe3MoTvHHN8rdTAIMD6Dv1+btld/L
	 dQcSaUc5zlwi8RrEZdfu3f9ma/q1ntbHgg7iW47GqhhaIEOYPF5QnGysUe2tTw+6MBdV0
	 2HMAzLVdpFTkRPNCRMFlq1fnrshWIvQkmMccDVa5Ef1yp5o/cCPhq04oKaaFyFENqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TRLQhquUT7fbB8zAp0rPEsmVNhZtGbUhaQv5mcIf+0Y=;
	b=fTK+gT4plYtDTDC155jlSPEsG/LIB1hASO8w92Ug7cLY5CL9RiGRkL5Bdt6fRovQnPgD
	 hzE1ygiLKf0gPfFzzHteesnecH6VJUpr3mdLsvGXdATz/uNvuAkX3omxmPllmYYdReDbT
	 aEKvi4wnGDTDJJCSlu3Q/6MF1GzX0TAQwz57TIiFPzWNfA9aPv1FmA1mrgbe43NR9Sfz2
	 3Wv8frsaUbzXL9LKyFueDzWnSW+IwiqmuPL6bnXHtyTCjo82SZ2UfVfgFDizsDYVqm+zv
	 GeuBKPnRljesj/hHiIrqvpys6Vd1Qb2vwKNSQvWJePxU4B5yvnzSPNWYmzBGIhUtCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wrf0nVpT;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAB9606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAB9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wrf0nVpT
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1089428f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374343; x=1797979143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRLQhquUT7fbB8zAp0rPEsmVNhZtGbUhaQv5mcIf+0Y=;
        b=Wrf0nVpTGZMekHBU0Dbh1L36N8jcyq94Del48fnuSUKg97B7mQyaQ7wCTUOYXu2DQw
         tRYdZG848i6Rfy4JKD06B+1CZ0e/CCEWxvqWm7eXiAFCoH00O9xmjt2kYdwsVEPdfXPC
         +GeRuMjZM0hp2gjV6XzEvL+C0zJTcAoxZ/e8ihu9JcnRch9jhkMz/tN5Xue3lwf7zP2e
         UsTI7PVINxkvdBT8uXmM5heOb+uNjN6zpPiydK4Cqnw3Ojv5g9RsImjWOWSrdxllGvVp
         nunS1C4LEdteRfkoAC/OW6n4YL/lHpSQKqfMbMuVSYByWUYbpwYJdsXQ7tYe5ie5BOqv
         1vMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374343; x=1797979143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRLQhquUT7fbB8zAp0rPEsmVNhZtGbUhaQv5mcIf+0Y=;
        b=wGDVf6nBEgYBfTYKdKwTC2yZvkK/LwJ6B87CICmxgFU8tZTL4uisaks3vTK3S2J/WL
         eZ9sHRm86phkRmMn1GYr9fI++xV0X9S/u5szv8g2MF5BgajZZ4SLj6Vx9mXfrnz5uQrk
         pIFv4jnE/5byktr1M9Lr1WNnC0BiW4O+lqHNrVCSi8uo6rYgxQuZpxfZzKgSGDUlSKQY
         ZUJ/5hH197R3PPSmbhqL8zXkQw7o6RviUUWfneoYT8d/LGJReVSQFc2vR8iLJNlULBX3
         OImvXVgqnvV5Qr6RzA7Z3nCFWHnG2iyLvwwBs24BJp5xW1/aTs1y3Lc8WdSqgF3VFjzz
         BIwg==
X-Forwarded-Encrypted: i=1; AL+hErGKk0ZRkjzh6GX+qcgDmUF6zPDD2q/PJuhrjeYPKV66M6wgmlqomxdLAzoZsdM8QnYTn63L0ci8K5Lf/Po=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2B2ODIoSE6I1bd9UD7IQyB6bGsoll+sFL/JGHwDpAQtLfVlQE
	F3/11JBKZI1SNQXKVCce6+7waSGPMK2OplM/msshyTj111PoukGeRwj/
X-Gm-Gg: AZFdTZdaAvuGACu+k5widdG4J2vPp3VedUx/MUcF9mflVGfzwKwX6+KQOBaQiQ2PDjR
	LcIJRrDwBCcjCBR7oVYttB9X9o3psARLWGd08vwUMMUlnrJe7fywvstRzLpv8NhyDxvegj3f9yU
	948xgslWDThXdDEQ7wz8PWFzrgmXYMotmExZ4kFjEGCj7TNuB5Oh1Ac1EIach2qxxTBHkm11hLH
	C6WjTQgBCeoIxIiNOGzGnvUkjUG3U7WXmdwfAa2mQVcI6A+D1hhZwztyzrVBvR6/FPcDGAYbIab
	Va71HXvMScmPcI+Q5hb5Zt4gHHSWF6sDWS1VuurTypLR75LH7ZbGJ8dOMTXJUhYXqlQ57PwueKs
	3MKcl7SdQm4tHceIVn7E4hv0ABPFtvDA30Lx1Ulmrr75IQjXW69IbrUJdj+/E7OyIukosqXg4PK
	L32rSMYmTJ0CZT/qQWkzSztp7DQr7fYvXT4LqKvON21WWV95cNfmPtWbn/k9BPTxY3Aek9tg71l
	qt1N8OQHzOApbq4AeYx4SO5rPl0ED73OUVodZLghf3MJe70S8oqK7BW/0tbOnlw9SbdpP38V5mI
	Eh72EeLZDQDM/tbrLuGqJPQ/Cn8=
X-Received: by 2002:a5d:4411:0:b0:4a9:9a59:c7a6 with SMTP id ffacd0b85a97d-4ea830f1e4amr355353f8f.16.1797374343381;
        Tue, 15 Dec 2026 14:39:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1389776f8f.2.2026.12.15.14.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:03 -0800 (PST)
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
Subject: [PATCH v2 3/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Tue, 15 Dec 2026 23:38:56 +0100
Message-ID: <20261215223856.177803-4-wafgo01@gmail.com>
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

On the BCM47622 the PMB is reached through a PMC3 keyhole with a
hardware mutex, and the BPCM registers have another layout. Add this
backend and two power domains, one per WLAN slice. Each slice has three
BPCM devices (MAC and two PHYs). They are switched on in the same order
as the vendor code does it.

I could not power them off with direct BPCM writes, zone 0 gets stuck
in the power down sequence. The vendor code uses a PMC firmware command
for this, so I keep the domains always on for now.

The bootloader leaves the domains on, so I could only test the
already-on path. Power up from the off state is not tested.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 180 ++++++++++++++++++++++++++++++++-
 1 file changed, 176 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index d43e3ea5e758..1912ea5d1c9a 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -5,7 +5,10 @@
  */
 
 #include <dt-bindings/soc/bcm-pmb.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -66,6 +69,24 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
+#define PMC3_CONFIG				0x00
+#define  PMC3_CONFIG_NREGS			GENMASK(29, 20)
+#define PMC3_KH_CTRL				0x10
+#define  PMC3_KH_CTRL_START			BIT(31)
+#define  PMC3_KH_CTRL_TIMEOUT			BIT(30)
+#define  PMC3_KH_CTRL_SLAVE_ERR			BIT(29)
+#define  PMC3_KH_CTRL_BUSY			BIT(28)
+#define  PMC3_KH_CTRL_WRITE			BIT(24)
+#define  PMC3_KH_CTRL_BUS			GENMASK(21, 20)
+#define  PMC3_KH_CTRL_ADDR			GENMASK(19, 0)
+#define PMC3_KH_WR_DATA				0x14
+#define PMC3_KH_MUTEX				0x18
+#define PMC3_KH_RD_DATA				0x1c
+
+#define BPCM_PMC3_SR_CONTROL			0x14
+#define BPCM_PMC3_ZONE0				0x80
+#define BPCM_PMC3_ZONE_SIZE			0x20
+
 struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
@@ -73,6 +94,8 @@ struct bcm_pmb_pd_data {
 	int id;
 	u8 bus;
 	u8 device;
+	u8 num_devices;
+	bool always_on;
 };
 
 struct bcm_pmb_data {
@@ -255,6 +278,108 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	return err;
 }
 
+static int bcm_pmb_pmc3_op(struct bcm_pmb *pmb, int bus, u8 device,
+			   int offset, bool write, u32 *val)
+{
+	u32 nregs, addr, ctrl, tmp;
+	int err;
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_MUTEX, tmp,
+					tmp & BIT(0), 1, 1000);
+	if (err)
+		return err;
+
+	nregs = FIELD_GET(PMC3_CONFIG_NREGS, readl(pmb->base + PMC3_CONFIG));
+	addr = device * nregs + offset / 4;
+
+	if (write)
+		writel(*val, pmb->base + PMC3_KH_WR_DATA);
+
+	ctrl = PMC3_KH_CTRL_START | FIELD_PREP(PMC3_KH_CTRL_BUS, bus) |
+	       FIELD_PREP(PMC3_KH_CTRL_ADDR, addr);
+	if (write)
+		ctrl |= PMC3_KH_CTRL_WRITE;
+	writel(ctrl, pmb->base + PMC3_KH_CTRL);
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_CTRL, ctrl,
+					!(ctrl & PMC3_KH_CTRL_BUSY), 1, 1000);
+	if (!err && (ctrl & (PMC3_KH_CTRL_TIMEOUT | PMC3_KH_CTRL_SLAVE_ERR)))
+		err = -EIO;
+	if (!err && !write)
+		*val = readl(pmb->base + PMC3_KH_RD_DATA);
+
+	writel(BIT(0), pmb->base + PMC3_KH_MUTEX);
+
+	return err;
+}
+
+static int bcm_pmb_pmc3_read(struct bcm_pmb *pmb, int bus, u8 device,
+			     int offset, u32 *val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, false, val);
+}
+
+static int bcm_pmb_pmc3_write(struct bcm_pmb *pmb, int bus, u8 device,
+			      int offset, u32 val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, true, &val);
+}
+
+static int bcm_pmb_wait_zone(struct bcm_pmb *pmb, int bus, u8 device,
+			     int zone, u32 mask)
+{
+	int offset = pmb->data->zone0 + zone * pmb->data->zone_size +
+		     BPCM_ZONE_CONTROL;
+	u32 val;
+	int err;
+	int i;
+
+	for (i = 0; i < 1000; i++) {
+		err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
+		if (err)
+			return err;
+		if (val & mask)
+			return 0;
+		usleep_range(10, 20);
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int bcm_pmb_power_on_wlan(struct bcm_pmb *pmb,
+				 const struct bcm_pmb_pd_data *data)
+{
+	u32 caps;
+	int err;
+	int i, z;
+
+	for (i = 0; i < data->num_devices; i++) {
+		u8 device = data->device + i;
+
+		err = bcm_pmb_bpcm_read(pmb, data->bus, device,
+					BPCM_CAPABILITIES, &caps);
+		if (err)
+			return err;
+
+		for (z = 0; z < (caps & BPCM_CAP_NUM_ZONES); z++) {
+			err = bcm_pmb_power_on_zone(pmb, data->bus, device, z);
+			if (err)
+				return err;
+			err = bcm_pmb_wait_zone(pmb, data->bus, device, z,
+						BPCM_ZONE_CONTROL_PWR_ON_STATE);
+			if (err)
+				return err;
+		}
+
+		err = bcm_pmb_bpcm_write(pmb, data->bus, device,
+					 pmb->data->sr_control, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 {
 	struct bcm_pmb_pm_domain *pd = container_of(genpd, struct bcm_pmb_pm_domain, genpd);
@@ -270,6 +395,9 @@ static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_on_device(pmb, data->bus, data->device);
 	case BCM_PMB_SATA:
 		return bcm_pmb_power_on_sata(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		return bcm_pmb_power_on_wlan(pmb, data);
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -289,6 +417,10 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_off_zone(pmb, data->bus, data->device, 0);
 	case BCM_PMB_HOST_USB:
 		return bcm_pmb_power_off_device(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		/* Needs the PMC firmware, direct BPCM writes get stuck */
+		return -EBUSY;
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -335,8 +467,10 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	for (e = pmb->data->domains; e->name; e++) {
 		struct bcm_pmb_pm_domain *pd = devm_kzalloc_obj(dev, *pd);
 
-		if (!pd)
-			return -ENOMEM;
+		if (!pd) {
+			err = -ENOMEM;
+			goto err_remove;
+		}
 
 		pd->pmb = pmb;
 		pd->data = e;
@@ -344,17 +478,37 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 		pd->genpd.power_on = bcm_pmb_power_on;
 		pd->genpd.power_off = bcm_pmb_power_off;
 
-		pm_genpd_init(&pd->genpd, NULL, true);
+		if (e->always_on) {
+			err = bcm_pmb_power_on(&pd->genpd);
+			if (err) {
+				dev_err(dev, "failed to power on %s: %d\n",
+					e->name, err);
+				goto err_remove;
+			}
+			pd->genpd.flags |= GENPD_FLAG_ALWAYS_ON;
+		}
+		err = pm_genpd_init(&pd->genpd, NULL, !e->always_on);
+		if (err) {
+			dev_err(dev, "failed to init %s: %d\n", e->name, err);
+			goto err_remove;
+		}
 		pmb->genpd_onecell_data.domains[e->id] = &pd->genpd;
 	}
 
 	err = of_genpd_add_provider_onecell(dev->of_node, &pmb->genpd_onecell_data);
 	if (err) {
 		dev_err(dev, "failed to add genpd provider: %d\n", err);
-		return err;
+		goto err_remove;
 	}
 
 	return 0;
+
+err_remove:
+	for (e = pmb->data->domains; e->name; e++)
+		if (pmb->genpd_onecell_data.domains[e->id])
+			pm_genpd_remove(pmb->genpd_onecell_data.domains[e->id]);
+
+	return err;
 }
 
 static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
@@ -365,6 +519,14 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ },
 };
 
+static const struct bcm_pmb_pd_data bcm_pmb_bcm47622_domains[] = {
+	{ .name = "wlan0", .id = BCM_PMB_WLAN0, .bus = 0, .device = 5, .num_devices = 3,
+	  .always_on = true, },
+	{ .name = "wlan1", .id = BCM_PMB_WLAN1, .bus = 0, .device = 8, .num_devices = 3,
+	  .always_on = true, },
+	{ },
+};
+
 static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
@@ -379,6 +541,15 @@ static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
 	.sr_control = BPCM_SR_CONTROL,
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm47622_data = {
+	.domains = bcm_pmb_bcm47622_domains,
+	.read = bcm_pmb_pmc3_read,
+	.write = bcm_pmb_pmc3_write,
+	.zone0 = BPCM_PMC3_ZONE0,
+	.zone_size = BPCM_PMC3_ZONE_SIZE,
+	.sr_control = BPCM_PMC3_SR_CONTROL,
+};
+
 static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 	.domains = bcm_pmb_bcm63138_domains,
 	.read = bcm_pmb_legacy_read,
@@ -390,6 +561,7 @@ static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm_pmb_bcm47622_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
 	{ },
 };
-- 
2.56.1

