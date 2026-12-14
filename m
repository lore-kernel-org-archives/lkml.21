Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220790;
	b=yTkP/X66rU4Yhgnfe5dEN2KxIgbkYX2XheJ0yMJkuFul/8NJyH+ch1lKnoE0p8aBjn2z
	 yB99/pfN/ss+tPl8DaYrP20zG5Xc/z5GhpobjSzJPvQSav54EebF3SBs+VbGoDLdP3iUk
	 SrwlEM/fllyWJ0vPwjUKY8JJMRPUwYeAdna9l/BDAZuhgXZjPmB74/54ONiQMAs6gChsc
	 Syb700g+BsWZKVDnGHU1sfSU6Ws6rVX0qysg8+87zU0BI1EI5QyrUN55LPmyOT7eIFILF
	 YQOQoLYkH3OwTED19/IFDX1t/J+uJle4V+mSNh9dg/fnbKkL6N0wS3yI5ElzUq3PgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
	b=L1AcWt9jOHeKYB8Hd9U8mX7BJmRZLMHxAA3rfK6Q5rTafTaChLHCuki8HiVBy0VNN2pi
	 2ppj1inkrlPs6rZO3sIQnODecbRPZjJhDt5Zt63Vi4VNMrFvKeF+UK7JGY04IN3XE2iZh
	 CBjmVVyFOOA/cMDq+97tKQIEKWLFv+97eFRMgj8eiyO2f2x/SzZyskyv9HlohrH+qUpS2
	 sJO8FADZ2HvB11LaKc0ut8uqmaOKJO3yAJoMlY/z8/2Cdwx55Zk5pCox2CtmUmJBd78Td
	 eaa+brDHHNY5e6l33shQHw2FvGsF6f+QyV3caRUaGfF6gtpSCd5nmVgiGLi+3l8uS9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=imlYIQJt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CK7+83vJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0813C606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0813C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=imlYIQJt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CK7+83vJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f2K43203557
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=; b=imlYIQJt5rFO8Xkt
	VlD1xRND8rT6QSLzasw0BfYrGYN+oowsjVHXV2RsKnaHT4JhcvADuOcAtyQglF9k
	dg2oclUEgegklXOSXaa9ROn033HZnIFAiUgHwnYgMQfzXItFcj/Q1WQNBANPtjen
	2XlGwH2T+pxQAYfhNN5CF+VeGVugES43IleAruopQUJmpeS9jVG2ogr9j1S7Z+/g
	+01x5uYcaHpsI+7UBQ1MmhjbcmW6SbQMLpWMXoLAr22QrFQ4kWTtK2/xlp6Eu/UM
	Lzn3se7ZyamKkKOUg/2a/2FGqtxsAgKyybBI5UmVmK3b3/p0x6t9AzBbve4pk+lo
	Cztycw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnva73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:59:49 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c1cdccaaso225576eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220789; x=1797825589; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=CK7+83vJlOWPWHz6/sJj4kjBFUXatbylEOh/VdFig9/JoavjfM18B4tmzVcFmSavLn
         gXl9URMjR95wC18QAprj5Zd/DJSDCvcrwmmrVw8qh53KK1gqFHERG0H66JoAYQTzHNx8
         a1fXZWEAqdtaSUOebK8dFePDPfvkyjdMRaKadtVPCgrmzY8lAJZhwApYYqjPzkQwdhmp
         LssQLJW+Yrelqwywjptq2pnnL7K+nZvktYBVhosM/hos6wYSBuXZsjf+MbiJg6d5bxtS
         WanEeYSkIARO+FIQ4L77Zp6HMnlNVnhskvdFHiWiM3dSl4Kh8yCjD+COnZjEbTHVZEgq
         dolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220789; x=1797825589;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=uYN3whxVbL9iXaQj0AJQ1ZqgMiku6kLFN1Rm9zBfb3mXKu7ZjPUwglTmRufeNPY3j3
         YYW6zjqIxS3S00rItpuiIskl5opArooaPIIe+Ke/L0AhmxYUrSZcjj9vV/K8OqrHL2PQ
         Yr3nn/BB9HWL3hu5LYHzVWbZcKytYJ0lvjaNn2rCfOJnjCPuDyOddMKk0+lXvicLxrpE
         YRHkkpvsdGoM5iwOlfkmfLYY9u6M1uH06Y57fu5X4gyzvMJABlG5xCzH2pxlP5kI+gzR
         nnBjg4d4E2UvjJFmCnd9R1Up5cb9eV9z209eB6i8Rvj3q8dVRyUYzXNBvFO0KvJEb3Jw
         85MQ==
X-Forwarded-Encrypted: i=1; AL+hErF/4Kd5GnF6TJUGz64DHAWmciqJpjGhCAx4xAMLAYLx9BlMuyE7yNE4qJ1tK3iWM/m9rrVzmXd5bMK5BRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpD0k6OyHZnuNzAjdzXJu9urinjTV7RALUgjzMMGRnIoKN7jtF
	JoHEQvGmyI4PX8aVyYUiN/bJF5hqRLGemNaxplmNNOgLzv8xpK9xmzLmJiCTfmXrmOuO1MvwGt+
	hvAffeuxZfFt1US2TsIj0mU/znd4/zlU9AflqeHr3y0D5zZFCm9xR/PRpq0BV5nhaxRJ9k8MSev
	Y=
X-Gm-Gg: AZFdTZe4JVCupzi0+IhLWyAP5n0LG7LiVAh2qmZHw0VB0Nqt4vda7Sz5wvtdmV7hGCl
	6/C8NJmsEuVNlwqoZmEkN2+qC50aUHayTBpEQPp/ckfoLj0wrKupK3ZVnWfWa0s3f1dBynK50y/
	Oh/ze/azQ0f40ZB5vmY3venKt+SfUg7lC3x+1gzt57AihDe5eBlmj6lzFxzPvtY5vv3cqnfYQE+
	W41I4yln6W06te//Yt9Kg2zyOBV/NK5uDyDJjUzE2LrpC9xQnVvNQOgEk5gbI3ezIW19r7T2YgZ
	+e3p4VOxNKCZWT+rRJcUCjCw94TT/+1ztQVkyCpXc3Ul98u9mGFBBEjjkYe0syPQE/R7dlFBXsT
	54K2NET1TCVszLthtOj8Bnad90bf6/NtxP/Tu4XqlF1/PdqjXIDEn8gUWlVnCHIeJYWW5x2XUQc
	I7gcFL+COwb9t79Zdn0F+1
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr8825786eec.2.1797220788567;
        Sun, 13 Dec 2026 19:59:48 -0800 (PST)
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr8825746eec.2.1797220787886;
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 19:59:42 -0800
Subject: [PATCH v2 1/2] Bluetooth: hci_conn: Introduce
 HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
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
Message-Id: <20261213-fix_hfp-v2-1-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
In-Reply-To: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXz7nGaQDYmjLg
 M2x3yJ/INKClxe+fYsLOjKUI9QQVwtJ51ydsqaGzs+lgm6XGp91NHcma9qu7Yqjytdx2kzEWZk2
 bbBUhjWTCvSWdDB4ydlNfYttZsC+eNL9P6nyDxQ58PqnxrOc3sUsPcuWahGbz7svnJ2wI1EOUCd
 isd+Ntx1fXoxxbkeBgMedbfGc1BF1pprPSA9wSjp+bjCrstVzWsekECucNeWz5AjOe12tfjo/RU
 2l9uadjbHN2nosg3+ie8fqFGSpYHxMyRnhuQ2v66LzD+lDXDbl1vbIzZXL/5ojvZXNTfEoDqXUt
 osw96/Lwn+rY/K5dr9mGnG+61RVuc2fpySKoFas0BMZ2Br/NoUurIcm9GeWAtH2qyKUFB6tMu0F
 v3QRGExs9PRzbWgUf8jwa7hB5IrPNP9uVL2OYrwm/LT+l5uXIqj1x9y7w/pw7u0EK6JPikyQIDb
 WXCuAPZYPyiSaAGhj3g==
X-Proofpoint-GUID: 1wvdGZ8ls1h_gSJP0lm8SPLqsBOzAT76
X-Proofpoint-ORIG-GUID: 1wvdGZ8ls1h_gSJP0lm8SPLqsBOzAT76
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f69b5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=vW8Em88gJ0fmBBKWW4cA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXzPgnMbFC1F5s
 RUNQw3zW76HGweqEzb5jKejf0kdEybyxeaURll6SrzfenQjn1GJ5IYfy0RJot+NUVoEyuqJQcrS
 S9O8PREP1q8bs0UZXEwDhoACIExInlw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

Core spec v4.1 introduced HCI_Enhanced_Setup_Synchronous_Connection,
and has had the requirement below for HCI data path since then:

  "The Host shall set the Input_Transport_Unit_Size and
   Output_Transport_Unit_Size to be equal. For HCI Host transport
   the Host shall set them to 0."

But some controllers violate the requirement and reject
HCI_Enhanced_Setup_Synchronous_Connection with "Invalid HCI Command
Parameters".

Introduce the quirk for such controllers. When it is set,
hci_enhanced_setup_sync() does not set [Input|Output]_Transport_Unit_Size
to 0 for HCI data path.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 include/net/bluetooth/hci.h | 12 ++++++++++++
 net/bluetooth/hci_conn.c    | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..50ba26f77b34 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -266,16 +266,28 @@ enum {
 	 * When this quirk is set, disables the use of
 	 * HCI_OP_ENHANCED_SETUP_SYNC_CONN command to setup SCO connections.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
 	HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN,
 
+	/*
+	 * For HCI_Enhanced_Setup_Synchronous_Connection, its
+	 * [Input|Output]_Transport_Unit_Size shall be set to 0 for HCI data
+	 * path as required by Core spec. But some controllers reject 0 with
+	 * "Invalid HCI Command Parameters". When this quirk is set,
+	 * hci_enhanced_setup_sync() does not set them to 0.
+	 *
+	 * This quirk can be set before hci_register_dev is called or
+	 * during the hdev->setup vendor callback.
+	 */
+	HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE,
+
 	/*
 	 * When this quirk is set, the HCI_OP_LE_SET_EXT_SCAN_ENABLE command is
 	 * disabled. This is required for some Broadcom controllers which
 	 * erroneously claim to support extended scanning.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..1556cc3a2cf9 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -277,29 +277,33 @@ static int configure_datapath_sync(struct hci_dev *hdev, struct bt_codec *codec)
 
 static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 {
 	struct conn_handle_t *conn_handle = data;
 	struct hci_conn *conn = conn_handle->conn;
 	__u16 handle = conn_handle->handle;
 	struct hci_cp_enhanced_setup_sync_conn cp;
 	const struct sco_param *param;
+	bool broken_hci_tu_size;
 
 	if (!hci_conn_valid(hdev, conn))
 		return -ECANCELED;
 
 	bt_dev_dbg(hdev, "hcon %p", conn);
 
 	configure_datapath_sync(hdev, &conn->codec);
 
 	conn->state = BT_CONNECT;
 	conn->out = true;
 
 	conn->attempt++;
 
+	broken_hci_tu_size = hci_test_quirk(hdev,
+					    HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 	memset(&cp, 0x00, sizeof(cp));
 
 	cp.handle   = cpu_to_le16(handle);
 
 	cp.tx_bandwidth   = cpu_to_le32(0x00001f40);
 	cp.rx_bandwidth   = cpu_to_le32(0x00001f40);
 
 	hci_dev_lock(hdev);
@@ -322,17 +326,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_TRANSPARENT:
 		if (!find_next_esco_param(conn, esco_param_msbc,
 					  ARRAY_SIZE(esco_param_msbc)))
@@ -350,17 +354,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_CVSD:
 		if (conn->parent && lmp_esco_capable(conn->parent)) {
 			if (!find_next_esco_param(conn, esco_param_cvsd,
@@ -383,17 +387,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 16;
 			cp.out_transport_unit_size = 16;
 		}
 		break;
 	default:
 		goto unlock;
 	}
 

-- 
2.34.1

