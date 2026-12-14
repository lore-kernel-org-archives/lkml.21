Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221625;
	b=vUjiW90dNs44ZcUBQTJERBHZ9sZ/XNaNC5TsARO1Wpi1m1rvsUYlTLZJFM4iT/4Y+HFn
	 9eKCuKzyYsf6fKcdJZ4aDSBnZDXh1YPfOu6/3VoWCNzGs5mJN6Jz7ikauqIXbA+OEfpGl
	 LMATq3yXHhhRpXc9Y1lCCoOqp3OHoE7wvCArapTRwIVcGDgshlF0wW31JrA02iNUDXgCR
	 BUIk00FkAj1eM3eE7oGiY3gi93NtrdHvf2mBR6MwAvGPz/gdDqotCpOCXC4UhUXE3ZO3J
	 Hm6al7tQIWoflTAk21WbRAGNw/j15XB+c5rTbgYZDGuscm4IxCEIYY0KVOwyaWgrhwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEVJLkb4jXjBncGkK+NgFpoLmF95emgdPRle9mhydJ0=;
	b=Dv6O+3pufQMvqcjodODV2+ZN5hRgUkpuFZnGxrOIM/Ua4SdN14d0DK5g6ZxpcSE/D4JY
	 2RBsRWnhJlTabdAwurZ8DBBlXAf/KEE94fGhCFY5Wi6GiHV2rxN3bkAfh5lpz2+CRn7Ti
	 6YooygTaNEQEbhj06Hcxffuu1t2VyMa6fLUuJrgxyEsxjaC510SqnaGzAdRJGSrcsJ6eC
	 W/GPRUzP8EcS8f3D8jjdO69xNln/90tj6ZakxM3d7xK10esw2UWQ5apBD8nude7Vjha15
	 8GA1Z0iJPHbQbCG5l6rKPwbsVWCrZLNWTkRcbpxQle4Cq6nwnnbyOi7JFKVSz2CgHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g9rFc5bT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3s3yYUX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E220606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E220606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g9rFc5bT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3s3yYUX
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3evBm3202727
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MEVJLkb4jXjBncGkK+NgFp
	oLmF95emgdPRle9mhydJ0=; b=g9rFc5bT5BOYbgdDgOeuarz7Lv8a45rbDbmYcU
	+3dLk6QMO2r9jb7pwM9n4S/vZYNxoNW+wn/dIz3EtWUTLgHt+euck/ws9e9q4hAM
	1cH6bsRBZXN1Qj3LkOCy7dh/Ma43tbYiNvM+2Hx/XZAezoSOjc1EQ2faN9RRWT6P
	pzslNuB1x+R1lpAYOxM4p08kVhSIba7YbSgMInuZeF5KsqvV5czjO4OM9RLZC/rT
	OJDByWTpuGxwD7fPZxDvr4b+EvoyEEPOdLWzwNdRWmmgXFeKArFVOwa54r/3l47P
	+I6rdy80g5SnTGV5nndVA/KevGqT8PaIMDdg0ZudgyXsOb4g==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnvbdb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:43 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87860so1910159c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797221622; x=1797826422; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MEVJLkb4jXjBncGkK+NgFpoLmF95emgdPRle9mhydJ0=;
        b=A3s3yYUXkdhxxdvPwXRQbubjjq9SLYupo+LiN2Y7qh3mPDudCqX5hPoDd7JtegWoX4
         58ZdMvURlN/VRiAyG3B3IkKDB7DMTPWgxFF+VdvpGf4ub0plsgXsb92Kaqy9JFNw1UdD
         R5eiwAUkRfFR35M53ru2Fxk0lBj0dF1n31QT8rxBWlJi8Yrn4M1aqBG/j6YlScJad0LA
         OuqNRA1MFH3FylaeieG+pHCa8dob/wAqM6TvYoQUG/SUYntdaVPFThN6cPqSUn852cZY
         3qoH4bL+sxX/NA04pKsdW5MfLSlwmMPgKJ8ujX5gnLakHUpMmXhQGmOuQVIdR1BvXBrG
         fsVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221622; x=1797826422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MEVJLkb4jXjBncGkK+NgFpoLmF95emgdPRle9mhydJ0=;
        b=tg7gZIk0yeK0EmEuobAJDhNlBFG7totHqSgutfdLrZ7RFRVovTJ8JqI09yGHXMupgF
         Gor3ymCK3dRL4rZzfp0mg5csNuTCFfJ6QeWEHvS+sonTVa/Dl/WYhL5kg1iFWvQRN4/v
         OTeK33eI627TOAIZN8nqyq9wrSXA7XCBUPleRdIniFROyMnxf4jOC9lc4CsuCP4+JQNp
         HdXr8K1xgDrym+f6+yGcLhB2v9Oti72+DPTySibWcRURvmwB6Z95YCUpRIH+mK+PVv2O
         eTwMLTFmTVNYToVybYYHlQkk1YWjaC3cZAAdjruSAQ2fn7sznRBgD8N0TSt4vkJbUOoO
         +65Q==
X-Forwarded-Encrypted: i=1; AL+hErFEiTZ5dCUtnXNzwSgHgLccWgOLAkb4vjnASG9HC6tj5pm6i34YKiCHm6Bl0kzt3xMDpR1FQLXSqFdmLKY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PnR7B4EtfQlJi7jpEUnNuOv3xQgNfYw9hz0IIZXlCPBxQtzCg
	VdyJ7LjVRZVztEx7Clbkx3mkOzraiit0qDcWfzfXkrH8FgZ2f3XRJCWrPOtz6wL/QPWCKLkKwZW
	g7ftRhABWrIy+qKswfp2Z9yf+VwPdoKbHaJvLdzHneBaO/FgmMdRFrEaX0gB52XiuXbk=
X-Gm-Gg: AZFdTZdjZ5fYq29oyjIbLzugQQFPWTL36vn+9G09p7k2s/omGbMu4l8iketB3M3bgn+
	FPMpBCRJrx1Ewd5rq8vnkYENupez0nq9huQAQoPvYwx1YIA0eP0sIaU3WD3ShnqWmlKXVjizQ6I
	NsqEH0Ly0yXp03JQaS3GPRrIv+cJLGCDblI1Yxz6Yylg3SYDWUnIpuCLBSL0awsF3wNcAYVJ/Nc
	YwxvvFh4J5xfM6hLbjlyLlDmV3V82KaC6Lt64jZ/gAr6gWhg/fONSDDpqZyrKT7tHdn9G+FGSqJ
	PqMjyCcZ8dKxtriqQJMrCTK3SCOoJWGeG3TnXhjMSixwntgGKlRvIomBBlYepqWOfkf0VoiVjqx
	5kfh4SLj1xYELq01C1WoyqZBD6VAF8P8RZORwTbcn+nNGyUFyvEBIDjEmjVMUBJhJ8y3vhVi5YE
	9A2HZZyCPV/l+MtUJITS8BbdW8vQ==
X-Received: by 2002:a05:701b:4207:20b0:1b5:7329:90a8 with SMTP id a92af1059eb24-1b621bbbff9mr4588705c88.38.1797221622350;
        Sun, 13 Dec 2026 20:13:42 -0800 (PST)
X-Received: by 2002:a05:701b:4207:20b0:1b5:7329:90a8 with SMTP id a92af1059eb24-1b621bbbff9mr4588672c88.38.1797221621737;
        Sun, 13 Dec 2026 20:13:41 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm19741811c88.9.2026.12.13.20.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:13:41 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v4 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and RTC
 driver using it
Date: Sun, 13 Dec 2026 20:13:33 -0800
Message-Id: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAO1sH2sC/43OwU4DIRAG4FdpODsNA5QST76H8cCyQ4u6RYcta
 pp9d6G99KDJXib5kz/fPxdRiBMV8bi5CKaaSsqnFszDRoSjPx0I0tiyUFJZlIhwSBki+4m+Mr8
 BzwFGTpUYegNQAipwUdmAtNOjGUSTPphi+r6uPL/ccjkPrxTmTvfGMZU588/1jYq9d1vEBq5Zr
 AgSyKA1uHfotH/KpWw/z/495GnatiP6cFX3tF1Hq0YPVpKNpLXT+A+t72m3jtaN3qlx77yLRhP
 9QS/L8gvqoLmMpQEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797221620; l=6222;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=LGt3DXmkyjU0C/u0z+fO98QAnrgMJg8xrRnLA5RIGWA=;
 b=J8QSw2shLDYRpniDnS3YGysdu7UkwZjvyReERYOI2ftJj43+qXZyS57hsM3hFX+f0Ut57m4rK
 P0syKO7eiJDA8PYqIDcO85CtVnHdNW7hA5aRhxr01KNpIArPuSlbeOA
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfX/sr0gaDdCafP
 MLRTEoCZ10mvK7Ww4TWUrg8eLt88Nwe/jgI3IaiXUBCt9DcGteSvpZYf6Jq/Izg7LGtRigYP3bb
 b/HWeULm8adZTYozSqi0rOcXMWkuu/2t7ftTiModUHMYbeELK06DebGu5vhuWZny77BNA32A2DW
 Kanw7o+Ay+9w/YRqzIUbp9V7LOnVVM71FHANR2RHwiIwMLIaEr0788o44UbwqCXMepfo/fLoKvG
 WAhHnVqtgtOWu0b6nXFRT9yPyDuaaNcCeyxLSEpCyM0GHjIRI4syUNwd1iLJUJTMX4PTKAjiViP
 ooArtPkWqBrQ13U5+lOS/wmcYl+Yi/fxPclFwRHA7GXBG+u6uuSzlMZN3U6Jk9Fw3MlKuhselIz
 zHtiwnZRRW9SV91DZOLmb6GE08Ql7OXQIBhBxRagognHzOEV2A1RHJQ8yf0XC0v6ZKXpCKJ3HNl
 ZOosENSoq3Vg5J9rN/g==
X-Proofpoint-GUID: PUYLDgCJHig1tPn2m5TXxroPPdklUcBl
X-Proofpoint-ORIG-GUID: PUYLDgCJHig1tPn2m5TXxroPPdklUcBl
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f6cf7 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=LKD92lhMPGkKidt-MKwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfX3YdVUzlqyExe
 xcH//NW9s970bK84uEYhpVXNgqVPp9mKOkSkTGz2CKZuvqmhzzx6ZzHGCt/8fFsPSUZx+eTkhPa
 YPgPVxD2L3/7DlyJjjYWB48PwAr5kRc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140016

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
 drivers/rtc/rtc-qcom-gio.c             | 143 +++++++
 drivers/soc/qcom/Kconfig               |  29 ++
 drivers/soc/qcom/Makefile              |   2 +
 drivers/soc/qcom/pmic_gio.c            | 685 +++++++++++++++++++++++++++++++++
 drivers/soc/qcom/pmic_glink.c          |  25 +-
 drivers/soc/qcom/pmic_glink_gio.c      | 546 ++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_gio.h      | 136 +++++++
 include/linux/soc/qcom/pmic_gio_regs.h | 239 ++++++++++++
 include/linux/soc/qcom/pmic_glink.h    |   1 +
 11 files changed, 1816 insertions(+), 2 deletions(-)
---
base-commit: c30acd7babea23d8e291a9d28691777dda63a754
change-id: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

