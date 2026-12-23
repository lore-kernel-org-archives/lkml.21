Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015350;
	b=Tzviztnc8EPUFyb57ET62VITcSmW4KC7MKChEHynjQeIk7gRl/V1Kz2xFZTnKaRsV4tm
	 Ll4XKuuWZayu7bA5ymkbdVSKax/wM0O9hZkx0IrIDgTn1tdl7D/S5wAKj4Q5bhiC3O1yU
	 ay6vNd7AEY1G8XCRJB1wSSy5igxjxCkAkly31oXkA2MdroGEBS5s/oMleMtUdecSUH6R8
	 ZBcmRL3myBhGXetVlFP1IKwg+GBpKZ12cbiG4MYp7MrGpTfOKeLddwY8rqcJsqfqc45oo
	 uklGTGDSTb4drf5ckEBjBL8jnj/ndVeT4Mw0ZkNAY8HwF5M0Rf+Y+TcqImLPdtHEOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
	b=EX7RY9urNiJHynn2mKz3kq/Jbc0izCvGNxn2P6xf6hBBLaCGDWKkaN7gGUmORlvYinXL
	 8jEOxtdc1pF+/8FISxNXBteG1UMiekUQ1IqJH8arB565O2tjKND/JG6rZu0jDlg9SFXDa
	 S5NcN1/x79uZgOSHVsiJFZIjhFOtojqabq5dy9ot8oWFrBdWectZizXqO//qGD7CjQMyU
	 AGJVw4uW6CjV0Nm6C6IhHi1qGdED6gRA287gALG4JLWNZd2/Y6WNLs2SrmMMTXXTV49GE
	 /sZj/muJSIKYA5LfdVRz2Il3Q3iop969vsOuBG1kw417AaQX548NXWVTt+doeEpwd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEEA606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEEA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pI9X1020685
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=; b=KTxnaga9Dhb3Lmt+
	/ChGg5s7i4PL4X/LsDoH1kM0M6MPxuAhmhyZau+cP512mRIlPj+Ovt2XKNGvgv81
	NX/h7aeJFBITynkfm3UGWQ6UKjRpTbbDKUjnJgEOSVxqaI2P8n+/5FXysXc7uHES
	ZegNtMmV/kClVs7wHWHKNkeJ8trU09EnHFfB9j/s4GNAyGCnxjTxNCvZoXwdlbaP
	tDW5gQtvPA6B09pi6YmTSbz1F98QuVjFmCrZjYgfNKe2d4kD1xQLkv6HzjlvJcWV
	xnanOnxziG+ZKpw402IJPjN/vjhsIlDUfmQZfL3pjjCtgqlNgd5pBAxWapmpksYm
	U59jNg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rh21-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:42:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d063f057aso86219eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015348; x=1798620148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=eDeG9zqk/jvgnBe8zbWBL0rv/0alhGVmN3DpBvtx6yA3bnyU7XWSf3xz1zqpHAeU/J
         XiEoHThM+O3LUwCMZPCDhaPfgLeme+uJ/+bhkr4D7+S728awYn2nm4x8HHhw49LqmXc1
         XPRptY4G0U3FZXVn/nmRaG5j6fAKVxhKG7OB9OhTA+wJJkS2QT66XDvScVtvbXNDIRyv
         q/JoFdgLb9677IhLkwhyyKY4lXMhg8DPGXDnI6xBiEzW2mVsuOGPOzse7VYRauHoy1UI
         1ditEgJz5NE5jRW2bHm0esnDqsbupCWSq/cFVce6ly2nPYQ7ORh0Nr8IApvkMm16jgKp
         M1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015348; x=1798620148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=Gex1RwW5I5Vsb/FfYTlI/ZHeIAl5UHGrAXWeGCqOHQaKNomcYsq763o8VuPVi32ns0
         9kc9I8E5zOjrSe3plVi9L7IbE1qToeasaIa9LB+5Vv7BMJJfIHGLgiu5ixtnudNujyVB
         VfEwwmrqQP8VkCQUXdJTn8vTGe17GpN38Ph/EwT0FySmWtYxr8sjVfJ/mdLw1UfrZrlR
         Svb/9N3XqgAIK/21Pz4MQW8Oo2aFsSaps0O6YSY0CfzZRbOgTn28U2gn8SlPLS2wAHxS
         1esYxGpUExKKbGRfDEA2bJZ8ZaMzkWgFCJ1o1B0tOtl4Fb0V1XVTnFiOI5canbTTauT0
         ydFA==
X-Forwarded-Encrypted: i=1; AL+hErHkfYzjQ8RYjkA17hd6592+sVJ4OmwVVOSX+cvrQHi4EefAgfg8RsuV45sg6MBUt4OfS4jXg0SANsqejtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf9IXzlwUNsv7cRhgNH+yVEmv7CD39OWkf3cO0zf/78fy8Nwb0
	w4ks560tosmhQQUZkKd3l0wfxNjbnpsEIhAuYPkSSs1XB06OQgbNx92dgIZa4jdLKQkO15K7qzV
	QussuClln83tsycpEirdpnis+2RYxIja+KwhHOYK3gMX9+0hce/8coEXCNxqyVP7WaMU=
X-Gm-Gg: AZFdTZcfdpbh3RknEH2L9X5OQEGfAiJIOu1K/qAtG4xLf47R37D1pcWGJuJy6I7ScAX
	rO3plgrATUdH2u17ioNAgBFiheFMr+U9MpZGTlqZJO4tMl2WJ4aStCKtAW8qot11SoCKvID1MK6
	12Vsx/FJo9fTda1HW+009Z45rk7+XE0xPx+I/cl49pu5zsctv5rwPAIxQKrW4cBfygH+kpzFv2S
	jRh2VOJHV96+KyG8nwhmGNumSvbEOStAtiOuvk7Ng9VGWlVTYzdYxAZLgUcO4jNJhytVNeigOb1
	qM8Ik6RUPffT7R9X6sj0vOJHzLtOA0pxodzBy/RcOaKnbz6364wn6Qn5EnXMZ+VFzOkTWLWKLLA
	l1DKltTK2Mu4ytL/NludbKj3HinF7y/Yqv/79UU0c+a7PC1Lzb/mrDbtyRbTm7tF4CtEHoUaozA
	1l6hH+q7g=
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775513eec.2.1798015347960;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775474eec.2.1798015347450;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:58 +0530
Subject: [PATCH v2 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ZR_1htCZsp1UuOyCdOz57aAHHcmtYEmI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX9MOrWzXEQ4eC
 w/1f6azvK0wNx5FUC7mJCAaEFFAJ5572YVSU3IvCvE5zjaRt9f6GB65u6hUJZnImaaUVQcLeN8G
 0l4OSoBW9e2tPZIYkUBN7TTumge5TjY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX71HPSiNjpBkW
 +w8dPTormxTbTxCPdfQ1TNv/d0W3wnDtrC08/v3QrSYvVToU+UfnVjkbNiyRwTBrRh3kBj2z2tn
 uZJmTXHepze0M5ESxNnPL9YqBOO3JwBTFhyw0IizgcwZqDJpTE8KPnWMKWL6/QKqLMMqI4v5eMp
 s/cLtXQYkbvNDWOSX0Hk1ZerZsA365f5HA1JPGtc7eSL3QPZiKGUjNuB0Pq1JoiOVtp3Kryj57G
 VIEZqguXjZ9+9Ay55btrH7Kp9Ee/ujWAJmRzaKjajgDK5iQaIhD8ewFF3uIsW10fO8bkCTWwRPb
 GlEJXeoa9IAld1dedekEg8s2/MWQfLNpiRao4MvVgH/gNmzjGFAqC6LyOGXBsFwXl3k//r7+PdF
 jHb2yhHyWLLxNbQCXl+1tqjrRvOYSDzkk1+qk4k8hFsB6fa74abtvbgchhvxUQz3SLl9zMcvvvj
 7Fk7HsldhGDVm32OVPw==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8975 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: ZR_1htCZsp1UuOyCdOz57aAHHcmtYEmI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index c0361dc0d960..24d166a4579c 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2986,6 +2986,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

