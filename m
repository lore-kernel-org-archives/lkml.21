Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191123;
	b=HdUwKT7fDk2U3RLO0zAedcMpPD+EnMU9MreJWjfT9kiTTFD/AHL8wfaerK2HzqpyG+Vi
	 H7U2srYOcMTTtnfWOl9AJdGgnE5Vv6865rEsLFN/gEw7wc23D3ESjtNAoex+bZyVZM0Ho
	 Cm6Npo++pA34WySga1+fBqKiqbTbYMIHQs2Zv3XOKXg8tkT/Vr0m0+Q3gvtFmJAL7WE9h
	 aPkUY2BNJL8LdhxxrBmgPGT/JUR7E8zrm37OU0DwKT0mNV/G0y9rq5pvGR74CJP6nnP5t
	 1WjNUuRIhXQcTflyo1O/QaRzLVlK1X9WaabVhZA1lPhhDwJc7l+KAWbb4bqYGAc+WQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q59sx1bh72vqDCmUlDoMqXyhaGxrhl2fdeWLVBMcRoc=;
	b=oD9u88y5ci3DiJ0En0tu1u/2oR5mXAUUrJwGf4Pp0ppMvRHdoXF1FUkxqzfayoUftN1m
	 QjnTFTbs/L0G3Y2If699sU1EMNeTMoKK+Bl/DkwvRLoIq6gJpXHqGINlsjJ4muG+sSzPE
	 +I+yFn/y8zBnyq8OfiZ9sGARhFq/C8defyrEMbtOZVx1HtP7eVbkz2UYyb4XUwW+QALTe
	 9LBveFMy1dBjA9s2UyTGxxJEcVXDtidU4RaQyprfelLAureVg0LAPQHvYUZirpgaLqlpI
	 ZYzCgJxKbswAfFq8BQrAt0w30/YsEu+0s1i96afhHMrJ86EtBbAh/gzlhUZtDxzX0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOBmzS5O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/2mO0ro";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482FB606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOBmzS5O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/2mO0ro
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP85wYb2903869
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=q59sx1bh72vqDCmUlDoMqX
	yhaGxrhl2fdeWLVBMcRoc=; b=DOBmzS5O7vDktLLQw+rkuHcWdKYLnTdjrD9K3h
	oFoE8SB/qr1mgOKvBIpFiFvqTTgKS0TnUqGR1PxyPSI1zr3LkKnNKgoYqwCR2YAH
	71ce6aaBIj404gDpjDiiISRWxDMj0yLQfXL/QxNV+Eeuor0FebhwkOMqKU/NoF3T
	99EFNIW8GA97ehkGeoVCax5iPC0AOQzWikrz+ARoQuzGq3RcfEzrp7Fpe6EILe0h
	1eYVVzAQbOfUNRL0cXU9ny6MdC/CGsyJ0TUzDAkCbI7z2AvRpnB97jj6RwbMS0yE
	IIq4RRlP53iy4MdKXf4yOkNLZvtz7is4ae1tITfGdKbs3n+A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46rdmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:01 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so9360936c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191121; x=1798795921; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q59sx1bh72vqDCmUlDoMqXyhaGxrhl2fdeWLVBMcRoc=;
        b=O/2mO0roV/aDGpimaO4Wyhp95LGX33/lVARDqdkRFVAfCTGZ93ODhvvY3rl3zRdf/z
         VPeQpdLEqQ1hECY0v6iWjq609ZkUV9RAKWIf6bl9IDFXOQDG5D+HT+1LHufQK04yxdmf
         mTqGy8c8SHxPV4iafvOF15nsL+84JE+nLjb210j9BFuPcbnT9G7JCd2/RoJsYlcySGn7
         J5vkn4w5Jy98Otfjof4BUE5lsPkQ02N6fZZNx4aBh+DTuD6AU9EcZyeKmQ5/EMDse2co
         Kuy5SUMponm20Mhku4UH/Kehln9mqPE5/axvgxM8tccuIOo/QYEJQWsr1sHLbFArnsBj
         hwfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191121; x=1798795921;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q59sx1bh72vqDCmUlDoMqXyhaGxrhl2fdeWLVBMcRoc=;
        b=ZU7c0GT4Z7qEZeIvq2hyy3zizLEF9V43d8sxSZ7XYyyrC83t3TcPzkVjOuLB809CQB
         SWiV7dKZp+KE7FbNp7g5HmPvbPgdwR4mb+p79i+DTCA7W0by+yOpfVpPPJUSLhBchnVt
         dtfQUjs8680MQbCfwwGypcdDrrCeeiph5zQANhQx9+gKOPpBkC8kSw0m+DtX/i9QaKJA
         nAZg1ayPP9l7JjG/KIiu0Ks8TsgqSKg+y/SNvILPFL97gU8OQpsABUH6i0MSlnEl5miL
         DehISdLfBpkTu9wfspA7GaFWiUi7zXDusRv9z6NomSYNmMAfJaGV2boDVpqCo2Tgyppx
         bxpA==
X-Forwarded-Encrypted: i=1; AL+hErHoG6gp1DRcovRXe6XFR+1DLY3EF4Pbes/GKxRW/Ksx8y/zlNDiJnKK5R+uHrIUAKzUiJMHO3B72AOcVw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRF/gjIT2a8jREYAzza2F9okKcGIMsS+zl3yzrz3OfeE5p0Ju6
	oJq2x4DgoxRvibKOhW1O7WWFDv/hR1CxZ2DxgDUxx9Gfsg9/hNkQm9LE9tgWaPy7GQK6cgZxiCA
	yNkAAoFmg6Yj97Z/xtS6IMKX4pbm1Sp8tq+y7BYgGZr6f/bObXrd1ZtfMxKoVMlTfgow=
X-Gm-Gg: AZFdTZcRACcpFN72QEqmcWnm+o+i4Lt3Hw1wuKQjvRyGTqyuQusXHBeSUgwxA7JDEaT
	GxN64VLcA9/djL984zkzTcJbZsmDqBucaEJdxGqPvEKzcN5K1rMhsXviXVFTAkPsxeGjWPSpPsl
	Mh6SVl236qv0ePIHC7JH9p1n1+odzNNXPMDlcTYmeRAW1/o6FaUXVwAyPsZw07tcp7YBHimccA6
	6lB+jOebbYDoKvHQcAGLaGaRQyl033MoWeaUS4uq7mPQKTTbEnNtGyhq2G2jXpCTiwi7oaBM0Pk
	Soe7H/cBnIlMhEm2LtQMdtN57buy84jjFByUZyvxnZQ+e32gH7wyNwJoY3OM/htO+Tn7a3L43fJ
	pF7B62PHOyk0cq09bT8245et7XrMuMh+ibElSehrVvVI+6CGWkTZZXpKfWwNnyPucECN+YaljkJ
	TOOptAyniCgol/MsU9dLALiFxfH3c9IxgAmTqH
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr16546386eec.18.1798191120479;
        Fri, 25 Dec 2026 01:32:00 -0800 (PST)
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr16546353eec.18.1798191119833;
        Fri, 25 Dec 2026 01:31:59 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm56020039eec.4.2026.12.25.01.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:31:59 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v7 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and RTC
 driver using it
Date: Fri, 25 Dec 2026 01:31:57 -0800
Message-Id: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA44LmsC/43QQW7DIBAF0KtErEvEAB6TrnqPqgsbhoS2jltw3
 FaR715IFvWiltggfenrfTRXligGSuxxd2WR5pDCeM6hfdgxe+rOR+LB5cykkAgCgB/DyH3sBvo
 a4xuPk+UuhpkiLw0OgoPkxku0QI1yumdZ+ojkw/dt5fnlntOlfyU7Fbo0TiFNY/y5fWOG0rsvQ
 gZrFmfggpMG1NAaMKp7GlPaf166dzsOwz4/rAzPck1jHS0z3aMg9KSUUbBBqzVt6miV6Ua61nT
 Ga0W0Qes/WoKqo3WmhSOFvfHeHJoNulnTbR3dZFoaJwweRI/NFo1ruvIgWG4Ntm8PwkqH+A+9L
 MsvOJKEqrYCAAA=
X-Change-ID: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798191118; l=9134;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=o2fpJk5npTK98lrff/rVu+MelRixNthJTbMoHH13rb0=;
 b=2CEchleIT/6nvr7T6AONG5SQCnVgzw09DY/7UPfdsHZ2v9bWUyi8q6TCZ7dy99KbA9W6Qh0QR
 49v+nbSHrQGAHQ0huyXyB6uchRvsxZqFR3JD4LjlFo47cDzsocsj88N
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX5y89kAGU1iWK
 OPJ/MLAi3rbl6Ao8U3ETqwTTUOIf2PB3iuv1xxBi7IhL/tiVhvUmeKAvb3bqVa8CWV61Vc4EbuJ
 eMIcvh2iYmrrsf8Kfx4I/r6dJclP4do=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e3811 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=r9IcGDfp0M04bemo528A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: EZfkjP7gw3mtR91KxGjWmWaRhtY2V8E6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX7RpquLz/OKhK
 QXIq2JPvUcfZCpDyJfuq9/T3R8192h/hy/8pzg+AcK2yKRPQ/bhFKSCJ4MfUqQuRoTfUUiqkJKA
 IKfmSVpNB+BqwAR/KgD0nS2GKEu2bY22DsZxJwaL4z8eQipmRjtxlhQJ+sGD0F4Ou3++ItSuOu5
 FV5fnYJf5Bn9OPbbmWRgUTXrSwIKNZpHszxE23kUsQi7hWd95/xod++bgqWyUbb3kj8z08LLip3
 YjVe0wHLAXMD+RhdQPPqqLtFIx52iqbW/I/Mp8wPr7WngTiS683Eb6/nulBOsTpGAEeyiQXpE8s
 OMz17KrLGnEhytzjChsjGlIGVRholKX615p2FJ+7cjrL5/E+TXPH732vk7zxxmeqFfl+vmP5z4R
 pzTVGvmZ5giTfMafYRNIWaYK62zowAo/+zhYfk1VngsF5UfreOR+XzfkiOC95uarzCpKfzz5pnC
 KQenCO5LLSmXmb5tBDw==
X-Proofpoint-ORIG-GUID: EZfkjP7gw3mtR91KxGjWmWaRhtY2V8E6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250037

Qualcomm SoCCP battery-management firmware on the Glymur platform
introduces a General I/O (GIO) interface. GIO exposes firmware
functionality through fixed-size register blocks grouped into
virtual peripherals, including core, battery, USB-C, service,
settings, debug, and OEM, etc. These blocks require block-aligned
transactions, while asynchronous firmware events are reported
as alerts identified by peripheral and alert IDs.

This series introduces a transport-agnostic PMIC GIO framework that
exposes the register space through regmap, tracks transport
availability, and routes alerts through a virtual IRQ domain.
It also provides managed interfaces for registering transports,
state notifiers, IRQ mappings, and auxiliary consumer devices.

It then adds a PMIC GLINK transport instance that converts GIO
block read/write transactions and alert notifications exchanged
over RPMSG into regmap accesses and IRQ delivery, and updated Glymur
to instantiate this GIO client while retaining the existing pmic_glink
clients.

Also, add a new RTC driver based on GIO interface to demonstrate
GIO usage, by accessing the firmware TAD real-time register block
for reading and setting the system time through the GIO regmap.

This also addresses a concern on the Glymur platform, where no
writable RTC device is available to retain the system time during
device reboot.

The battery manager, UCSI, and USB-C altmode functions currently
provided by dedicated PMIC GLINK clients can also be implemented
using the GIO interface. Changes have been made in qcom_battmgr/
ucsi_glink/pmic_glink_altmode drivers and tested on Glymur CRD
device by using the new GIO interface, including SSR scenarios.

This primarily helped validate the function and API sanity of
routing GIO alert messages through virtual interrupts, which
could not be done in the RTC driver because it does not need to
handle alert messages.

However, these client changes are not included in this series to
reduce the risk of introducing the GIO framework while migrating
all existing functionalities at the same time. They could be posted
to migrate these client drivers to their corresponding GIO auxiliary
devices and remove the legacy clients from Glymur once the GIO
implementations have been independently reviewed and accepted.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

---
Changes in v7:
- In the pmic_gio drivers:
  1. Changed devm_pmic_gio_add_consumer() to return an ERR_PTR() on
     failure, consistent with devm_pmic_gio_register(), and updated its
     !CONFIG_QCOM_PMIC_GIO stub and the caller accordingly. The RTC
     consumer pointer is only stored on success, as it also serves as
     the "already created" marker.
  2. Added kernel-doc for devm_pmic_gio_register(),
     devm_pmic_gio_add_consumer() and pmic_gio_irq_get_payload(),
     covering return values, devm lifetime, that the ops pointer is
     retained and not copied, and that pmic_gio_irq_get_payload() takes
     a mutex and must be called from sleepable context.
  3. Made the pmic_glink_gio workqueue WQ_FREEZABLE, so init_work is
     drained before dpm_prepare() and the RTC consumer cannot be added
     under an already prepared parent during system suspend.
  4. Removed an unused local variable from pmic_glink_gio_probe().
- Link to v6: https://patch.msgid.link/20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com

Changes in v6:
- In the pmic_gio drivers:
  1. Added a state_lock to serialize the online state update, the state
     notifier calls and the notifier registration, so a consumer
     registering while the transport changes state cannot miss a
     transition and notifications are delivered in order. Documented that
     notifier callbacks run in atomic context, must not access GIO
     registers, and must be idempotent.
  2. Used devm_alloc_ordered_workqueue() in pmic_glink_gio instead of
     open-coding the workqueue allocation and its devres cleanup.
  3. Documented that a request may still be sent if remove() or a PDR
     down notification aborts a transaction after it is prepared but
     before it is sent, and why this is acceptable.
- Link to v5: https://patch.msgid.link/20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com

Changes in v5:
- In the pmic_gio drivers:
  1. Looked up the register block with bsearch() instead of a linear
     scan, and noted that pmic_gio_reg_blocks[] must be kept sorted by
     base address.
  2. Fixed a race in pmic_glink_gio_write(): if the response is handled
     after the wait timed out but before pgio->lock is taken, the
     transaction is now treated as completed instead of returning a
     timeout error for a valid result.
  3. Documented the known limitations of the RTC consumer creation in
     the new patch 4 (remove() waits for a consumer probe already in
     progress, and a PDR down is not serialized against the creation).

- In the RTC driver
  1. Cleared RTC_FEATURE_UPDATE_INTERRUPT since no update interrupt is
     available, so the UIE/AIE ioctls are rejected with -EINVAL.

- Link to v4: https://patch.msgid.link/20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com

Changes in v4:
- In the pmic_gio drivers:
  1. Reorganized and streamlined some struct declarations in pmic_gio.h.
  2. Made pmic_gio_irq and pmic_gio_irq_chip private and reordered some
     struct definitions.
  3. Removed pmic_glink_gio_handle_alert() and moved the alert message
     debug print into pmic_gio_handle_alert().
  4. Removed the pmic_glink_gio_write_sync() helper and incorporated it
     directly into pmic_glink_gio_write().
  5. Made minor cleanups to address other review comments from Konrad.

- In the RTC driver
  1. Changed Kconfig to depend on QCOM_PMIC_GIO.
  2. Revised the comment to explain when VALID is not set but the
     RTC time may still be valid.
  3. Set the "ms_tz" and "daylight" registers to 0 when
     setting the RTC time.
  4. Split the RTC consumer creation into a new patch and added
     a mutex lock to serialize consumer creation and GIO driver
     teardown, avoiding the race condition.

- Link to v3: https://patch.msgid.link/20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com

Changes in v3:
- Fixed issue reported by Sashiko
  1. Queue pgio->init_work with pgio->lock protection to avoid queuing work
    after the workqueue is destroyed during the driver teardown.

- Link to v2: https://patch.msgid.link/20261116-gio-framework-rtc-driver-2026-10-12-v2-0-b60e6fe33831@oss.qualcomm.com

Changes in v2:

- Fixes issues reported by Sashiko
  1. Updated to use devm_auxiliary_device_create() for consumer creation
    to ensure the auxiliary device remains valid until its final device
    reference is released. Also, updated to use the API when creating the
    RTC auxiliary device.
  2. Marked the USB-C UCSI message-output register blocks as writable.
  3. Made transaction preparation atomic with service and removal state checks,
    preventing teardown from missing a newly armed transaction and causing a
    timeout.
  4. Clear pending transaction opcode and buffer state before signaling completion,
    preventing PDR teardown or duplicate firmware responses from corrupting a
    completed transaction’s result.
  5. Moved the GLINK client allocation ahead of GIO/regmap registration so
    regmap and debugfs users are drained before the client is released during
    unbind.

- Fixed an issue reported by Jeff Roach:
  1. PMIC Glink GIO alert enabling was removed, as it would switch all
    notifications to the GIO channel, and the clients are using PMIC Glink
    OPCODE would not be functional.

- Link to v1: https://patch.msgid.link/20261110-gio-framework-rtc-driver-2026-10-12-v1-0-e4164178183a@oss.qualcomm.com

---
Fenglin Wu (4):
      soc: qcom: Add pmic-gio GIO framework driver
      soc: qcom: pmic_glink: Add GIO pmic_glink instance
      rtc: Add Qualcomm GIO RTC driver
      soc: qcom: pmic_glink_gio: Create RTC consumer once the service is up

 drivers/rtc/Kconfig                    |  11 +
 drivers/rtc/Makefile                   |   1 +
 drivers/rtc/rtc-qcom-gio.c             | 144 +++++++
 drivers/soc/qcom/Kconfig               |  29 ++
 drivers/soc/qcom/Makefile              |   2 +
 drivers/soc/qcom/pmic_gio.c            | 762 +++++++++++++++++++++++++++++++++
 drivers/soc/qcom/pmic_glink.c          |  25 +-
 drivers/soc/qcom/pmic_glink_gio.c      | 592 +++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_gio.h      | 138 ++++++
 include/linux/soc/qcom/pmic_gio_regs.h | 239 +++++++++++
 include/linux/soc/qcom/pmic_glink.h    |   1 +
 11 files changed, 1942 insertions(+), 2 deletions(-)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

