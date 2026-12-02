Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192069;
	b=U3yUBh8w7CAuqvbwUy9NRAkyLT/DuQ5EikEsjV5kwkDDu2LBLYsIXzilLTUsPSYZZOFb
	 22h9cMwTwTfeJhs3B6be6v3jckGA/b8kcRjh2+rSg4vIvFdbPjKNVgu+Q+rpptbTO1/Io
	 INcq/UevzVCw0M9iioTgFdVS+g7A11/mi9sutGJjBp2EgRHicXwT+/Z3gyuXzO2790wmy
	 bA8x6MRMmxHwWpNkBSuzj6sPS0KD94cfSe+hAo6L9sNzAZHBKlpxCsTQ/9XI7KQoU1DCr
	 1K7PXg/BivzXs8y41QKMMYfSDwGJ43mxh51eWpm1tUSNSvPKKDcf5MQNqHPn7MxtTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
	b=K/TG9tSulu2zPY9hsM0Sg/QqX9cPXksDwQ60nyu4QjDVNcwG7KdCbZDv/lQWa2esFkmj
	 q0KBSRVUT8+5pZuZtSUUeeoXKeGVqUFhBGL6hUf2DVxApdaPX/70MXzwJv7etV//bpDuv
	 IVMDx6aeIhMBjhis56yH2bJa/Tm9eVnOfCcO3LYGAZy/7jsvbvgOMHebRS1hWAOm4RzBR
	 d3L6TPdc4ZDrWqc3VJo0/zyJeqrt9bsO9X7D628tO4IVRjCVUCSa3pqK0hvdcw/m32QQo
	 JaNwBqyBTPQ5BaEDrKUks6pwXsYDQKRTt5n1TRjrgWc9uKaajiM3a5FqE2ezYAErk6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A90E606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A90E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u23x3583801
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=; b=GFBiCl58PgLgihQn
	7msRuGfRNV1E6qFtRabPqhUl6M6DYIJpmls3cfsUoaARRMDkfclldtOuHXaX1riL
	eSx6FKXpB1kdVVuSfudAUNEyhPBKPnSoiWaniT+r0RSzcpnAf2BVhZ4FUVluVvDS
	S9+KLW7PqgjCRfax6jjyvUndJGzH1cNxrV+256U5tTetD6Hyjrrn3By01+Lb61Qp
	nXEOEJ3xY1GcFfHjSXMCd80rswHgYEmxT0pSF9qXR6ToYBp2JrX1Opd/RMsJXV08
	wIvqe2EozMUO0fETGGuWW/A4R+6bzTSQasIFqZ/JZOhchscvFWB2lGsVkHeNpW20
	8QceqA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vjsd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:14:28 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b266fe1029so1023319c88.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192067; x=1796796867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=O9I4G7Db9z+y/r1iKcgE3UJWYb+cmwl/njvb2JnSUiETV1hQ9lNZtCc4QrOy4u1pAZ
         9sDC/ulE1EMW7FjKSy9TQt6tnKYcl3AIup2d5dlUYkkeHxk8+i2LHeYX/fu9i93N8m99
         /eekXmMo+/h58g4ciE/h5Ym2MOGItssIv2+X5ylm30cSt5O8FmtWCU6dCF1oA8KTNEHE
         ZFoZ6njaOw0zadyConZ57a1or2RockzqbaRAwsygIHfzLg5Y6GzP3nypNV50KdkaJarq
         cRuEZOyuS3ROuh5yrBX0NePW7hv70kh6JLPGJ1V9mPceIkMFPm2gMIPMBoBuYS1nzo7p
         x6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192067; x=1796796867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=dGDRYfvcqToWemoz58rSm2wKucVbxJVht+ys9DC5A1/6vFIaL9c/2XX+V1nv/ZGkHF
         gc0EXbXFMHb/axcCNjau+0EZkh3FodBoq437cnonVXW7XAEXlNs+FdXhgkiynRm40HwI
         vQp4wDDB9SQLQ9BUqFjmFda6F3acO/Y2xCkBEBSoZ8g/Q9lrhv1Qv+yNgiMpEPvFrKoI
         BuYP03jarF2NVSjVWGhvNBESOaN6lk+E8z1mJNWuJ1m/ZDZWgNXjRBolugfi+m6lD2Sk
         JAwx0i8bjoTCuk1ZzSeEgJvVsY8HnH0v7fboun82A87bQYSdVqLTKEX3p+Owie0U/2JT
         i+Tw==
X-Forwarded-Encrypted: i=1; AL+hErE0Go57z4DhJaiG4QmmlCNnSiysra1HNpPoVTzoXUJdSx5SOcAYMJFrfedD7Kj8CNxY5SVprfWp7kjXj8M=@vger.kernel.org
X-Gm-Message-State: APuU4Z80ZDBZDM+dP0EFwp6ihUOXfKlr5YQFEEm0rpwrAdUOAOkOXVkJ
	QSt+cotGbOZ18f0qF/Y6dh+CfWlXo8zX8/ZTTYep7hhymhJEw34AKNqMSLNhCHtFcGRHlX6sSK0
	jT80fZ13t8Vej5hoMY56uDKgAbXn0kCI7KSFeqE8nGG3dYi+dZ4pmhbXYKJp95k6loLA=
X-Gm-Gg: AZFdTZcTB+kzKMkXqWDfZkrJ1zSLZAHN1YB1le28YepNTQ3Wn6opmiRrwHAP+K8XYYF
	gsLypqFQFavrPDJoosPPXMAVkkBsvwOo8W4oLAF15ueielmYq7EbLgeaVup9hXz42PI8A1ZWcQV
	IwuSC8b8Ut47EYHdMOwALgYwYUtp1I2xDTTFtouU8tVV0LXip42OpZJSUiAuLQccWdHPNv28Ybr
	ZCHmzXxxu4rhumF7fZVhuExXGOnaBVe/imz99r5wGkqscRiT/h/X5HCqEi6Qkiqdvb8gp9XMoVO
	XLiRToD6xbrqS2F9lfjSXqRVBBDu7l40K8G2IiYXLYeWV8CeypH8Ascx3GLQ78sxMaiAjx9pBQx
	14PWO3w9/zqHXK9iGHWFMcgGbVNlNuUa6MhJ21b6ceZO1EsERMOtKgQJpjAd/akwCz71CJHUq
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294349eec.2.1796192067161;
        Tue, 01 Dec 2026 22:14:27 -0800 (PST)
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294311eec.2.1796192066623;
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:05 +0530
Subject: [PATCH 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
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
Message-Id: <20261202-b4-qcc2072-aux-v1-3-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2irW+ztOfsd/
 gTzfdPMo6C/zFLIIfyUHNF5Dxh6+jDG1kIG7Tagb7eRHH+L/iX7eUURWpIFyCl9K9zAoJv6belo
 BqHHiNhiYwYkY/uEnofLWafD6Xe48wAiETOnHvt4y1jzvbZKk3QLiA1NVho4KMKCOwIvY5kKkG3
 uj5c4z3uF/C/tnmjf/gOJq9EcbnN8Rn14L3On8wKQb+VTwkzopPWK+tFrVJGs/E1NI1zNakLJdX
 CYEKDqWuO1W0fm/XrHz+X/n77fiR/zVh1WelquDmHeZuSMMwzyNsbSCxkaL2M+REsirASmEnVhk
 h5RQ8S6L9fopu0qnC7uVNB17T70ZPIbES8SR6Gz/VlOMbwzA3oVTTiRT/y6f0Xza6BGk2a49yeD
 PRpdSyV2JBB97tmBNLkYIHLvPg2FUQM3HQjGDj2RpcZVf2MAGcX9P7TI+RZlyq9RJ9KGFoOWc56
 p3J0rLjjAnrxij1QQew==
X-Proofpoint-ORIG-GUID: RM2cVoteaFuZ0zJ_7XczOKuRqTglDeMx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX9TviD5Zl4MQV
 jq2Gn5ZhZb2P5oau3axx6BYDx8QgqE2JSE8fkkuvjp1KVZVrt9p3VHkqH7kGsIb4JbwAp0zlJuO
 AmSe4YntF1sY775zKMVc5sW8arUX3rA=
X-Proofpoint-GUID: RM2cVoteaFuZ0zJ_7XczOKuRqTglDeMx
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fb744 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index a39015290890..6e64a1b86e84 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2964,6 +2964,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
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

