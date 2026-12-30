Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649570;
	b=pLoDnO5WIKP5jHhkCOONayrW3opOcob8Bl2Rt5n9wyGKfOtMqOpmztWYTkT24Z755Sq+
	 vGj89H6ro/+FiK1SvS00DuUW/4A2r1RxrQaYyRH0xUyzyI0ueuPHi56IT1Cod78b/0ETW
	 JBuo2gmUpWKuWrx8G19aQ752Djs+si6OhQ3YwQAgfVSoRyPsPtIT6A1S5Bd2uQs5ne4cW
	 fn/Vh1jaXSdMCoD55aoUMus8M8NXhd8EC5BDkL5NgUYpQnQEp8cTlTunlkqJlSxU2YCBZ
	 5yNONkIZ57afUXwR4vX9U4k6k2pLVR7RxrDG8MyzAw+Mlyi4SLijIeAnUzZNSuZkeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
	b=kglseRFoUojStlBJcrZFnSfzqfRI7mTx56zvVEjrAU+ADFOjGS3kCAus1DNjBwCCP7vW
	 4oZuPjJL+5DGu0s6gut2ekphln/BPbIGanp8pNW9mFreTEWCPQR0LMLya+U1wqiZacycu
	 2b4UYlMpU73+PLx0eoutOHAjQSN+bpffjT8FVWeHbyCOvbqCfh9N46jgB/aQUwVrpmFpy
	 N6zF+y+Mb1F5rqFzUkHCirrxp9vWyZY4i/l57lgL2sPIZdSP+66u35Pt0cFK9cTzlw41f
	 yZIRQ8nc7r5xoTQynCFYewCx4zURmlTUoy8tHjdR9xqKxHQA2gtJ02HV97qI015Aivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es18W+ke;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4119606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4119606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es18W+ke
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqRi02676684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBE
	UGFx5joE=; b=Qkr048uczpDYbD5WA/fp9QeVQvrXaAoejTccWgQcyycoQnuJAP/
	PEUYTCXN109H81zm5wB0gg+hzWdnA09iO3LUSvdnwJGIkeM5GJI8wP3kWDZps33/
	kMBwlHN2tow/OhlAGIFl2m5PKcsuuH9B6KGTBr8meu/cvusgkT9r9cCCz2Io938s
	Vj8OQfLCZG8sHXFPSgQVvGCCgs0Fj8fg/u2z7GWjzjIlA8T0H7kVkjHwm56C0zpO
	iUWLwsNCalvhRpu0p9iouKxlyV3OWsZa078omnbKFB5oInjTCfaJLJSQfwCYkgOE
	bHW4rwWpamxRLpVusNTewRWUvlF2AHiU0Dg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3eqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:48 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so5719806b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649567; x=1799254367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=Es18W+keZwZ9TR/AN+MIswM7Eha+5EES+5+mHB7VaV9pD7Wpeo9U3SHjkkMfNZ2/BY
         Es7ia6tBe/yapkXOt3Kc7HnQ7MTiALDN4pkLBPGEAQhbCPuJWbJEk0OaTvwrPWloO3qP
         3viIBUjoWi04X+IpTbjZMPfFjv/ZiWF+TkhksI1iX3nTLZmmuUzc8K3D1YpMnB5tj546
         Cq3lg+sDlO5UzD6B63cpbRoWy6x5r2BqyIzJ2dB/GMmbUVHZ6ZIOm6+vbspigAYHBrdz
         LWFWUdZk2/kM053yiIEOrUcqzCOoOrjWrqqzHjGix9JHB/hzAukmBNO6UX2UIwZPwPEE
         WeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649567; x=1799254367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=fMSFlWqAimpKdHEbwdvBKzHqy1gGYwtS+S4tCjbfCNC9pLxRNJPLqwUX49cPgLNoKT
         vGFQKnz0S9lf5vxeh2O+uJaY7gNMQfRaZSoqh+vfjVfROl5ld2AjyPLmmp5h/vwgtQg7
         ZP9WZgAQDd3AHw8jyOjjGsPoI1LQXKzmYpwJGZlEODKBTeLBRvu1bs6y/QVt90WFOHUN
         K0CaG+ED6iPR9QG6qVgmFJfCZ5jyrRH7wizW9Ogno1bj/bWHc/vw/RUQt5oKQBzIixpo
         Ax3bjuF+uEaJVbtLLNy6E5M/QSxJFtzgd/IhZg/vHacTx+gr72xB1WHgTjv3hgR+vtwj
         zr4Q==
X-Forwarded-Encrypted: i=1; AL+hErGPKZg9DaHfRVrgs8wRramaMPLEnpH3osI9b0AVkxCbzZ+yKZq2jXHxIN6n3J9IBJZ/1ndEGdbK4wrHPfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkGIenY6Zt7SpogpPFR+UVtDkTcAwAJw/krW1kwhArfu+DLZ/D
	sStJCI5AhmfJZPjwBAmFG81aYVjuqW2iN6PqD578XCZ7+dmV/chJ5UYtQJER2asCpNLVyL+BMWd
	Ic669gOVSg3x4cgBl6+QvXl/gSADLf00g8oddvPTmvzaoipLg4tBapbJsxpRgZVXt/pcjcitMOf
	rCN161
X-Gm-Gg: AZFdTZetTiM+vwONKncm6lHYUC1/6AI7PZHOaQL2matEMZ4mll3cc7iTbRyUEPngvCO
	T9gkcW30K8QmDkSkTMhhOXmppVztR7P9m7OQtEPsiQE5T1WXQ758ew2LoKwvJDQlBK0tUwT8hD2
	1zvvtmSHBgqmYQ8ERFfpsY8upE79JX7F2C0Y+1U668ddDTuLb5daCa0JWxb5D5WRKdzmjtA9PCI
	bIomuT8QNfhfOOEX9LzhasQkkTlcJManj1Nux+5w+YcxSpBX8VKlPEdWWdCWGh3+ALcOGcnVPz5
	4aNxsZF98n/z21RU2P3XmfUKzNXdhGMXXAp1yfnD77Mv36peYImTk2EaEebGxC7CynyN/vxpo90
	GQQESmH2mX3fHHGVi0Ws8xkcnHVc7wOsXejB2NfYXyzbD9tHxGVZC0cMY96Q64ke3rldkO2kExN
	0q5vOpukWFdstZzBOWqRD0vH/sDrtEexVGzu7Zt7B5/z6I0vEJk9c8lZS9JRvZYlQv8l2PycuhO
	h8=
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891875b3a.15.1798649567204;
        Wed, 30 Dec 2026 08:52:47 -0800 (PST)
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891851b3a.15.1798649566682;
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 0/8] Add RTSS IPC Device Tree groundwork for Lemans and Monaco Qualcomm SoCs
Date: Wed, 30 Dec 2026 22:22:31 +0530
Message-Id: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX7muN7K7rv0qT
 0O1TI6JLoC5E9ZstK08LEcbIIKu3KdE5aH1B+r7iaKm/AXJmoG50/tl1BnaSWS48yZnnByj4+87
 oxDkL5onq2LJh7mqFZ6NMIM8iTGodNU=
X-Proofpoint-ORIG-GUID: jMr23RkeePINg4puDgN5gyKZKDQ_ylIb
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b3536e0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=SY4-wZqyWy8tLEPKpYEA:9
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: jMr23RkeePINg4puDgN5gyKZKDQ_ylIb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX7KSzXSDn1NnA
 0i/EjRwkWYJJHYalLYt4BaNe4tPBT2co4wqmmPRVLur557v2AyVUw67KVl/nlqsWuCD2eHtbv05
 +hFvV8YxtOhNYs5rD6D64b3wyJR0yDipE9nISf1E7XJmJ4lL6dHFWPa/lDYop/4V0B5h0LjwKgg
 ge/FyIktKC/UXyj3Jny90AVwDzVlbfo9PuG+LR+rinz5UtSCQE4orFDrfYKbed3CWahprrtzDel
 FdHpvtZhzLwn7XQx3DQHIPt+Qu37XYBuqj37kTePGyVVn1km7l4+AmW3Y0M6ZJluExbTLRv326a
 yDTCs1HANhDw0rmf5LJfrUdmtsfy3S1npNS0LeK/cNNMtgDvjSZ1xczS/3zt77kLLXv1otHRNj3
 Wpj+s5cFVHkorua+YjJnXh4YqGXHphbSrbzLmvfkB3vaVp2I/kPIp598+YpEhVVQoC0SQ5QKtNe
 dqTAWAs7hVp3TIC/x9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

This series adds the foundational Device Tree hardware
descriptions for RTSS IPC support on Qualcomm Lemans and
Monaco platforms.

Both platforms provide dedicated inter-processor communication
hardware resources, including subsystem-specific IPCC instances,
APSS Shared Memory Interrupt Notification Unit registers, and
TCSR request/response registers used for milestone communication
between the HLOS and RTSS subsystems.

The series introduces:

  - A Device Tree binding for the Qualcomm APSS Shared
    Memory Interrupt Notification Unit.

  - RTSS Cores related IPCC client IDs used to identify
    communication endpoints within the SoC.

  - The RTSS IPCC Compute L1 protocol hardware instances
    (ipcc1-ipcc4) on each platform.

  - An extended TCSR syscon register range to describe
    the additional request/response registers.

  - Device Tree nodes describing the APSS Shared Memory
    Interrupt Notification Unit on both platforms.

These changes extend the SoC-level hardware descriptions
for inter-processor communication between RTSS and HLOS.

Boot-tested on lemans and monaco hardware with all the
patches applied, no regressions observed.

The series is limited to Device Tree bindings, hardware
definitions, and SoC-level descriptions, establishing the
hardware description for RTSS support in upstream Linux.

Ram Sargar (8):
  dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
  dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
  arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: lemans: Extend TCSR register range
  arm64: dts: qcom: lemans: Add APSS shared interrupt unit
  arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: monaco: Extend TCSR register range
  arm64: dts: qcom: monaco: Add APSS shared interrupt unit

 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 ++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 43 ++++++++++++++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi          | 43 ++++++++++++++++++-
 include/dt-bindings/mailbox/qcom-ipcc.h       |  4 ++
 4 files changed, 126 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

-- 
2.34.1

