Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253896;
	b=1B5PLGu5QZqcaOi3EWojUN9wpH/4gAOZ5xeQu94N2mWEdbCGS+bSVscVznjBpsfjchlz
	 yhFykKZiP7aPlZAdWzlFU3oXeY82ReEhJLnB1BCncSd4EnBcsIrO7af7KLt1vf0SLXh69
	 IdwcYMAJqO7rNZ5QC5EDvZly1P4/fd0c9D9RxXB/HYpma/1mYv/LNcq4wFGQosqNMVxtQ
	 UmAdw5Gbt+lP5aJK2tDm6XT1zr7DKuDnPh5adeciB6NUfkt08A3dw+2GZScqKU/5TLOWg
	 TiXLtYo3raqkgN/U1xSM+Va/os5OJ8Gmm0GRNE4ahjSLUx8Y8CeOd9IX3kRI3Bap0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
	b=yp4UMfe51hdLMidNHsn6POcs6RG7Rm6xw8w8aVrkqyS/6AX8wubnxzhSJmQJXFrNq8wA
	 to4Iom04+Ke64ckWuVtFuJwWSm1WieBx+yoLwbtinx5XKAJPldDgodh8MPt6hbLzVCHIa
	 4CzHelq2xInmx+iTFMtBQdETxHPuti0PdyKpdQhaybvxlc9nPtTTtc6dT4wmxSXP1uYwH
	 7sufn4bGE6vEA1IYdmpxT/MN++93TvbGjI7+ZJGhl/DcUbiNWeAArwx291OJObTBR+BV0
	 ZUNMsvPL4pjbXiLAXB1AxU6FyHNBkUcQHyfL7AL8QJwQBoR0OkhXldiWXnMBK8OZUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWelJ06o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYL252Lv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51873606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51873606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWelJ06o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYL252Lv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHMIl3345230
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=er+uubF5AbmHEDO6lKo8t9
	U9+bMsV+jpj1Uy8WJPlH8=; b=NWelJ06oVZBTg3dTnIOKSr5DbnzF4sn6Hn0Gmm
	96ryp6NYCiRONvx27jggSS0pVOS7Zx8XqGYmCq7mWaypEuSVcYIYUxyHlIZtLpIV
	Aal9ynrKrmtGzfCHPi8lDJsrcgjzZBD7UeQokeMxP9r4AZfwfAMUeQRG0kXbezJv
	3Cr469Ndf8Fuvpo9+1pC2NQdEOMvVxRXYAfTVAhCDyBg8yn+ARzDT1IMB1colSL9
	Vu0kHFJO6S0pv4D1L9RRaWb1au9pkKBiG369lGnr9c4SnfSX7L8eB4Xq0WePl0y6
	XzUEumQIcVm7CDhg9pZuj6l9PaTlqGrOKqvGREBsbQe3imEw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krf2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso22023955ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253894; x=1797858694; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
        b=hYL252LvpbzeB3+/sU2w91dgw+eL1SvQWuNOHVMemBPgDA2NSavYLQ6oBffK4l3OAo
         1EdUD7eg8E1RSkiaS9Pbm4fvPYQYnm30vbG0OkNZ9tInI+fWCQXh9PuCTv1uv9nl5BHA
         i+/1LTx9LCKUi8izTHuXLNBlc8ysP92MeyUB6wFHuW2kPcprkydnicwM+/O9xbyJj/Ti
         LExVbQpg0Uzq2S5sUKMEiA04kKYUu/fm0+GqWXo5/8VUR5boxUe2YKjkrSjmxXBzUa6Z
         vREx/C9Gp3Y0EdGcMgWTpj1VxxHMJwivkfDK2p10qLLJuLPvMB6yFvEPHu3qbXD9xHsC
         WMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253894; x=1797858694;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
        b=PXV3BoHlQQrjmKkj9XofgPrsOYonur9h+rUoP18OpkiHe/kYtd1cmTYz1FVq49YPFV
         SBCPjbaObR+fCT9oFD8yH2xjyf8MhNr92q2qz4HLgW/WzbSDskzZCm7WZl4d8C4q86qK
         K4Zb22VbCtwBsi4hFzNYri0zbZd7oM0oSZ/Ga/HIeQjG9UKjNJjXgsk7ahIw+qczqAyW
         KQwPLRNoY9WufZ5tlLS4fFzAQWoEoim0mL39Og49+xbEPbm3BV9Eu07woblroI2zxJjo
         Zyd38ICAMgA3v1w/gUoZuk3sTFM9/FaMQHjTN5BaQ2T+kxfW9UjBl2DJZo2vHR9uuGC1
         npIA==
X-Forwarded-Encrypted: i=1; AL+hErHVu3ssg8SLNb3hBN9FiKrOxfJUB5vE7NT7jzyboYkudVCshLmLt9QScWRGPfC4KOOS4CoZx7VbG/OucUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRyantdob6A4EIzqGEyYtzYKbyp18r1mW8R3xMDTQnXtKaayc7
	DlniduJCBSnE2X0iiji9evbREscsgUN/1yEzwJaoWdeDLDO+5E3Fy2KtJVBHzJGkt9yxPpk7QdV
	Pz4KQtsplYr3gAndaFjzkh76d9q4LqVHXkbGl97pMb1VYEeYEcfbJIKU6C4Ixl8b/UHs=
X-Gm-Gg: AZFdTZdKdmX+KtoVXoR2EZzTWSN8DKToLxxjVV+90Jc28vUcSGX1f2Bg+xtncfg4lOc
	ClZpalTDFvO5JmJTd91qoMYO/xtSp4VPNXCnHZgdod2MNK7AcfSH+6+dvVQ0Yoe3viK0AtHxf0u
	th2JYgz1gPwWpjioT30NiRmY5OnubE/Q19LwKA+XphYb688Og392uvKAlBGURFO6fEG3zJTs824
	8uHw03N190zPXs24h9cXJyS/1L4QUbfPeb7eWWYaprH1hfP0LIg8cIIa6e8LEdCxx35rXV2Jvbh
	teLuGT/V7q90mohKqEzUH7lRif7p8xk62oOmkaRXG0CGRZeRuL16PQz86/i3f1xCIJOT0SlxIVJ
	y+eGgpUveSlj0V1YdgnuDZluLcGQ7YUUMSBZHqd7fLfpDBZB9K+icr4nEKV4GFijurCJZhgwr9d
	5fTF52laTM6WwxM0Fo7a9d2rxT/YZTMu+VulCVEwJwcXV32FobNB4cN4Jyt3Jfog==
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f4a93dfab3mr37768265ad.36.1797253894028;
        Mon, 14 Dec 2026 05:11:34 -0800 (PST)
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f4a93dfab3mr37768035ad.36.1797253893499;
        Mon, 14 Dec 2026 05:11:33 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:32 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Subject: [PATCH v5 0/4] Add Glymur OOBMSS support
Date: Mon, 14 Dec 2026 18:40:58 +0530
Message-Id: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOLqH2sC/3XRyW7DIBAG4FexOBeL1UtOfY+qsljGCVUcHLDdR
 lHevWAfGqnOBWnQ8P0w3FGE4CCiQ3FHARYXnb+kQr4VyJzU5QjY2VQjRlhFWsax9xrHeRx9mPD
 xfBvmgFXbCqkkZ402KB0cA/TuZ0U/Prc6zvoLzJSl3HFycfLhtqYuNPetAZSQdi9goZjgtjKm6
 XtjwPJ3H2N5ndXZ+GEo04JyzsKeJCp3JZakmkrBZS+ZtfULif9JlDa7Ek8SM9r2wEhjZfVCEk8
 Sq3YlkSRlBRhprdBE7UiPbYwBrnP6ommbLRogRrV+0aHYXs0Y1gJf05luVLGzk+767y7AGVSEP
 EeKbctsIxSRUoj/SSlH59a84aZDsdSlwMHwdIXHL1VzumotAgAA
X-Change-ID: 20260923-oob-support-glymur-a9945a5328bc
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=5066;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=dIXD1VTYG8cUJvcoO6ceHGCe0SnCaHxue7k0nGdPMNU=;
 b=vMzKpejjOb2PACsY/LnS75IGj+nZ4G/gEv3cPQ7n0rI2EJ6Sj/W7+03hbUSBqexY0ZlgAS38t
 nqNGPd1usL/Ay+h86ExD4jYf0U0uoOtnIJZ1atJrJx11L9tuPzdgsD9
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX6Nff8Fd1+jlK
 RlV19ibZOedRntpb5GlR5giGLXrPLq7YjRYKJgWWDDhtMiipS/l42pQdmcukxyyZEwsfhIRzqsk
 ENnMqIkP/AHSERpLbh7nnh054/l4JT2yGv+UJWpEcs6ztz0dwvLNIPEyfIlrKGLjOgAcT5wsBts
 2CmdthSUkbzv0nKJXIBVOA1rM/CAHB3rY2lRwha73w2V/m5uYDQqDIOzgrN8oHhdYBvzyNtd3pV
 uVL2BJcPG/IRHPDoMJRdIuo23NDimM5/qGQTo6D1lD0mufvgYWsQCqOAITlHoMC3IS8gmSIy360
 GKjFUS0OnvYMZGfR08JooFwbAz2d+ze8cP2OAyPWolGb9ZLBqs2vxQ0Qug10BeZqAhBqMpyAPlI
 7S5Kj+mdf7BLmg6OIxuzIdrK1DGjId4AZBQztbNMHDv1cAN4EpqSh7SCFffqIUadPJpJniLtvgZ
 3ypZRDJ9xJWo31vYDxg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1feb07 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=cAW_sDYG8GF9HDSd8bgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: nn2LeJ0BgC4KcvJO9mywtFkbZuznpkvT
X-Proofpoint-ORIG-GUID: nn2LeJ0BgC4KcvJO9mywtFkbZuznpkvT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXzWunIRNIv2NS
 ka6KUMBY28/+GHV/LrFNN+IXl0khqR+tIMCT0qcVNf92BKlgEkX6A4reqe94Zk6vxfXfrJASeAi
 /dMQz2Mni1TTJykBP7qhGoUCk2bOLLg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
processor and consists of two Zephyr subsystems:

+----------------------------------------------------------+
|                         OOBMSS                           |
|                                                          |
|  +------------------------+  +------------------------+  |
|  | OOB-TEE                |  | OOB-Non-Secure         |  |
|  | Primary processor      |  | Auxiliary processor    |  |
|  | Primary image and DTB  |  | Secondary image and DTB|  |
|  +------------------------+  +------------------------+  |
+----------------------------------------------------------+

The primary processor is the Out-of-Band Trusted Execution Environment
(OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
that depends on the primary processor and cannot function independently.

The PAS remoteproc driver currently supports one primary image and its
optional DTB. OOBMSS additionally requires the secondary image and DTB
to be loaded, authenticated, mapped, shut down, and released through
their own PAS identifiers and carveouts.

The series adds the OOBMSS device-tree binding, generic support for
secondary images, Glymur-specific PAS parameters, and coredump support
for PAS remoteprocs with secondary processors.

The OOB diagnostic path also requires Diag Router support in userspace.
The related open-source work is available at:
https://github.com/linux-msm/diag/pull/26

---
Changes in v5:
- Rebase on Anup’s DTB firmware release patch.
- Release primary DTB, secondary image, and secondary DTB firmware after MDT
  loading.
- Release retained firmware handles on startup failure.
- Preserve secondary PAS and secondary-DTB shutdown errors in qcom_pas_stop().
- Restore offset-based range checks and guard secondary-range lookup with
  secondary_pas_id.
- Reuse the secondary firmware handle between parsing and loading, and release
  it if parsing fails.
- Remove the duplicate secondary mapping error log.
- Link to v4: https://patch.msgid.link/20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com

Changes in v4:
- Shut down previously authenticated PASes before unmapping their carveouts.
  skip the image that failed authentication.
- Register secondary dump segments during firmware parsing to prevent
  duplicates on crash recovery, with cleanup on failure.
- Link to v3: https://patch.msgid.link/20261118-oob-support-glymur-v3-0-2cbdfe208d56@oss.qualcomm.com

Changes in v3:
- Release auxiliary firmware after loading and on start failure paths.
- Shut down the secondary firmware and DTB before the primary firmware and DTB.
- Allocate DTB and secondary PAS contexts independently.
- Continue primary coredump collection if secondary mapping fails.
- Register dump segments from firmware images instead of whole
  carveouts.
- Move secondary dump-segment registration from probe to firmware loading.
- Map PAS regions only during collection and unmap them afterward.
- Place the Glymur OOBMSS PAS entry before the Glymur SOCCP entry.
- Add Reviewed-by tags.
- Rebase on v7.4-rc3
- Link to v2: https://patch.msgid.link/20261015-oob-support-glymur-v2-0-715435f52dd7@oss.qualcomm.com

Changes in v2:
- Drop the redundant “binding” from the subject.
- Rename the binding file to match the compatible.
- Remove the IPCC definitions and invocation from the example.
- Make the coredump commit generic for PAS remoteprocs with secondary
  processors.
- Shut down authenticated auxiliary processors before unmapping carveouts
  on start failure.
- Release TrustZone metadata on all MDT load failure paths.
- Assign secondary PAS IDs only when the corresponding firmware names are
  available.
- Keep PAS carveout mappings active while coredump and debugfs trace
  readers access remoteproc memory, avoiding a use-after-unmap race.
- Support coredumps for relocatable PAS firmware.
- Free registered dump segments when removing the remoteproc.
- Move the Glymur OOBMSS PAS parameters patch to the end of the series.
- Link to v1: https://patch.msgid.link/20261009-oob-support-glymur-v1-0-96cc8ffcced3@oss.qualcomm.com

---
Anvesh Jain P (4):
      dt-bindings: remoteproc: qcom: Add Glymur OOBMSS PAS
      remoteproc: qcom: pas: Support secondary images
      remoteproc: qcom: pas: Add coredump support for secondary processors
      remoteproc: qcom: pas: Add Glymur OOBMSS PAS parameters

 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 154 ++++++++
 drivers/remoteproc/qcom_q6v5_pas.c                 | 386 +++++++++++++++++++--
 2 files changed, 505 insertions(+), 35 deletions(-)
---
base-commit: 19d1b4de6d37bccecc3ad9144d279f1baa405eb1
change-id: 20260923-oob-support-glymur-a9945a5328bc
prerequisite-message-id: 20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com
prerequisite-patch-id: 9b6606b97edaf97849fdea4bdb6519c908539da3

Best regards,
--  
Anvesh Jain P <anvesh.p@oss.qualcomm.com>

