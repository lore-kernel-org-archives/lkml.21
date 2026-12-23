Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016342;
	b=CRsCnSEdfU6l2dxRmPp3k+zL77Ob6reRTsJZ3AQ8vPvVWM25c7ot/eIIEBeCEiwavVsd
	 fVX063aDVBgmQk8vTUOw+3b7b0L3sEgbzIr7VOAU5IwfFARYUnAsvh8mchKsnlo6fZgfT
	 Lsgj5HzXAfLtI1OmQx+JKg7RqY4/oGaNPgRGcnKmiU9EC5nvnWgoiMb83TUCIgTv16rDW
	 ndV5U8E3f5upHEIsnDqlrXttRyMK0gVPFml0yGSP7yb14622L2vyNts64kHIcZK1tzacW
	 MukOQzIl/A4gqXIH1sElN/KT6gy12fMwLCLoRZSXUncWn7k9DCauBQJqXPHGnOXXW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a+V07TMNCK+oG9KHYgTneLOSTukYXGtIHG1Pyk5xEck=;
	b=sS1Hi1evZ7oc+GqC30diJu368b86/iumnTy6r2xQs/QgZ5I3WLhyJluXz3xN94o6fdeB
	 MIw098swZWZ6rIbfhqRYP34luvP4SBJEDMe8vFjALlDGasutwJUBn73gmKw3+qL3u8Ku1
	 5o1js2UjKi8qlr439sXppKIoZpXJfvYCgOFllZG0mFWlxTFRQfsc1DZ8NVjq9KG4FdfBL
	 4iiYKu222a4jJgjo+t4RiwaQbeHi4hkepMi+Ad6oJfAaP+m25tTO082U+tQZlOWdgFygK
	 4OpokEEpyuCjVn01LSupW7Go85Gh+0fnuDXs9Xfa1XwoiCcbEoTQwgS7hAl/H3BSxTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8eL1XUC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdlkaygO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162CB606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162CB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8eL1XUC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdlkaygO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qVZD1631360
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a+V07TMNCK+oG9KHYgTneLOSTukYXGtIHG1Pyk5xEck=; b=S8eL1XUCUTmmvN1o
	aHv8qRk2T7snXp1nPFC7sCbJIuHd6iX6OdtDWKqH+m8XyYlxHSO+m2XIp3kiqXQZ
	6pXzZFcEuI61hXdQNu0UCc1TpinaFkX6icEKic6gThrHeU7ejC4uX8MbJrGVinTo
	nVD4wNCl4SeFjC0arSQ6WevPhC6/pQzgKc3gEqA+/kVpbfF+AXBTKKimiTrbMR0p
	eJMAgfIrIAYKKH5m4jQgGaIlhWO5MksZTuUVclA3THASYqqu/f0P7bBa8tfVQQWo
	2ambMozjHDh+cXs0YFa82K56AeRfDxgwOwH+xuX4hRAmUlKUjc+1r7LnFKx0gdtg
	YJws3w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb3bes-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:58:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f58b5fe292so18092755ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016339; x=1798621139; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+V07TMNCK+oG9KHYgTneLOSTukYXGtIHG1Pyk5xEck=;
        b=FdlkaygObf0eDJPI8WHhGr3ctv/Q5kjQ83lbQLhujvOEHqJTf+BqpOEOF5xRElz5xa
         HOEVrSf19u+JHLs188EqZGbr/do6yAucHWtTWgcamwfN8E3G7s4qyHADkLMZCc/xKEpa
         cE4v7nWgFORUiboBVZF8GTWAHL5+q4U4uShmsV9Ew6odcP306SN0jMkeaAQG0tkFRyir
         MB106Atq2grhhOA//KV+7uNPLFRsxXPAL3QcWV0QtSS2OrcrjO48EGsGmrR3MzJqtV9X
         fjfgt1IiLFdpC2tz2JRcx6NOItD4do/yyptyPPlZxwPmXetl7f6q2fJKUfbVV1ww7Xos
         tWrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016339; x=1798621139;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+V07TMNCK+oG9KHYgTneLOSTukYXGtIHG1Pyk5xEck=;
        b=vD6QkmTvIZpbbSfDXrr7qUtpWboObZXxHWGVTCMWS/V6/hngM8cOJ3OOi+8SW5yEwd
         55gqEQVoeNPkXoum30ppVe7LqRvS1VhJ/Xe8olM+fTfb4yQE+FXGGxzER6ur9uOMumFv
         a0Jm6C2M1x0i/6pk9gEB0ECixWskBeT23l8ocrJrrtLEQJV2JkGCF0aNqeQu8BwxgSsN
         CoLG2zP1c4D9cOEGp269727Oh8Td96fc5NnQfiCNY4O2+atIPxE0O7JJGkNW26b0b0u6
         ECvX21iMNUcFo85TD4u6OJ7DjWOKzUIsip+7tgTHLtEHRDRh7ldgp6aGHdfrICEV6lS2
         06ZQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Yg15vWGc7tIJOuqYJYx04TMENqh1Rx3D4FDNBdow2Bh0KqwjB5ZLKkm03oRgFkv9mBqW8EnfsQsNaAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKPyVI42o74j3Ika5QPriCgfAuaOBDp/MFsyh9OByqcyQRApMS
	t6srKCk7G/Ihajxg1udkAmirhRvhvgSjCSHfNrLv6xbN+9mefoYmoMm+7L0u9zyK9ctF0wFPpBh
	67Qx16TS0gDdTdhgp+MHneC7CPcLzA1DY10H0w4iTxIJxdBfJ5NRbgVtYhZnrw2oeUcs=
X-Gm-Gg: AZFdTZfgSJyppPMtpUuRYdL68kkhpv8jqWFGShQ/QELY+6i59GgYJq+jLzE3xvuCpr1
	b3731aW9t4VkQHxhJz1PFubESeiwXghboMLy4sFjhuL4UDyp19KwzdvyIT/QjL4E556rNMGys7U
	h/Gp/zGqqiWoT/u0SB0JZAbA+nxWuaGF1Z5+O35hCLkBNfG3XIwQBoSzuiaCp/v7/+PQ6u42uSz
	VSm/y721fHLmnF2lYEVq/b7nbgWAu6c4G1diIT+zCubc81X4geAPuzKIgqcb4nKLhY6/U2jfFNQ
	KuuFaKFMvHTMJE7yM3QbdrxUb098VEWJs/Bb4CQmucpbAAQiqUktt3voEilBVMrJ/4vYgJQNyX0
	8PHNIfecmxRcJg4/74x7StvO31Ivd8A/ENXEtFvwO0osU7eqL0V4KDxAgZ53clqXgIurivmjyMi
	Jys3n4gXxaijz0749qvOUAfLXZ5ptDEjRDg5v4GoIMs8u5JWptFg==
X-Received: by 2002:a17:903:3c0c:b0:2f7:3c0a:57d5 with SMTP id d9443c01a7336-2f77227fb7fmr33309925ad.34.1798016338183;
        Wed, 23 Dec 2026 00:58:58 -0800 (PST)
X-Received: by 2002:a17:903:3c0c:b0:2f7:3c0a:57d5 with SMTP id d9443c01a7336-2f77227fb7fmr33309785ad.34.1798016337417;
        Wed, 23 Dec 2026 00:58:57 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:58:57 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:04 +0800
Subject: [PATCH 3/9] firmware: qcom: Add dump table driver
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
Message-Id: <20261223-memory_dump-v1-3-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016320; l=34025;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=B8zMMmoKJPvvXxBfe29cyom2gVeOqLk1UnlbZztGwpg=;
 b=obZT5pUrxmoov28bAc8FxotKLIibFu/o6Rjd0wqLr73liwpqIXu+zWCWKvXADhSJ0dEEWSqdX
 SpRhD/Th5o7B+XxiETDq//0TUnZ4u1LudzTBGCGbLSdKeRpTMNdAYXJ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: 0XAWwo6dD2zLVdEulXiBWFK0-ZSDtmot
X-Proofpoint-ORIG-GUID: 0XAWwo6dD2zLVdEulXiBWFK0-ZSDtmot
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX7RkBX+MotBwX
 swB+VEeK7S+gZa+hH+KG9IcbnM7K4X299AOib2IMoBujprJAoH+M7uAyQO97ot7oHKIQBXMLPka
 GzGRz/m8feBglg3/CN7Ii9S5P178NOY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX2hv/isF71k3n
 mRw1ycEnYPmNqAM8UkcYcPV91rJvc0Hog8Of+tvQFdf6VVbB8gbSGbHEtIO+2usV89GO90gYVsm
 9tzD4WezDrNngIRFIRYUktl8Pfcj7XA3EIdZii4M/YnuaVpGWKaR3iIH6d6v2kfhIR64Yc9NWMF
 aPM1ZIn+kxIWClZgf1VyAQUrLqGcwjRfqsWDPQNAThC6XnGp8L86OyPezB7AHgg4X83cIQMUYmq
 wyaj2jm8XfTieTOn5ygabPe3BkA/Xzhl/NYUAQx6jR4m2lJjjrvEA39tBaZk9/smGqDKWuwTgUh
 M6lZYS9ldRO4yWm6oOKbJrwwYjmao4zdlNdsxK0ZUPL3jXxweVskYKLWyojEx/nHIX0PhezxexK
 FSQ7C4UCbsQpYXmQemq6eshBca3HTQWyV/EYxDgitvq8TXafXNB1fUh0ZfvIlZsrx0pKR0nAtXO
 O0gcxvIGo0Tznr7oEYQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b8d53 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=YL6Xjd1eAAAA:8 a=08Io2cDm1A1iXTDRtisA:9
 a=v7XWuUgA-PaWwpUK:21 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=yLS1KB8ZbIgHeRWbGdJx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware can already
collect a raw DDR dump when the kernel has enabled download mode
through the qcom_scm download_mode parameter. State that never lives
in DDR, such as CPU context, cache and TLB contents or PMIC and
RPMh registers, is only captured if firmware has been told to do so.
Firmware cannot capture every possible region unconditionally, as
that would need a preallocated destination buffer for each of them,
and which regions are useful differs between platforms and with what
is being debugged.

Add a driver that lets the kernel make that selection. It reads a list
of regions (name, id and size, plus an instance number on SoCs whose
dump table entries are 56 bytes) from the regions= module parameter,
which can be set through bootconfig, allocates a single DMA-coherent
buffer for all of them and builds the two-level dump table that firmware
expects: a base table pointing to an apps table, whose entries each
describe one region as a struct qcom_dump_data header followed by its
buffer. The buffer is shared with the secure world through a SHM bridge,
and the base table's physical address and total size are written to
always-on SRAM so that firmware can find it after the crash.

The driver does not collect or parse any data itself; firmware fills
the registered regions at crash time.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 Documentation/admin-guide/index.rst           |   1 +
 Documentation/admin-guide/qcom-dump-table.rst | 152 ++++++
 MAINTAINERS                                   |   1 +
 drivers/firmware/qcom/Kconfig                 |  15 +
 drivers/firmware/qcom/Makefile                |   1 +
 drivers/firmware/qcom/qcom_dump_table.c       | 635 ++++++++++++++++++++++++++
 include/linux/firmware/qcom/qcom_dump_table.h |  89 ++++
 7 files changed, 894 insertions(+)

diff --git a/Documentation/admin-guide/index.rst b/Documentation/admin-guide/index.rst
index 37456e08fe43..15796cc43fca 100644
--- a/Documentation/admin-guide/index.rst
+++ b/Documentation/admin-guide/index.rst
@@ -75,6 +75,7 @@ problems and bugs in particular.
    init
    kallsyms-lineinfo
    kdump/index
+   qcom-dump-table
    perf/index
    pstore-blk
    clearing-warn-once
diff --git a/Documentation/admin-guide/qcom-dump-table.rst b/Documentation/admin-guide/qcom-dump-table.rst
new file mode 100644
index 000000000000..38cb6f0a5ad6
--- /dev/null
+++ b/Documentation/admin-guide/qcom-dump-table.rst
@@ -0,0 +1,152 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===================
+Qualcomm dump table
+===================
+
+Overview
+========
+
+On Qualcomm SoCs the boot firmware can capture additional state after a crash that
+ends in a warm reset, on top of the contents of DDR, such as CPU contexts, cache
+contents or trace buffers, and make it available to a post-mortem tool. To find
+that data the firmware walks a *dump table* that the kernel builds in RAM and whose
+address the kernel publishes in IMEM. Each table entry has a firmware-defined
+identifier and points at a buffer of a size given by the configuration.
+
+Syntax
+======
+
+The regions are given by the ``regions`` parameter of the driver, as a list of
+entries. The firmware of some SoCs tells apart entries sharing one ``id`` by an
+instance number. Whether the ``instance`` field is required depends on the SoC:
+it is required if the IMEM ``dump-table`` node is compatible with ``qcom,dump-table-56``
+and not accepted if it is compatible with ``qcom,dump-table-48``. The syntax is::
+
+	qcom_dump_table.regions=<name>:<id>:<size>[,<name>:<id>:<size>...]
+	qcom_dump_table.regions=<name>:<id>:<size>:<instance>[,...]
+
+``name``
+	Name of the region, at most 31 characters. It must not contain ``:`` or
+	``,``, which separate the fields and entries.
+
+``id``
+	Identifier of the dump data, as defined by the firmware's dump table format
+	(see `Dump data identifiers`_ for the known ones).
+
+``size``
+	Size of the dump buffer in bytes. Must not be zero.
+
+``instance``
+	Instance number of the dump data, to tell apart the regions sharing one ``id``,
+	for example the same kind of data of different CPUs.
+
+``id``, ``size`` and ``instance`` accept decimal, octal or hexadecimal values.
+The parameter can be repeated, and the entries of all occurrences are combined.
+Entries which are malformed, which have an ``instance`` the SoC does not accept
+or lack one it requires, or which reuse an ``id`` (together with the ``instance``,
+where there is one), are skipped with a warning.
+
+The driver can be built in or loaded as a module. When built in, the parameter
+is taken from the kernel command line. When loaded as a module, it is passed
+by the tool which loads the module: ``modprobe`` takes it from the kernel
+command line, while ``insmod`` needs it on its own command line. The driver
+cannot be loaded without a region, and when unloaded it withdraws the dump
+table from the firmware before releasing the buffer.
+
+Dump data identifiers
+=====================
+
+The identifiers below are part of the dump format consumed by the firmware.
+The driver does not interpret them, they are passed on as given in the
+``id`` field of the ``regions`` parameter. Which of them a SoC supports is
+defined by its firmware.
+
+CPU context and scan-dump
+-------------------------
+
+===============    ====================================================
+``id``             Dump data
+===============    ====================================================
+``0x0-0x11``       CPU register context, one id per CPU (up to 18)
+``0x130-0x137``    Scan-dump of CPU 0-7
+``0x220``          Scan-dump of the SMMU
+``0x221``          Scan-dump of the GPU
+``0x250``          CPU context
+===============    ====================================================
+
+Caches and TLBs
+---------------
+
+===============    ====================================================
+``id``             Dump data
+===============    ====================================================
+``0x24-0x27``      L1 instruction TLB of CPU 4-7
+``0x44-0x47``      L1 data TLB of CPU 4-7
+``0x60-0x67``      L1 instruction cache of CPU 0-7
+``0x80-0x87``      L1 data cache of CPU 0-7
+``0xC0-0xC7``      L2 cache of CPU 0-7
+``0x120-0x127``    L2 TLB of CPU 0-7
+``0x140-0x141``    LLCC data cache 1 and 2
+``0x170-0x171``    L1 data cache dirty
+``0x180-0x181``    L1 data cache MTE
+``0x190-0x191``    L2 data cache MTE
+``0x1A7``          L0 MOP cache
+``0x1E7``          L2 victim cache
+``0x202-0x206``    L2 TLDTCSP
+``0x212-0x216``    L2 TLDTCMP
+``0x230-0x23B``    Cache contents of CPU 0-11
+``0x240-0x242``    Cache contents of cluster 0-2
+===============    ====================================================
+
+Trace, power and platform
+-------------------------
+
+===============    ====================================================
+``id``             Dump data
+===============    ====================================================
+``0xE4``           PMIC register state
+``0xE8``           Miscellaneous dump data
+``0xEA``           Resource Power Manager (RPM) software state
+``0xEC``           RPMh state
+``0xEE``           FCM
+``0xF0``           TMC-ETF trace buffer
+``0xF1``           TMC-ETF trace buffer, always-on domain (SWAO)
+``0xF3``           TMC-ETF trace buffer, SLPI
+``0xF4``           TMC-ETF trace buffer, LPASS
+``0xF5``           CPUCP
+``0x100``          TMC-ETR registers
+``0x101``          TMC-ETF registers
+``0x102``          TMC-ETF registers, always-on domain (SWAO)
+``0x103``          TMC-ETF registers, SLPI
+``0x104``          TMC-ETF registers, LPASS
+``0x105``          TMC-ETR 1 registers
+``0x161``          MHM scan
+``0x162``          GEMNOC
+``0x163``          OSM registers
+``0x164``          PCU registers
+``0x165``          FSM data
+===============    ====================================================
+
+Examples
+========
+
+The command line can be extended with bootconfig (see Documentation/admin-guide/bootconfig.rst).
+Each element of a bootconfig array becomes one occurrence of the parameter::
+
+	kernel.qcom_dump_table.regions="c0-context:0x0:0x800",
+				       "etr-reg:0x100:0x1000",
+				       "etfswao-reg:0x102:0x1000"
+
+The equivalent kernel command line is::
+
+	qcom_dump_table.regions=c0-context:0x0:0x800,etr-reg:0x100:0x1000,etfswao-reg:0x102:0x1000
+
+On a SoC whose entries carry an instance number, every region needs one::
+
+	kernel.qcom_dump_table.regions="c0-context:0x0:0x800:0",
+				       "c1-context:0x0:0x800:1",
+				       "etfswao-reg:0x102:0x1000:0"
+
+If no valid region is configured, nothing is allocated and the IMEM is left
+untouched.
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..eedb308e1335 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3614,6 +3614,7 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/linux-msm
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git
+F:	Documentation/admin-guide/qcom-dump-table.rst
 F:	Documentation/devicetree/bindings/arm/qcom-soc.yaml
 F:	Documentation/devicetree/bindings/arm/qcom.yaml
 F:	Documentation/devicetree/bindings/bus/qcom*
diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index 54b9abfb6aad..a02b5ea7ccb2 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -75,4 +75,19 @@ config QCOM_QSEECOM_UEFISECAPP
 	  Select Y here to provide access to EFI variables on the aforementioned
 	  platforms.
 
+config QCOM_DUMP_TABLE
+	tristate "Qualcomm dump table support"
+	depends on QCOM_SCM
+	help
+	  Say Y or M here to let the kernel provide a dump table to the
+	  firmware. The table lists non-DDR state, such as CPU context, that
+	  the firmware captures into reserved memory when the system resets
+	  after a crash, so that it is included in the ramdump and can be
+	  analyzed offline.
+
+	  The regions are configured with the regions= module parameter, see
+	  Documentation/admin-guide/qcom-dump-table.rst.
+
+	  If unsure, say N.
+
 endmenu
diff --git a/drivers/firmware/qcom/Makefile b/drivers/firmware/qcom/Makefile
index 74c655856b0c..8b3780b7129f 100644
--- a/drivers/firmware/qcom/Makefile
+++ b/drivers/firmware/qcom/Makefile
@@ -10,3 +10,4 @@ obj-$(CONFIG_QCOM_QSEECOM)	+= qcom_qseecom.o
 obj-$(CONFIG_QCOM_QSEECOM_UEFISECAPP) += qcom_qseecom_uefisecapp.o
 obj-$(CONFIG_QCOM_PAS)		+= qcom_pas.o
 obj-$(CONFIG_QCOM_PAS_TEE)	+= qcom_pas_tee.o
+obj-$(CONFIG_QCOM_DUMP_TABLE)	+= qcom_dump_table.o
diff --git a/drivers/firmware/qcom/qcom_dump_table.c b/drivers/firmware/qcom/qcom_dump_table.c
new file mode 100644
index 000000000000..32f16fb61234
--- /dev/null
+++ b/drivers/firmware/qcom/qcom_dump_table.c
@@ -0,0 +1,635 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2014-2017, 2019-2021, The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/align.h>
+#include <linux/cleanup.h>
+#include <linux/dma-mapping.h>
+#include <linux/err.h>
+#include <linux/firmware/qcom/qcom_dump_table.h>
+#include <linux/firmware/qcom/qcom_scm.h>
+#include <linux/firmware/qcom/qcom_tzmem.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/kstrtox.h>
+#include <linux/module.h>
+#include <linux/moduleparam.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/scatterlist.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#define QCOM_DUMP_TABLE_VERSION		QCOM_DUMP_MAKE_VERSION(2, 0)
+
+/* Maximum number of entries supported by a dump table. */
+#define QCOM_DUMP_MAX_ENTRIES		0x150
+
+/* Room for the "regions" parameter. */
+#define QCOM_DUMP_REGIONS_BUF_SIZE SZ_8K
+
+struct qcom_dump_table {
+	u32 version;
+	u32 num_entries;
+	union {
+		struct qcom_dump_entry_48 entries_48[QCOM_DUMP_MAX_ENTRIES];
+		struct qcom_dump_entry_56 entries_56[QCOM_DUMP_MAX_ENTRIES];
+	};
+};
+
+struct qcom_dump_state {
+	u64 table_phys;
+	u64 shm_bridge_handle;
+	struct qcom_dump_table *table;
+	bool has_instance;
+};
+
+/**
+ * struct qcom_dump_layout - Entry layout parsed by the firmware.
+ * @has_instance: Entries are 56 bytes and carry an instance id, otherwise
+ *		  they are 48 bytes.
+ */
+struct qcom_dump_layout {
+	bool has_instance;
+};
+
+static const struct qcom_dump_layout qcom_dump_layout_48 = { .has_instance = false };
+static const struct qcom_dump_layout qcom_dump_layout_56 = { .has_instance = true };
+
+static const struct of_device_id qcom_dump_of_match[] = {
+	{ .compatible = "qcom,dump-table-48", .data = &qcom_dump_layout_48 },
+	{ .compatible = "qcom,dump-table-56", .data = &qcom_dump_layout_56 },
+	{ }
+};
+
+/**
+ * struct qcom_dump_region - One dump region requested through "regions".
+ * @id: Dump data identifier.
+ * @size: Size of the dump buffer in bytes.
+ * @name: Region name.
+ * @instance: Instance of @id, only used with 56-byte entries.
+ */
+struct qcom_dump_region {
+	u32 id;
+	u32 size;
+	char name[sizeof_field(struct qcom_dump_data, name)];
+	u64 instance;
+};
+
+struct qcom_dump_pdata {
+	bool has_instance;
+	unsigned int num_regions;
+	struct qcom_dump_region regions[];
+};
+
+/*
+ * Dump table layout
+ * ------------------------
+ *
+ * IMEM (qcom,dump-table-48 or -56)
+ * +------------------------------------------------+
+ * |offset 0x000: qcom_dump_st.table_phys (8 bytes) |
+ * |offset 0x724: total_size         (8 bytes)      |
+ * +------------------------------------------------+
+ *
+ * DMA-coherent buffer allocated in qcom_dump_setup() (dump_vaddr / phys_addr)
+ * +---------------------------------------------------------------------------+
+ * | struct qcom_dump_table  "base table"                                      |
+ * |   version     = QCOM_DUMP_TABLE_VERSION                                   |
+ * |   num_entries                                                             |
+ * |   entries[0]  = { id    = QCOM_DUMP_TABLE_APPS,                           |
+ * |                   type  = QCOM_DUMP_TYPE_TABLE,                           |
+ * |                   addr  = phys addr of "apps table" below }               |
+ * +---------------------------------------------------------------------------+
+ * | struct qcom_dump_table  "apps table"                                      |
+ * |   version     = QCOM_DUMP_TABLE_VERSION                                   |
+ * |   num_entries                                                             |
+ * |   entries[0]  = { id    = <id of region 0>,                               |
+ * |                   type  = QCOM_DUMP_TYPE_DATA,                            |
+ * |                   addr  = phys addr of qcom_dump_data #0 below            |
+ * |                   instance_id = <instance of region 0> } (56-byte only)   |
+ * |   entries[1]  = { ... region 1 ... }                                      |
+ * |   ...                                                                     |
+ * +---------------------------------------------------------------------------+
+ * |   struct qcom_dump_data #0 (name/addr/len of dump buffer  #0)             |
+ * |   raw dump buffer #0      (size bytes of region 0)                        |
+ * +---------------------------------------------------------------------------+
+ * |   struct qcom_dump_data #1 (name/addr/len of dump buffer  #1)             |
+ * |   raw dump buffer #1      (size bytes of region 1)                        |
+ * +---------------------------------------------------------------------------+
+ * |   ...                                                                     |
+ * +---------------------------------------------------------------------------+
+ *
+ * qcom_dump_st.table       - kernel virtual address of the "base table" above.
+ * qcom_dump_st.table_phys  - physical address of the "base table", also mirrored
+ *                       into IMEM so that firmware can locate it after a crash.
+ *
+ * Each valid region gets one QCOM_DUMP_TYPE_DATA entry in the
+ * "apps table", which references its struct qcom_dump_data header;
+ * that header in turn points at the actual dump buffer located immediately
+ * after it in memory.
+ */
+static struct qcom_dump_state qcom_dump_st;
+
+/*
+ * Append an entry in the layout the firmware parses. @instance_id is only
+ * meaningful, and only stored, for the 56 byte layout.
+ */
+static void qcom_dump_add_entry(struct qcom_dump_table *table, u32 id, u32 type,
+				u64 addr, u64 instance_id)
+{
+	u32 i = table->num_entries;
+
+	if (qcom_dump_st.has_instance) {
+		table->entries_56[i].id = id;
+		table->entries_56[i].type = type;
+		table->entries_56[i].addr = addr;
+		table->entries_56[i].instance_id = instance_id;
+	} else {
+		table->entries_48[i].id = id;
+		table->entries_48[i].type = type;
+		table->entries_48[i].addr = addr;
+	}
+	table->num_entries++;
+}
+
+static int qcom_dump_register_subtable(enum qcom_dump_table_ids table_id, u64 addr)
+{
+	struct qcom_dump_table *table = qcom_dump_st.table;
+
+	if (!table || table->num_entries >= QCOM_DUMP_MAX_ENTRIES)
+		return -EINVAL;
+
+	qcom_dump_add_entry(table, table_id, QCOM_DUMP_TYPE_TABLE, addr, 0);
+
+	return 0;
+}
+
+static struct qcom_dump_table *qcom_dump_find_subtable(enum qcom_dump_table_ids table_id)
+{
+	struct qcom_dump_table *table = qcom_dump_st.table;
+	int i;
+	unsigned long offset;
+	u64 addr = 0;
+
+	if (!table) {
+		pr_err("base table does not exist\n");
+		return ERR_PTR(-EINVAL);
+	}
+
+	if (qcom_dump_st.has_instance) {
+		for (i = 0; i < QCOM_DUMP_MAX_ENTRIES; i++) {
+			if (table->entries_56[i].id == table_id) {
+				addr = table->entries_56[i].addr;
+				break;
+			}
+		}
+	} else {
+		for (i = 0; i < QCOM_DUMP_MAX_ENTRIES; i++) {
+			if (table->entries_48[i].id == table_id) {
+				addr = table->entries_48[i].addr;
+				break;
+			}
+		}
+	}
+
+	if (i == QCOM_DUMP_MAX_ENTRIES || !addr) {
+		pr_err("base table entry %d invalid\n", table_id);
+		return ERR_PTR(-EINVAL);
+	}
+
+	/*
+	 * Table address stored in dump entries are physical addresses
+	 * within the DMA-coherent allocation. Convert the stored physical
+	 * address back into a kernel virtual address by computing its
+	 * offset from the base table.
+	 */
+	offset = addr - qcom_dump_st.table_phys;
+	table = (void *)qcom_dump_st.table + offset;
+
+	return table;
+}
+
+static int qcom_dump_register_data(enum qcom_dump_table_ids table_id,
+				   u32 id, u64 addr, u64 instance)
+{
+	struct qcom_dump_table *table;
+
+	table = qcom_dump_find_subtable(table_id);
+	if (IS_ERR(table))
+		return PTR_ERR(table);
+
+	if (!table || table->num_entries >= QCOM_DUMP_MAX_ENTRIES)
+		return -EINVAL;
+
+	qcom_dump_add_entry(table, id, QCOM_DUMP_TYPE_DATA, addr, instance);
+
+	return 0;
+}
+
+/**
+ * qcom_dump_create_tables() - Create dump tables in the allocated buffer.
+ * @dump_vaddr: Base virtual address of the dump region.
+ * @phys_addr: Physical address corresponding to @dump_vaddr.
+ *
+ * Create the base table and apps table used by firmware
+ * to locate registered dump regions after a crash.
+ *
+ * Return: 0 on success or a negative error code.
+ */
+static int qcom_dump_create_tables(void *dump_vaddr, phys_addr_t phys_addr)
+{
+	struct qcom_dump_table *table;
+	int ret;
+
+	qcom_dump_st.table = dump_vaddr;
+	qcom_dump_st.table->version = QCOM_DUMP_TABLE_VERSION;
+	qcom_dump_st.table_phys = phys_addr;
+	dump_vaddr +=  sizeof(*table);
+	phys_addr += sizeof(*table);
+	table = dump_vaddr;
+	table->version = QCOM_DUMP_TABLE_VERSION;
+	ret = qcom_dump_register_subtable(QCOM_DUMP_TABLE_APPS, phys_addr);
+	if (ret) {
+		pr_err("apps data table register failed\n");
+		return ret;
+	}
+
+	return 0;
+}
+
+/**
+ * qcom_dump_imem_set() - Write the dump table address and size to IMEM.
+ * @table_phys: Physical address of the base table, 0 to clear.
+ * @size: Total size of the dump buffer, 0 to clear.
+ *
+ * Return: 0 on success or a negative error code.
+ */
+static int qcom_dump_imem_set(u64 table_phys, u64 size)
+{
+	void __iomem *imem_table_base, *imem_table_size;
+	struct device_node *np;
+
+	np = of_find_matching_node(NULL, qcom_dump_of_match);
+	if (!np) {
+		pr_err("base table DT node does not exist\n");
+		return -ENODEV;
+	}
+
+	imem_table_base = of_iomap(np, 0);
+	imem_table_size = of_iomap(np, 1);
+	of_node_put(np);
+	if (!imem_table_base || !imem_table_size) {
+		pr_err("base table imem offset mapping failed\n");
+		if (imem_table_base)
+			iounmap(imem_table_base);
+		if (imem_table_size)
+			iounmap(imem_table_size);
+		return -ENOMEM;
+	}
+
+	memcpy_toio(imem_table_base, &table_phys, sizeof(table_phys));
+	memcpy_toio(imem_table_size, &size, sizeof(size));
+
+	/* Ensure write to imem_table_base and imem_table_size is complete before unmapping */
+	mb();
+	iounmap(imem_table_base);
+	iounmap(imem_table_size);
+
+	return 0;
+}
+
+#define QCOM_DUMP_DATA_HDR_SIZE sizeof(struct qcom_dump_data)
+
+/**
+ * qcom_dump_setup() - Set up the dump tables and publish them to the firmware.
+ * @pdev: Platform device.
+ *
+ * Calculate the required memory size from the configured regions,
+ * allocate a DMA-coherent buffer, create dump tables and
+ * expose the base table address through IMEM.
+ *
+ * Return: 0 on success or a negative error code.
+ */
+static int qcom_dump_setup(struct platform_device *pdev)
+{
+	struct qcom_dump_data *dump_data;
+	const struct qcom_dump_pdata *pdata = dev_get_platdata(&pdev->dev);
+	size_t total_size;
+	unsigned int i;
+	int ret;
+	dma_addr_t dma_handle;
+	phys_addr_t phys_addr;
+	struct sg_table qcom_dump_sgt;
+	void *dump_vaddr;
+
+	/* For dump table registration with IMEM */
+	total_size = sizeof(struct qcom_dump_table) * 2;
+	for (i = 0; i < pdata->num_regions; i++)
+		total_size += pdata->regions[i].size + QCOM_DUMP_DATA_HDR_SIZE;
+
+	total_size = ALIGN(total_size, SZ_4K);
+	dump_vaddr = dmam_alloc_coherent(&pdev->dev, total_size,
+					 &dma_handle, GFP_KERNEL);
+	if (!dump_vaddr) {
+		dev_err(&pdev->dev, "Failed to allocate %zu bytes for dump\n",
+			total_size);
+		return -ENOMEM;
+	}
+
+	ret = dma_get_sgtable(&pdev->dev, &qcom_dump_sgt, dump_vaddr,
+			      dma_handle, total_size);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to get sgtable, ret=%d\n", ret);
+		return ret;
+	}
+	phys_addr = page_to_phys(sg_page(qcom_dump_sgt.sgl));
+	sg_free_table(&qcom_dump_sgt);
+
+	memset(dump_vaddr, 0x0, total_size);
+	ret = qcom_tzmem_shm_bridge_create(phys_addr, total_size,
+					   &qcom_dump_st.shm_bridge_handle);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to create shm bridge, ret=%d\n", ret);
+		return ret;
+	}
+
+	qcom_dump_st.has_instance = pdata->has_instance;
+	ret = qcom_dump_create_tables(dump_vaddr, phys_addr);
+	if (ret) {
+		dev_err(&pdev->dev, "Dump table set up is failed\n");
+		goto delete_shm_bridge;
+	}
+
+	dump_vaddr += (sizeof(struct qcom_dump_table) * 2);
+	phys_addr += (sizeof(struct qcom_dump_table) * 2);
+	for (i = 0; i < pdata->num_regions; i++) {
+		const struct qcom_dump_region *region = &pdata->regions[i];
+
+		dump_data = dump_vaddr;
+		/* The buffer immediately follows its qcom_dump_data header */
+		dump_data->addr = phys_addr + QCOM_DUMP_DATA_HDR_SIZE;
+		dump_data->len = region->size;
+		strscpy(dump_data->name, region->name,
+			sizeof(dump_data->name));
+		ret = qcom_dump_register_data(QCOM_DUMP_TABLE_APPS, region->id, phys_addr,
+					      region->instance);
+		if (ret)
+			dev_err(&pdev->dev, "Data dump setup failed, id = 0x%x\n",
+				region->id);
+
+		dump_vaddr += (region->size + QCOM_DUMP_DATA_HDR_SIZE);
+		phys_addr += (region->size  + QCOM_DUMP_DATA_HDR_SIZE);
+	}
+
+	ret = qcom_dump_imem_set(qcom_dump_st.table_phys, total_size);
+	if (ret)
+		goto delete_shm_bridge;
+
+	dev_info(&pdev->dev, "table at 0x%llx, %zu bytes, published to IMEM\n",
+		 qcom_dump_st.table_phys, total_size);
+	return 0;
+
+delete_shm_bridge:
+	qcom_tzmem_shm_bridge_delete(qcom_dump_st.shm_bridge_handle);
+	memset(&qcom_dump_st, 0, sizeof(qcom_dump_st));
+
+	return ret;
+}
+
+static int qcom_dump_probe(struct platform_device *pdev)
+{
+	int ret;
+
+	if (!qcom_scm_is_available())
+		return -EPROBE_DEFER;
+
+	ret = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+	if (ret < 0)
+		return ret;
+
+	ret = qcom_dump_setup(pdev);
+	return ret;
+}
+
+static void qcom_dump_remove(struct platform_device *pdev)
+{
+	if (qcom_dump_imem_set(0, 0))
+		dev_warn(&pdev->dev, "Failed to clear the IMEM table location\n");
+
+	qcom_tzmem_shm_bridge_delete(qcom_dump_st.shm_bridge_handle);
+	memset(&qcom_dump_st, 0, sizeof(qcom_dump_st));
+}
+
+static struct platform_driver qcom_dump_driver = {
+	.probe = qcom_dump_probe,
+	.remove = qcom_dump_remove,
+	.driver = {
+		.name = "qcom_dump_table",
+		.suppress_bind_attrs = true,
+	},
+};
+
+static struct platform_device *qcom_dump_pdev;
+
+static char qcom_dump_regions[QCOM_DUMP_REGIONS_BUF_SIZE];
+
+/*
+ * The parameters may be given more than once, which is how bootconfig renders
+ * an array, and each value may itself be a comma-separated list. Collect all
+ * of them in one static buffer: for a built-in driver this runs before the
+ * allocators are up.
+ */
+static int qcom_dump_regions_set(const char *val, const struct kernel_param *kp)
+{
+	size_t len = strlen(qcom_dump_regions);
+
+	if (!val || !*val) {
+		pr_warn("empty regions value ignored\n");
+		return 0;
+	}
+
+	if (len + strlen(val) + 2 > sizeof(qcom_dump_regions)) {
+		pr_warn("regions buffer full, ignoring \"%s\"\n", val);
+		return 0;
+	}
+
+	if (len)
+		qcom_dump_regions[len++] = ',';
+	strscpy(qcom_dump_regions + len, val, sizeof(qcom_dump_regions) - len);
+
+	return 0;
+}
+
+static const struct kernel_param_ops qcom_dump_regions_ops = {
+	.set = qcom_dump_regions_set,
+};
+module_param_cb(regions, &qcom_dump_regions_ops, NULL, 0);
+MODULE_PARM_DESC(regions, "Comma-separated dump regions: <name>:<id>:<size>[:<instance>] (instance requires 56-byte entries)");
+
+/**
+ * qcom_dump_parse_region() - Parse one region spec.
+ * @spec: Region spec to parse, modified in place.
+ * @has_instance: Whether the entry layout carries an instance id.
+ * @region: Region to fill in.
+ *
+ * Return: 0 on success or a negative error code if the region is invalid.
+ */
+static int __init qcom_dump_parse_region(char *spec, bool has_instance,
+					 struct qcom_dump_region *region)
+{
+	char *name = strsep(&spec, ":");
+	char *id = strsep(&spec, ":");
+	char *size = strsep(&spec, ":");
+	char *instance = strsep(&spec, ":");
+
+	/* A leftover spec means there are more fields than expected */
+	if (!name || !*name || !id || !size || spec || has_instance != !!instance) {
+		pr_warn("malformed region, expected %s, skipping\n",
+			has_instance ? "<name>:<id>:<size>:<instance>" :
+			"<name>:<id>:<size>");
+		return -EINVAL;
+	}
+
+	if (strlen(name) >= sizeof(region->name)) {
+		pr_warn("region name '%s' too long, skipping\n", name);
+		return -EINVAL;
+	}
+
+	if (kstrtou32(id, 0, &region->id)) {
+		pr_warn("invalid id for '%s', skipping\n", name);
+		return -EINVAL;
+	}
+
+	if (kstrtou32(size, 0, &region->size) || !region->size) {
+		pr_warn("invalid size for '%s', skipping\n", name);
+		return -EINVAL;
+	}
+
+	region->instance = 0;
+	if (has_instance && kstrtou64(instance, 0, &region->instance)) {
+		pr_warn("invalid instance for '%s', skipping\n", name);
+		return -EINVAL;
+	}
+
+	strscpy(region->name, name, sizeof(region->name));
+
+	return 0;
+}
+
+static bool __init qcom_dump_region_is_dup(const struct qcom_dump_pdata *pdata,
+					   const struct qcom_dump_region *region,
+					   bool has_instance)
+{
+	unsigned int i;
+
+	for (i = 0; i < pdata->num_regions; i++) {
+		if (pdata->regions[i].id != region->id)
+			continue;
+
+		if (has_instance) {
+			if (pdata->regions[i].instance != region->instance)
+				continue;
+			pr_warn("id 0x%x instance %llu of '%s' already used by '%s', skipping\n",
+				region->id, region->instance, region->name,
+				pdata->regions[i].name);
+		} else {
+			pr_warn("id 0x%x of '%s' already used by '%s', skipping\n",
+				region->id, region->name, pdata->regions[i].name);
+		}
+		return true;
+	}
+
+	return false;
+}
+
+static int __init qcom_dump_init(void)
+{
+	const struct of_device_id *match;
+	const struct qcom_dump_layout *layout;
+	struct device_node *np;
+	struct qcom_dump_region region;
+	struct qcom_dump_pdata *pdata __free(kfree) = NULL;
+	char *p = qcom_dump_regions;
+	char *spec;
+	const char *c;
+	unsigned int num = 1;
+	int ret;
+
+	if (!*qcom_dump_regions)
+		return -ENODEV;
+
+	np = of_find_matching_node_and_match(NULL, qcom_dump_of_match, &match);
+	if (!np) {
+		pr_warn("regions are set but no IMEM dump-table node found\n");
+		return -ENODEV;
+	}
+	layout = match->data;
+	of_node_put(np);
+
+	for (c = qcom_dump_regions; *c; c++)
+		if (*c == ',')
+			num++;
+
+	pdata = kzalloc(struct_size(pdata, regions,
+				    min_t(unsigned int, num, QCOM_DUMP_MAX_ENTRIES)),
+				    GFP_KERNEL);
+	if (!pdata)
+		return -ENOMEM;
+
+	pdata->has_instance = layout->has_instance;
+
+	while ((spec = strsep(&p, ","))) {
+		if (!*spec)
+			continue;
+
+		if (pdata->num_regions >= QCOM_DUMP_MAX_ENTRIES) {
+			pr_warn("entries exceed limit %d, ignoring the rest\n",
+				QCOM_DUMP_MAX_ENTRIES);
+			break;
+		}
+
+		if (qcom_dump_parse_region(spec, layout->has_instance, &region))
+			continue;
+		if (qcom_dump_region_is_dup(pdata, &region, layout->has_instance))
+			continue;
+
+		pdata->regions[pdata->num_regions++] = region;
+	}
+
+	if (!pdata->num_regions)
+		return -ENODEV;
+
+	ret = platform_driver_register(&qcom_dump_driver);
+	if (ret)
+		return ret;
+
+	qcom_dump_pdev = platform_device_register_data(NULL, "qcom_dump_table",
+						       PLATFORM_DEVID_NONE, pdata,
+						       struct_size(pdata, regions,
+								   pdata->num_regions));
+	if (IS_ERR(qcom_dump_pdev)) {
+		platform_driver_unregister(&qcom_dump_driver);
+		return PTR_ERR(qcom_dump_pdev);
+	}
+
+	return 0;
+}
+module_init(qcom_dump_init);
+
+static void __exit qcom_dump_exit(void)
+{
+	platform_device_unregister(qcom_dump_pdev);
+	platform_driver_unregister(&qcom_dump_driver);
+}
+module_exit(qcom_dump_exit);
+
+MODULE_DESCRIPTION("Qualcomm dump table driver");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/firmware/qcom/qcom_dump_table.h b/include/linux/firmware/qcom/qcom_dump_table.h
new file mode 100644
index 000000000000..e866eb17713f
--- /dev/null
+++ b/include/linux/firmware/qcom/qcom_dump_table.h
@@ -0,0 +1,89 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2012, 2014-2017, 2019-2021, The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QCOM_DUMP_TABLE_H
+#define __QCOM_DUMP_TABLE_H
+
+#include <linux/types.h>
+
+/**
+ * QCOM_DUMP_MAKE_VERSION() - Encode a major/minor pair into a dump table version.
+ * @ma: Major version number.
+ * @mi: Minor version number.
+ */
+#define QCOM_DUMP_MAKE_VERSION(ma, mi)	(((ma) << 20) | (mi))
+
+/**
+ * enum qcom_dump_table_ids - dump table identifiers.
+ * @QCOM_DUMP_TABLE_APPS: Applications processor dump table.
+ */
+enum qcom_dump_table_ids {
+	QCOM_DUMP_TABLE_APPS,
+};
+
+/**
+ * enum qcom_dump_entry_type - dump entry types.
+ * @QCOM_DUMP_TYPE_DATA: Entry references dump data.
+ * @QCOM_DUMP_TYPE_TABLE: Entry references dump table.
+ */
+enum qcom_dump_entry_type {
+	QCOM_DUMP_TYPE_DATA,
+	QCOM_DUMP_TYPE_TABLE,
+};
+
+/**
+ * struct qcom_dump_data - dump data descriptor.
+ * @version: Dump data version.
+ * @magic: Magic value.
+ * @name: Dump data name, the region name given in the "regions" parameter.
+ * @addr: Physical address of the dump buffer.
+ * @len: Dump buffer size in bytes.
+ * @reserved: Padding.
+ */
+struct qcom_dump_data {
+	u32 version;
+	u32 magic;
+	char name[32];
+	u64 addr;
+	u64 len;
+	u32 reserved;
+};
+
+/**
+ * struct qcom_dump_entry_48 - dump table entry, 48-byte layout.
+ * @id: Dump data or table identifier.
+ * @name: Entry name.
+ * @type: Entry type, see &enum qcom_dump_entry_type.
+ * @addr: Physical address of the referenced dump data or table.
+ *
+ * For the platforms whose firmware parses 48-byte entries.
+ */
+struct qcom_dump_entry_48 {
+	u32 id;
+	char name[32];
+	u32 type;
+	u64 addr;
+};
+
+/**
+ * struct qcom_dump_entry_56 - dump table entry, 56-byte layout with an instance id.
+ * @id: Dump data or table identifier.
+ * @name: Entry name.
+ * @type: Entry type, see &enum qcom_dump_entry_type.
+ * @addr: Physical address of the referenced dump data or table.
+ * @instance_id: Tells apart the entries that share one @id.
+ *
+ * For the platforms whose firmware parses 56-byte entries.
+ */
+struct qcom_dump_entry_56 {
+	u32 id;
+	char name[32];
+	u32 type;
+	u64 addr;
+	u64 instance_id;
+};
+
+#endif

-- 
2.43.0

