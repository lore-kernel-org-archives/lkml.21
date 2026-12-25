Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202166;
	b=QtD3BG2d3Nj3/KigNAt68efoAd1f3Nv8O3eZOMGpp4aForwQTgRwiqJeUPB8FhLHZ1Aw
	 yEJOwEwc8fbDK4zcdE4PjtKbpOlaIg8xRw4PTn89POm8dYaF4hz/CqccPdlepKbkUf+xZ
	 WeSL5BDlfSgLc0oOgD3RzygBSepz8tfXPjF6r1MZo0zNiqFZfUMstbk4KF777P4bxFBAC
	 ryyaYDC7BGJ6VrPca9b8Sn+RWMWzjpqDck4Tgm74i43A49BF+oE90WOjko8U1Ii0IsTU4
	 gv3b8kxD29+phjPreapAcllp3kKu18RnDwC06D2kbgxqwDID1OSLT6mH5SSUP+MZMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
	b=q0ODuiA4/tStB38Um/1MFpdoLNumY6e6nCNxQDV/WWQrsPF6n46fHRdSlJhBlIQKwHbz
	 G70dwaB9EfgFIY35cwmkg4ZZj3iZLfJCAJMpgtVi1kWnuh9Yxa9orH7xn7NlVbLp5Rfsy
	 NXvU5Denf6jVqA7s9+8KPS3aHTX8h2gKO/TgiY1bVKr34iZsDJvDsQa+NtdLrhF2M8NFy
	 1Oe9sqGiKmnaBFhjyNWOv8Y/auhakh2ZqBiTg3IAdonZHNh9c6fz8uELtfxNyBUjCMybj
	 3/mh8GpvXeiH+AQ7URfdtBB+fXhCRCIc9YraYc5FJee0hQnA1bPdkR6Sodu/dm9OQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlkZ04OO;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1FA606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlkZ04OO
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7a7d28898so15032945ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798202166; x=1798806966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
        b=zlkZ04OO/uzvvYwklDYSmZmbRQkBFXqvtrd/HtV9c15fHd4LSXXcgpAHSjA4V21rtn
         9IIERG5HAwQjjkYvdWuftSyr+mgWI4kEnNrw4FJhvrpUQhvSiohWU34ohI8CJ5hFxPTW
         wJ4ay0GQqkv9shRt+0ROM1ofPCkkoqjbYHFJVE4aoOsC0q0nZZbAbHs4H30dFrbAm8b2
         fyJMCnU1PzLS3IITkwOGUeaoDiINu9K1feGXsAn7eC2VALGbV1v8C9gWAV5nYR8flj6+
         lkKETeBeDTEmfQh8bbxmhhn9l11pjiVel8SpKta3N3IJ/j23om+No0ztF+zp8ALLVfOc
         sWzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798202166; x=1798806966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqLODSu5A8PSgyazdYkvKV+LXav3EvTQZ/8ApZJqTBQ=;
        b=Ur9cxooA3rQv8/T5S/TfUuwL8+8zQM7qKLOQ+NjQQs82+MuVtIo2shcqR2/2TK5bT1
         GohB3jqa2R3/Ed0nXGIa/Ck1+jsjFb/xW+a1OsBOcJZVlg1ZQ0erZGfuAcCpi8d/dfzD
         dSPowyNIQ8HQok1UpnXw6EkHIehky59+I8DGTIZ+T1EFLYMEwPOL8Chr1u0Kk5/3NVPZ
         T6LX4igA3cAp3HKZJIPqVFGllpg/OVP94pGA35dmhJ+PZmLpaZKvxiA6ypAVIGS9tvIH
         h3484yMt3AD+0LqdgbZ9RpUPg0kuDJvnGTlJhDvchbha0gIUqHM8LWvGuNQyehX/s2HI
         zGeg==
X-Forwarded-Encrypted: i=1; AL+hErEXo7tJQvfbPv7LJr8JSSe/CJ4l0V/A2BLOm05SbYRKXTDFGKNOu6VRVTy+wDRuqzv/+sGSgxMRfocnuZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEc+U71v4GuVBd2epDdeHojVH/g+Am4rC4VV+K11WXzwC53BZHO
	1krNEx6ekO89ATNp3yn9UQnyjZNfvRsqcowm3pj+aqTZXXvf1yxMvmlz
X-Gm-Gg: AZFdTZfcgS1oCVg2iTRV2CGGSHlNnh2wyBhzhzngt1ArEumIhDKxCz9lSrxMYSzk4tR
	AYltSYBhcYBPh1M0OzodMausuW9T1GR94FhgstYrVNKQoeJCJMbaOoyWJl/lJrbAWULxKhpUg9x
	OX0FPwr4n1YiQCp8Al5jLVcsU59+JK1FSQFYBi3PWvj4fFeVhagQSG2Y90GPcfrDj6GSSeVmFxh
	FhqZ5Sq5MHOd0K3N2Xbks5WPQ8qOndcvqaYRFgVh1twExAdmMgPW6k6BAHqVdLvHjZwH03/YvcL
	RG9PP9k4KYIvGUqyXsWkUjmQC+e4k8etbEfbZKFbP5jrKF/w5COYT3zjvAoWGzSmVFuY0XryP19
	xakYxIKScBb8+D8yyZ/Wt0xPpwkB6tuWmeQn/vQCdxFmiySFH0m5orUtMIR4Y1MZyY6Pna1g8zb
	He9jdh3fqnKhYX3rRZ5cTH7xsjvXROztXozDOWxgLdwNRo6qLbpWboUI0D3SUFk0S27yMJ+mj4c
	40eiyNrG4s4VDud+UD1LO6FdhitxCrUAKyXrLYT4xAkH05dxmo71ygp1YuU/yohTwL1/vLOEwzi
	owHGegQi6uGO7XNdMek52ozpjZbeh4Rw5qX5evLgvVbJwg==
X-Received: by 2002:a17:90b:1d03:b0:3bb:f120:3e1d with SMTP id 98e67ed59e1d1-3bbf1204e15mr6228657a91.15.1798202165588;
        Fri, 25 Dec 2026 04:36:05 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4650b67c3sm2192095a12.3.2026.12.25.04.36.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:36:05 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/tegra-bpmp: cancel update work on remove
Date: Fri, 25 Dec 2026 19:35:58 +0700
Message-Id: <20261225123558.944660-1-congnt264@gmail.com>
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

bpmp_mrq_thermal() schedules tz_device_update_work for each thermal
zone. tegra_bpmp_thermal_remove() frees the BPMP MRQ handler, but does
not cancel pending work items before devm unregisters the thermal zones
and frees the zone structures.

Cancel each zone's tz_device_update_work after tegra_bpmp_free_mrq().

Fixes: 7afebede62be ("thermal: Add Tegra BPMP thermal sensor driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/tegra/tegra-bpmp-thermal.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/thermal/tegra/tegra-bpmp-thermal.c b/drivers/thermal/tegra/tegra-bpmp-thermal.c
index 5ac1f63e163e..7893c0d059b6 100644
--- a/drivers/thermal/tegra/tegra-bpmp-thermal.c
+++ b/drivers/thermal/tegra/tegra-bpmp-thermal.c
@@ -303,8 +303,12 @@ static int tegra_bpmp_thermal_probe(struct platform_device *pdev)
 static void tegra_bpmp_thermal_remove(struct platform_device *pdev)
 {
 	struct tegra_bpmp_thermal *tegra = platform_get_drvdata(pdev);
+	unsigned int i;
 
 	tegra_bpmp_free_mrq(tegra->bpmp, MRQ_THERMAL, tegra);
+
+	for (i = 0; i < tegra->num_zones; i++)
+		cancel_work_sync(&tegra->zones[i]->tz_device_update_work);
 }
 
 static const struct of_device_id tegra_bpmp_thermal_of_match[] = {
-- 
2.25.1

