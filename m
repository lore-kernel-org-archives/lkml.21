Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815106;
	b=j2sLxjQjwREa5VxRW80NPk8deKNk/Q72v3zEFRFYXb0gRrrKkFyjFicoUmEQrKl2E1lH
	 9V7ehsK1r8Gth1Z64QmqiYtIzatUPPmxep9g5JlJHTB4Hi6qsZ0PmpCauJWpHjNKzdP9e
	 S3vxiBlOdY/FfDV0B0F3UVV4D/g6f+FXFo1UpUMvXRiN66Yesh7mJUrB/DualuFcrec5G
	 xqpo5/fAh1YaS5uX8vjwhu824UVC/RK203CAcRGJhIC2mwPTyBM1RaTyp3cIOtLu+UuZy
	 obG1DLRS+xzY9cTUVEMz4owrmHZmWWBFDUNL0GTYe0usvLE18jVKovgUOkpPG2Gqy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OWqVbcD/1IJrvnJQvtZ2MQhkFBj81ysYCuqlvWFM2ng=;
	b=LV9DU+0CygpgQdqUKsyRdKlP9+0mm1Xyfore5ynUpg8ErzsqKfU0URMt+mHE4xvEixkN
	 oP4xvSnQk7TxaZPhNRY3msbV1XjOF/2PCLntWbYxyRdckcn4Cv8RDFToPwbWK7L/FreYr
	 mnwOw0HnZH8k6C3yxQgLZhgP7/NAdf06ExQMV0kP6DXwRu1DGVbMwqgaGr57Mzu3nzgVT
	 9gZ/iWXumwJL9OuwLAGFMP5NuyxttYtqyM9m3LICpzVpitXzpTODRIfpJH8a3PoAo74Rh
	 KYMIgPGZZps8VlzhG51RDN1hvH/mBQLkGNUGgmvgrNeOWH5B60YX4JZPOjXW1drZZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8wbf0xN;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1454F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1454F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8wbf0xN
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b2382bf051so446653b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815105; x=1797419905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OWqVbcD/1IJrvnJQvtZ2MQhkFBj81ysYCuqlvWFM2ng=;
        b=I8wbf0xNdGKmIaV16RIv7cruC0FfQAQPgjYxJzW6Xtx9RF0fd0P2M/AY5s9wusyzKk
         kb1YaqPfS6RNvRXBdGp78v4ij4oWr8wDdBRYiyZ/2zPKV5/5/z2kt431uSapMpEo/PPH
         MmBSNt28PHTm0zKEKL9LBrv0wsUh0NdVm+T1ETfp2k5pg3YAYcFiCaz9DVk29clmdyR6
         hxKGfBRR7sdnxGoK+aJEo7d5Kleuo+qzBxfPZJHAKD8qzksmGJWkMBAymmQiPvkOFhFj
         5hS0EolGngEtqe2z3x1516TUTgTbcQ8UxwvsiWbkSMgNsgnGTaDX97EqsKs/s6xhMhSS
         txoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815105; x=1797419905;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OWqVbcD/1IJrvnJQvtZ2MQhkFBj81ysYCuqlvWFM2ng=;
        b=B/2js7159mFG4UjcG7vEosoiH4ByWuTPd0K84PntW02CUYYyixrOhZQDBxJZdiI/Ft
         P676TyEEbREpaSmYeAqhuk5K3I3pNvMOJ8os2armY/NZSJLyriYfW3KP/3xbQPNMRzOD
         7dIcdSTjoWmfARMSgRRVmw+E/DdlsOoQbSFN0Cvw9Z8W619Bsv+kljHOWKIa/an3k3oH
         zLOeCUJ8eBt0+gRIWRyLtraFFpNGb29YGne3wgfLO5jUDOxRZZtPmnLja62PEnn8Gj1a
         ZcTbPwG1aywMaWAhBxZmqi3iuK9NaOBDF6NcW+yaKL/lK+8uei8AXTDmSygLDAu7GwpT
         3qIw==
X-Forwarded-Encrypted: i=1; AL+hErF7logJYAf0F2pMufyV/Zl5H9KfCmEy5V6d+PQagW0Gzy3BRxOFS0NXi1B8gzhwf9QPvX4IE6y2K5blNWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE17qHNR2+6eX0PYlNyobo/7AMH+aoE39qjrJVQti1LLp1UAkA1
	gsekzUB0ISJFiAWjXZvWR2+9cwFsnWncRB35dtwFpQs42T5aiOBeHZj1
X-Gm-Gg: AZFdTZePoz7Eq85x3cnk3HlHBdAQJIpPDhgKdRV5HHVtEoszP4XxHxUlYJPo2DS5Ndm
	9mmz71rCbFapB/cF/uIS7/BkMxdqKrcHHD3hsqFDEq1Xwyba94kkAvBMZPM9lrS3HredeLYuWkR
	PHqd2zZJRRRNZAtVNEZ5TXiDDKQyzzcb98PnXXTjPaWXX8rkBoPGp7X0bDewDZq7t4qWhqeGiBi
	PByg6XoyMBvVzk8i9pZbpfb+6gXbnvZLuqzcHM4nfPNBFvdqWDTOBBb2vpZsEh+RGgUGzl85R+q
	eRJ+yeRvlcVI/9zyfodvc9w3jVBZpQtOapD+F3SX31gJeRBJM080IQGJ3jReZuk/AuYMk8FcGcc
	LEbI6poRSCcY4RIU/yXm38nqjuLe9oI3ibgJMbxl3mpdWPEmMKGpCdz+vFT9xT95BrP27427gdD
	sZZ2m/IBp5Ku0BXgG6t7/j6qCic5jVcqu74d9HkwwfbRyqM9LEaDwQNQ/cz3Kb1G/OQEs/xxI1D
	y3oKC/n0jTOlB6Bpyy3DWUoOVRdZrUQKuH+kx7S9jpKSQAB93v0PdkMsZf23cJeHV4cKtrr0PeN
	2Eg3pFQWdVZPiSAvMMSqSiICmWJlXHZ6jp2q1Qf+hIktxVl3K7epwA==
X-Received: by 2002:a17:90b:2cc5:b0:3b3:ffa8:6bc5 with SMTP id 98e67ed59e1d1-3b86f8508camr2831173a91.60.1796815105310;
        Wed, 09 Dec 2026 03:18:25 -0800 (PST)
Received: from LAPTOP-450UDG4J ([223.185.130.218])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb54a48sm1513988b3a.53.2026.12.09.03.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:24 -0800 (PST)
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: krishna.chomal108@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yogesh Gaur <yogeshgaur.83@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Add thermal profile support for OMEN
 MAX 16-ah1xxx (8E9A)
Date: Wed,  9 Dec 2026 16:47:46 +0530
Message-ID: <20261209111747.564-1-yogeshgaur.83@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Board 8E9A is missing from hp_wmi_feature_boards, so no platform_profile=0D
is registered and the GPU stays capped at about 110 W.=0D
=0D
Add it with the OMEN v1 no-EC thermal profile, like 8D41 and 8D87. Leave=0D
the fan profile unset, as this board's fan table layout is not supported.=0D
=0D
Closes: https://bugs.launchpad.net/bugs/2190872=0D
Assisted-by: LLM=0D
Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>=0D
---=0D
 drivers/platform/x86/hp/hp-wmi.c | 9 +++++++++=0D
 1 file changed, 9 insertions(+)=0D
=0D
diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-=
wmi.c=0D
index 0069af86800e..2a91fff91f1c 100644=0D
--- a/drivers/platform/x86/hp/hp-wmi.c=0D
+++ b/drivers/platform/x86/hp/hp-wmi.c=0D
@@ -183,6 +183,11 @@ static const struct hp_wmi_board_params omen_v1_no_ec_=
board_params =3D {=0D
 	.fan_profile		=3D &victus_s_fan_profile_params,=0D
 };=0D
 =0D
+/* Thermal profile only: the fan table layout is not supported yet */=0D
+static const struct hp_wmi_board_params omen_v1_no_ec_no_fan_board_params =
=3D {=0D
+	.thermal_profile	=3D &omen_v1_no_ec_thermal_params,=0D
+};=0D
+=0D
 static const struct hp_wmi_board_params *active_board_params;=0D
 =0D
 static const struct thermal_profile_params *hp_wmi_thermal_profile(void)=0D
@@ -373,6 +378,10 @@ static const struct dmi_system_id hp_wmi_feature_board=
s[] __initconst =3D {=0D
 		.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E41") },=0D
 		.driver_data =3D (void *)&omen_v1_legacy_board_params,=0D
 	},=0D
+	{=0D
+		.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8E9A") },=0D
+		.driver_data =3D (void *)&omen_v1_no_ec_no_fan_board_params,=0D
+	},=0D
 	{=0D
 		.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },=0D
 		.driver_data =3D (void *)&omen_v1_legacy_board_params,=0D
-- =0D
2.53.0=0D
=0D
