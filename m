Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097774;
	b=WwnbjvtpbN5m0wveFCvLDkXF0jp0FUZKzsynJF4BfyNliHLFYfLv9TroBEd4MyqmzbUd
	 +1JeJaRRNJPi/B3BAb9+Py5A+daqBuUKJan2LJgaQkN5kWbevbaExZu1fC1Qif5/FiaHQ
	 qfPMSBi3fa5OJf+Bd1l2PM6P0Kd2pKZKEI2Bi4Q1r9GMCqbw2xOgInXpp13qLXMk6Jw20
	 lm8ccTJwh9Rhe7On6A7uFS3HHXUMG7BWW4OBjJiHFRWg66wps2WFMiMSXg8So28JLRIlD
	 +ilJfyU1EGDR6UmhQ3EgFaPZTT8dQdCv9z8UVUdpSMwoap9Def+7n/d4V9CU1OJY8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YoDYmNLvs0v/3P9eXa4uxNzZOxDwtSv9HloxCfqSWkw=;
	b=LnD/zR91cJKNEBQZ6UjNOTVyuohW2NsigGPPho4Njx7mqQIrxtd7ImaP4SwqNwtFpRgv
	 UkzFWpOh1Yxn/YYJ/eq6flpOAbQv/+AT/HFDW7Q+uYb9yasEbHGnjt5hIVrW2Xz7cwj93
	 N0d3NFouhY3ZKTuqzB1aH6g9ccyG+icjAHPc9Go4GF7CDgaFIsAIbAepv3SS6LhKZQEYu
	 Z0Ymf5PW1q3nMdOJ/XWmH8g49N1fhSC125HFVaEZsoIoogKxCwopxnV24BMH4vvLdto/t
	 MXqkbt32WNPecHFcOf4hEzDhFmD1UpirTRin5k8hGDCIUZ1qHNHabbWSlmCqFyWKu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kxw1f/sW";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409BF606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409BF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxw1f/sW
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so4502005eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097773; x=1797702573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YoDYmNLvs0v/3P9eXa4uxNzZOxDwtSv9HloxCfqSWkw=;
        b=kxw1f/sWdOxdA4dYmfE1c1fxRpCiARja77h6WbWvCLk2BMvUVaWBNMAKPfxAOW/lmo
         zXEup12eBdIiOsI8F6hweNoMSZAkIhURo0ZmnmtQp4DsrukkKLNC42aOvRMWKNBJOSDQ
         2gWLqREvWPiaPPmcrybouhJu/PrM8hFGx+KBRo9yTZwRHXeQO7bbjUmE5RczG3QlfXzP
         OiI2hfLabxX+6gZ0g9lSSq2YAMvdRUCzuyxITFJBU9IeLRUiiX+95GdDfJNZrKdu249I
         qOtzOd6CVfLtLiugOg73PWKGb0Lg2CZT7fb0WRi8v6HhUaqcHE5gpOF4p7Ah8t+K5F0L
         XMog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097773; x=1797702573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YoDYmNLvs0v/3P9eXa4uxNzZOxDwtSv9HloxCfqSWkw=;
        b=KtG0phcTPYsh4yA5Xhk5ATLb0B+WhmAeq6rD1VWM0hrE3LPD02daN8H1Y5LnO/YsXJ
         W2B9KmtF2jLziUiv7qBIyfJcx/B9cR1bjj3BGees5aETDSDgTqHxgI91NXytckN1wNpq
         TQzC2a369XEAReYhF9FiTqIx2N5uKnFCtozd874fkDZT1/GrIGWWJVCXUxrIVJOhKAnQ
         4f+PIwi+5zy8NgFxP5GUErUZublX8Mib1AUqtIE9vw08PkE+Cudt8+awop/BZlA21vl2
         7/qMz/gXgfSDtV47UGNaWkggyt/5c2wmimI3T2m11XQ8A+7IWBTzPFDI2gLXIcG9sJHJ
         +kBA==
X-Gm-Message-State: AB4q+uEIFOKxCa361Guem6X+u5X3wRMeLTIz4g6POH5+1F2+ri0DvZkX
	U+KGi4uZ1x/soOv9HMHHrslq7kls4qYnjJoqmUH7RxVN0icqoVJHVj7F
X-Gm-Gg: AZFdTZeoozs+JoYMgHryOXtSd3ImmUTtR64aNBIjJFuk1CPp5uwWpLlWf+zTuYuX+4a
	0OLGZ3kS7Bj84sGKNi/AFJi5ypXmAnbudQZgH7VH+10RpLxDg9yoC4WjRlbQng19hPmQTAzvlEO
	T+ApJvtNippv+yDrlJz2jQUY1twrUFIwTgGzM2YrGOe1gONYhXO3TdpNEU5JcXBX+FxsoHgAY/N
	qQTOdQpRZWOqC1u22s+0wAhiOzNorC9hPudjISxXa+kmCxywIOO8ax12s2fBnL2kFZDjWgMpbqy
	szfNdxc8Pt1lAqgmMyBfRbDueBajMuQCfD4UyS8N1IolDIO2Ak+9LKjKnOtj6qcAoM5BkORFmvp
	0Pk5Eiy31svmw9/3rroDjhTVB5hmhFA5330W2f0MB8yaXfw8HpMbIWE/+etOtHQHIWEuYVNhhdK
	3LFLUFnK2nc48cJ92yJADutgQKBDtA1y0sD0BViXV+pnl0/da1/BeWdTL5H0Vd0AUWAGEzhC26L
	Rcw1BBSHAZnsJG69g7YP6DC5eH9nIVAOrVCb4cZilwuSYtJbp//5wrzZ9v3enTSFrj9nlc6TlT+
	WRde+RSMLMiIr/RkMePH0o1ckAhJEowina79KtWzXYkpe1RgQwAt
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id 5a478bee46e88-389fc7ffa3cmr1465125eec.2.1797097773413;
        Sat, 12 Dec 2026 09:49:33 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:32 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v5 4/4] platform/x86: hp-wmi: handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:03 +0530
Message-ID: <20261212174803.19785-5-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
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

Victus 15-fb00xxx (8A3D) model when put in s2idle state, It dosn't
handle restoration of pre-suspend active platform profile readback on
resume.

The EC offset: 0x95 reads back 0x00 (balanced) while platform_profile
reports pre-suspended state, e.g., 0x01 (performance)

This breaks platform_profile to unregister by -ENVAL via
platform_profile_victus_s_get_ec() being called by thermal_profile() in
state of 0x00 readback of EC offset 0x95 when GPU CTGP/PPAB values are
mismatched for pre-suspended profile.

Fix this by flag in thermal_profile_params, set true for affected board
params (victus_s_ec_thermal_params) and in hp_wmi_resume_handler() call
helper with !IS_ERR_OR_NULL(platform_profile_device) for safer check to
not run on error or stale value by thermal_profile_setup() failing early
and leaves active_platform_profile uninitialized and reactivate profile
via platform_profile_victus_s_set_ec().

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 73da6a1a37c2..7777e9ddbb7e 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -116,6 +116,7 @@ struct thermal_profile_params {
 	u8 balanced;
 	u8 low_power;
 	u8 ec_tp_offset;
+	bool restore_on_resume;
 };
 
 static const struct thermal_profile_params victus_s_thermal_params = {
@@ -130,6 +131,7 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
 	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
 	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
+	.restore_on_resume = true,
 };
 
 static const struct thermal_profile_params omen_v1_thermal_params = {
@@ -212,6 +214,13 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
+static bool hp_wmi_thermal_profile_restore_on_resume(void)
+{
+	const struct thermal_profile_params *params = hp_wmi_thermal_profile();
+
+	return params && params->restore_on_resume;
+}
+
 /* DMI board names of devices that should use the omen specific path for
  * thermal profiles.
  * This was obtained by taking a look in the windows omen command center
@@ -2923,6 +2932,16 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_sw_state(HPWMI_WWAN),
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
+	if (!IS_ERR_OR_NULL(platform_profile_device) &&
+	    hp_wmi_thermal_profile_restore_on_resume()) {
+		int err;
+
+		guard(mutex)(&active_platform_profile_lock);
+		err = platform_profile_victus_s_set_ec(active_platform_profile);
+		if (err < 0)
+			dev_warn(device, "Failed to restore platform profile (%d)\n", err);
+	}
+
 	return 0;
 }
 
-- 
2.56.1

