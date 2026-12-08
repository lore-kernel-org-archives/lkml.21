Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720590;
	b=TtL8mjvxEzVN2bpeWzWbV69csIvYfxaA2+icCdBZEd3c0bkaFkdh5BvxGznAspGsAX8H
	 ojcokK+7JgvoNEMMi3biEAWp18y85TOlv8xaC2lAJcqEKsY+J9p3iGOzMJqXw8qdjqKgy
	 iJEkpgk0RBBRaQ4wGj0ERvzSXzipcA468gNcSmbU/2ES0jBsF0Cq0R2jxKfGl8PKEXfyz
	 dKZxj2O0cMKabvTExk9l8iDC4a10TQ7HyYVCYXGIneAzjopTHgI9B9M56HdnYs2zpJEcq
	 g+M5DtFacj2+RTmopOtNe71grZ4XFxemd1z07pPx9+Gt6jjb38761VX0pmAEk7WkRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AT1WUoeUMtcOEjqWG31+hZqNG9aKHe1B6VLCBWzeOPA=;
	b=lq8REkwyB0bsERTjOBpAwZ7brrzs1ZFKhvw3OMezoX31mHwqV6RUen2Meb5/qUlFZZB/
	 Vk2KQrDxlGtxT/fJE5FQfVvJWeQ1hjVZgJ7Xlu+dJaEezCmC2R2apFa2Qr2hE5Mx3uVKC
	 iHaR1jQ+oW00WZE+oW1dMy8kkxBcfLXPCwz0xFwPwZ2k7B7zSIzVcSb6hB0OTB7IvebGR
	 UNvRNfBDNmnmUUfiYOsoskrl0/BSDa3pAZpYLl40dsMrKEAmqPVNrGV6TL5FyJiiDy6BH
	 kcTP5rOCTdGNA5KqDAFr/PdW6HCnxJc+GCOY+uvFk8c5hUbgiFyEsnhoRDXYZoiH9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpddG3jn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eW0kEtNi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C3A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpddG3jn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eW0kEtNi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gc0J135896
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AT1WUoeUMtcOEjqWG31+hZ
	qNG9aKHe1B6VLCBWzeOPA=; b=dpddG3jndKrZXTQlwhkQh77gEo5qab36yavvCu
	k+Igr51BVt/RwBytjyh0GqJDow0tqvoIisly0f/5k7fXuIIWgHLwsO2e22FAeViL
	WZ32aUZK4txzMvYNyYSktFU3Rb0qJJOgm2fvpi7F+Zc5eTjOtwCz79Aot+vp7Cf7
	CzJLZEKkq5KIjhjkARyRCSMCwX15QreGBBkpudlk7vgu5I6pc6Z5/S49jYIAHoym
	16Bmnopyh7yV36rE5cMPms+lbwwEaySfdcYE/4U6kI+Y5a/1dWSzNY4R5Fm+mYHs
	FpAfddaS1qUsq9cAXGuQha/RyJX8wbjkOXr3OqPT0HTBmmVg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee8905nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:03:08 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1427574b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720588; x=1797325388; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AT1WUoeUMtcOEjqWG31+hZqNG9aKHe1B6VLCBWzeOPA=;
        b=eW0kEtNiru1KnIkO0zyaRKEtHYne7nYNkKSY80b8YUNixL/aKfbNFJkgGV0a9NpXJ9
         XdyZAAdEARZAtEc/sFXbRWd0Xv9+lnu2AjE0FYGiJUQm9r+6U49nQDMSfe+1qd4Y7ENi
         HopqSzx8euRm0ND1ZJOFlYVvEVlWh+/7OMD+R40I4LewzFYv80oRiLyrVGeOxPo+x+Tk
         mCoT/nxxxbWrPm0MBuMLniQVzGNGGWK+PEkqy74Bu3FONwNiB0mLUvxcfMSxOAek/bdq
         Fyg+vZjEVbla80WSQ5GxrekFpMq7cMrBP9yri7wvi+6/+zsZ8Xq8ZPq40V4p1SQM1ZlF
         tJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720588; x=1797325388;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AT1WUoeUMtcOEjqWG31+hZqNG9aKHe1B6VLCBWzeOPA=;
        b=BnfMJ18yQqbDR+VoXmbLAxiD8DohCafxtll9c5bFdx/VD2oMBGr8GhmDC85duGH062
         N8jUjNM5PhQ/lmV5vkygNr/v0NbQwhCMKTfnvOQUAfjCP6uJUB/jCPnAGs6ZV0FHN5dx
         d/hHS0ZlkONJpO0gdUrfYf4NSRgS5t7w7XfmU+q0ZlNHqZ1ouEcifAEEgCU5K4r3T1BK
         2VCzDOw/ZlPOdJL7PtH1ETRBGdQgaWzPveJhkmHodlr4Wjh6JfWUFSpB6VyWaN+Sf08G
         +tU+DDlSbuBxkgMOHIiwdJksHvvB4LJZe3063AJ9Eri+5WTXg9P2wRY8cDB1IzGpCPXh
         LdmQ==
X-Forwarded-Encrypted: i=1; AL+hErHhr4CvNGMwNPrFpUX6dtSD0yvg9N4lOzb7N6pGcdUTpMItiPt4Ks4HHCrfpmhnajZDjPrkkFyBbqhb5yA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P6Q1AidgY2UrFEHsvtps2xbzJBbOFRZmualhI/3QJCVuMOfRk
	KI8dDZbpUkzRWyKNdh7OK8YUPx70J+KagxOXXKdytJvaUllVU+MPoiI4bkjd9Tk7dF2Tw794JHB
	PSnTra8C/6KWueZNkwNfW/2eNh1SKWQI3EULe+bI6gGNTmja3xl24hAtRqaZXxoZrnp0=
X-Gm-Gg: AZFdTZcn8VF6kF/eylNaA5p6i6dutE/+2A3op5aaRcZCHowldkGeK7+7eMP+7xaE2bI
	bVRJkRV5FbZ/bT994G8WhFkqJtfMhnvKXYtg71ff5T6aoRRgdhWrw7V7+Bv7V1KRvZrJ+n7V4TP
	dGabgtHscQa9IMflF0BtNZF5uwGTUDkNeIkHvumk9Vud6wETbiyz1ANaN2QZcZ+YMe2orgiGBVT
	pFixuO2Wmgtl5bfJGPT0TzYe/NEM0adU3RBpApPdF4PNoqwgFz+ktutqsqBCgSeBGIwqZmJp4Fw
	6adtRI2nFTFq0eF35NGlNmyY9HEvbCA/ZsRUcvF75evQD6uuXEZvP9t9w7UtlUjblby0f2hWklE
	mCIr4vsUrp+JedEnIaxr1ekPuHmkr8dBci3phEF5GQfLHHcPDQuNnckVzxCnHjiFf+kbJ8z86n/
	ezQ8x0
X-Received: by 2002:a05:6a00:174c:b0:8e1:9359:d4bf with SMTP id d2e1a72fcca58-8e19359dfd5mr5135886b3a.51.1796720587789;
        Tue, 08 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a05:6a00:174c:b0:8e1:9359:d4bf with SMTP id d2e1a72fcca58-8e19359dfd5mr5135843b3a.51.1796720587326;
        Tue, 08 Dec 2026 01:03:07 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:07 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v3 0/6] Add CCI and CAMSS support for Glymur
Date: Tue, 08 Dec 2026 14:32:58 +0530
Message-Id: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMLHF2sC/33NQQqDMBAF0KtI1o0kUaPtqvcoRWwcNWBMzahUx
 Ls3Wmg30s3A/zDvLwTBaUByCRbiYNKobedDdAqIaoquBqpLn4lgQrIzS2ndzmZ0uSoMYl4OSFP
 BWSIUy+JMEv/2dFDp107e7p/soB+9PPzKRuNg3bzPTnxr/yxMnDIqlVBQJlAk1flqEcN+LFplj
 Qn9IZs5ia/DGU8OHOEdSB+8ilnEY1kdOOu6vgGeBoHiFAEAAA==
X-Change-ID: 20260907-glymur_camss_dts-721052c08486
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=3936;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=CVksk58QRGyPJS2FgKFzGCYEIpQIIkzF/D+Ln7uB8oc=;
 b=ynw6jyPnQBLJbK0sFoYCBUvU4kKYJgLOn/L9S3xPtd4aSkiQICZwujW/SlXQe4LofajCllKaT
 lDLGiILNTJGDSIpJtJIh9/MENB5Aaf/bRZ3NMsrcBWAZgi3Z0N0VgZq
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: kQ3C3SAbQNjiwwRwgtXina4wl8cp_4gn
X-Proofpoint-ORIG-GUID: kQ3C3SAbQNjiwwRwgtXina4wl8cp_4gn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXxUrhYL1hY/xd
 JdhvwXPd3c7HA6r5wTUj+seyZPRJ7YcDx+zkxmCsphpX7QBwG05o4t3qEta1ZDdCFsCxbprK6dE
 /d9agHDmALylTo9EBnsBUfyUYbxRrOgNqFleCtIrjLjmJ6RR/p/Vhw9+vpY3Vg1FmPDRyvFLD0i
 9YqyElieYaLX62ZlGEczNI5kXQEq5IhUwK/EbwcFmAmkhzMdXxM0Yr60k98a6zuMFD9qLAUHA7X
 TYo+QZBpyns4TsKTc2wKH+xby9PyK3EGh+zo64nUdTprdleNgW2MQOvbsyC/tHWnbA01mGvdItS
 26rgRyxC+Sc1DJWNnpcVCGbQATUEaKfIiUpWmtOYnt6Wzgr47c6EocWGyDuEK4whDuLl257PP8u
 WjvZIdpfnWBntlAjTdYmU3TLR/XzHA8jwDKtWgyKGwAll3aoy7k/EkaBwORSEmeXcwW0yN/XFoH
 yBoEH0fCtrWZfkJz1Cg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17c7cc cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PBrHX4ptYxmgKFWaDZIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX63XpoOhMIJaM
 jErM0fk9mHSRDMRG36XopZ7QqvbsUEYy8e9P/LsIg0tiVMWS4RS/ixug6pS6Haq15wxgiBtSDbF
 jCXtods8Fhy4iH8hx8vuMPn7ANSZCag=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

This series adds the camera device tree support for the Qualcomm
Glymur SoC and enables it on the Glymur CRD board, which adds CCI
support and enables the OV08X40 sensor via CSIPHY4.

This series has been tested using the following commands with OV08X40 sensor.
- media-ctl --reset
- media-ctl -d /dev/media0 -V '"ov08x40 6-0036":0[fmt:SGRBG10_1X10/3856x2416 field:none]'
- media-ctl -d /dev/media0 -V '"msm_csiphy4":0[fmt:SGRBG10_1X10/3856x2416]'
- media-ctl -d /dev/media0 -V '"msm_csid0":0[fmt:SGRBG10_1X10/3856x2416]'
- media-ctl -d /dev/media0 -V '"msm_vfe0_rdi0":0[fmt:SGRBG10_1X10/3856x2416]'
- media-ctl -d /dev/media0 -l '"msm_csiphy4":1->"msm_csid0":0[1]'
- media-ctl -d /dev/media0 -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta -B capture-mplane -c -I -n 5 -f SGRBG10P -s 3856x2416 -F /dev/video0

Tested on a Glymur CRD, Mahua CRD and Kalambo CRD, where CCI1 I2C1 connect
the OV08X40 RGB sensor on CSIPHY4.

Fixes related to to use linear graph ports 0-2 by replacing port@3 with port@2
for the third CSI2 PHY connection merged to linux-next.
The matching Glymur driver data maps port@2 to hardware PHY id 4.
Link: https://lore.kernel.org/all/20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com/

Current series Depends-on: https://lore.kernel.org/all/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com/

---
Changes in v3:
- Rebase on next-20261207; Resolved conflicts
- Fix the CSIPHY4 endpoint port index to match the CAMSS port layout.
- Drop Reviewed-by tag from patch 1 and 3.
- Fix compilation: Update the CSIPHY regulator phandle reference from vreg_l1f_e1_0p82 to vreg_l1f1.
- Drop the unnecessary clock-lanes property from the CSIPHY4 input endpoint.
- Increase camera MCLK drive strength from 2 mA to 6 mA to avoid probe
  failures on Kalambo CRD and banding issues on Glymur A16 when the
  microphone is on - Jesse
- Switch default CCI pin bias configuration from pull-up to bias-disable.
- Link to v2: https://lore.kernel.org/r/20261015-glymur_camss_dts-v2-0-e7b1f403146f@oss.qualcomm.com

Changes in v2:
- Glymur CAMSS dt-bindings and driver merged into linux-next.
- Rebased on next-20261014
- Nodes without a unit address should be sorted alphabetically - Konrad
- CAMSS node need to be sorted based on address - Konrad
- Moved operating-points-v2 to before status - Konrad
- Collect RB's and Tested-By tags from Konrad, Abel
- Link to v1: https://lore.kernel.org/r/20260907-glymur_camss_dts-v1-0-6c2ced5ea5f9@oss.qualcomm.com

Chnages in v1:
Internally reviewed by Konrad Dybcio:
1. [patch 1] Remove stray blank line above CAMSS node; keep blank line
   between last property and first subnode
2. [patch 2] Use preferred phandle list format for CCI: foo = <&bar>, <&xyz>
3. [patch 4] Replace qcom,pm8008 with correct qcom,pm8010-i2c compatible;
4. [patch 5] Move csiphy4 port@0 endpoint to SoC DTSI; reference by
   label in board DTSI
5. [patch 5] Reference camss_csiphy4_ep by label instead of redefining inline.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Jishnu Prakash (1):
      arm64: dts: qcom: glymur-crd: Add PM8010 camera PMIC

Nihal Kumar Gupta (5):
      arm64: dts: qcom: glymur: Add CAMSS and CSIPHY nodes for Glymur
      arm64: dts: qcom: glymur: Add CCI definitions for Glymur
      arm64: dts: qcom: glymur: Add camera MCLK pinctrl
      arm64: dts: qcom: glymur-crd: Add ov08x40 RGB sensor on CSIPHY4
      arm64: defconfig: Enable OV08X40 camera sensor driver

 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 138 ++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi     | 557 +++++++++++++++++++++++++++++++
 arch/arm64/configs/defconfig             |   1 +
 3 files changed, 696 insertions(+)
---
base-commit: 97fd80e72107eb4fe55237750ebfd8de478e6b2e
change-id: 20260907-glymur_camss_dts-721052c08486

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

