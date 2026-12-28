Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465891;
	b=4mZ81xujrWGj2RYetuvQvPukMIh5jLD6u5CWAhSHWz0iNs1yQvk0pM4EZRfuy9+Xw8xI
	 PwnzEVsBNi343LhyHWkYLEOCiJJcUayft7UFSvF7OevF/JF20IoY8TrLPCyUSe8gyQaeR
	 uduZJ68ZwZ5esRJnxXpZeTYc+7g3uMlJQ6TcWhB1ybT5zlpBsiXFbDOZ2JojO20yO/mOD
	 GAUMhv8oETALujyIwLnesIZJnsVXNW4mwHMcbE+4WebGC55itTFiWPzChCYbhc+8so98a
	 1B04O0o5NFw4hJv6+r9JDFYdsMwMLX0GqPBmZNbj2xybt1WK/amrAzYvMPGmYNldP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
	b=qGhqgA+Jca9HaEEbnPAVtoy9olhehQlkkjBimySbucdE1xKMEek5c1rioT9tlXvs9caa
	 wUJt26Ng4cUvs3l7MXU3Gj3D+ilaG7GQe1W8RrUPrxJs9GVJStxqktudbrnFNSaRfbRvM
	 kiOhSdHtzG1ZTosPpib7TK3SyHp/wzbgA6T7W9K17xxJnnUafBpsAbWc13K/Amkc1bYfk
	 /9xcAIl4QXwwpJl5l0X8bkKcBjP9IjD+kPlZACIVBtLfUyPDMDs+3YVGQ7i+F2BUY5LvT
	 eC1mO/1umd0ajRtPDqMU0dKQ1CcUdQP3IfyYnan+mM48InlEJIpQ49VYF6upkXEBQjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1462D606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1462D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBr3jn4027528
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CVOuhftW0AA
	/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=; b=aXGtxnYZyP8KwoKXkERHwCKnMC/
	E5BEHYgo0z4rODmx6n9CfCUD/KrvzcgiSNbM4kRWNKH4m9XZEQIBBfGW4jXWjPNF
	b0mBsa44oiMFmnCMZOe+wDpy5eQ577IO1x2pj1eEmSBEGhMLFoUnf1wdEHV3T+Oj
	VVHvGwzsQcpRnqH6f/JQMIYuUQmH477MM4K2XcnLoxe0Vcjcq3b4SHHLArs3pKOI
	C51SR6rPvDgHPRWR9cC90KW034WX4uyYf6vEoH+PRASbSdzC3xKSxK6Ew+Eyf+vZ
	C/FjxDxv/B1g9Ln9V0+jwghFGQ/3KLLWKZt4gFoYakUL0D9RTNQXcvW4A9g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junverhtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so3865503a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465890; x=1799070690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=DKWv6UeOkKokyR5EpMA/EKIHUvYs1RUosOyxMSDNoaSKpQGhPebkBXPD6HPM9AlGzi
         tr1uzwq/SNlNEzyBjvx/ElWF420dF9KOmxfk29/VQCEuPH4ElUffGybqYrphBREJevla
         6RlWnQcW0RWblhXYT2mbfhuoGQbJGfW7KdAVMTqfYLu5Q0suZEgjoya/qShVNIpN0OiX
         TRtBC7e7zg7QT+f1UaoViFoyFqHFHEJ1MgCnwcIty37IreCK0TUMzAOcgnwK6pSWeOmr
         imh4oBQtnt0wSjkeWWxy3uRp2IU7Iu3SCYZNzUegIUAcmob6dgCpUUjVFOA3lwVfZlXo
         7nlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465890; x=1799070690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=TO//tgvQLHT2Rjzh57hxhIn3gvHc4eXiAWqx05KX6iFwUKNeJkuOjpUzIEF65/Ot87
         bChmDw6y1zXwSNE/f7GgqsqdC+vx462FZgw7BT9ZF4lm+QPqSIoAjHZTKTUoBoRATdzw
         7DXZyDQIpAH4AWN+jQzdJnOXN7CuDmNEPWbRPdBpILcDjXSImmhvCvoWWzLsE49WIpr9
         /A3ZOLPVvsiuIqqcVnvP2UZ16QspM6m7EAcRdHkZ3p0IQ53k583uVsvdChBwkOlPhtna
         XMin3rftFaoMzV3tTCSE4vWF6/JbMLdjoBPza/flpyA5LkTi1uRqzqc+w9gJ3PGVEOV/
         tFJA==
X-Forwarded-Encrypted: i=1; AL+hErH1123JdsMCyXSSG99LEe0TFssGD7i/YLVIXG4/A8lj66TCdrhH8thV8BKVHImhYNpAiu+XXVF7hA7dscQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFav8xYZ0aEwfElFjey1OVuoJvJnKcJ1pOfDkVNtvzvRhdiXwCq
	g7cwZtgN5bepUCRVEj3bM3kN5tohTlhpQhWBME6GqdQgwQm7L/ardSsVcbt2uY12Etx2VDkr/d7
	N7neLG+dU0u+xC5P2vVJvNlCTM/9SZAV+rMEas93xZX2ydUwPAJEHDAsXjaRU0zrDONA=
X-Gm-Gg: AZFdTZfjBmLM3cq0qDplaGvVRcAGyhStDRA2TsZR/BpZYwgbdnoZgabxqe9CLAOXDIc
	u4sKEoDqMMOwAs2dHlmOB/m41FPUr8LtO/AZybQERCpUdt874tNF3K8tfCfONSaHtQylDEZOLl0
	znuh5VAdQhH5Z7iSMrZvrfI2Y5nOh8bWzW7U1PEAjNSKz2dQbjLlcuytLT/NrzgfwBRMt1LQcvQ
	iQ6kwRAQ4jwt77fpzHVJhTg6Qm41yfNEUR23+H0PQc7CqhUWAJllXvA0pRA26m+euWLVpAu2Z1p
	JanmTR8xin+EHPH3Pz9s0zeLRDs5fnDsVaWMbRJkfZzD3wGUYez1Y0kVr1tPKE/WYvWiJMZbEIx
	3NFO4dxbUMtpgIzxUxmNVx+C0xsFPKW5TviCf4TmXHSnUB2QD11wS25q5A+P8WOnqmKh3XeJ78a
	A1HipP8i6wxzPAyX8=
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16031004a91.26.1798465889667;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030971a91.26.1798465889118;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:28 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Mon, 28 Dec 2026 19:21:10 +0530
Message-Id: <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b326962 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: uo4xsQ7HwgbYvlRYhc1uI00tUbg0SpM1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXxNv7hunQVPwl
 hTnVl4UXixLw8sZUsWgX1Dq0NH4bmGgHjrllJx7erNjEbleCgHit6amDX7qkT3zf0TfC7V+Jnia
 NSKxON/Uh/hqeMx5+1qBDw34c0gnujKzkjWYSRrBVW6HP7ERYMP9MhM+J3OfUWxUxlCX3gjd5Jx
 vXFl4uzQJOvwudu9kxX7m1UI/eP0dczGYUaPRVq24fhEwfwVvqT19d7Nh6swUG0Mo2bm+32+GNQ
 6hyInuEyi3xxQ8BWk7LMGT1VdL2gDVWNGbFhf9AtQkWhAm9XnyFz1aTRhdPlAHUZv+put3EG6p2
 f6xhMdIVlQen6c7p9k3eTbvuYTFWsVffAxI1YAx1w0b+3vR2rf4R8EYcXB/npcCufeO/w/MkpdE
 l0dgxup8MPT8rhOFod4+S9cyun1rKWT9YZDMCQqjQYzZgmILxvBfbTC+CuB005302ry28kCOCOT
 /Bb2+ZZ0G8fs9LhnwmA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXzPi0Fio+8lY9
 wOqU312wvRf9tR1P7XBVlcHdmSKl3HjJAtDZD4oxi98cBSB3/XNutntolppsRJMRBiNdq8n5Eau
 2nJf1uFRiALC7Wgi6nPjGFdpkb+x/HE=
X-Proofpoint-ORIG-GUID: uo4xsQ7HwgbYvlRYhc1uI00tUbg0SpM1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced. They stay disarmed until a later resume succeeds, after which
the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d9f7bfcdc0cd..d17bdb218c97 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

