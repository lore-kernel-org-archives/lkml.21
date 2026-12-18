Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603430;
	b=DR2gwBqUfkrl7RZTK+Dzr88WKtDMGQlRVoPNt7xZGNj86+Qx0ADZ90l+lq30mle0G4zB
	 JyDIH5iHggvHK8KN/SEpwO2copmObM3a0T8tSqL1CRZmbL+Tq+sJTWZDUjdawmkCKt1x2
	 jo19mM0EjppDuFSpiZDogfp/g5PKVykog+ztogaI4n/395/wHpuNlwUL31z62cX5xpgze
	 9RDXpnHD+Ap5zQmRkK3f3Hx7w18Mdn8sYew0AIuEjhdB4ipWDc8MDiUeV+d/X8KEgmUNu
	 qPSTGq7RYmfKTAhAeRHEkcHc9oPsnviAgflinjB/UElvDk3LoLFwhfqEF17penLUDjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
	b=leQj+rEnb5Lwz5XTPGdH9FogaF7pZAWftCLKmh6w1098UZ/tAQv8183krGdMXEXiN+6V
	 YkrY6Pr13kQqVa5ApVesvSLzD/5oAgUJS720uAFOBxHDWWnMwPBFNqJH5stSVrrS8L71y
	 2OmOFNjE6Jl/ojbJP3S0CvLnZJHHlEV8014rnaDTGa3lC5Ea61lqzNDgtRoGu32/mNiNk
	 hGsV9cDwJYHllle5Cvs+LpOKrcqzvWiX6TPhWZymFnYzE8t8G1WEjcbO8mN0bgFyHkTwO
	 b6+9hfU7CqY/mRmwRpBkXUxsDAU+wk7oShAvGux3uab6bzPVHj4OOm6Ofmc1RV+sIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvijaiW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+yoani+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838A6606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838A6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvijaiW;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+yoani+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbGPZ303328
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3
	OOa93Yfk=; b=jKvijaiWpE6/Se2BZ+m5AKV1ZXcd+rEeKa8AZMlvjoVV/1VqnH1
	yEAOoF4f9EgmKdX8ssIg3NISPB30Qhim3q9KBKYYSSVB/Z0BA4ZTfGMKxPhut8gz
	PNmZb57QYRlB9czET0sgZU520/3Z/jr/VDwQ4jb3Rf5LraJ0j0/frzLoSKXUN+9D
	Q5ec/2R9M5kMEjxZ53y4CJR3Hud0I1kVlGiGS0326fxh2DBKnqraZi5NIO/X+j3j
	g3e4ZjgJ21mXMNXOQcsyvsiHJIE0XK/Vu/HBMx+OJiCG4LshghAucoPgAqREKIGe
	MdGzjcBwKkboVq6SCym6xifOTQi+HZpGKfA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0bgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:17:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so364275241.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603427; x=1798208227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
        b=f+yoani+J039a/uVu2K5/ffWuQ7TQv9HgQoiPxNa6z23ISTlGD9o0iOXujdcCUOsSE
         Omd3+ZBVU7d3eChZ7up2PMPMbT3nUVLbGb+Fj86jfc33nhmAdF63kwNIqYlWaUUbYLBt
         bYSdAmI2DWQuf++5OVKOzM96c/1hjibnNoqJ+wGBO17rad0LWwXZo/nuYZ025iSEXvDk
         oFYeSI0S3yq0Xfk4w4GWKwZq9GhZZMDOFBjT8JNMsTmPNhYSdQzsBMhDMttVeXWhL3IX
         fi87NROu5cOkox9plANBRClThiO8jBArgCVsLrEbRmQnUAijz40tpH/X+rar+gjiyUHS
         0gzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603427; x=1798208227;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
        b=C/lrzcB2tjG0DFssDMGCTUCd5Xu5jI40qcFJuTaSxVYoduR8N5RZWL0h/rUNtpDa3/
         DXMPsvcsdtQkCsoh4IbJl4eDNOVKswQ1lcc9UipK/e4elwMJudK7tBxFDr3cCrMxYpbf
         JJ7a3x2Naxz6meyz2nZ0Tdf0r6NDCtozB8G51f7beFTO1r4KvoJhHfaEEhzWf2EKvU+R
         g+J85AF1Us5Ete6ZL5MfWu6y2PVCFCPvX8KPiWQRcrn3NBZoR2/foEe/Pkjc+AGe1Zoq
         it4T/L8nToySQhOA9MU9mLAHjEk+4QGMkQqWZehnsPGDhxn8pf3fPKvMZTw2Eso3wdi8
         R2aw==
X-Forwarded-Encrypted: i=1; AL+hErGPG/kdpcJodGCOuHtvqM9vUrEPFVpDWL7F/9kT8+42+vLN6HbSWFqLWgNUolRVO/1Ilu1QOlace2sKD58=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm4AMopquONxeG8oxD7fyu4TsjTFBzxumFXfolMFtANTu8yOEs
	d0wVUI5UG1L74THi0IP181O6EIQum1sFIOK2ITnFPE4jaKu6h+EuICDZLt7ZNVuWViHqfxcz3Xc
	ju8hE1j9H3vDTtAU59LI0abbSmJ8G9nkkkKniOYDq/biP0ViHAS+ggLT4Bh//gh7vaSI=
X-Gm-Gg: AZFdTZfuIw49CNN0bp1kgzCAlUWntjeT0Ci02PhIV+UvfD+hDs8pNMiC+g0qYWWZBbg
	rF95AArfGycyoR7lFSzHfg5cVFxPHpfCS9p9nCkwR/7fIzJts9uhy93LrNfUeiu4+/emgl1dTSm
	khV6NDv/x7PR4Na5sp2Ws3M0slVAl53tXzpYu0PdBb1VEFATyfFNM1c2xdjdWWgF4ZzDycQhxDi
	+qLYJAAkPiG3FT+Bbq46QxENpJD1Pj1aEak6B36lp7er34TpZ3vvQ+6qjl10w3zq5Q6CStFE/YE
	OXNQSxGz9map0u+BSSl5qeXDRlAentNG6yBSLb/K7ctPIWp9JUbeZLRtkqdm9iDm0PHGq8U0vI+
	GfUsuJMYKIXHSCR5IdfltUGyZ1+30t5ejVOjm/wzOHwZCK1UanAPHqT3A7Z0jgq19MtR9poXJpO
	DESBBvLpfN
X-Received: by 2002:a05:6102:3f45:b0:7cc:285d:4df8 with SMTP id ada2fe7eead31-7dd6c18b682mr2517738137.12.1797603427268;
        Fri, 18 Dec 2026 06:17:07 -0800 (PST)
X-Received: by 2002:a05:6102:3f45:b0:7cc:285d:4df8 with SMTP id ada2fe7eead31-7dd6c18b682mr2517652137.12.1797603426571;
        Fri, 18 Dec 2026 06:17:06 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:05 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Fri, 18 Dec 2026 16:16:54 +0200
Message-Id: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b254064 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_pcIHWUoZRUQl-som4UA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: qBqAom2wl14YexAQ8yNYVyJKHk8Dywk_
X-Proofpoint-ORIG-GUID: qBqAom2wl14YexAQ8yNYVyJKHk8Dywk_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1nIYWN22ALW+
 eh8N3VJGYrE752crwxR7G5bEuH9wXDWGzGVmj/C7L7ywbBozc8eERiAwAJ4pRuaVgt9QjnAkgLE
 vWbmLHFb4aqmP8tezRtcBxP6XCCSKdwno8BdvSVM7mY/Gar6b7+RV1GLQPYwyTWlut2kVtMG9wQ
 +JjZVcnKNj2bWP9QC1+nFin9HLLAfGe+5fNScJySpE0Jd9+r3cfKhTNGVo1zU9skRx63Cqz4kOx
 2PSQ38RJkRzgIivtCVSQwpQfAnWHbF2SpkMh9nDXeBcTYBY3k2MBtvwWXqTgZse50xFiR7XY/m4
 SvFJqamBiWixdJ0ocwd2gqBfdpZbZtl70q2bz8ovfIUi8Iukdb/TYQqDo1YbIRxfDx/ydOwVfCg
 55Co//njlG3gBLJMdOlyxuhm6KIKzEnYFJLhOB0KQCvn0+0QTnd3oJZwm7kPlg2vZYb9DP/QSn9
 ycKagOLLPKXzi2PKNyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXwFN9vjvyYsPO
 uCCBnShXwxyNpFEisKuCdQCcsanscaE6YwL5do27UqqJC/f7TdScYA5a+8cTpYH+YqHibQ3nb6B
 Z+vCj0iQDpEpNRkT/Ai+TEsCAcZ7v6Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the nodes, divided by the bus
width of the node. The AHB rate is one fixed rate. The provider uses
OPPs to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on
SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors.

This series depends on the interconnect core series that adds an
optional commit() callback:
https://lore.kernel.org/r/20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com
The provider sets the clock rates and the OPP from commit(), so the
clock and OPP calls do not run under icc_bw_lock.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series. CAMSS still sets the camnoc_axi and
cpas_ahb rates directly. If a board enables both CAMSS and this
provider, the last rate set wins. A follow-up series will move CAMSS
to votes on the camnoc paths.

Validation:
- Ran hardware tests on RB5 and RB3 Gen2 with next-20261210, the
  interconnect core series, this series and the separate CAMSS and
  JPEG client patches. The tests were concurrent capture on all RDI
  paths, JPEG encode, and both together, with repeated runs. The AXI
  rate followed the largest request of the active clients and went
  down to the lowest rate when no client was active. Lockdep was
  enabled and reported nothing. The kernel log had no new warnings
  and no IOMMU faults from the camera.
- RB8 was not tested with this version.

Changes since v2:
- Moved the driver to drivers/interconnect/qcom/, with one data file
  per SoC.
- Renamed the compatibles, the binding files and the headers to
  qcom,<soc>-camicc.
- Reduced the clocks to "ahb" and "axi".
- Use icc_std_aggregate() and a bus width per node. Dropped the
  margin and the minimum AXI rate.
- Dropped the minimum vote. The slave nodes are linked to the
  mmss/config NoC nodes with icc_link_nodes().
- Dropped qcom_cam_icc_link() and include/media/qcom-cam-icc.h.
  Clients use the standard interconnects property and icc_set_bw().
- Use qcom_icc_xlate_extended().
- Set the clock rates and the OPP from the new commit() callback.
- Restore the old AHB and AXI rates when the AHB step fails.
- The interrupt handler returns IRQ_HANDLED when the device is off.
- The error logger is mandatory. One interrupt macro for encode
  errors and one for decode errors.
- Return -EINVAL when the match data is missing.
- SoC data: register names from the hardware documentation with a
  REG_ prefix, sorted by address, and named SBM registers.
- Dropped the Reviewed-by tag of Krzysztof on patch 1, because of the
  compatible and clock changes.
- Rebased on next-20261217.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  interconnect: qcom: cam-icc: add the Titan camera NoC driver
  interconnect: qcom: cam-icc: add the SM8250 data
  interconnect: qcom: cam-icc: add the SC7280 data
  interconnect: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-camicc.yaml     | 127 ++++
 .../interconnect/qcom,sc7280-camicc.yaml      | 147 +++++
 .../interconnect/qcom,sm8250-camicc.yaml      | 132 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  59 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  39 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  44 ++
 drivers/interconnect/qcom/Kconfig             |  15 +
 drivers/interconnect/qcom/Makefile            |   3 +
 drivers/interconnect/qcom/cam-icc-sa8775p.c   | 107 ++++
 drivers/interconnect/qcom/cam-icc-sc7280.c    | 131 ++++
 drivers/interconnect/qcom/cam-icc-sm8250.c    | 127 ++++
 drivers/interconnect/qcom/cam-icc.c           | 605 ++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.h           | 129 ++++
 .../interconnect/qcom,sa8775p-camicc.h        |  17 +
 .../interconnect/qcom,sc7280-camicc.h         |  21 +
 .../interconnect/qcom,sm8250-camicc.h         |  21 +
 16 files changed, 1724 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
 create mode 100644 drivers/interconnect/qcom/cam-icc-sa8775p.c
 create mode 100644 drivers/interconnect/qcom/cam-icc-sc7280.c
 create mode 100644 drivers/interconnect/qcom/cam-icc-sm8250.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-camicc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-camicc.h


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
prerequisite-message-id: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
prerequisite-patch-id: 5a0d5879ed92306e36f8c38abce15c91a602b1ba
prerequisite-patch-id: b36d818b7760053d4178c3b1b16fd3adf314a0d3
-- 
2.34.1

