Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252617;
	b=VixZc03PeGF7mmDV6qls5hSc0sKvVphx2oQEFTI//FurP3vF2/mIgMXjSwqAco9i1kEP
	 pGAiLS7UkRu3Cr2lJvdVn+u4JbU6EC7N0UBEYQYlTLG4Fi+hJGdPYAH5BiseYGKlK2U82
	 DwFshnjrQnU0svW/VqtZcd0Ocjv3BYxtEMR3QvzinQhabA5PqPH351eYfUAcYrEKfP3/C
	 MeXYgnebRmyfBjuihRies7GztezLJArGS1SBO74vTjXrZTeQRQNchduh/UnWba5cvNu6q
	 87viUXNGYwInhuslvHOCLshMxEKdskyMIUvh22ogHktCDL2Er8UlKONfap6ZprsP4dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
	b=kRPKwqcfvdHkfCxtbCTy1d6W0fJXsoAPdBGD1MCwIxoUGSH8XaHHUBDzlj9TmvayfUW6
	 /dzWx7FK8QUuWTE5o5jKwcJBgytpr4aK4Wasl5NiIcZmFRiDcOdmJW5eDei6wQMY73bkv
	 DG/+8OCHO50gesVsRXls/V6GTp37sg/Pvz+YetpfmdIhnssMBkLE6FKE3ZPUJ9yFF+8zh
	 H2MoLBSdz45oiqk5BENgBWsTe1bLb5Li3EukYee0lvApOOIpW7JqxqTRk/YHDVsIpAFK+
	 G7P4uXANcoZrdmuKx3T9QgVjPEmMCQLD9S+sYL71w9xc96f/PmD2/dFyzYvySTq8uLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mErs/IHi";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4AB606A6B9
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4AB606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mErs/IHi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so13022968f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252615; x=1796857415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=mErs/IHixZZHMeEDEQuKXj9u3nSB/lMf5V/Py8MZibV51DZdHv/x5KbM28rtiAB7m7
         R2STcmcD7lXPWsdi9RfvL3P1SRRQz3xIMdqEOF0vxcGfD1/klG7CYg3TPVzlhhHPceYL
         tznC+F2tcW438XLNhnljomQbAWOFQitTyrgVUdOc8wzmbPnCTvlMfaCivcaIWn50LfGX
         8bE3EoFahRhg6dwb7izq6L91J49Z8u0xwnvT3lvQU9F00TWTKGL6KBS37nmH85ENNQAK
         UScZQx/zF/rF/ipBl+XkjGn2kdNvjZ2IALoiVAhCBSR1vzZ/rS2uchTVWDpZBJ/BXHe0
         0g9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252615; x=1796857415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=swNs6otD7nt/cB8LTo57Hmf6AAxNIWoC+acYbg0jNgJTGSkml8CMegtGcPpufkjSdc
         mNjhQ72MTqXgH7yijtsg/lHZMBCZRo6uYvS4R6SToqg3rznB4WCKLaKyXOqjlCEdeIo5
         RBDb7LptBVwLkwsU34CSgaFfR5sx25DRTVzj+2iScx9mhtmpBBqe4qqmbxoDcSDgxSCS
         kVmo6VGlt7fxibdcCi0GG3fi33ddri3+1g5/2iZExcPSpFUuRLjGw4hLGK8qftOisF7a
         i3mpQcxn2UWxwqVXCVOd5BY5/n7AfNy34iV1xm2zuaNZRUjrX/O0dg70prD5ZN2nSG0Y
         E39g==
X-Forwarded-Encrypted: i=1; AL+hErH5QykgoTi1aKGNYDhVI6nioSSnuJZGDU8DmWkU2h83FmtJD7VTmdcVp26CTUNK9r5ObyZt4QyS+u9z2kM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gmCIT7Vyu/qKxdw+cqWaMOj5eA1ZverOBiiP6SLCSjMqcZZmV
	Ul2agMk8xdWjHv4VZTFBfVp9zax1z2OkJSm727OdxxCcoPhsUqXHd+Io
X-Gm-Gg: AZFdTZduoxSYpt1lAQvZX8CSOf/2ksPZk/p3bLmn5Wh3yKtYjjT3V6sPuQY9ZgZbWxv
	2xL6rvIva1XV1AHMKUk/9DFOS4zaxYJ6yZNAwMp5tbH2bND+RzQvvYrGvZpErJEmlSAdpTuuIX/
	is99LrT2s34Hk9TCVh5vocqzMCEwNCwR820jRb6cZuxju1L1ClePB8VqfzPidSiLcFqpX8Ncyq0
	H+vGh7G8ITaYD3iey1CvS1tC9zYeRtE5u1o08hvIUcXY06PPqkC2OfPXDpL12c0vtLMaVSrkKBV
	eCp3FTPkrj4YBXW9v8pHrXp28m6bWzcPRM1hzZBFFxBBMr606UhaO99EKPAIiMfOKbPAKqiRips
	EaAkAYEyMDCCV5BpaJT5P5t1Fh6+mY53ennGTfIEowvL5jIm4vscZYZcjKV+RqXP+ldbH4ezmeK
	5cGBGKhIOWDcySR9xgaNd/vPmt2QGN3CmYaFEmRTmRuIi7ne7bxt09/nPPlt4eYSYnaTA7ne7aO
	U0dnt41XaECxnY2xM/gdiaKvOdR9NSvKYC6sJsZCYMHwB/vZoHJfXsNzv63gL1pJLR3kJXGMhF+
	UIhdyhb6/lAIXSwQArXgCvgtPP+KT+W6HUsfNRXz
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4abb514607bmr79409062f8f.57.1796252614936;
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 5/5] media: ccs: Apply rule-based manufacturer register blocks at stream start
Date: Thu,  3 Dec 2026 00:03:02 +0100
Message-ID: <6d953564d6a05776da4513e7fdbfdaf4132d06c9.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

The static data rule based blocks were parsed but never used. Before
streaming, write the base manufacturer register set again (undoing any
earlier rule) and then the manufacturer registers of each sensor and
module rule whose if-rules all match the current register values, e.g.
binning_mode, which is already written at that point. This lets one
static file carry settings that depend on the readout mode.

Tested on a Xiaomi Mi A2 (Sony IMX376) with a static file whose base set
is the 2x2 binned mode and whose rule on binning_mode 0 holds the full
resolution deltas: both 2592x1940 and 5184x3880 stream correctly from the
same file. Without the rule application full resolution output is corrupt.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index acea07d90..db98590c1 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -1620,6 +1620,72 @@ static int ccs_write_msr_regs(struct ccs_sensor *sensor)
 				   sensor->mdata.num_module_manufacturer_regs);
 }
 
+static int ccs_rule_matches(struct ccs_sensor *sensor,
+			    const struct ccs_rule *rule)
+{
+	for (unsigned int i = 0; i < rule->num_if_rules; i++) {
+		const struct ccs_if_rule *if_rule = &rule->if_rules[i];
+		u32 val;
+		int rval;
+
+		rval = ccs_read_addr_8only(sensor, CCI_REG8(if_rule->addr),
+					   &val);
+		if (rval)
+			return rval;
+
+		if ((val & if_rule->mask) != (if_rule->value & if_rule->mask))
+			return 0;
+	}
+
+	return 1;
+}
+
+static int ccs_apply_rule_list(struct ccs_sensor *sensor,
+			       const struct ccs_rule *rules, size_t num_rules)
+{
+	for (unsigned int i = 0; i < num_rules; i++) {
+		int rval = ccs_rule_matches(sensor, &rules[i]);
+
+		if (rval < 0)
+			return rval;
+		if (!rval)
+			continue;
+
+		rval = ccs_write_data_regs(sensor, rules[i].manufacturer_regs,
+					   rules[i].num_manufacturer_regs);
+		if (rval)
+			return rval;
+	}
+
+	return 0;
+}
+
+/*
+ * Apply the manufacturer-specific registers of the matching rule based
+ * blocks. The conditions refer to registers that are already set for this
+ * stream (e.g. binning_mode). The base set is written first, undoing what a
+ * previous stream's rules may have left in the sensor.
+ */
+static int ccs_apply_rules(struct ccs_sensor *sensor)
+{
+	int rval;
+
+	if (!sensor->sdata.num_sensor_rules && !sensor->mdata.num_module_rules)
+		return 0;
+
+	rval = ccs_write_msr_regs(sensor);
+	if (rval)
+		return rval;
+
+	rval = ccs_apply_rule_list(sensor, sensor->sdata.sensor_rules,
+				   sensor->sdata.num_sensor_rules);
+	if (rval)
+		return rval;
+
+	return ccs_apply_rule_list(sensor, sensor->mdata.module_rules,
+				   sensor->mdata.num_module_rules);
+}
+
 static int ccs_update_phy_ctrl(struct ccs_sensor *sensor)
 {
 	struct i2c_client *client = v4l2_get_subdevdata(&sensor->src->sd);
@@ -1993,6 +2059,12 @@ static int ccs_enable_streams(struct v4l2_subdev *subdev,
 			goto err_pm_put;
 	}
 
+	rval = ccs_apply_rules(sensor);
+	if (rval) {
+		dev_err(&client->dev, "applying rules failed (%d)\n", rval);
+		goto err_pm_put;
+	}
+
 	rval = ccs_call_quirk(sensor, pre_streamon);
 	if (rval) {
 		dev_err(&client->dev, "pre_streamon quirks failed\n");
-- 
2.56.1

