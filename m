Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015343;
	b=spl/mUAk+Baiw2OmdHB5Id6CfpV5gxzAIIB9ycrIommyNXixwsW8h5PLRkmUkqwvcV9c
	 ubThU1nDM68i+j7YlhZZIJyOGOYMHc8Z9/NncvnjSyVKVIcZ06sVMufnmKVAg/pTqBlvk
	 2R2bPdIfmY5FK2zXuSVDlNZoJi0k96oK/8gk0tLvvAKRnZVD7Z4NODu8371LUITUcqxy1
	 Wi3p8pG4Y17AxkB5d4ilZ29eiRCuKd6W4GT2oZrNIyngZk4SpJStb/xQLObjIHmJXaeT7
	 7FbaPD45ZPB84J6bhed80m7KHvpyCE6zYT9sznEd2Gy9US6Y+6gUBhYmwzZajAFLaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015343;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
	b=SHGrACFvhxOaplgVZml7rid+n2xlK31hAmy3ppT0kSrz06+yCxJBlcVdhuTptvk9YL5R
	 X/gGHcyKEsA1kE7bOf1EauUUVYNF+XllIHrbJvQqzSGgdwHyJZVpYbJGCIQ2TfXint4fm
	 7yPkHEu8wi4ld9Mzmm9IILE/PJ+/02npCSgWhRjsyFluPcGhR2HfM4dOkMUnyMR4suSHV
	 E5DWZZB9K7UgtMVtxg5AgElAb7hGI2/yjEbA4DM5T9NuEnWRVGA5mGOt4gM4BikmwBvyS
	 ifi+H11lDBxV1skfrf8KoBUjk5t6gslC31SnWi7qqqIkRpewk6srT2RaED3Gf1FV/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1433B606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1433B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSnMtq8O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITp7J0pQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pI9U1020685
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=; b=TSnMtq8O/FJKe0Ge
	U289AMiGSIBH7SW52tm6AJDgik4mRYwt5TWGYw8R5tq1vaT/fhyXOyu124To5Df0
	7FNIIuPJtaJnNvsXnn5/Q81nd8P/i/hJ5Rm4ynn+ZWhKZxljHvmT6D0I3OxZKN7Z
	jCvurpgwklxpDVNUNZLb/Vs2vCwXlwE0UHO/EJXNR4yXTZpUHX2N6+gSGa8GcEKo
	66VQeKCtPEweo7sRDDfPyK/yG8/E5d2eS27lBztaCMbnCM2fMrx+e1ex2kF0c3Hu
	Pb6whSVKVo6LH0tBcbQa7VsdB7mBlCfSM5fAcd06E6cxNU1wV3kd4NWMQs19QTeK
	rtO1jA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rh13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:42:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ac92a9120so231069eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015341; x=1798620141; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=ITp7J0pQSweSyIo3CDnOkI1lCYutndqHwr0MpZG/ziK4PCE5nKgDJS5UjM5LMjGaPw
         Madj+odRrGgoMRXo00HVqVk+/pY6yitVpjRPhgVuwITk6sV0dfyQaMFe58OyXVWLP+Bh
         1+72jL/ISMQx1uY3osRvd077UQn1tC3D7xd4a4JL2n6pKRJOq/zi1d3M4mv44W0h+knV
         7hAx1sXT9mPrRLDsD2tRMKnLIKaLatdDhlhJpSSNAEM5r3IsOtcVXHLYuISrJU68XuVX
         uzrkLZuKx1Qs4TXkau9pZv6ck7IKRreC1uBjgXlCe3klKlG9iT2BkpUGJUMWmRYnO/bm
         JHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015341; x=1798620141;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXrsk4o22IT8wm0aHonqign+Z84RKCN/d9jG6djQYsM=;
        b=dUvozHDrK49gwzXDfVZC9cPtw7TFWJZ5GHb26fax1L8sd1UtpuyJln5DdZvX3Fm9mb
         WYga5UfRV09exZ5rhoEBHZi5coFFDn78F9kN2rmba0zwltougtifjg4V4fu+6MBJbysQ
         OelMslElcROaHTqF12BdMiEi0ZRszyNVye61zNEi0w91NOZNbqpUDwc/i+cO02nfcAIg
         69BDoISIw/QLS8TYBa7CLVdFdizerXr31YdEZujbskQo1EaDhUGrxbUDUszrJLyvzOqm
         sxTM6u9oPzadqYJGHmu6QkvCEgQqg3uKd42TUPdqcNbkscg+Tk+9TdEBuECZ+9jxThZl
         cavQ==
X-Forwarded-Encrypted: i=1; AL+hErHDWH/BvATEwOb25dcIMctRzNIVg3FjrqJYgjSmzwiUYST2qaP8ecPEgtFMtSfbE+0T+Y6aUQARIB8BSx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9xb2lco4wn5S1ENpjT2gTzOvMT8CiAHBZSNoGIzqVt5zdC65z
	VzmQqLxeZqV4ElujsohnLJRSxNF8NM67spLKXv1cevLuiNZUoJeZJaDijGCLzUV47yzXm1JYGxa
	cg9ZeZz3UONM3XQtA6vhUFhl5Aa6tZEOQx2/ApjHxeUAWwFKXBpqGghEZ+UgP0o8dKQg=
X-Gm-Gg: AZFdTZeTGK7hMPCaLT2xUwd4ZwAfWJWzAGZWT8Rs2yWNM3xvhSWxtbpVgLdKMPL6QQ3
	crUICnnZAw1+V5Mzaj4kuh6JhioFfNVZOBevctrCAsYEt82Ccl+st15VjqNaUWa1VwQuPgYEF0v
	xmkDhZGwJ91N97I8l1FuUPjNY2utLfCuEKlGhKODZfpxqaogDxRDLTx8bYZ26+geWm6fpjfVzJG
	3eNrriT/ni7ONPdxCIrEwuaUj2u98DMBNE6pvfgDg5ZrBzwcjxjg+4gZfjAMya8ryXv9bDJCba8
	dWp0H5JGKp0OpVnuTh/6Ys1kfMLflOy6JPNyY/Zze4FwtG0mO3wmbnpc07T66Wz8r/xRG0TYoxd
	bS7/DD7fSYy9AaJ9YeetobGFnxs7qpD0twE/PbsVPv2zyRVYqJwgC/239pvshBRB5gaRgvUPFjd
	07LfwWhcs=
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944731eec.0.1798015340908;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
X-Received: by 2002:a05:7301:d196:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-38b145b57bamr6944689eec.0.1798015340328;
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:20 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:57 +0530
Subject: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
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
Message-Id: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: tHsJUdjk_mDEvJx_kVjbjfvC4wKVDYWI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX/H90KfwrsgOq
 KTLe5Yl/IVVPfLe6KBPbil6yHAjcc545mY6lrQxX/2sJHySx2ACdfbXAu1Rz42b6pct/fN411Ib
 GAvAsoAw3TM9ejVsNSfWAR5v9N0e3y0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXwwNqjzwjhd4W
 bCjegvgEZjCqalF5UQ5YBb7hP/gukOcDGL8CMGt5NwvdYcdvXg3xU+HpRiZ6wGfhMQSbVWfSSFF
 JgvAI6EmEoqi2SpHvrFCvhW0yIusL6MKhELyrEIUAOwEvBbrcFKdzvuP+RskyX+ods0NHsI737G
 3azxRezvUeUG9bNu9pebD9o2F0WTMmXuJ5kuKHAaLtONT9ADZ3L9dKGTLawssDJijUEh0UWohqL
 6Ft/QNS2Kzb6eMywgLRji/dbBpuLOu+U5Jzx5qbgJXgyW4yIiNrzJFpOqfHZyfBP8AFBe7BySl7
 Gp6ThZIPSqUEX3lk0nZVU6U0/Gzh6FZhuZRuA1eiG1sZNzO0+/NAy/8eXpDNZE85ZizX4y3Rdm2
 16cvkMVc9aWjBDJg8chwT+i1XIRZKH+mY0Lj/ugp5ttJGXitSk2yvMrOMitDq4SGvPcqCDKqYwD
 uo9RwXkdSQefyzWZ5gg==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b896d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: tHsJUdjk_mDEvJx_kVjbjfvC4wKVDYWI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 43eab3582d53..8f036eb492d2 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

