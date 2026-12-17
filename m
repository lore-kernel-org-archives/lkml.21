Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501891;
	b=nmJftQlfBufHXE4F9vZhRpBNbhyBRLOI0t78m5LB+WPOGr2fzM/KvLCH6Ie9ZPYm9uqF
	 j3UDdvt5rJUIeW3JW37VXpFUeFWPr7M4Rd8wfae4T4kV4no7ivrCcTPzSVwlchBFxC53C
	 GGcXlg/eS4DBXfLBYiv4BYjA2vUBfcE+G2QUHh0qB91umsJjiKJ7xi3TsJiQYoFnAnS0l
	 5xJ9p636sW1CIYdkPrG1D7o/nrYiFMWxlSbByef9GIkQaxT8SPuAwK7Y+T/4nkMOWshXX
	 SgxNf722+XCiopUzlqtaMHmsGdfOUklkrVGvAQRkyRP2Pf+bwMrUFgrv5dcDQEKg/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aH9GFPM9NCVJsjcdf0JvElQ4M/DGsiQUJDKP4XiFit8=;
	b=i4jCCmr/Bb7RrM5NxVhm/8Is4u+yYOgt9zFYCrIB0z1civwhH1jmLmNCpgb3pEBRYEM+
	 TnxJan92M92NLVeJ0yYuvVdp09+zahVTXjaal0vsn2KwfoVj6lJfdvWtvZuyRb+VjlH8b
	 Zov4JY9WkM3sAlji8Foc/G9wjmouY60wbKtX5jAXdLZTM7qZwXeLSOZeLMOZJGPZw4ECj
	 jemi091kBh90t4WtIKVp/qa76gcOJtj9o2fvOUDolla/LgKDupw1Xe50UiHFxXQ03hWCd
	 D7M78KtqS1enjC5ZPHDSPfHBNu5H4Je9lawKY/WjHyCExaRvwP9bmV1Xw/u09CNzsTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RSDHNxaO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kc76qtgT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E435C606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E435C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RSDHNxaO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kc76qtgT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cCFd2944085
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aH9GFPM9NCVJsjcdf0JvElQ4M/DGsiQUJDKP4XiFit8=; b=RSDHNxaO6AWmDNjW
	iFsdpOMH5znGLD4rUQ1IcpbfUzVNGfC0XnM3ewWUOjqS45kr9gHeeFT/K8SFZ1yA
	/KeNciX50RdmQJxXknZVJX3rPt+bhgvVvp+NBv7def0fxqvSPFOkBsCAODaYByyJ
	zCzvYOcqx1w5TT2w5EnhzVur1EFuog/CFoIW3IdqCXyQ3fkHDClg7X8WQKrdr8C7
	kysxekGvUfe+WAKsBBZ3piKqB9xvbNXheGrn3CeqTGRCd+pvP72ASI13slAE6AAf
	5H3LeJdyDWqgieSnNpZSp81FGtYx1Sr0oyRqHXacpgo80veGlcFj3JhGAnzmHrtC
	+LucGg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghhyw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso6093265ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501887; x=1798106687; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH9GFPM9NCVJsjcdf0JvElQ4M/DGsiQUJDKP4XiFit8=;
        b=Kc76qtgTuz4xco4vcUq2CxOf4cDBXkM49YoOglBbjL7BPoTMwSBhXm4zOj4JNNpdBE
         85ySA/Qncqzu47XrFV649oy1Pphx0qKk/Ic87DnJNjkekIsKLb4zq8c1Sa09Z/yQRuKW
         zpSJhfRo4gHn8ZvCHzC723eOVM9/TQLQfmCcUXsNVLeeyqRfrIqM2HnpbKx9snEAYr1g
         y0RcSOkEyQPv/NZaFIATJdVZ6gMjFrtWmvFq4k5kLZ3oWv4PZCASV5bXS+alnVLu0/aO
         FL7L+DTHc5b3gI8L5ZkWACrrGIuQm19yWODwlVVPj2stuXmM/djOHJgo5x23FEEWqdw+
         W3Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501887; x=1798106687;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aH9GFPM9NCVJsjcdf0JvElQ4M/DGsiQUJDKP4XiFit8=;
        b=db+Xyt7CqVoLUxQGv36iNDGCIbgOb7zZhtGJFGfdKCk0s+vdwiSjNdONc+ocvroLmK
         U9IEFILwhkteEiB7ZYWc0B1M4fR54SKk+bXmaBT9cjdlAXkaIxKe+f+jkpx6T08FHyi3
         TccjURkDEIJF60eYTnGR3lVdVNpP/BfW4uTS2UvPKlcN3ahuOgvBAYIjSHlk2umPA6Em
         womKFEY8itN3prQKdSZl9uSq+LgZznY5CRdGRYOrYg/HE2MYvcHLpsfyJChnVoYQfm9W
         CfbVmmuEaqAyw8H/t748za6Kq9zfmP27QW1vBtLx66UR22lvd70aai6utI0/fNkWujgT
         vwKw==
X-Forwarded-Encrypted: i=1; AL+hErFHJe+jEYNzWgIHHKC6Rk5KxdTGJD15AZ2+j2Dh2UOr/aSwkbjoelA4vrgawJCCwkao8MWaJky4yfgYZBs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmkTdoUKGUMOJoh5rDrXxTDWAPsIdUpPC4u5TCrjAPC+QnN0pa
	gJ9nDoPAM0y8Ihp77wLkM/LUQEsDPLQ2VSIMTxE/1YlmZG06izikfz+U3fH2mNiJZ6/1xSvABum
	BVOtPvGvoa8TbTv2FgZEx0U9Y8hTWT3QmWG7eR7DdPLfBUgMH8NP1iv/We4RvtWAHnto=
X-Gm-Gg: AZFdTZdRBmHDQ3FNhhaYVkj21A01lWdO77hwWmyQoqLaazRNsqNa5qF8uOECTZcyJ+7
	EN9n6poVi0L9cbb+P2Oan3bQdt9uuoqVpwzGyC3eb7P1ZyUUISqx5tpMROtQJJUqAY6pqL148rK
	4f42p3oHBArYKMhExpCsLu348oy9W8Ap89clrmfvjCeq6bHY/xGI3pRawgIhtfRc4cVOla4o2kM
	0FU0IrOd0wlmrvB+pnVfKwCmzRsx9eg79rHZhD/9Anr1DMJCpRp4ksLuOahm4mqYm2+LpHGtBOZ
	VEd2zR3bCznjAfOl+FJ8luijBTda4Z0K6JK+xEpS2b3BljLWWKqCBHsXYPG1JUMIv+Ra2Azlloz
	w1JKgFolQ1lYBuYNuZk0WQxQUZ/6K2rJ/cCld1Ml5s++/+4DU0Q5n6J/4Ha1mK2WAnG6/WQWzBW
	PsSmGbKxj8lW7El+0NX7pzY97ExrGO3TdoTXise6aTD3cW+pYrUg==
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr13871505ad.43.1797501886728;
        Thu, 17 Dec 2026 02:04:46 -0800 (PST)
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr13870985ad.43.1797501885799;
        Thu, 17 Dec 2026 02:04:45 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:45 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:30 +0800
Subject: [PATCH v27 7/8] coresight: ctcu: enable byte-cntr for TMC ETR
 devices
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-7-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=44191;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=cDylsejbWskMT3rileEiR94EcovPsu4rSkYOhnoRPJU=;
 b=iWzLarqlfuMLrV3j6wfIekChJtU0pjJuJR2Q9AvEgUDXChVzOX5PLcEIwNPixsWpnH39ay3Yt
 xZ/QptgcCbMCYmagBwyHFJh0aYEmixYNoPLQa2VUT3SooyYIadz0ZMu
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: KD_SJeHvh6NcNexbJ94VpWuxqGvUE4HG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX5CfLxgZ02HOl
 /MXncHSyRp5LNdyjgrp3le2jrHwZhEaxLelf6uIawLDR3f1gJd2GdIrgjnX6xfj9/+T0mMddSlA
 DjUx1iggWF6Xn37dvMwWWapnLHaR4CfqUe9q+v+ye7aiaZhvp92/BIzXYOG+xUuso3SYVPmTTF5
 q+DKEbnGsM0cp2XoVchLNL+7JK9YkoyX/azJRPyAXUCemBj/9pV59jdORiNPYNOOIMT/FoMMqYW
 EY8I2+HTe3ZdyMoN+z6SnnMQvbboktjvjEX4pZKlFlBUH+++VhklG9EhmKNu5Xh/6xnb8Fx/WxP
 EJ1IoNSEnCrgDXj1kwJlDCuRG88H65hIbIdOQ9ZTe9nC3dk/Ovgug+AIHEJ2w/d1a/R8cjhzRFy
 +DIO8qxlCOAmRHTiae6LOq8uQfS+WtSpvd1nkL2g+0E4z9TfWbzVy3urVLAs2N7hjqlQwoJYdb1
 K8L1ORMsVx/KpKkDjJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX4fnhcdY5Ll90
 D0FUatNbYO8RFH6jJ1hXCKdJhpyJ3km5YRmBRC8siFmkTzucUxsHhNJCQjgbEdaeUvLRtyoJrTi
 cuZMkL2ixY7wWiqSomIs9TYfD9HXeH4=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23b3c0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xBiURY3pdGzjhKddkX4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: KD_SJeHvh6NcNexbJ94VpWuxqGvUE4HG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

The byte-cntr function provided by the CTCU device is used to transfer data
from the ETR buffer to the userspace. An interrupt is triggered if the data
size exceeds the threshold set in the BYTECNTRVAL register. The interrupt
handler counts the number of triggered interruptions and the read function
will read the data from the synced ETR buffer.

When the current etr_buf is nearly full or the timeout is triggered, the
ETR is switched to the other etr_buf of the etr_buf_list and the synced
etr_buf becomes available for reading, while the ETR keeps tracing. Once
the trace has been stopped, the last etr_buf is read by the generic sysfs
read of the TMC.

The byte-cntr read is exclusive with the generic sysfs read of the TMC. It
is used only when it is enabled for the ETR, otherwise the TMC falls back
to its original read.

Byte-cntr workflow:
start -> ctcu_enable(ctcu_byte_cntr_start) -> tmc_enable_etr_sink ->
tmc_read_prepare_etr(jump to tmc_read_prepare_byte_cntr) ->
tmc_etr_get_sysfs_trace(jump to tmc_byte_cntr_get_data) ->
tmc_disable_etr_sink -> ctcu_disable(ctcu_byte_cntr_stop) ->
tmc_read_unprepare_etr(jump to tmc_read_unprepare_byte_cntr) -> finish

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../ABI/testing/sysfs-bus-coresight-devices-ctcu   |  15 +
 drivers/hwtracing/coresight/Makefile               |   2 +-
 .../hwtracing/coresight/coresight-ctcu-byte-cntr.c | 539 +++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c  | 176 ++++++-
 drivers/hwtracing/coresight/coresight-ctcu.h       |  99 +++-
 drivers/hwtracing/coresight/coresight-tmc-core.c   |   3 +-
 drivers/hwtracing/coresight/coresight-tmc-etr.c    | 141 +++++-
 drivers/hwtracing/coresight/coresight-tmc.h        |   7 +
 8 files changed, 954 insertions(+), 28 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-ctcu b/Documentation/ABI/testing/sysfs-bus-coresight-devices-ctcu
new file mode 100644
index 000000000000..579769a6b346
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-ctcu
@@ -0,0 +1,15 @@
+What:           /sys/bus/coresight/devices/<ctcu-name>/irq_enabled[0:1]
+Date:           December 2026
+KernelVersion:  7.6
+Contact:        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>; Jinlong Mao <jinlong.mao@oss.qualcomm.com>; Jie Gan <jie.gan@oss.qualcomm.com>
+Description:
+		(RW) Configure the flag to enable interrupt to count data during CTCU enablement.
+		An interrupt is generated when the data size exceeds the value set in the IRQ register.
+		The byte-cntr function is started when the trace path is enabled with the
+		value set to 1. The value can't be changed while the byte-cntr is running or
+		while the byte-cntr read of the ETR is in progress. Changing it while tracing
+		without byte-cntr doesn't start byte-cntr for the running trace.
+		The byte-cntr function needs a buffer_size of the ETR of at least
+		1 MiB, the ETR is read with the generic read otherwise.
+		0 : disable
+		1 : enable
diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
index ab16d06783a5..821a1b06b20c 100644
--- a/drivers/hwtracing/coresight/Makefile
+++ b/drivers/hwtracing/coresight/Makefile
@@ -55,5 +55,5 @@ coresight-cti-y := coresight-cti-core.o	coresight-cti-platform.o \
 obj-$(CONFIG_ULTRASOC_SMB) += ultrasoc-smb.o
 obj-$(CONFIG_CORESIGHT_DUMMY) += coresight-dummy.o
 obj-$(CONFIG_CORESIGHT_CTCU) += coresight-ctcu.o
-coresight-ctcu-y := coresight-ctcu-core.o
+coresight-ctcu-y := coresight-ctcu-core.o coresight-ctcu-byte-cntr.o
 obj-$(CONFIG_CORESIGHT_KUNIT_TESTS) += coresight-kunit-tests.o
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
new file mode 100644
index 000000000000..ab23448ca544
--- /dev/null
+++ b/drivers/hwtracing/coresight/coresight-ctcu-byte-cntr.c
@@ -0,0 +1,539 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/coresight.h>
+#include <linux/device.h>
+#include <linux/fs.h>
+#include <linux/interrupt.h>
+#include <linux/mutex.h>
+#include <linux/of_irq.h>
+#include <linux/pm_runtime.h>
+#include <linux/uaccess.h>
+
+#include "coresight-ctcu.h"
+#include "coresight-priv.h"
+#include "coresight-tmc.h"
+
+/*
+ * The byte-cntr sysfs ops are shared by all the CTCU devices, so they are
+ * registered by the first CTCU with byte-cntr and removed with the last one.
+ */
+static DEFINE_MUTEX(byte_cntr_ops_lock);
+static int byte_cntr_ops_users;
+
+/*
+ * Drop the ops user of the CTCU device, only once for each device. It's called
+ * before the CTCU device is unregistered, so that the ops can't be used with a
+ * device which is being freed, and again by the devres action.
+ */
+void ctcu_byte_cntr_put_ops(struct ctcu_drvdata *drvdata)
+{
+	guard(mutex)(&byte_cntr_ops_lock);
+	if (!drvdata->byte_cntr_ops_held)
+		return;
+
+	drvdata->byte_cntr_ops_held = false;
+	if (!--byte_cntr_ops_users)
+		tmc_etr_reset_byte_cntr_sysfs_ops();
+}
+
+static void ctcu_byte_cntr_put_ops_action(void *data)
+{
+	ctcu_byte_cntr_put_ops(data);
+}
+
+static irqreturn_t byte_cntr_handler(int irq, void *data)
+{
+	struct ctcu_byte_cntr *byte_cntr_data = data;
+	atomic_t *irq_cnt = &byte_cntr_data->irq_cnt;
+
+	/*
+	 * The count is only reset when the etr_buf is switched, count up to a
+	 * full etr_buf so it can't overflow while no reader switches it. The
+	 * reader only waits for the etr_buf to be almost full, wake it up once.
+	 */
+	if (atomic_read(irq_cnt) < MAX_IRQ_CNT &&
+	    atomic_inc_return(irq_cnt) == MAX_IRQ_CNT - 1)
+		wake_up(&byte_cntr_data->wq);
+
+	return IRQ_HANDLED;
+}
+
+static void ctcu_cfg_byte_cntr_reg(struct ctcu_drvdata *drvdata, u32 val,
+				   u32 offset)
+{
+	/* A one value for IRQCTRL register represents 8 bytes */
+	ctcu_program_register(drvdata, val / 8, offset);
+}
+
+static struct ctcu_byte_cntr *ctcu_get_byte_cntr(struct coresight_device *ctcu,
+						 struct coresight_device *etr)
+{
+	struct ctcu_byte_cntr *byte_cntr_data;
+	struct ctcu_drvdata *drvdata;
+	int port;
+
+	/* The ETR may not be connected to a CTCU device */
+	if (!ctcu)
+		return NULL;
+
+	drvdata = dev_get_drvdata(ctcu->dev.parent);
+	port = coresight_get_in_port(etr, ctcu);
+	if (port < 0 || port >= ETR_MAX_NUM)
+		return NULL;
+
+	byte_cntr_data = &drvdata->byte_cntr_data[port];
+	/* The port is not initialized by ctcu_byte_cntr_init() */
+	if (!byte_cntr_data->ctcu_drvdata)
+		return NULL;
+
+	return byte_cntr_data;
+}
+
+/*
+ * tmc_byte_cntr_get_data() - reads data from the deactivated and filled buffer.
+ * The byte-cntr reading work reads data from the deactivated and filled buffer.
+ * The read operation waits for a buffer to become available, either filled or
+ * upon timeout, and then reads trace data from the synced buffer.
+ */
+static ssize_t tmc_byte_cntr_get_data(struct tmc_drvdata *etr_drvdata, loff_t pos,
+				      size_t len, char **bufpp)
+{
+	struct coresight_device *ctcu = tmc_etr_get_ctcu_device(etr_drvdata);
+	struct device *dev = &etr_drvdata->csdev->dev;
+	struct ctcu_byte_cntr *byte_cntr_data;
+	struct etr_buf *sysfs_buf;
+	atomic_t *irq_cnt;
+	ssize_t actual;
+	int ret, cnt;
+
+	/* No byte-cntr read session, let the caller use the generic read */
+	byte_cntr_data = ctcu_get_byte_cntr(ctcu, etr_drvdata->csdev);
+	if (!byte_cntr_data || !READ_ONCE(byte_cntr_data->irq_enabled) ||
+	    !READ_ONCE(byte_cntr_data->reading))
+		return -EINVAL;
+
+	/*
+	 * A zero-length read must not be treated as the end of the buffer,
+	 * otherwise the unread data of the current buffer would be dropped.
+	 */
+	if (!len)
+		return 0;
+
+	/*
+	 * Serialize the readers to protect the buf_node. Like the generic read,
+	 * concurrent readers of one file descriptor are not supported: the data
+	 * is copied and the position is updated by tmc_read() without the lock,
+	 * so they can't get a meaningful trace sequence.
+	 */
+	ACQUIRE(mutex_intr, read_guard)(&byte_cntr_data->read_lock);
+	ret = ACQUIRE_ERR(mutex_intr, &read_guard);
+	if (ret)
+		return ret;
+
+	irq_cnt = &byte_cntr_data->irq_cnt;
+
+wait_buffer:
+	if (!byte_cntr_data->buf_node) {
+		ret = wait_event_interruptible_timeout(byte_cntr_data->wq,
+				(atomic_read(irq_cnt) >= MAX_IRQ_CNT - 1) ||
+				!READ_ONCE(byte_cntr_data->enable),
+				BYTE_CNTR_TIMEOUT);
+		if (ret < 0)
+			return ret;
+		/*
+		 * The current etr_buf is almost full or timeout is triggered,
+		 * so switch the buffer and mark the switched buffer as reading.
+		 */
+		if (READ_ONCE(byte_cntr_data->enable)) {
+			/*
+			 * Get the interrupt count of the current etr_buf and
+			 * reset it for the next one before the switch, so the
+			 * interrupts of the next etr_buf are not dropped. An
+			 * interrupt raised before the switch is counted for the
+			 * next etr_buf, which only makes its switch earlier.
+			 */
+			cnt = atomic_xchg(irq_cnt, 0);
+			byte_cntr_data->buf_node =
+				tmc_etr_switch_buf_node(etr_drvdata);
+			if (!byte_cntr_data->buf_node) {
+				/* The current etr_buf is still in use */
+				atomic_add(cnt, irq_cnt);
+				/*
+				 * The sink has stopped, let the generic read
+				 * handle the last etr_buf.
+				 */
+				if (coresight_get_mode(etr_drvdata->csdev) != CS_MODE_SYSFS)
+					return 0;
+
+				dev_err(dev, "Switch buffer failed for the byte-cntr\n");
+				return -ENOMEM;
+			}
+
+			if (cnt >= MAX_IRQ_CNT)
+				dev_warn(dev, "Data overwrite happened\n");
+		} else {
+			/*
+			 * The byte-cntr is stopped while the sink is still
+			 * running, i.e. the CTCU device is removed. The generic
+			 * read can't be used then as the buffer in use is not
+			 * synced yet, end the reading.
+			 */
+			if (coresight_get_mode(etr_drvdata->csdev) == CS_MODE_SYSFS)
+				return -ENODEV;
+
+			/* Exit byte-cntr reading */
+			return 0;
+		}
+	}
+
+	pos = byte_cntr_data->buf_node->pos;
+	sysfs_buf = byte_cntr_data->buf_node->sysfs_buf;
+	actual = tmc_etr_read_sysfs_buf(sysfs_buf, pos, len, bufpp);
+	if (actual <= 0) {
+		/* Reset buf_node upon reading is finished or failed */
+		byte_cntr_data->buf_node->reading = false;
+		byte_cntr_data->buf_node = NULL;
+
+		/*
+		 * Nothing in the buffer, waiting for the next buffer
+		 * to be filled.
+		 */
+		if (actual == 0)
+			goto wait_buffer;
+	}
+
+	return actual;
+}
+
+static int tmc_read_prepare_byte_cntr(struct tmc_drvdata *etr_drvdata)
+{
+	struct coresight_device *ctcu = tmc_etr_get_ctcu_device(etr_drvdata);
+	struct ctcu_byte_cntr *byte_cntr_data;
+	int ret = 0, powered;
+
+	byte_cntr_data = ctcu_get_byte_cntr(ctcu, etr_drvdata->csdev);
+	if (!byte_cntr_data)
+		return -EINVAL;
+
+	/*
+	 * A generic read session is in progress, don't mark byte-cntr as
+	 * reading even temporarily as it misleads the reader of that session.
+	 */
+	if (READ_ONCE(etr_drvdata->reading))
+		return -EBUSY;
+
+	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
+		/*
+		 * A byte-cntr read session is in progress. Check it before the
+		 * sink mode, so that the generic read can't be used in the
+		 * middle of the session either, while its etr_buf_list is not
+		 * set up or cleaned yet.
+		 */
+		if (byte_cntr_data->reading)
+			return -EBUSY;
+
+		/* byte-cntr is operating with SYSFS mode being enabled only */
+		if (coresight_get_mode(etr_drvdata->csdev) != CS_MODE_SYSFS)
+			return -EINVAL;
+
+		/*
+		 * irq_enabled can only be changed with the lock held and reading
+		 * cleared, so check it here to keep it stable once reading is set.
+		 */
+		if (!byte_cntr_data->irq_enabled)
+			return -EINVAL;
+
+		/* byte_cntr_data->enable may race with ctcu_platform_remove() */
+		if (!byte_cntr_data->enable)
+			return -ENODEV;
+
+		/*
+		 * Pin the module for the whole read session, so that rmmod
+		 * fails instead of blocking in ctcu_platform_remove() until the
+		 * file is closed.
+		 */
+		if (!try_module_get(THIS_MODULE))
+			return -ENODEV;
+
+		reinit_completion(&byte_cntr_data->session_done);
+		byte_cntr_data->reading = true;
+	}
+
+	/* Setup an available etr_buf_list for byte-cntr */
+	ret = tmc_create_etr_buf_list(etr_drvdata, 2);
+	if (ret) {
+		/*
+		 * The path keeps the CTCU powered while byte-cntr is enabled,
+		 * unless a generic read kept the sink enabled when the path was
+		 * disabled. Get the power state out of the raw spinlock, it
+		 * takes a spinlock_t.
+		 */
+		powered = pm_runtime_get_if_active(byte_cntr_data->ctcu_drvdata->dev);
+
+		/*
+		 * reading was set before the sleeping allocations, so
+		 * ctcu_platform_remove() may be waiting for the session to end.
+		 * Complete the session with reading cleared in one critical
+		 * section, so that a new session can't start in between.
+		 */
+		scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
+			/*
+			 * The byte-cntr can't serve the trace, e.g. the buffer
+			 * is of the reserved mode, and the generic read is used
+			 * instead. Stop the byte-cntr now, otherwise
+			 * ctcu_byte_cntr_stop() skips it if the path is
+			 * disabled with the generic read still open.
+			 */
+			if (ret == -EINVAL && byte_cntr_data->enable) {
+				if (powered > 0)
+					ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata,
+							       0, byte_cntr_data->irq_ctrl_offset);
+				byte_cntr_data->enable = false;
+			}
+			byte_cntr_data->reading = false;
+			complete_all(&byte_cntr_data->session_done);
+		}
+
+		if (powered > 0)
+			pm_runtime_put(byte_cntr_data->ctcu_drvdata->dev);
+		module_put(THIS_MODULE);
+		return ret;
+	}
+
+	/*
+	 * The byte-cntr register is configured and the interrupts are counted
+	 * since the path was enabled, so irq_cnt is not reset here.
+	 */
+	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock)
+		byte_cntr_data->buf_node = NULL;
+	/*
+	 * enable_irq_wake() may sleep on slow-bus irqchips, call it unlocked.
+	 * It fails if the irqchip can't wake up the system, which only means the
+	 * IRQ isn't a wakeup source, so don't fail the open but don't disable
+	 * it on the close then.
+	 */
+	byte_cntr_data->irq_wake = !enable_irq_wake(byte_cntr_data->irq);
+
+	return 0;
+}
+
+static int tmc_read_unprepare_byte_cntr(struct tmc_drvdata *etr_drvdata)
+{
+	struct coresight_device *ctcu = tmc_etr_get_ctcu_device(etr_drvdata);
+	struct ctcu_byte_cntr *byte_cntr_data;
+
+	/*
+	 * Do the unprepare operation only when the byte_cntr_data->reading
+	 * is truly set
+	 */
+	byte_cntr_data = ctcu_get_byte_cntr(ctcu, etr_drvdata->csdev);
+	if (!byte_cntr_data || !byte_cntr_data->irq_enabled ||
+	    !byte_cntr_data->reading)
+		return -EINVAL;
+
+	/*
+	 * Drop the buf_node before the list is freed, as a reader which enters
+	 * while reading is still set must not use the freed node.
+	 */
+	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock)
+		byte_cntr_data->buf_node = NULL;
+
+	tmc_clean_etr_buf_list(etr_drvdata);
+
+	/* disable_irq_wake() may sleep on slow-bus irqchips, call it unlocked */
+	if (byte_cntr_data->irq_wake) {
+		disable_irq_wake(byte_cntr_data->irq);
+		byte_cntr_data->irq_wake = false;
+	}
+
+	/*
+	 * The byte-cntr register is not accessed here: the trace path, which
+	 * keeps the CTCU powered, may have been released already. It is reset
+	 * when the path is disabled.
+	 */
+	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
+		byte_cntr_data->reading = false;
+		/*
+		 * Complete the session with reading cleared in one critical
+		 * section, so that a new session can't start in between.
+		 * ctcu_platform_remove() may free byte_cntr_data after this,
+		 * don't use it anymore.
+		 */
+		complete_all(&byte_cntr_data->session_done);
+	}
+
+	module_put(THIS_MODULE);
+
+	return 0;
+}
+
+static const struct tmc_sysfs_ops byte_cntr_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_byte_cntr,
+	.read_unprepare	= tmc_read_unprepare_byte_cntr,
+	.get_trace_data	= tmc_byte_cntr_get_data,
+	.owner		= THIS_MODULE,
+};
+
+/* Start the byte-cntr function when the path is enabled. */
+void ctcu_byte_cntr_start(struct coresight_device *csdev, struct coresight_path *path)
+{
+	struct coresight_device *sink = coresight_get_sink(path);
+	struct tmc_drvdata *etr_drvdata;
+	struct ctcu_byte_cntr *byte_cntr_data;
+	enum etr_mode etr_mode;
+	unsigned long size;
+
+	byte_cntr_data = ctcu_get_byte_cntr(csdev, sink);
+	if (!byte_cntr_data)
+		return;
+
+	etr_drvdata = dev_get_drvdata(sink->dev.parent);
+	guard(raw_spinlock_irqsave)(&byte_cntr_data->spin_lock);
+	/*
+	 * Don't start byte-cntr function when irq_enabled is not set, or when
+	 * the CTCU device is being removed. A byte-cntr read session of the
+	 * previous trace doesn't matter: while its etr_buf_list exists the sink
+	 * can't be enabled, and ctcu_byte_cntr_stop() stops the byte-cntr when
+	 * the enabling of the path fails. Once the list is cleaned the session
+	 * is ending, and the new trace must have the byte-cntr started for its
+	 * own read session.
+	 */
+	if (!byte_cntr_data->irq_enabled || byte_cntr_data->removing)
+		return;
+
+	/*
+	 * The etr_bufs of the reserved mode share one memory region, and the
+	 * CATU is only programmed with the etr_buf of the CATU mode when the
+	 * path is enabled, so they can't be switched by byte-cntr.
+	 */
+	etr_mode = READ_ONCE(etr_drvdata->etr_mode);
+	if (etr_mode == ETR_MODE_RESRV || etr_mode == ETR_MODE_CATU)
+		return;
+
+	/*
+	 * Don't start byte-cntr if the sink is already in use, the sink is
+	 * enabled after the CTCU helper. If it's enabled by another path, the
+	 * byte-cntr is started or not with the first path, and
+	 * ctcu_byte_cntr_stop() does the same check. The buffer_size may also
+	 * have been changed since then while the etr_buf in use is not. If it's
+	 * used by perf, the enabling of the sink fails.
+	 */
+	if (coresight_get_mode(sink) != CS_MODE_DISABLED)
+		return;
+
+	/*
+	 * buffer_size can be written at any time, read it once. A small buffer
+	 * would raise the interrupt too often, use the generic read then.
+	 */
+	size = READ_ONCE(etr_drvdata->size);
+	if (size < BYTE_CNTR_MIN_BUF_SIZE)
+		return;
+
+	/* A new trace starts with an empty etr_buf */
+	atomic_set(&byte_cntr_data->irq_cnt, 0);
+
+	/*
+	 * Configure the byte-cntr register to enable IRQ while the path is
+	 * enabled, the CTCU is powered then. The configured size is 5% of the
+	 * buffer_size.
+	 */
+	ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata, size / MAX_IRQ_CNT,
+			       byte_cntr_data->irq_ctrl_offset);
+	byte_cntr_data->enable = true;
+}
+
+/* Stop the byte-cntr function when the path is disabled. */
+void ctcu_byte_cntr_stop(struct coresight_device *csdev, struct coresight_path *path)
+{
+	struct coresight_device *sink = coresight_get_sink(path);
+	struct ctcu_byte_cntr *byte_cntr_data;
+
+	/*
+	 * byte-cntr is never started for a perf path, which is the only one
+	 * with a handle. Its disable runs in the atomic context of perf, where
+	 * the waitqueue can't be used.
+	 */
+	if (path->handle)
+		return;
+
+	if (coresight_get_mode(sink) == CS_MODE_SYSFS)
+		return;
+
+	byte_cntr_data = ctcu_get_byte_cntr(csdev, sink);
+	if (!byte_cntr_data)
+		return;
+
+	scoped_guard(raw_spinlock_irqsave, &byte_cntr_data->spin_lock) {
+		/*
+		 * Configure the byte-cntr register to disable IRQ before the
+		 * path is released, the CTCU is still powered.
+		 */
+		if (byte_cntr_data->enable)
+			ctcu_cfg_byte_cntr_reg(byte_cntr_data->ctcu_drvdata, 0,
+					       byte_cntr_data->irq_ctrl_offset);
+		byte_cntr_data->enable = false;
+	}
+
+	/* Wake up the blocked reader, which exits the byte-cntr reading */
+	wake_up(&byte_cntr_data->wq);
+}
+
+int ctcu_byte_cntr_init(struct device *dev, struct ctcu_drvdata *drvdata, int etr_num)
+{
+	struct ctcu_byte_cntr *byte_cntr_data;
+	struct device_node *nd = dev->of_node;
+	int irq_num, ret, i, irq_registered = 0;
+
+	for (i = 0; i < etr_num; i++) {
+		byte_cntr_data = &drvdata->byte_cntr_data[i];
+		/*
+		 * Initialize the lock and the waitqueue before requesting the
+		 * IRQ, and for every port as ctcu_platform_remove() uses them
+		 * even if the IRQ of the port is not registered.
+		 */
+		byte_cntr_data->ctcu_drvdata = drvdata;
+		init_waitqueue_head(&byte_cntr_data->wq);
+		raw_spin_lock_init(&byte_cntr_data->spin_lock);
+		mutex_init(&byte_cntr_data->read_lock);
+		init_completion(&byte_cntr_data->session_done);
+		/* No read session in progress */
+		complete_all(&byte_cntr_data->session_done);
+
+		irq_num = of_irq_get(nd, i);
+		if (irq_num == -EPROBE_DEFER)
+			return irq_num;
+		/* The interrupts are optional, byte-cntr isn't supported then */
+		if (irq_num <= 0) {
+			dev_dbg(dev, "No IRQ for port%d, byte-cntr disabled\n", i);
+			continue;
+		}
+
+		ret = devm_request_irq(dev, irq_num, byte_cntr_handler, 0,
+				       dev_name(dev), byte_cntr_data);
+		if (ret) {
+			dev_err(dev, "Failed to register IRQ for port%d\n", i);
+			continue;
+		}
+
+		byte_cntr_data->irq = irq_num;
+		irq_registered++;
+	}
+
+	if (!irq_registered)
+		return 0;
+
+	scoped_guard(mutex, &byte_cntr_ops_lock) {
+		tmc_etr_set_byte_cntr_sysfs_ops(&byte_cntr_sysfs_ops);
+		byte_cntr_ops_users++;
+		drvdata->byte_cntr_ops_held = true;
+	}
+
+	/*
+	 * Drop the ops user when the CTCU device is removed or probe fails. The
+	 * action is called at once if it can't be added, so fail the probe then.
+	 */
+	return devm_add_action_or_reset(dev, ctcu_byte_cntr_put_ops_action, drvdata);
+}
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index d3aea32f822b..3200f641c000 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Copyright (c) 2024-2025 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2024-2026 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/clk.h>
@@ -18,6 +19,7 @@
 
 #include "coresight-ctcu.h"
 #include "coresight-priv.h"
+#include "coresight-tmc.h"
 
 #define ctcu_writel(drvdata, val, offset)	__raw_writel((val), drvdata->base + offset)
 #define ctcu_readl(drvdata, offset)		__raw_readl(drvdata->base + offset)
@@ -43,17 +45,21 @@
 
 #define CTCU_ATID_REG_BIT(traceid)	(traceid % 32)
 #define CTCU_ATID_REG_SIZE		0x10
+#define CTCU_ETR0_IRQCTRL               0x6c
+#define CTCU_ETR1_IRQCTRL               0x70
 #define CTCU_ETR0_ATID0			0xf8
 #define CTCU_ETR1_ATID0			0x108
 
 static const struct ctcu_etr_config sa8775p_etr_cfgs[] = {
 	{
-		.atid_offset	= CTCU_ETR0_ATID0,
-		.port_num	= 0,
+		.atid_offset		= CTCU_ETR0_ATID0,
+		.irq_ctrl_offset	= CTCU_ETR0_IRQCTRL,
+		.port_num		= 0,
 	},
 	{
-		.atid_offset	= CTCU_ETR1_ATID0,
-		.port_num	= 1,
+		.atid_offset		= CTCU_ETR1_ATID0,
+		.irq_ctrl_offset	= CTCU_ETR1_IRQCTRL,
+		.port_num		= 1,
 	},
 };
 
@@ -62,6 +68,94 @@ static const struct ctcu_config sa8775p_cfgs = {
 	.num_etr_config	= ARRAY_SIZE(sa8775p_etr_cfgs),
 };
 
+/*
+ * The register access is unlocked and locked in the same way as the ATID
+ * register, so serialise them with drvdata->spin_lock. Otherwise one side may
+ * lock the registers between the unlock and the write of the other side.
+ */
+void ctcu_program_register(struct ctcu_drvdata *drvdata, u32 val, u32 offset)
+{
+	guard(raw_spinlock_irqsave)(&drvdata->spin_lock);
+	CS_UNLOCK(drvdata->base);
+	ctcu_writel(drvdata, val, offset);
+	CS_LOCK(drvdata->base);
+}
+
+static ssize_t irq_enabled_show(struct device *dev,
+				struct device_attribute *attr,
+				char *buf)
+{
+	struct ctcu_byte_cntr_irq_attribute *irq_attr =
+		container_of(attr, struct ctcu_byte_cntr_irq_attribute, attr);
+	struct ctcu_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	u8 port = irq_attr->port;
+
+	if (!drvdata->byte_cntr_data[port].irq_ctrl_offset)
+		return -EINVAL;
+
+	return sysfs_emit(buf, "%u\n",
+			(unsigned int)READ_ONCE(drvdata->byte_cntr_data[port].irq_enabled));
+}
+
+static ssize_t irq_enabled_store(struct device *dev,
+				 struct device_attribute *attr,
+				 const char *buf,
+				 size_t size)
+{
+	struct ctcu_byte_cntr_irq_attribute *irq_attr =
+		container_of(attr, struct ctcu_byte_cntr_irq_attribute, attr);
+	struct ctcu_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	u8 port = irq_attr->port;
+	unsigned long val;
+
+	if (kstrtoul(buf, 0, &val))
+		return -EINVAL;
+
+	guard(raw_spinlock_irqsave)(&drvdata->byte_cntr_data[port].spin_lock);
+	if (drvdata->byte_cntr_data[port].reading ||
+	    drvdata->byte_cntr_data[port].enable)
+		return -EBUSY;
+	else if (drvdata->byte_cntr_data[port].irq_ctrl_offset)
+		drvdata->byte_cntr_data[port].irq_enabled = !!val;
+
+	return size;
+}
+
+static umode_t irq_enabled_is_visible(struct kobject *kobj,
+				      struct attribute *attr, int n)
+{
+	struct device_attribute *dev_attr =
+		container_of(attr, struct device_attribute, attr);
+	struct ctcu_byte_cntr_irq_attribute *irq_attr =
+		container_of(dev_attr, struct ctcu_byte_cntr_irq_attribute, attr);
+	struct device *dev = kobj_to_dev(kobj);
+	struct ctcu_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	u8 port = irq_attr->port;
+
+	/* Expose irq_enabled only for the ports with a registered IRQ */
+	if (drvdata && drvdata->byte_cntr_data[port].irq_ctrl_offset &&
+	    drvdata->byte_cntr_data[port].irq)
+		return attr->mode;
+
+	return 0;
+}
+
+static struct attribute *ctcu_attrs[] = {
+	ctcu_byte_cntr_irq_rw(0),
+	ctcu_byte_cntr_irq_rw(1),
+	NULL,
+};
+
+static struct attribute_group ctcu_attr_grp = {
+	.attrs = ctcu_attrs,
+	.is_visible = irq_enabled_is_visible,
+};
+
+static const struct attribute_group *ctcu_attr_grps[] = {
+	&ctcu_attr_grp,
+	NULL,
+};
+
 static void ctcu_program_atid_register(struct ctcu_drvdata *drvdata, u32 reg_offset,
 				       u8 bit, bool enable)
 {
@@ -140,11 +234,23 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 static int ctcu_enable(struct coresight_device *csdev, enum cs_mode mode,
 		       struct coresight_path *path)
 {
-	return ctcu_set_etr_traceid(csdev, path, true);
+	int ret;
+
+	ret = ctcu_set_etr_traceid(csdev, path, true);
+	/*
+	 * Byte-cntr works in sysfs mode only. Start it once the trace ID is set,
+	 * as ctcu_disable() won't be called to stop it if the enabling failed.
+	 */
+	if (!ret && mode == CS_MODE_SYSFS)
+		ctcu_byte_cntr_start(csdev, path);
+
+	return ret;
 }
 
 static int ctcu_disable(struct coresight_device *csdev, struct coresight_path *path)
 {
+	ctcu_byte_cntr_stop(csdev, path);
+
 	return ctcu_set_etr_traceid(csdev, path, false);
 }
 
@@ -195,7 +301,12 @@ static int ctcu_probe(struct platform_device *pdev)
 			for (i = 0; i < cfgs->num_etr_config; i++) {
 				etr_cfg = &cfgs->etr_cfgs[i];
 				drvdata->atid_offset[i] = etr_cfg->atid_offset;
+				drvdata->byte_cntr_data[i].irq_ctrl_offset =
+					etr_cfg->irq_ctrl_offset;
 			}
+			ret = ctcu_byte_cntr_init(dev, drvdata, cfgs->num_etr_config);
+			if (ret)
+				return ret;
 		}
 	}
 
@@ -209,6 +320,7 @@ static int ctcu_probe(struct platform_device *pdev)
 	desc.dev = dev;
 	desc.ops = &ctcu_ops;
 	desc.access = CSDEV_ACCESS_IOMEM(base);
+	desc.groups = ctcu_attr_grps;
 	raw_spin_lock_init(&drvdata->spin_lock);
 
 	drvdata->csdev = coresight_register(&desc);
@@ -244,10 +356,62 @@ static int ctcu_platform_probe(struct platform_device *pdev)
 static void ctcu_platform_remove(struct platform_device *pdev)
 {
 	struct ctcu_drvdata *drvdata = platform_get_drvdata(pdev);
+	struct ctcu_byte_cntr *byte_cntr_data;
+	unsigned long flags;
+	int i;
 
 	if (WARN_ON(!drvdata))
 		return;
 
+	/*
+	 * Signal all active byte-cntr readers to exit, then wait for them to
+	 * finish before resetting the ops pointer and freeing driver data.
+	 * Without this, a reader blocked in wait_event_interruptible_timeout()
+	 * would access the freed ctcu_drvdata wait-queue head (use-after-free).
+	 *
+	 * The bind attributes are suppressed, so the device is only removed by
+	 * unloading the module. That fails while a path is enabled, a read
+	 * session is open or the ops are being called, as they all pin the
+	 * module, so the wait is only a safety net and is not expected to block.
+	 */
+	for (i = 0; i < ETR_MAX_NUM; i++) {
+		byte_cntr_data = &drvdata->byte_cntr_data[i];
+		/* The port was not initialized by ctcu_byte_cntr_init() */
+		if (!byte_cntr_data->irq)
+			continue;
+
+		raw_spin_lock_irqsave(&byte_cntr_data->spin_lock, flags);
+		/*
+		 * Set enable=false to signal teardown to racing readers, and
+		 * removing=true to keep a new path from enabling byte-cntr again.
+		 * The register is not accessed here: no path is enabled as it
+		 * pins the module, so the CTCU may be unpowered. The register is
+		 * reset by ctcu_byte_cntr_stop() when the path is disabled.
+		 */
+		byte_cntr_data->enable = false;
+		byte_cntr_data->removing = true;
+		raw_spin_unlock_irqrestore(&byte_cntr_data->spin_lock, flags);
+
+		/* Wake up the blocked reader, then wait for the session to end */
+		wake_up_all(&byte_cntr_data->wq);
+		wait_for_completion(&byte_cntr_data->session_done);
+
+		/*
+		 * The ending session completes it with the lock held. Take the
+		 * lock once more, to be sure that it has released the lock
+		 * before byte_cntr_data is freed.
+		 */
+		raw_spin_lock_irqsave(&byte_cntr_data->spin_lock, flags);
+		raw_spin_unlock_irqrestore(&byte_cntr_data->spin_lock, flags);
+	}
+
+	/*
+	 * No byte-cntr session is left and a new one can't start now. Stop the
+	 * tmc driver from calling the byte-cntr ops before the CTCU device is
+	 * unregistered and freed.
+	 */
+	ctcu_byte_cntr_put_ops(drvdata);
+
 	/*
 	 * Resume the device so its clocks are enabled again, balancing the
 	 * clk_disable_unprepare() that devm runs when the driver detaches.
diff --git a/drivers/hwtracing/coresight/coresight-ctcu.h b/drivers/hwtracing/coresight/coresight-ctcu.h
index e9594c38dd91..93ba72523796 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu.h
+++ b/drivers/hwtracing/coresight/coresight-ctcu.h
@@ -1,23 +1,36 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * Copyright (c) 2024-2025 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2024-2026 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #ifndef _CORESIGHT_CTCU_H
 #define _CORESIGHT_CTCU_H
+
+#include <linux/completion.h>
+#include <linux/mutex.h>
+#include <linux/sizes.h>
+#include <linux/time.h>
 #include "coresight-trace-id.h"
 
 /* Maximum number of supported ETR devices for a single CTCU. */
 #define ETR_MAX_NUM	2
 
+#define BYTE_CNTR_TIMEOUT	(3 * HZ)
+#define MAX_IRQ_CNT		20
+/* The interrupt is raised every 1/MAX_IRQ_CNT of the buffer, keep it rare */
+#define BYTE_CNTR_MIN_BUF_SIZE	SZ_1M
+
 /**
- * struct ctcu_etr_config
+ * struct ctcu_etr_config - ETR specific configuration of the CTCU device
  * @atid_offset:	offset to the ATID0 Register.
- * @port_num:		in-port number of CTCU device that connected to ETR.
+ * @port_num:		in-port number of the CTCU device that connected to ETR.
+ * @irq_ctrl_offset:    offset to the BYTECNTRVAL register.
  */
 struct ctcu_etr_config {
 	const u32 atid_offset;
 	const u32 port_num;
+	const u32 irq_ctrl_offset;
 };
 
 struct ctcu_config {
@@ -25,15 +38,79 @@ struct ctcu_config {
 	int num_etr_config;
 };
 
-struct ctcu_drvdata {
-	void __iomem		*base;
-	struct clk		*apb_clk;
-	struct device		*dev;
-	struct coresight_device	*csdev;
+/**
+ * struct ctcu_byte_cntr - byte-cntr data of a port of the CTCU device
+ * @enable:		indicates that byte_cntr function is enabled or not.
+ * @irq_enabled:	indicates that the interruption is enabled.
+ * @reading:		indicates that byte_cntr is reading.
+ * @removing:		indicates that the CTCU device is being removed.
+ * @irq:		allocated number of the IRQ.
+ * @irq_wake:		the IRQ is enabled as a wakeup source by the read session.
+ * @irq_cnt:		IRQ count number of the triggered interruptions.
+ * @wq:			waitqueue for reading data from ETR buffer.
+ * @spin_lock:		spinlock of the byte_cntr_data.
+ * @read_lock:		serializes the readers of the same byte-cntr session.
+ * @session_done:	completed when there is no read session in progress.
+ * @irq_ctrl_offset:	offset to the BYTECNTVAL Register.
+ * @ctcu_drvdata:	drvdata of the CTCU device.
+ * @buf_node:		etr_buf_node for reading.
+ */
+struct ctcu_byte_cntr {
+	bool			enable;
+	bool			irq_enabled;
+	bool			reading;
+	bool			removing;
+	int			irq;
+	bool			irq_wake;
+	atomic_t		irq_cnt;
+	wait_queue_head_t	wq;
 	raw_spinlock_t		spin_lock;
-	u32			atid_offset[ETR_MAX_NUM];
-	/* refcnt for each traceid of each sink */
-	u8			traceid_refcnt[ETR_MAX_NUM][CORESIGHT_TRACE_ID_RES_TOP];
+	struct mutex		read_lock;
+	struct completion	session_done;
+	u32			irq_ctrl_offset;
+	struct ctcu_drvdata	*ctcu_drvdata;
+	struct etr_buf_node	*buf_node;
 };
 
+struct ctcu_drvdata {
+	void __iomem			*base;
+	struct clk			*apb_clk;
+	struct device			*dev;
+	struct coresight_device		*csdev;
+	struct ctcu_byte_cntr		byte_cntr_data[ETR_MAX_NUM];
+	/* Protected by byte_cntr_ops_lock, set if the device is a user of the ops */
+	bool				byte_cntr_ops_held;
+	raw_spinlock_t			spin_lock;
+	u32				atid_offset[ETR_MAX_NUM];
+	/* refcnt for each traceid of each sink */
+	u8				traceid_refcnt[ETR_MAX_NUM][CORESIGHT_TRACE_ID_RES_TOP];
+};
+
+/**
+ * struct ctcu_byte_cntr_irq_attribute - sysfs attribute of the byte-cntr IRQ
+ * @attr:	The device attribute.
+ * @port:	port number.
+ */
+struct ctcu_byte_cntr_irq_attribute {
+	struct device_attribute	attr;
+	u8			port;
+};
+
+#define ctcu_byte_cntr_irq_rw(port)					\
+	(&((struct ctcu_byte_cntr_irq_attribute[]) {			\
+	   {								\
+		__ATTR(irq_enabled##port, 0644, irq_enabled_show,	\
+		irq_enabled_store),					\
+		port,							\
+	   }								\
+	})[0].attr.attr)
+
+void ctcu_program_register(struct ctcu_drvdata *drvdata, u32 val, u32 offset);
+
+/* Byte-cntr functions */
+void ctcu_byte_cntr_start(struct coresight_device *csdev, struct coresight_path *path);
+void ctcu_byte_cntr_stop(struct coresight_device *csdev, struct coresight_path *path);
+int ctcu_byte_cntr_init(struct device *dev, struct ctcu_drvdata *drvdata, int port_num);
+void ctcu_byte_cntr_put_ops(struct ctcu_drvdata *drvdata);
+
 #endif
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 976cb7958bed..42a089e69721 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -293,7 +293,8 @@ static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
 		return -EFAULT;
 	}
 
-	*ppos += actual;
+	if (!tmc_etr_update_buf_node_pos(drvdata, actual))
+		*ppos += actual;
 	dev_dbg(&drvdata->csdev->dev, "%zu bytes copied\n", actual);
 
 	return actual;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 569616f22999..a4b5f6999213 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -9,9 +9,11 @@
 #include <linux/dma-mapping.h>
 #include <linux/iommu.h>
 #include <linux/idr.h>
+#include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/refcount.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/types.h>
 #include <linux/vmalloc.h>
 #include "coresight-catu.h"
@@ -1168,6 +1170,34 @@ static int tmc_etr_enable_hw(struct tmc_drvdata *drvdata,
 	return rc;
 }
 
+/* Shared by the CTCU devices, set by the first one and reset by the last one. */
+static const struct tmc_sysfs_ops *byte_cntr_sysfs_ops;
+static DEFINE_SPINLOCK(byte_cntr_sysfs_ops_lock);
+
+/*
+ * Get the byte-cntr ops with their module pinned. The CTCU devices can only be
+ * removed by unloading the module, which fails while it's pinned, so the ops
+ * can't use a CTCU device which is being freed. Once the module is going, the
+ * generic read is used. The lock keeps the module alive until it's pinned.
+ */
+static const struct tmc_sysfs_ops *tmc_etr_get_byte_cntr_ops(void)
+{
+	const struct tmc_sysfs_ops *ops;
+
+	guard(spinlock)(&byte_cntr_sysfs_ops_lock);
+	ops = byte_cntr_sysfs_ops;
+	if (ops && !try_module_get(ops->owner))
+		ops = NULL;
+
+	return ops;
+}
+
+static void tmc_etr_put_byte_cntr_ops(const struct tmc_sysfs_ops *ops)
+{
+	if (ops)
+		module_put(ops->owner);
+}
+
 /*
  * Return the available trace data in the buffer (starts at etr_buf->offset,
  * limited by etr_buf->len) from @pos, with a maximum limit of @len,
@@ -1178,23 +1208,52 @@ static int tmc_etr_enable_hw(struct tmc_drvdata *drvdata,
  * We are protected here by drvdata->reading != 0, which ensures the
  * sysfs_buf stays alive.
  */
-ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
-				loff_t pos, size_t len, char **bufpp)
+ssize_t tmc_etr_read_sysfs_buf(struct etr_buf *sysfs_buf, loff_t pos,
+			       size_t len, char **bufpp)
 {
 	s64 offset;
 	ssize_t actual = len;
-	struct etr_buf *etr_buf = drvdata->sysfs_buf;
 
-	if (pos + actual > etr_buf->len)
-		actual = etr_buf->len - pos;
+	if (pos + actual > sysfs_buf->len)
+		actual = sysfs_buf->len - pos;
 	if (actual <= 0)
 		return actual;
 
 	/* Compute the offset from which we read the data */
-	offset = etr_buf->offset + pos;
-	if (offset >= etr_buf->size)
-		offset -= etr_buf->size;
-	return tmc_etr_buf_get_data(etr_buf, offset, actual, bufpp);
+	offset = sysfs_buf->offset + pos;
+	if (offset >= sysfs_buf->size)
+		offset -= sysfs_buf->size;
+	return tmc_etr_buf_get_data(sysfs_buf, offset, actual, bufpp);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_read_sysfs_buf);
+
+ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
+				loff_t pos, size_t len, char **bufpp)
+{
+	const struct tmc_sysfs_ops *byte_cntr_ops;
+	ssize_t ret;
+
+	/*
+	 * Only the generic read sets drvdata->reading, and it is exclusive with
+	 * the byte-cntr read. Don't let a generic read session be served by a
+	 * byte-cntr session which is being set up meanwhile.
+	 */
+	byte_cntr_ops = READ_ONCE(drvdata->reading) ? NULL :
+			tmc_etr_get_byte_cntr_ops();
+	if (byte_cntr_ops) {
+		ret = byte_cntr_ops->get_trace_data(drvdata, pos, len, bufpp);
+		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);
+		/*
+		 * -EINVAL means byte-cntr has no active read session. 0 means
+		 * byte-cntr has no more data because the sink has stopped, the
+		 * last etr_buf is read by the generic read. Anything else is
+		 * the result of the byte-cntr session.
+		 */
+		if (ret != -EINVAL && ret != 0)
+			return ret;
+	}
+
+	return tmc_etr_read_sysfs_buf(drvdata->sysfs_buf, pos, len, bufpp);
 }
 
 static struct etr_buf *
@@ -2215,15 +2274,62 @@ int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
 }
 EXPORT_SYMBOL_GPL(tmc_create_etr_buf_list);
 
+void tmc_etr_set_byte_cntr_sysfs_ops(const struct tmc_sysfs_ops *sysfs_ops)
+{
+	guard(spinlock)(&byte_cntr_sysfs_ops_lock);
+	byte_cntr_sysfs_ops = sysfs_ops;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_set_byte_cntr_sysfs_ops);
+
+void tmc_etr_reset_byte_cntr_sysfs_ops(void)
+{
+	guard(spinlock)(&byte_cntr_sysfs_ops_lock);
+	byte_cntr_sysfs_ops = NULL;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_reset_byte_cntr_sysfs_ops);
+
+bool tmc_etr_update_buf_node_pos(struct tmc_drvdata *drvdata, ssize_t size)
+{
+	struct etr_buf_node *nd, *next;
+
+	if (drvdata->config_type != TMC_CONFIG_TYPE_ETR)
+		return false;
+
+	list_for_each_entry_safe(nd, next, &drvdata->etr_buf_list, link) {
+		if (nd && nd->reading) {
+			nd->pos += size;
+			return true;
+		}
+	}
+
+	return false;
+}
+
 int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 	unsigned long flags;
+	const struct tmc_sysfs_ops *byte_cntr_ops;
 
 	/* config types are set a boot time and never change */
 	if (WARN_ON_ONCE(drvdata->config_type != TMC_CONFIG_TYPE_ETR))
 		return -EINVAL;
 
+	byte_cntr_ops = tmc_etr_get_byte_cntr_ops();
+	if (byte_cntr_ops) {
+		ret = byte_cntr_ops->read_prepare(drvdata);
+		tmc_etr_put_byte_cntr_ops(byte_cntr_ops);
+		/*
+		 * -EINVAL and -ENODEV mean byte-cntr is not applicable to this
+		 * read, use the generic read. Return anything else, including
+		 * the errors of a byte-cntr session that failed to start.
+		 */
+		if (ret != -EINVAL && ret != -ENODEV)
+			return ret;
+
+		ret = 0;
+	}
+
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 	/* The sysfs_buf is owned by the etr_buf_list */
 	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list)) {
@@ -2256,11 +2362,28 @@ int tmc_read_unprepare_etr(struct tmc_drvdata *drvdata)
 {
 	unsigned long flags;
 	struct etr_buf *sysfs_buf = NULL;
+	const struct tmc_sysfs_ops *byte_cntr_ops;
+	int ret;
 
 	/* config types are set a boot time and never change */
 	if (WARN_ON_ONCE(drvdata->config_type != TMC_CONFIG_TYPE_ETR))
 		return -EINVAL;
 
+	/*
+	 * Only the generic read sets drvdata->reading, and it is exclusive with
+	 * the byte-cntr read. Don't let the byte-cntr unprepare tear down the
+	 * state of another session when a generic read session is closed.
+	 */
+	if (!READ_ONCE(drvdata->reading)) {
+		byte_cntr_ops = tmc_etr_get_byte_cntr_ops();
+		if (byte_cntr_ops) {
+			ret = byte_cntr_ops->read_unprepare(drvdata);
+			tmc_etr_put_byte_cntr_ops(byte_cntr_ops);
+			if (!ret)
+				return 0;
+		}
+	}
+
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 
 	/* RE-enable the TMC if need be */
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 6fc0b136bc05..af8136fb9adc 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -305,12 +305,14 @@ struct tmc_drvdata {
  * @read_prepare:	prepare operation.
  * @read_unprepare:	unprepare operation.
  * @get_trace_data:	read operation.
+ * @owner:		module providing the operations, if any.
  */
 struct tmc_sysfs_ops {
 	int (*read_prepare)(struct tmc_drvdata *drvdata);
 	int (*read_unprepare)(struct tmc_drvdata *drvdata);
 	ssize_t (*get_trace_data)(struct tmc_drvdata *drvdata, loff_t pos,
 				  size_t len, char **bufpp);
+	struct module *owner;
 };
 
 struct etr_buf_operations {
@@ -486,6 +488,11 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+void tmc_etr_set_byte_cntr_sysfs_ops(const struct tmc_sysfs_ops *sysfs_ops);
+void tmc_etr_reset_byte_cntr_sysfs_ops(void);
 struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
+bool tmc_etr_update_buf_node_pos(struct tmc_drvdata *drvdata, ssize_t size);
+ssize_t tmc_etr_read_sysfs_buf(struct etr_buf *sysfs_buf, loff_t pos,
+			       size_t len, char **bufpp);
 
 #endif

-- 
2.34.1

