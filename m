Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221012;
	b=LK2NyDpd6JQXq9bhdeBG53fW+pVdk4/DJp44CXjR6jH0mbJV4v4EAN1RfTBqNWFQ0gk4
	 2cHP/hyvur7Say4RVn5TDPQ7AXjnhzFRwXrfNXlrnBRsRnilMWYYHyrL/eu7/4OnFby7B
	 LBi64Ma8//9ZS1auVr//TUjw2zaSdq1g3hpq6/5l/q1RhlnTNs1UTB64vPe9FhroMO/eW
	 NZABhP2IelA7KiBQGYEM7WCZ5n0akyZPuM4rYaAwp2b/tTzw+qB9JPzHIwCbEbAIadyDG
	 4xR5MDa0MAf4jPet2U3E4qS1D1/N6DjwjRoenHecanryKQIdkalzdWDbPYNFwvJNKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
	b=tteEY4FG71nnI9hxLh5HWI0F8DUDbXFOEbJikqwAwK3R4ffA/C7wu2hhXu5VdNdDAhaq
	 n8pR00bSZ0AKrsFfv7dACvTBHNklWfE5AR22viUt8PAbfbBnj2H+XUpYK0OrXLqGN5c8o
	 Vz8vdytJhAr8k2vqUns3ydDTsk5lMYIO+E8fbchpR+fyvqOnkw5wNnKeV1eWWj7CWeTaa
	 Z4mWkk/g4AD2Jxs5qyYUX4RT3JQCGd2VzzQ5qWABk1B3iorreqvEvlH4vrSkfEpdlkOnz
	 7eIEnYDqDQlcLpYELDAYb0vyQtT4jIMkRvuOgRZcJo2evdN8BMt3DFSvp44hT24YhqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/VMAKfB";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9553C606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9553C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/VMAKfB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAe4W361318
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2f
	vrHi4Wi0=; b=HOxxopKwsfysSq5VrDS/Z2eVuW5YV2EvUkgjMaj4NpXdajWFaIb
	l5aKPOXbuhEidUVNXr5BQ19BJhX5XJ5YVAINerKnCmoU3c4ArwL+lBLPMxagOPKf
	Nlxwd12qtkZ5VtFecq2pAhgi8pBTs4h0cc0Ghbah7jBMpvjfoC1alA0IdNhL0yc5
	VqKfieodeGOKnAYHavuw2AxZ3PAfg5ufVOencghebhW2KoKhZrj2FGNjLKIpzTSY
	Ng/1roQUptR0dOwJr3tlvB/PINqOUmD7O703/s0D/AEBvO6sNYw0azIUe2Vi2PKG
	E5N04CUqrl3CtMSk5AwY5Q3kBWsalUV2j1Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y0eqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:16:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f95aadso120051805ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221009; x=1796825809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=V/VMAKfB8CsQU4L2VGQJzl8Ltt748pzoD2SRlynUqZNuu96TScZJ6dGLoAH829xJtD
         SAvj/sDSIzgws8CIGsD4PJqHIjIM0ffWFapzPf/EoVkctZp1kMntCZi+JsJ0xQvNzM0k
         lRvzBgZ8FVyJ0foLYdQfln491yVqPYJDLk+yrgC2vlZDkceSxHZd/DaI+0TC8GJ980kJ
         vnI7Sm6nT74ZKawNMOYl8h1byX9nh+NmsEt6Yf+tKX0s1Vd0LQS9HFGzeFYIun0gKGUP
         2LhThkPrjdnnirJ3o0Wc+FAV4CSPoIVYRsQ8864yI9hvOjXLPhlQZ0iu76buyjMu3077
         evrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221009; x=1796825809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=aFBWpqXvr8wNXjIwyjXpuPE+uP7o0EDwfxlIGWDf2M12uTSy2nL1ZqoHEHe1ah7F6c
         CEDgXSYkv5xmiEioZR0G5s0wkU9HCo0ItwYD2+UtwthTVlxryQls3V90+PkYtABMkrcX
         5t70zC6WMEHoLzCphl3yQq41vaDOycFFLk6MtU/YuHRMGMZWu2kDM5uW/4mCj/xVhk7f
         STEtiqbykGnxr9VsKSQXlQqxEIfk8VSaJ81sHMnD50OnGBukyuyvNjS0JaWWpULZ9zGz
         Z00WpBHNGEyJncCWwHd7ewSMvb/7kN+6uteSzf7rdadxnAkelSOAQbyGtPoCIuMEM0Fz
         +I8g==
X-Forwarded-Encrypted: i=1; AL+hErGzRR9aOXtrRSa+7rJ3wmxv9KuUduf+rlelbzSMFtkxuxeJaJkqWl+58tx135PV++bJOyJbLEJQ9AjoOqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b2ji5+MLTccndhycOHt0+K4SyneOfHCzLipAN3YX8jlhPKh4O
	tNiHOhwca+9GUPeBzoA/LvdST/c0lnLmLhKn5fOjkEn105jzC20FeTZYcxLxWkMzyj9Up4vKftA
	VSSlr0QEPte7kVGtlRPMm/mbeuHgovirYO2J6AvtdKd25LFUHGPW4ZRtJT0/Qfht3hsc=
X-Gm-Gg: AZFdTZeIO6FPl98xBbdB6u7jepC9b4kuQz7VMybTW4qS049bO+7rTYu++hshho6Sl2p
	24TpI+u7YQnAnz9s5uM02wlcKJt52H2zKSYYJgqS+Ch2OMrEDsSK1kmUY7ZyuubhdHwZ4cb6gxT
	cuyEGPpX37yxB8slk+CBCrbm01gLQTb6KQdsjaMpUD2GvB197Dzc6klkkDFW1o3Yp2vKqjvLzmF
	t4gbpgfV27//cTrUySKrcgSaz53GjsQnGFsqd0xEdDlggW1aqg4zfVQYPXeaDSKV+RNktYdZ+jW
	iNIfaAhYN7zjBGHBWkbmuK2IAfJMofV507SY3ZK/q+IGQYcicE9u5Bnb/xq7CD1/ycxw1d4xe1U
	tm75udq5pVyT+XTw3blqdEGnl7jxnbme4TLyOMlPjXBs528RaozUM8vndX4kiswtq5aKIsaZW5p
	pHa1ceaXhUt6tMDcWym9/JQOv26R305kl+7Qc7NDEy4v5WoMQN6ILN0sU=
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407197275ad.14.1796221009468;
        Wed, 02 Dec 2026 06:16:49 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407196945ad.14.1796221008961;
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Wed,  2 Dec 2026 19:46:41 +0530
Message-ID: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: c5O6ApoVmxSIXfrSdtDe6n6ZZxvUFd6E
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b102852 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX32SJr6Z4wRVF
 g96SbfnsP2aFkzIsVqbCTN1fvjlxoJXHnGSpXBtLli9e2SgSIJUpxDPLyv6vAAsZFvdRlaNKiC/
 G4u/0H37tPYpaiQuw0mE6LwmH1dMMDnoNpHkRPib9Yy0c+/RMlRpw/Iwdozhx2mJkXAT4Qik/VT
 hiHwour/Tuta40H/PYIhgAAyr3SyrbMToZdcZI8FC2NUzXJsowk1h5B7gFgAl8cU76vr7+/bHy0
 /qdWdr3duKRoW4O/Q5QTETg7guawnZUFozVQ19DwQQMbeVkrZcQooR3d1UTJBtYiY1GmBICSoOR
 MmE1DOMVavy5pHYX+azn1YVYua1I/ydswLmivdOtABD0UB5udQibtRlYVQgA7XQkkmJs4FTkG1D
 41yBpdcmj02lPjmIPD7UoWQaCUil13q7l23rtkilKjuLFeNxnAJX/2nYNUOuFGjDRHR6zE+4rjY
 7N8pgVpfyDYpQEvC/IA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX+/2PiPY1cCrc
 DsVIXvkvzeucDduKtvZtZ1hisV6MTRAf9N7WNQxlMkEiYdlRY8a/RHEcsidgJvvLFkxNUJJxJrS
 ctFLJHEGe8lViD9Bs4v5WPr401Oe1l0=
X-Proofpoint-GUID: c5O6ApoVmxSIXfrSdtDe6n6ZZxvUFd6E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Add the TLMM pin controller binding and driver for Seca.

The Seca SoC device tree will be posted separately, once the
bindings are in place.

Changes in v2:
- Introduce Seca in the cover letter (Mukesh)
- binding: drop the redundant "bindings" from the subject (Sashiko)
- driver: no changes; keep Konrad's Reviewed-by

v1: https://lore.kernel.org/r/cover.1795517583.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: pinctrl: qcom: Add Seca TLMM
  pinctrl: qcom: Add Seca pinctrl driver

 .../bindings/pinctrl/qcom,seca-tlmm.yaml      |  135 ++
 drivers/pinctrl/qcom/Kconfig.msm              |   11 +
 drivers/pinctrl/qcom/Makefile                 |    1 +
 drivers/pinctrl/qcom/pinctrl-seca.c           | 1705 +++++++++++++++++
 4 files changed, 1852 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-seca.c


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

