Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902497;
	b=jmNWd1hzEzFBidNcc2A+6JraZd4DecZUVSHw+o1Ruy95C2Mvu7u16uyys651eO7g8nv2
	 1lMggO4Npo10GEZHwCmKDWt6u1BEteYN4xGcqsqoH3u2WUyfNz4RZL7sbVuFCID/heWMb
	 bwB7Uf6nbKklAUN5K0kg3Du79STYFA2Y3yTfpn46p6OXuFJoqIWhg1mZv3w9ey61ue/p/
	 MUgWv2pwEpU9usPFphmU8pESF93DL/EEhTuuV2xnArgQ9ntRRNVz3EME1dGhPTB6FTkIk
	 83+yw6In4XyWnSr047L7jEmSge5abv8mxw9Yg1ttdcLF1C85zAX+L49PeCki6IIiZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mdKxLwz5zAK7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=;
	b=p7qp4+UPfNBjfNC96rjMWaaRyRO3R6rQhPYr+H2bQYXX/sVzekH0hXPJD07yfbviopoT
	 hckXyJzK8mn4DWP+4mYzRLTES1qG2oIR1Ap4AzlBoyWha3kE7z6G2ybw742CMIaD3Ehzm
	 2+UhCEj+ZgQXwXJu6niC+sP1uE7NrWiwIqj69LhMWhdU9Zi1YYReC/ekuHci0+OWRFKYe
	 tTY87941GpiSuKLDvj4SqT7Qu8dOwb0j9USwV2Xm5ZIisHWuIreyWR2zKnZiqxFSt5+2h
	 ImFknxoAqM5YOQDx9tV6FK86x9pJxqOqXa+mfi5drZJIm8mNEqKoPwatCaifbwrmDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGI99EE0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EpmwC46/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE14606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE14606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGI99EE0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpmwC46/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9feHm3562447
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mdKxLwz5zAK
	7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=; b=YGI99EE08h6kx7JW5e+SsGqOuhC
	51PRpCUOHwMLKaEq7LRXiNmkUcIZjd+gSbdxK+XcUad7ICx/gvsYXxnkeg6QSbup
	IZ1b/LqP3jF7rjYofHNOy1qvKq/rhUNuGkVcgpI8wr+Z0EWG+PpoOei4Gvpqo/+C
	Tn4175+g/s1d1KjUVbvf6MK4i8Iic6l6kTGcd89uLqmKILIbbprZdbV7YuWl5Tq5
	9uFwvIBBZtTJY1IG7eKFKiMSrVOz/9YO1/VNjWOSO50kyBlil0+bdpwovYdcfXbg
	aAz0pqZU/ABa3jP0fMlZ+mV5d26pP8B53KnpbCPALPGVX67pEDha/QeYTSQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpu4sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:34:55 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1318036a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902495; x=1797507295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdKxLwz5zAK7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=;
        b=EpmwC46/k+PYoMgT7jKVRzUxcWW3+teXf7S0JGg/dY3rZOdgLrfvExnTly3XgON316
         2YkL1/YlAIai9ss8GqtqdLxzcihAUCRj9WBeEUocz/xFuPe+eqD7u7uUfnEzFrgYyJ+g
         hcwADQoliYD+theOXYKk8IMbFSyhzl+/jchJj9vbOu1BaSgaXtrXtkcanHMRTVlR/4J+
         /rY9LMcivGeAYljGWAVHnu/vdkJHRTI1/kGTv0oNj8onASH40ihPZD0yORd1mmdUUeql
         0zx0029/ZzTEelsqUav7kYy8OKGnjTWxTvxQMUMSrPmFuocgEAoLMJIKb53TCQZbs9y4
         b1Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902495; x=1797507295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdKxLwz5zAK7aqcSBwVWMj5SvKj0gLy2PM/OIBmW2IU=;
        b=VwMJl93pKkoZuk3xDbyA8Mtpkl9+h3j/Ch9rd+9rLFWdYUF5Y32RdjlCoOm7npIWDg
         3QzzUBmDcxzQ/MeW8Z4xam5FPUA50IswMDER3t5bARlF01zQjjBn/AZglXZAYLaQetd3
         sIbS3wRR4DJDr3h2adnz6Dyhq18c6sDkSpPDRurgQa6W3u7SuEExtrmwfE4ghi0p1HvO
         89z3uQxb0nPBcEjJ1oyG/XxN5ljmOLKqjv/5qhty+19HHclc+cXAz4T6lVKRVK6OUkhU
         UVgbSvCpEonYRmNqB+OBAnsyjHG/B7/tx3BRo6nzlafDr6o8dKY9CORVGOzZVTz8Vrss
         PvIw==
X-Forwarded-Encrypted: i=1; AL+hErHif6LO7rjnp4XF634564Sge1bgjltXRvJxJ/MJY0BT8jzCkgM8KlKa0saIHbIdz9u0H3dB6FgSIPzsIYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHidNqe/MQI7DAuPmEiMKOWHaR0j+EW27uGFK/gLNhcAejFWBuA
	6nqodAdh8u5BuNtzuQ0Vglc378q4H7qwORswipXNaoXXNtRbI3R/xLoGUJoLFHaLwlutimPPr+k
	6llA63e55XEG/cNl42i8kreSkHrhteYsi/0bhzVKfzIoj7iYuPk18N/2+9yPeb0ZY/OU=
X-Gm-Gg: AZFdTZfeVCxoC2jczMEeUH/UkUCxe88cuf8raXsOctCdgju0l4XcQaYQ1vvU3BGw1LR
	SoZCjb9JU6UfV9IimtjWmDO87gcWGwr8Lo42evPQEEkDB+iZKzcM8oqSwP+FtjCr1q/XNS/I1tu
	UICxvbUuHgrIBG7ezup3c5lAr3+bXibiCtLKg/nNE9+pIdZ/ku7bX5KvskecuEXg2h4EclyUuB9
	u57EPkJj/+XZvUq2c6sc4NuCP84OFWEhxLxrBELms13xyErSXAnNr2nfa3weW2DOHa2FndEK2WQ
	A8w2gpvj27uIwWjXV0Ldb/eFZjGJRh5SsdQCzJCzQitgOFFo6G5sx3yK7Z2lNkYdS9TDUxWiUQX
	aiOKalEQu2LGVCHNbIxgoQ91v9G3YRvYLSZVGd2kgO+hzs0FbIyeB4foooF/mt0P8DXEIdP1cEg
	mUWNMzhA==
X-Received: by 2002:a17:902:cece:b0:2f0:8d8b:655d with SMTP id d9443c01a7336-2f42c56b08cmr52973665ad.58.1796902494594;
        Thu, 10 Dec 2026 03:34:54 -0800 (PST)
X-Received: by 2002:a17:902:cece:b0:2f0:8d8b:655d with SMTP id d9443c01a7336-2f42c56b08cmr52973405ad.58.1796902494050;
        Thu, 10 Dec 2026 03:34:54 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:53 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
Date: Thu, 10 Dec 2026 19:34:19 +0800
Message-ID: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX4+MYWutBJCPK
 QDpk46SNLdWrXcrUOlxykRA8+yiVp/Z1YaVChFTukOZxudyBZZRxoNFpFPNPVY9C84q2+W6z6pu
 /TfoPVDU4Nrf8NX+zpnuDJA3SSnkj7g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX369dQo/VKLWz
 IfR4dq77dVkj28cW6WPygb2XJeWpsavSQeDkuogsDetDm+zXj2+xCCmtkpvJV7Sfv9HF/yFf1to
 rpE7d9JrG+ZUo/TLqqllmoaEZ3brvCgR13PSU5F+6jGaIfgQYGy5vibtxfx7HXkCwBpzUCBbqTM
 Wu7UvmWJ0ytD63ajXT2VkTIzwgA4wI5KKzUpIBoDqbtzXwljcPVrmb8EXxMDMZH4ADvbY0v2/uU
 AduJeBJrkoU3DNpJHMtVG/oZznDk3Tq5zUac8xjf+QUAn2NlIwq8qyFVVSGeFC4Tn2A7FmlE13y
 NIev3DjQ+JwFCdL7pB31LJq1qQZ5jzv4dvb2+IhRxhUMmjh0MEst7EM6Xt2weQ3OksYHxs8JVi5
 gbsNr8kkE4Xw33URZfJaWXR2L1ag6bOOTZHfQ/muSsTeabkBSWhy4dB5G/1mFt/E3w3wjuPIMhW
 JPWR7dfRfkM+RzuJk0w==
X-Proofpoint-ORIG-GUID: QLjxjcKAXJrtIyb0-XYb_0aY_SsokzqZ
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a8e5f cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=BeTa6czRT2U7FhFQN7kA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: QLjxjcKAXJrtIyb0-XYb_0aY_SsokzqZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

Add support for MPAM-Fb MSCs whose registers are accessed through an
SCMI MPAM protocol instance.

Register an SCMI driver for the MPAM protocol and associate an MSC's
'arm,mpam-fb' property with the matching SCMI instance. Defer MSC probing
until that instance is available, and create a device link to order MSC
removal before the SCMI device is removed.

Route register accesses for SCMI-backed MSCs through the SCMI protocol,
while retaining the existing PCC path for ACPI-described MSCs. Errors
are handled the same way as for PCC, by disabling MPAM.

As the MPAM driver is always built-in, MPAM-Fb over SCMI is only
available when the SCMI core is built-in too.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 drivers/resctrl/mpam_devices.c  |  39 +++++++--
 drivers/resctrl/mpam_fb.c       | 145 ++++++++++++++++++++++++++++++--
 drivers/resctrl/mpam_internal.h |  23 +++++
 include/linux/arm_mpam.h        |   1 +
 4 files changed, 194 insertions(+), 14 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 91ccad78c877..444b31353fc3 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -472,7 +472,7 @@ static void mpam_assert_partid_sizes_fixed(void)
 static int __mpam_read_reg(struct mpam_msc *msc, u16 reg, u32 *res)
 {
 
-	if (msc->iface == MPAM_IFACE_PCC)
+	if (mpam_is_fb(msc))
 		return mpam_fb_send_read_request(msc, reg, res);
 
 	WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(), &msc->accessibility));
@@ -493,7 +493,7 @@ static inline int _mpam_read_partsel_reg(struct mpam_msc *msc, u16 reg,
 static int __mpam_write_reg(struct mpam_msc *msc, u16 reg, u32 val)
 {
 
-	if (msc->iface == MPAM_IFACE_PCC)
+	if (mpam_is_fb(msc))
 		return mpam_fb_send_write_request(msc, reg, val);
 
 	WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(), &msc->accessibility));
@@ -2688,10 +2688,12 @@ static struct mpam_msc *do_mpam_msc_drv_probe(struct platform_device *pdev)
 	if (err)
 		return ERR_PTR(err);
 
-	if (device_property_read_u32(dev, "pcc-channel", &pcc_subspace_id))
-		msc->iface = MPAM_IFACE_MMIO;
-	else
+	if (!device_property_read_u32(dev, "pcc-channel", &pcc_subspace_id))
 		msc->iface = MPAM_IFACE_PCC;
+	else if (of_property_present(dev->of_node, "arm,mpam-fb"))
+		msc->iface = MPAM_IFACE_SCMI;
+	else
+		msc->iface = MPAM_IFACE_MMIO;
 
 	/* Lock type depends on MSC interface used */
 	err = mpam_mon_sel_lock_init(dev, msc);
@@ -2736,6 +2738,23 @@ static struct mpam_msc *do_mpam_msc_drv_probe(struct platform_device *pdev)
 					     &mpam_fb_msc_id))
 			mpam_fb_msc_id = msc->id;
 		msc->fb_id = mpam_fb_msc_id;
+	} else if (msc->iface == MPAM_IFACE_SCMI) {
+		struct of_phandle_args fb_args;
+
+		err = of_parse_phandle_with_fixed_args(dev->of_node, "arm,mpam-fb",
+						       1, 0, &fb_args);
+		if (err) {
+			dev_err(dev, "Invalid arm,mpam-fb property\n");
+			return ERR_PTR(err);
+		}
+
+		err = mpam_fb_scmi_connect(msc, fb_args.np);
+		of_node_put(fb_args.np);
+		if (err)
+			return ERR_PTR(dev_err_probe(dev, err,
+						     "Failed to connect to MPAM-Fb SCMI agent\n"));
+
+		msc->fb_id = fb_args.args[0];
 	} else {
 		return ERR_PTR(-EINVAL);
 	}
@@ -3698,8 +3717,16 @@ static int __init mpam_msc_driver_init(void)
 		return -EINVAL;
 	}
 
-	if (acpi_disabled)
+	if (acpi_disabled) {
+		int err = mpam_fb_scmi_init();
+
+		/* Only MSCs using MPAM-Fb over SCMI depend on this */
+		if (err)
+			pr_warn("Failed to register MPAM-Fb SCMI driver: %d\n",
+				err);
+
 		mpam_dt_create_foundling_msc();
+	}
 
 	return platform_driver_register(&mpam_msc_driver);
 }
diff --git a/drivers/resctrl/mpam_fb.c b/drivers/resctrl/mpam_fb.c
index 54834052cbde..b7aa64826077 100644
--- a/drivers/resctrl/mpam_fb.c
+++ b/drivers/resctrl/mpam_fb.c
@@ -3,10 +3,13 @@
 
 #include <linux/arm_mpam.h>
 #include <linux/cleanup.h>
+#include <linux/device.h>
 #include <linux/errno.h>
+#include <linux/list.h>
 #include <linux/mailbox_client.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/scmi_protocol.h>
 #include <linux/types.h>
 
 #include <acpi/pcc.h>
@@ -129,8 +132,8 @@ static void mpam_fb_build_write_message(int msc_fb_id, int reg, u32 val,
 	writel_relaxed(val, &payload->value);
 }
 
-static int mpam_fb_send_request(struct mpam_msc *msc, u32 msc_fb_id,
-				u16 reg, u32 *result, int mpam_fb_command)
+static int mpam_fb_pcc_send_request(struct mpam_msc *msc, u32 msc_fb_id,
+				    u16 reg, u32 *result, int mpam_fb_command)
 {
 	unsigned int token = atomic_inc_return(&mpam_fb_token);
 	struct acpi_pcct_ext_pcc_shared_memory __iomem *pcc_shmem;
@@ -209,16 +212,142 @@ static int mpam_fb_send_request(struct mpam_msc *msc, u32 msc_fb_id,
 	return -EIO;
 }
 
+#if IS_REACHABLE(CONFIG_ARM_SCMI_PROTOCOL)
+/* An SCMI MPAM protocol instance, which may serve multiple MSCs */
+struct mpam_fb_scmi_agent {
+	struct list_head			agents;
+	struct scmi_device			*sdev;
+	struct scmi_protocol_handle		*ph;
+	const struct scmi_mpam_proto_ops	*ops;
+};
+
+static DEFINE_MUTEX(scmi_agent_list_lock);
+static LIST_HEAD(scmi_agent_list);
+
+static int mpam_fb_scmi_send_request(struct mpam_msc *msc, u16 reg,
+				     u32 *result, int mpam_fb_command)
+{
+	struct mpam_fb_scmi_agent *agent = msc->scmi_agent;
+	int ret;
+
+	/* The SCMI core provides the message header, token and serialisation */
+	if (mpam_fb_command == MPAM_MSC_READ_CMD)
+		ret = agent->ops->msc_read(agent->ph, msc->fb_id, reg, result);
+	else
+		ret = agent->ops->msc_write(agent->ph, msc->fb_id, reg, *result);
+	if (ret) {
+		mpam_fb_disable_mpam(ret, 0);
+
+		/* See mpam_fb_pcc_send_request() */
+		return -EIO;
+	}
+
+	return 0;
+}
+
+int mpam_fb_scmi_connect(struct mpam_msc *msc, struct device_node *np)
+{
+	struct mpam_fb_scmi_agent *agent;
+
+	guard(mutex)(&scmi_agent_list_lock);
+
+	list_for_each_entry(agent, &scmi_agent_list, agents) {
+		if (agent->sdev->dev.of_node != np)
+			continue;
+
+		/*
+		 * The MSC holds a reference to the agent, make sure the MSC
+		 * is unbound before the SCMI device goes away.
+		 */
+		if (!device_link_add(&msc->pdev->dev, &agent->sdev->dev,
+				     DL_FLAG_AUTOREMOVE_CONSUMER))
+			return -ENODEV;
+
+		msc->scmi_agent = agent;
+
+		return 0;
+	}
+
+	return -EPROBE_DEFER;
+}
+
+static int mpam_fb_scmi_probe(struct scmi_device *sdev)
+{
+	const struct scmi_handle *handle = sdev->handle;
+	struct mpam_fb_scmi_agent *agent;
+
+	if (!handle)
+		return -ENODEV;
+
+	agent = devm_kzalloc(&sdev->dev, sizeof(*agent), GFP_KERNEL);
+	if (!agent)
+		return -ENOMEM;
+
+	agent->ops = handle->devm_protocol_get(sdev, SCMI_PROTOCOL_MPAM,
+					       &agent->ph);
+	if (IS_ERR(agent->ops))
+		return PTR_ERR(agent->ops);
+
+	agent->sdev = sdev;
+	dev_set_drvdata(&sdev->dev, agent);
+
+	guard(mutex)(&scmi_agent_list_lock);
+	list_add_tail(&agent->agents, &scmi_agent_list);
+
+	return 0;
+}
+
+static void mpam_fb_scmi_remove(struct scmi_device *sdev)
+{
+	struct mpam_fb_scmi_agent *agent = dev_get_drvdata(&sdev->dev);
+
+	guard(mutex)(&scmi_agent_list_lock);
+	list_del(&agent->agents);
+}
+
+static const struct scmi_device_id mpam_fb_scmi_id_table[] = {
+	{ SCMI_PROTOCOL_MPAM, "mpam" },
+	{ }
+};
+
+static struct scmi_driver mpam_fb_scmi_driver = {
+	.name = "mpam-fb-scmi",
+	.probe = mpam_fb_scmi_probe,
+	.remove = mpam_fb_scmi_remove,
+	.id_table = mpam_fb_scmi_id_table,
+};
+
+int mpam_fb_scmi_init(void)
+{
+	return scmi_register(&mpam_fb_scmi_driver);
+}
+#else
+static int mpam_fb_scmi_send_request(struct mpam_msc *msc, u16 reg,
+				     u32 *result, int mpam_fb_command)
+{
+	return -ENODEV;
+}
+#endif /* CONFIG_ARM_SCMI_PROTOCOL */
+
+static int mpam_fb_send_request(struct mpam_msc *msc, u16 reg, u32 *result,
+				int mpam_fb_command)
+{
+	if (msc->iface == MPAM_IFACE_SCMI)
+		return mpam_fb_scmi_send_request(msc, reg, result,
+						 mpam_fb_command);
+
+	return mpam_fb_pcc_send_request(msc, msc->fb_id, reg, result,
+					mpam_fb_command);
+}
+
 int mpam_fb_send_read_request(struct mpam_msc *msc, u16 reg, u32 *result)
 {
-	return mpam_fb_send_request(msc, msc->fb_id, reg, result,
-				    MPAM_MSC_READ_CMD);
+	return mpam_fb_send_request(msc, reg, result, MPAM_MSC_READ_CMD);
 }
 
 int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value)
 {
-	return mpam_fb_send_request(msc, msc->fb_id, reg, &value,
-				    MPAM_MSC_WRITE_CMD);
+	return mpam_fb_send_request(msc, reg, &value, MPAM_MSC_WRITE_CMD);
 }
 
 /* We only support MPAM-Fb protocol version 1.x */
@@ -227,8 +356,8 @@ int mpam_fb_check_protocol_version(struct mpam_msc *msc)
 	u32 version;
 	int ret;
 
-	ret = mpam_fb_send_request(msc, 0, 0, &version,
-				   MPAM_PROTOCOL_VERSION_CMD);
+	ret = mpam_fb_pcc_send_request(msc, 0, 0, &version,
+				       MPAM_PROTOCOL_VERSION_CMD);
 	if (ret)
 		return ret;
 
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index cd122f308eab..cedcc1833f42 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -22,6 +22,7 @@
 
 #define MPAM_MSC_MAX_NUM_RIS	16
 
+struct device_node;
 struct platform_device;
 
 #ifdef CONFIG_MPAM_KUNIT_TEST
@@ -67,6 +68,8 @@ struct mpam_pcc_chan {
 	int			subspace_id;
 };
 
+struct mpam_fb_scmi_agent;
+
 struct mpam_msc {
 	/* member of mpam_all_msc */
 	struct list_head	all_msc_list;
@@ -77,6 +80,7 @@ struct mpam_msc {
 	/* Not modified after mpam_is_enabled() becomes true */
 	enum mpam_msc_iface	iface;
 	struct mpam_pcc_chan	*pcc_chan;
+	struct mpam_fb_scmi_agent *scmi_agent;
 	int			fb_id;
 	u32			nrdy_usec;
 	cpumask_t		accessibility;
@@ -154,6 +158,12 @@ struct mpam_msc {
 	struct mpam_garbage	garbage;
 };
 
+/* MSCs whose registers are accessed through the MPAM-Fb firmware protocol. */
+static inline bool mpam_is_fb(struct mpam_msc *msc)
+{
+	return msc->iface == MPAM_IFACE_PCC || msc->iface == MPAM_IFACE_SCMI;
+}
+
 /* Returning false here means accesses to mon_sel must fail and report an error. */
 static inline bool __must_check mpam_mon_sel_lock(struct mpam_msc *msc)
 {
@@ -542,6 +552,19 @@ int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value);
 int mpam_fb_check_protocol_version(struct mpam_msc *msc);
 int mpam_fb_check_shared_buffer_size(struct mpam_msc *msc);
 
+#if IS_REACHABLE(CONFIG_ARM_SCMI_PROTOCOL)
+int mpam_fb_scmi_init(void);
+int mpam_fb_scmi_connect(struct mpam_msc *msc, struct device_node *np);
+#else
+/* The MPAM driver is built-in, a modular SCMI core can't be used */
+static inline int mpam_fb_scmi_init(void) { return 0; }
+static inline int mpam_fb_scmi_connect(struct mpam_msc *msc,
+				       struct device_node *np)
+{
+	return -EOPNOTSUPP;
+}
+#endif
+
 /*
  * MPAM MSCs have the following register layout. See:
  * Arm Memory System Resource Partitioning and Monitoring (MPAM) System
diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
index 002f56e15362..a20ae1625a96 100644
--- a/include/linux/arm_mpam.h
+++ b/include/linux/arm_mpam.h
@@ -13,6 +13,7 @@ struct mpam_msc;
 enum mpam_msc_iface {
 	MPAM_IFACE_MMIO,	/* a real MPAM MSC */
 	MPAM_IFACE_PCC,		/* using the MPAM-Fb firmware redirection */
+	MPAM_IFACE_SCMI,	/* using MPAM-Fb over an SCMI transport */
 };
 
 enum mpam_class_types {
-- 
2.43.0

