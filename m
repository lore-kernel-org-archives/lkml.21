Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261788;
	b=Gd357Y3vl7NDHVE+FGl2FobgTZZuxdcUGIuBZpXvbe8bQXHyRh2rxjv8TKvb74MdW3NI
	 UL8PMuMBQ2HHZnWwCb0ha9Ez+/il6zz/IRlU3/nMyQeCloTb2T9tRdldG2ikaWRY3U7ZJ
	 dBaLwV+tR6E88iBYlhzwBOJyiUt5/HIGNrnGXHe1Z3YMmpA1kl/PWFEfVJ7QtWVp8/omU
	 GbwQbDa1afUqLAqKLpt2ejM9PVu8zmX0K1Ry6jyZL102u8V/TAC6SETQzIeo7RleFP7Ur
	 xTUBb5+xSeS8h22lgBorvPdbHdELEXDJY1ppI++eareO/PETjw5wkgSXxMcxTwJNuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TGJyvpjR1fXhF+nSqzswQt9hl36UbQnPh2W6yOHAzEA=;
	b=McT1uAciIWlSouQ0V6BBmYZpFKUejDQoe/P2tJUnvHt3fcrp736WFWSFoC5fl74Oz5ht
	 aSG2EBzxTKohVY/leKaWv9OJtabdmfGR/EoLsK5R1RlaU8bR7h4J2x1EYk5r5COT/voKM
	 lEfijW4MjBKwYC11Be/0fIMRaaijaI4d13EpSZkQsVZStxSC4N/D4RIS0Z+lVh63o7ekP
	 PK4KzbTv9eI0QK4Ocf4Bva/iSRp1YupDRqfNIiJ5MwJ7afal/Cs/Zm4T/MnIszVeXuAoK
	 d7c/kHiOjuHlc71OCUJAFqAHC7H6it0tErgew3iQt4UVR8zJT8FpJVmayxlul0nvPxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvLQKCC7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95679606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95679606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvLQKCC7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so8576604eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261788; x=1797866588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGJyvpjR1fXhF+nSqzswQt9hl36UbQnPh2W6yOHAzEA=;
        b=RvLQKCC7d1HNXlzowOYaDw2o0pMUI7ZxU/jHidNszgF1K8nuIPusIVsWJRZCU4Aj7m
         e84waAQCfuYmDW/TedP9qAFVSgV6BsTmoXuYrz5Hrawt3RZVbVBzc51d1Mczub3E4sep
         +c3Fj5jPhfDVqKFFmY/EcS+SRrelVTDywKhdKBV89pm7KWf+bai9G5OFX/vSYqh0g7CW
         wRQdkWUCDLIL9z2fSctTYHGZ6VoxepLF0UyR2tC0+RjM4vFCIfUtaT8plpYlgUPKzSI1
         lcLQtAtCx2P3ZcNsMN0dgK3UEcsnZbb+JYIghAdMmNKRWuRTBoGVEZlLBZwkuSPEN0sK
         GtyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261788; x=1797866588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGJyvpjR1fXhF+nSqzswQt9hl36UbQnPh2W6yOHAzEA=;
        b=c6XbzeP0oA+eK0QUiPXeDOwZeMPAOpNWDyE4ifa9hYf+jAzTJPNvpKrKKaSXhNJ35a
         +gsgKC6q1Jl96TKzVJg6eIl9ty7C0OAccZGHlA2n1BZrdz5phHRA5eYFv1TqIKciKSFE
         zPK2WI4G+pI7WgZ90nNOcH38OhKZ8kvrNBLaeYnfcUYWFGs9dZKtvdL/oeoYR6ORUm6r
         ItA074MBi6hK1LPhPb5hDhwbZj6R3qhW+Qtz1I06e9l3ToyMft97aUUWTxH8cDl2hs4j
         dG8lKODLj9uZMXhpQK9EICXhMxdaIlCzni3BzvqdB5A6XHeUd/cBEC2r63lbF11U4fYc
         xcaQ==
X-Gm-Message-State: AB4q+uFXBIy43pT6UYjRmeNyhQDSH63GXE9IJhfBt1bMZe8WlezHv6Vg
	L4XW9rxB5tpLw5O07J7vfPjwlnHaAKyYu+gdTIE8T5aF1oWTU3q8/Ilo
X-Gm-Gg: AZFdTZeCs2RTamXWqAE1ED7sB7Zj9miXNsmVJShHu7itUiiwvUvw2Wtyih8zvwi8t2d
	s9xMWV1TFcx6OSZmGGY2kwxt/wHNY2j4zwoMMfnz6jzTbV+ffKJHGfae1dOtwE03PGKOl5kvu8I
	rdhtZV6T15g7NWyNEjp+y266SPSyOGWUUA7s4taPuVVc0GD3P416UEoy+Z+0vPmKn4Ecvc3Fmrq
	6dh3SmgPMQ+Gu60YH3+n6bzoU6r+1WutNETEZQKz4RmRWHWADiaUqKnPWhkbl/5CZri3dALbP7O
	4sL5Aj7CABQHVZmouysD28DyfMleY/qjHZREz3j3zumiM/4Lul+xeNYot6CDRTOQK/UWfTJUF6G
	V5AaBNs5iWxpVt3KczCxo7uGgP9h/n8wdMoqc8boOHK8zLUWLj6Glqjnk1oOSTtsJtioK/Pt6dB
	SorbD2fpZSKzwJyLGWRgDTqOZ0UzQDKw30Hl2YEWPTRQfwqOElXVcU1TspM6Ypu1Hdi/NpA02BW
	aOx/OnHT+u1tuwFZZKWlXWRI1GI9Da+4YJS2P98WtjBRx733I4XU7FFDjx8cbhoklS3+q6J7TjM
	m9Z7TUTpFtFs2gtQl8veK5XmHFB4ZNYweLibh6Z9Z4498bZT7yZVDQ==
X-Received: by 2002:a05:7300:7304:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389fc983d47mr8192257eec.36.1797261787478;
        Mon, 14 Dec 2026 07:23:07 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:23:07 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v6 3/4] platform/x86: hp-wmi: fix boot initialization order for Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:49 +0530
Message-ID: <20261214152050.31388-4-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261214152050.31388-1-nonameblank007@gmail.com>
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

On Victus 15-fb0xxx (8A3D) hp_wmi_hwmon_init() runs before
thermal_profile_setup() while active_platform_profile is still 0 when
PWM__MODE_AUTO runs on load, It writes 0x03 (PLATFORM_PROFILE_LOW_POWER)
to 0x95 EC offset before thermal_profile_setup() read back causing to
boot as low-power mode.

- fix this regression by reordering thermal_profile_setup() to start
  before hp_wmi_hwmon_init()

commit expects zero regression to other boards.

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 84d9f76139d8..cf39cd99138b 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2852,6 +2852,8 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 			hp_wmi_rfkill2_setup(device);
 	}
 
+	thermal_profile_setup(device);
+
 	err = hp_wmi_hwmon_init();
 
 	if (err < 0)
@@ -2861,8 +2863,6 @@ static int __init hp_wmi_bios_setup(struct platform_device *device)
 	if (err)
 		return err;
 
-	thermal_profile_setup(device);
-
 	return 0;
 }
 
-- 
2.56.1

