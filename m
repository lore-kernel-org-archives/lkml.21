Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028483;
	b=HWhf3uYeF05mZDUvQErXjJgv9DB+ROr1Hh87OXQP5Kq/aJ7aWZ/1f8KETioOtoAfE9OD
	 eb/IL6bMgzgb8P9AoknQW48e3jhcDkS0T2AzDX21TDA6wPl2wGpI+swEhOpaBYgNF/EXt
	 EJp91rv1E/4Xm2SNbidiEzBUj5LmuxtyBc5REsC1PbwSMKk/ncl0yl+qqO8i0B6cmGvad
	 QPXGi5uxtgfr9ExAW3PaOIlPOiE7mgS3bS5RbR2VFZfHQnDyetWEJR3h3thAI6msPeRO/
	 w32Ay1u2ufr8hEalAntLYPIoMKqB5YiZTUGqLJpT3+jFcO3LkDFDghNYM8LTcA8496Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
	b=LGRBsR92H/Pz1QUG4UjKwqR5gclgWC3orZy89qnzdNY/YKWFe+llXP5TNiIJS1LegBWh
	 qtr+OuMVgxcKliBdIiXWz4nd3Oq0cjTZwR632sHuTu3okUSnWFOMdPw+vVvArnMvDnaOt
	 VpI8pLiEavGNTLsgsywfrhkWusEPw5zDb9eC8XoIt+7ba6KxIkAhFZjPKR9nfHn2v3yFt
	 q6inpKf9OK3xkQSAzs9G0Wi68PUkb66P+D97SjuI6Q1xGyBGyzM3/yrLhwy6RGu4sdPtU
	 QsZHLT1ktBQxvDYUOyroQ6Z+hx4p5/efa+yip3WPMMESc6g3xPaE5pB8puJTjKdu3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=opEZASCg;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E015606A6A1
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E015606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=opEZASCg
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c598e30a5a8so269269066b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028482; x=1798633282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=opEZASCgqtQkxwQH43GUa5Xri+UgXzS8dBNnyiO1eGvIvgY//p/2gEkrz8q0a7qGyB
         f2ak5Atm0JoLm8VoQATDBiF5Wy/fk0gSKIv9E9zSyJpWOU7Yzn/jIVZBMPxWp3kIY6f6
         UfZWqboK3OknR58IT+wteRR/yqiSV7XalzC1o635sgENsEVNwMNgwG9j+q6Fclr1jF8E
         vCEtiMSgtCjslnj12/B8wIlyUT8gMppozxBTJLSaxamHyo+KKHDkKsIaYd34x8lSaFUh
         mhq98aCYH3m04aMlR/IPH/TjuU7iXGp4py64UJp5Q27deCIvcG0t9aDBO8xr8O+7+B/A
         ojwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028482; x=1798633282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNWWWwy4sl9EHYsC+W/kJ9B1HFX+IP0mmJ8TTaXmPbM=;
        b=zkWghlk36f/SGhBdpHWtnoDDIagJVaev5pDvF3IjuCgdVShG4qpRgxH3AOOdzINGMj
         fDvTOsW9HADSkKJDbyROuHcVeKsLZHQ35OvKRddNAfLW6/9d1Oy0P9DCyDwouEI6L7R8
         E4TeW1YJxguDrTwHN+pBVZYwU4y59Fl/LGrbr5K/p1Z3UZmnGTLZxYqKYqxyzBz0MbO9
         0FHHFest5MOAMV51ppBGoqhDYFFXOZLsfp81WZKq2WlE4P7ysKdezMNXClI4rQ6BcZpa
         mkP70mq7Z73kOEDDa7j7qz+BF8HJCOamQTkvl4v4iJ84HRHijJAiHtmcCKVqegtsL8TI
         4TbQ==
X-Forwarded-Encrypted: i=1; AL+hErE5wg6d5EbbHu/Sxh3ZQJcki/FR+m9By4fmUL8pOSdo8K/XZemfSiCYmLDcuBFOAp8w1XoPt4ub2km5toA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWstSkULpgiAH0L5fAXYMUmEv9cJHypV+VVJ150UEqqdK/Smnq
	q6x7fB/O3NzBs3AjpkUt09oCIPGGLwJxj9I1Oxjtx9bZb0bvvSEX63ZorjrRP4DaWQ==
X-Gm-Gg: AZFdTZegF3DBOhGL3L22V0m5oRaZWcsYtM/fx7UvJk9fk3VzO5Vb/hAInJsf6h7+cri
	nwmqjYSA/4RQbrpdxlvIu1bAmn8u5UD/Qa5WyB3rZ6EPykGKj4xlrZKaiQhcNpLHGvZNJ76YgMf
	CNlnnnNLEyHF3PYyAHnnA3Cmstkty17T/NqQ9w6KXO/LxhkYFF7wNjdkB90XScnEVo2Aj+67SC8
	MQjpF4YLFXsW2PzY/ADKmiuSJIKUG2DbWH7eaO2TxBAOhnEmKHXM90yRFaa0ZQP/ci8OwhCqvmj
	NVGiw4S0Yg9PfPCOhSyYiDbFk0tsUen75tnYfQNv6ufiBYLVfj37ErWNrRXHYJdMCKbgN72krbq
	8I0xmqpcDVA2/PoGjsDLe8s38E4NaCtOIu/PDd+TIQOzl6jQwjG54Osbv3yXKr5CrGMLIJpCBDt
	ipq+PcELYJoSsL+uzixVO5z4WzVO1B/VuHIzm5LRHoLN+myuk6GXM4DsYnkKZPNpWZOSZyl4RHq
	/oF00Rt6rXniK/qu1zk0pEjyg4X5xxrd93AAowoVsCGErqsya37XceFztygRqpVs6mXSEHCB8Dr
	ffR6qGYcUims0CkcX3n3CH9GbPimyvWJ5Od9hzxYcuhk7eNdPyl7veTrjex59f8sOKskY9kfiN9
	LGtvWERP5uQm7wDs6hvoeQAHdcXRHIuX4pVHTw14D+dGlVINMSrUd34+io1XSVFRrXUHt9VMOJn
	l8nAMkZjWPBjbszYmWCvL0GXvoXoNr7bgdUxrbxBFwqR3/m5L1CsJFfIeQ691GQnn/oL67iEYxh
	MNKhyj6fqRI+Ogu2ATuJay+UzeioqGooh8PwRxuMbBS/kE5DpIgnh+DEFHFeUDpL2lFJcUt6Kpz
	DNTbxlITY0T7G6ECc5yQ6DeCj9/yyKqu+yLIucvGwx2AGqNjBz0nszg=
X-Received: by 2002:a17:907:608d:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c59ea80edadmr329916766b.27.1798028481996;
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 4/7] wifi: ath12k: register the cooling devices without hwmon
Date: Wed, 23 Dec 2026 13:21:12 +0100
Message-ID: <9eb6225b9d454362d9b267fb2313f02ebf50e568.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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

ath12k_thermal_register() returns before it does anything when the hwmon
core is not reachable, for example with a built-in ath12k and hwmon as a
module. The function also registers the cooling devices, which do not need
hwmon. Without them the thermal framework cannot throttle the radios.

Skip only the hwmon sensors.

Fixes: e12d2d3983ac ("wifi: ath12k: add thermal cooling device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/thermal.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac15..55799afbc0769 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -229,6 +229,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 		goto unregister_cdev;
 	}
 
+	if (!IS_REACHABLE(CONFIG_HWMON))
+		return 0;
+
 	ar->thermal.hwmon_dev =
 		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
 						  "ath12k_hwmon", ar,
@@ -260,8 +263,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 	if (!ar)
 		return;
 
-	hwmon_device_unregister(ar->thermal.hwmon_dev);
-	ar->thermal.hwmon_dev = NULL;
+	if (IS_REACHABLE(CONFIG_HWMON)) {
+		hwmon_device_unregister(ar->thermal.hwmon_dev);
+		ar->thermal.hwmon_dev = NULL;
+	}
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
@@ -275,9 +280,6 @@ int ath12k_thermal_register(struct ath12k_base *ab)
 {
 	int i, ret;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return 0;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		ret = ath12k_thermal_setup_radio(ab, i);
 		if (ret)
@@ -296,9 +298,6 @@ void ath12k_thermal_unregister(struct ath12k_base *ab)
 {
 	int i;
 
-	if (!IS_REACHABLE(CONFIG_HWMON))
-		return;
-
 	for (i = 0; i < ab->num_radios; i++)
 		ath12k_thermal_cleanup_radio(ab, i);
 }
-- 
2.53.0

