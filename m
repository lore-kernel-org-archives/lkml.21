Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934661;
	b=UaZuaNgfNOfDlaRg3U9t/78PKuAyjh3cavyZCqCF7aE6KBcFyw0qsybfvYSVYIEX4Jo8
	 vDM2gDmK78tuhxEUoQypX3jvVb6S+JJ+U+otAt4naptAO9JsV8OE8XLxMTi2f1y+mBpKs
	 7SjdDLOB39tX+ssuMv/XSsdOJjrRogZYCa+zBJwCdSWnXtWERBn8//NX9VlpXO4qnm5yl
	 +jr7j5agKN7eMix8uxzc4+LYWNesUtDHpw6QSPxG6mSxWBTjQdou9l+f7ms092S6j8W9V
	 yheduY4iaBvkERp8zvbP1//WXfDCRKV4WVjA39wqSe2q+dv5Xljz4ycizOrXAb+0agg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
	b=BZf+lhvRACJ9bi0g2j8XePAXcAGrEDimNiiBMwYNNExEzVfVq5xJue298WhHYpQGPKei
	 +0+9s8ByWIKzmtQTvNcucpJJQUT9hFjjxqJpFI/Suv9NvId/Xc4HUawqckOXkP2dI+HV1
	 PVJ7/PvYhW1cejPXhQlzoYG7qmyzR+CJPHNHl4coqpdZ5/vqVeo3jMJLZFazxTry/C3A9
	 darBeTJwGWvY2/po6m3+2hHQbMHuADbGMm1Au2TEwLX9XnLdzFCsTTBzSFq/VTNEWKAd1
	 2JkCG4PhrpupKuTJokmQsZeic5ydz/+QIbE968if8QmfhNBWGoSytmU0LH7UhS0lJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q9IFyWN;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E670606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E670606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q9IFyWN
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so5546864b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934660; x=1796539460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=0q9IFyWNuog46audeIJIVsGS/RrwuPKBEOH0j8XtArCcMN71VxBWvrAthpLKFUHEw2
         k9/ah2f28g9CcMQ87zDaoXJt+pfahLc8e1f14kq/tUeinkMFTX9bpH+OMXAQk611xLz1
         O7MAIN0VEyHYrboO4i/CMeVSInq60qutM5UezUe7DzpQlBw0viAPcNjjBC49e3clG07a
         Hm+N2KF41NWGU4+ySfMt33T6cqvUin+F9KltEbmb4bByPyMdVrk8BhkoDBUr/A70f+Xy
         3aVdQMg3dAN2Cx5t6ilO0a1LYtvA9kKKBINxaplFqkaXoy2rAYbmU54gJ26qjPrJLDqP
         WQrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934660; x=1796539460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=E0NP4woZkgKOSScS44pt90TeJjgYxv/v+M0KgAeFsZUoPR+ewWcFoKCiIQ5MSyUFdF
         9X0EZM4ju/DkkI+ScNBncGKHcWXkyjU/y+7AsVw7d2F8EQzERPX79tBT9XytjkZUoA7A
         dHamMDyIKrqcBg3nSZNl0zf8yek+7TVEo844DAmB1l6juOn/7BXkpw3IkZ5jgdLmaKSE
         RyFEGyikMpadYU0C41nZHxYxvYlwVaRgs5nMVp//LcB9g7LkSS+ifvwJ7mE9G/xZ9bqV
         Fx5+2o0ceZHZnOhm4xFDH60UaTXMSNGFKX4R8zCHrJmde8pJvo/SIv2MVtECKgYXT8NS
         sCVg==
X-Forwarded-Encrypted: i=1; AL+hErGyLHckQXNRHKkh8QkxbXW3cuq4zhq78GjfmRyucwLNKOUzAtM9CEho5FRZgdK9ofeYGotDG91V8exK9zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qLhCH+AmiRpk/S2MXV8GQ0NV1QykUDFsUTWTzU+uKzvwvqVXX
	Ae/ZkU49nB0kX+YwxUF/rXAOFXq3TiiyGPzX5KfYkA0McVyCuv8ofZt8uu0bJA==
X-Gm-Gg: AZFdTZcqcoyBRquLYc16R7dox/uIER/CyU2ZWvzzk/pPBV6nubtEPl4jcbgFgYcYimy
	S6qQXbLrOBtJCVLNmJb/wqoadurYEE8caP+TMhwpNFb3L5zoOgE2djU62SBrKQY3t/ERHzYnVco
	1ROVo2uCzIAGmsyoUx4pxicbVlqQrkK/YbT8H2D8qVliYQRhkeHjal5vc7NQFei1MwoZMhpkYtW
	IaVRqkOtU3MA6vFAc1+s7GbLqKoiQtxX19sG3OohTwIhLktyL8r5RT2WufsonzJmhTa2dbGFBcA
	X/x52QRAwX831k+qDgtlkcOAjpaq1Kp7I7GIdkDmiKJxXeOl9Kr8VDhwXxHLY4nkxF+FfwAj+jP
	DE9OvtgkTo8RUNwfLCAmlMuG7p+q4iSpQnHNR8bbffD9jrlOnLjEg6vxvgOVN9yc1efx2TdwwAc
	Zx+HjyPJl2lK2tTv7GSPmC15vEaL3SiMpUOfaA71WIwHkw/p4FS7iAn8Ma9N3zyKD75jbF9hO2t
	hEh1JzRDGQHmmlSxiXgaYdKOYxDkyraNT8xcA9QnmY32hQK2dGvL83iMjVoGMM+uKuvvcEy3aPV
	ZgCsv4JJeAM7eaRVTlxvDK+S/BhlWyUX7BxJgj1Fb2BP1cOWLn8k2Xb7kC2KZ9jHrc4v
X-Received: by 2002:a05:6a20:51a7:b0:40a:5639:4a6b with SMTP id adf61e73a8af0-40a56394b39mr8377012637.30.1795934660471;
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm6872747a12.20.2026.11.28.22.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx: drop the runtime PM reference on early error returns
Date: Sun, 29 Nov 2026 13:44:12 +0700
Message-Id: <20261129064412.2874472-1-congnt264@gmail.com>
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

imx_get_temp() returns -EAGAIN and imx_set_trip_temp() returns -EINVAL
after taking a runtime PM reference, without dropping it. The usage count
stays raised, so the device can no longer runtime suspend.

Drop the reference before returning on those paths.

Fixes: 4cf2ddf16e17 ("thermal/drivers/imx: Implement runtime PM support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx_thermal.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/imx_thermal.c b/drivers/thermal/imx_thermal.c
index 1a57aa9dc900..3529b4a4cce1 100644
--- a/drivers/thermal/imx_thermal.c
+++ b/drivers/thermal/imx_thermal.c
@@ -266,8 +266,10 @@ static int imx_get_temp(struct thermal_zone_device *tz, int *temp)
 
 	regmap_read(map, soc_data->temp_data, &val);
 
-	if ((val & soc_data->temp_valid_mask) == 0)
+	if ((val & soc_data->temp_valid_mask) == 0) {
+		pm_runtime_put(data->dev);
 		return -EAGAIN;
+	}
 
 	n_meas = (val & soc_data->temp_value_mask)
 		>> soc_data->temp_value_shift;
@@ -342,8 +344,10 @@ static int imx_set_trip_temp(struct thermal_zone_device *tz,
 		return ret;
 
 	/* do not allow passive to be set higher than critical */
-	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature)
+	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature) {
+		pm_runtime_put(data->dev);
 		return -EINVAL;
+	}
 
 	imx_set_alarm_temp(data, temp);
 	trips[IMX_TRIP_PASSIVE].temperature = temp;
-- 
2.25.1

