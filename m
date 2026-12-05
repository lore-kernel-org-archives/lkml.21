Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430128;
	b=KZStM8juXgVwlCcbhmbp+yB++4KO20ztxckiE7Q1hWnbJ7F4evTC/wHIGxA841+31pNh
	 AFDmwXX+ew6Ge5wiBmufH+kZ1u4ZTvclqLgGFNG3Par2KA1C/ct6QsL5KnDiESxGgRhwZ
	 1R8cHJXLGv2mK4R3zUNp2dA9aCwL92ZyopSm8EA8kLdp09J1z7A3QBNloae5lTLVegV9b
	 8VM/mQuNRdmJwOvcvXkt2gKZxxxxhpW4W4v3hXxxs6XdcW2t8ijidV0/FkeKn5bAyL8ef
	 63w5dW2GLEYxlrLu3kqA1Xp0y8tNXsvE7h3QotmnpzwCCmPAKgVXFG+UBPr/Nbs2Sjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
	b=fvLfyZjTHXzMWhAqvTmrBLNB0M6gVZU5VkuoIaF97Li3lsZbw6pVkjLn7mR5ZfP43bQq
	 BJLtt4HQBf+1ShsNSiBiIVW3DoPDzITzx9ttdxLJpdfJDM1kvWa871vbRjpXbwSU1RYbk
	 HqporhzCTsYwIoBrZN58RbgjlnzoIoSnNizOcUGLScpihy2PE+FXStgy/RWtvKU1iYvcZ
	 3o1nu/fLoU3xNL0w/Xd4nSgnhVUcDAgMvJlZSy1PPEyIKnTLtrDsqwdOVTLTN1P+x8BsM
	 CbQwjs3y5xULYV5lovOlRI5rEr0OSIfGqeA+AK4t8uwI+xBerIH5dizIsNgzpuuHbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75E9606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LcZwe832294
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 00:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/Pp
	aMsb+ArY=; b=Tcwa2TZ1OwHmsTO+2TZMitmAGKxrcaX0YnHaOsGp0/G+CQ5tOBq
	Ru5QKi2tLWkPpBYHbXu1L5tqn5k0ZGqzob4NwTTPTw3lm1hhJ/sqc/9N1OZoqKYb
	nflJdKaGKUdISsbZf9wsX7bpPYA15U6Zb3mAYW6FrAKeJ4ZGRaEANSFvIpVlKrwg
	HHf0BEXG6ODajhQ5i5SAm9P7ZrXVXIkGpOpWmpDXw7Hk+3miKMARsh8RDz2Q6FcQ
	zeSkhKhitFeiGIjZV9Sqgn+TlG1AQfAFnaqszKglzgn7zwlWncqHwaiNugxQZXd3
	cz2Vau37m2BQB6FFcApHVzSVqtn3Nm1h0zg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3tu0p7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:22:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so2708324eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430126; x=1797034926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=ZCcWLUi9j6IPOX9mA4ws8xXlCO9CEIh2ZoYVeSyO/NrTnMrWdk9i+nwpPiXfMx4fbi
         pMFpPV0Os96JXgKvgnIFZ6k+FU6r4bJ/aaWreg0BMApbFhhmblgobHCJblOVx9FIQAYr
         dpB4Go2yZ+TvG7pY/45ytLSCMP2wSKuhdQtarfJSHDR3eljruZN7z9jIJYU+vWgsHij4
         LytOn3i8W7P9NxUCJLtJx8HuGWxPLkSJaZ30cNWDn6Lx5rn+AUdGGHZ3ro6ovMCeOIz4
         slkoB34xXTmjADYsSAwxs15ic+9GR1PbIuerC2OYnIn45BvoCXqlwpZ3n22GVqSR8y3a
         htjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430126; x=1797034926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=S5nmeL3Z3wX82BI+drASkY+cf3WwwtiZP53/kOpo58Q2kOrPBz37tKhJOR8FqnH+oQ
         1ecNsU183xluwDn6dhFY4LTCgLZZbgelBQKj/ilVTSjdqCCSlr+w0D4CSK14weJU0WBU
         NQCSyRKpgefIZUnTTL7iTxKj9x9mwAzyDue70HnUJ7VArIt9NR+sksr0BpvsmfqvxG6M
         rymEfs1C6VAyofTJp6gJanACHK9pprijAmAuaIMaxK8y26Dnh2N8zMf8zAsH7HUVCXpn
         z4usEpbCQu8550GfsBLOFVgA9LbxjgmrehaeJLch6XFXUteC3bJNbKj6SBrOX71VPEAR
         JEJA==
X-Forwarded-Encrypted: i=1; AL+hErGpysUhG5zOiP/+oLyMAfC1DIEDbUm4mnt6pqin1ib9P0+CMA74q0nXSkJckDmr7yzdUYhWkd1u9jwBWvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGtywpRiJTDMorUTuV0a5sSMK0UfcDv5kIRH10OTpuqxka/HnE
	rk8ax/nydxnwzDYaLoVU5Ygc6S+BMsjS02AxRlJajYB46uRONbiQUweGGIMdgc6WBNIrV27T0oN
	ZNzIklrhi2ntNcRrF+LtLX17DFjglE2W4LDhDI01iaF6X3J6n18OIZgJMoBrhmnrQBtI=
X-Gm-Gg: AZFdTZdoxHDQsfQJVe6e13wzIGbXlyxOyPjHq8lByxHKe045vy1z6J4ZKvgfXNvwoMU
	nH4uvAeE3HN+/ywxIhYRrsp7EjfC28Gzcdb0LsmVmIcgOyFQ36y/Wqa2nF1jgnlbwZziIpylQ2n
	S3dvAKGqXphTq35rcwzjSaZpTbLlyUOyXt8daOi7xjDr8ggi8jA9nkUdbWqUggLulaFb0Hdp5/v
	6jK2oCmhIyecJBXt1wuUePhZI+FID51AtJUSgzIbS6lxbgFy+Q+ugzH7FRZtMsgwyNiswauGNu2
	eKYrRTsGPJcvtYv/VKUHQ5fHD7OzTtrYwTbsSv2HLmDYFGbBTlVgCodAYMSzArAz5IpCZmFsMIw
	LcseJyNUdYcHgLjtRGYBKY2jlfVqNweM//fA5TcPXFSSdYMSipZbUQ/Hj2QM6eV4+XexK2abxOT
	Yr
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045260eec.3.1796430126095;
        Fri, 04 Dec 2026 16:22:06 -0800 (PST)
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045227eec.3.1796430125444;
        Fri, 04 Dec 2026 16:22:05 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:04 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 0/2] mmc: sdhci-msm: Add firmware-managed resource support for Nord SDCC
Date: Sat,  5 Dec 2026 05:51:48 +0530
Message-Id: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-GUID: hy4a862Gmxu-qbbT8Ok8XqETMRfTvU03
X-Proofpoint-ORIG-GUID: hy4a862Gmxu-qbbT8Ok8XqETMRfTvU03
X-Authority-Analysis: v=2.4 cv=dI8zC+Zb c=1 sm=1 tr=0 ts=6b13592f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=-G20AFQS6myY4aoz9Y0A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX+6rnqV7GgyTR
 zaXbX50Hj6AgDj2XcSENqx4Kv/ShXiqE4Q5jSpLHJcEJqlteyT+DDEW2DdW6W7TtpM8pbgYTqSr
 iXtbZZm/ozmIFIbbYI85tOZDa9XhO5M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX4vOV19Q3Dr0K
 NYn+ucyq2rSp4tKXrxpwZBRADWecoCohPmT/mOn5KXxRbA9/IhAIze3qKy4LFyYyYrWHEPPfE8L
 8tKJacNBP0eMCI6B20fiZpd1QFQcoXyWNcCxOqoERTEdItnKHfcFoVPgTXcwg+L7Q38KkM4HMl4
 LfbM/x6odTatLxZw3trDxtaOYEPPGf4RFveVRrSjAItZFjU/gtUrTmfMNnrSH5g9aQBshkRdYWC
 ZbKE58rZRn9BSa1gz6/V5nREFBL/vmfxLQt/GuygE95cqpqXwgxoxLl0mwV61EV1RyC13eya5Ih
 PSJn0MkJcyfUpNb8GkTOLEix9+IbuRHyhKRPLTkf9Hty9Pj+YWodc3XE2mv38Jhxt5chUcxy4bk
 4DmzUFK2E1uuxriSzy6Kaxt9v5mPTqAKGFoZYNySA2a+aUKEmfP0EluzoN8NorPtvScDg0FZhf3
 ZftXbxgsWEjcqVAQzGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 phishscore=0 malwarescore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050001

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

This series extends the sdhci-msm driver to support this
firmware-managed model. Instead of directly programming GCC clocks and
PMIC regulators, the driver operates through two logical power domains:

  - "power": controls the SDCC rail. The driver requests power state
    transitions via pm_runtime_resume_and_get() / pm_runtime_put_sync()
    on the domain device, which are forwarded to firmware as SCMI
    power-state messages.

  - "perf": the SCMI perf domain driver dynamically registers the
    supported clock frequencies as OPPs by querying firmware at probe
    time. Clock rate selection uses dev_pm_opp_find_freq_floor() and
    dev_pm_opp_set_opp() on this domain.

Patch 1 adds the Device Tree binding for the new "qcom,nord-sdhci"
compatible string, documenting the two power-domain properties and the
absence of clock, interconnect, reset, and regulator entries.

Patch 2 introduces the firmware-managed variant in the driver. A new
sdhci_msm_fw_v5_var descriptor is added with its pd_data populated;
probe detects this and selects firmware-specific platform data and ops.
The new ops implement clock rate selection through the perf domain OPP
path and route suspend/resume through SCMI power-state transitions
rather than local clock and regulator management.

Changes in v2:
- dt-bindings: drop redundant "bindings" from subject [Krzysztof Kozlowski]
- dt-bindings: remove driver implementation details from commit message [Krzysztof Kozlowski]
- dt-bindings: document that CQHCI is not supported on this interface [Krzysztof Kozlowski]
- dt-bindings: drop redundant description from iommus property [Krzysztof Kozlowski]
- Fix host->runtime_suspended not updated on fw_managed runtime PM paths [sashiko-bot]
- Fix NULL deref and PM refcount underflow in sdhci_msm_remove() [sashiko-bot]
- Remove redundant pwr_dev RPM refs under PD_FLAG_DEV_LINK_ON [sashiko-bot]
- Fix unused label fw_detach causing build failure with CONFIG_WERROR=y [sashiko-bot]

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
Anjana Hari (2):
  dt-bindings: mmc: sdhci-msm: Document Nord SDCC
  mmc: sdhci-msm: Add support for firmware-managed resource platforms

 .../bindings/mmc/qcom,nord-sdhci.yaml         |  89 ++++++++
 drivers/mmc/host/sdhci-msm.c                  | 192 +++++++++++++++++-
 2 files changed, 275 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

-- 
2.34.1

