Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211797;
	b=TLyFa1CThY2RKtmTcZdHXk7Y5cKzTrhe5mbKe9h5bTQY2UtYy8Cafvo40TAoUU5qVEK2
	 MnnvFw72jb2JX+tLNDalOf2Vx7eIFSPC6TlMVRRT2ANvkcos/tmN7ZUpwiKoudhQ4ybW7
	 1XX/XdvBdmrggXTTPl/+eedFmoqTLm7QRSnbPFxIBPgA4NVzmzVUgwlyJKbDm9OeWtLqf
	 eCjIdTgQuFziw7C0hrX/O1q0L7SsYzrghZ8pB6sZgCUWpUSBeiu+CJuukV6ML8+swKVSq
	 liVF/wgclmGJsEeMSOqx4PmRhjpUz1uvgoW0XEIVewT8RiClpp/2vWy/81KGrorMgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
	b=VRKLT3UqIMuZyQSZa02xFMc8sMVsTs5mFO8y63SF/Vloq8FTw4GPik8CeK5dx89K816Y
	 mep0WANhwe2XRthnMbj06MwhyFywDSsIFZUIqw+NYB+WLEvwXvBv18VATO276WaN/kR9Y
	 0DKGuTzcl+fJHPODFw0bFcTNDtPjJT4vZAQiU0PfnfgQWc1LRsJ6Ep8EaHE17PSPsDhXM
	 DN6pM73COSVzNt6WushzZLfDk34ahKHq9hSjTuvULjkbGFbiCPcijCmGLosJbgfCkwQXs
	 VLQKiezXCTcgv03Rz0DgM+tJjAEqYMnFIawxndyCwNwk6e5Up7QJUG7QxruBsnhqnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcFsgpnM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy3YgvOM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA91C606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA91C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pcFsgpnM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy3YgvOM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCkEEf3214215
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=; b=pcFsgpnMuDVDwcBA
	CRz6Y2JXziUQX+4lgpMNNkUdI96865d/ep9Q6agZGabia/vNpzizd3wjJDKj+8rX
	pNhklvKgxVwL5Ieyj11b4EnljwEbHAwoN/IadQau6tlD/wRPFeWjVRsZHKY2DnAm
	bYSOrViYgJNogG/CvyOSaJ8X6THwsjRESb+2tusQ/MhfWVdGbw6Y7Gb60Tj1iGlB
	ZLBmnCx/x4yDL7rYillHSsuFskqJWDFsVa/xbYd6W88Uvux0GwcBvLTksd79zauM
	FpndN5q1UNWgsnCKRx60iI2eHGXTeqAaSclynY+T7VlMaulffk9WV/8kS9Q8CiT4
	NWB6Qw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfjb79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa7b42477so6198261eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211796; x=1798816596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
        b=Dy3YgvOMbdGAFXFnRNZdqVn4/QnuBN437FsUfLzoUL7A+RAtqeAv4khrG6Qgr2vR12
         vwsiyMJuoiXJQCRi/g2aJceF5gmDlJ01M12ix9AFP7Y3aAkGuk3YtIofkBwTyerAi9lS
         8B1amG4XetajrE+UftGR6W+X7fK+Mi5dgKjYpI23aMAIUwjc3EhfIjcGL7hfYPGNxNFm
         nZSRzVyC2/6yJGLpsw+YNIjklkiE3S05dLQfOUznaydg1UgoqeUanywg7yB7HXAA/Rtg
         U60Lu41HqXyJn6sKKZ96ikPvJrNIj4J9VjPLy9UalJHKgTXFV0Hb79dk6HCUNo32Y0Zz
         Hiww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211796; x=1798816596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPAdwZR2gMvsEHepfF05ATfZTZi+3ppTyqJtBKv/t1k=;
        b=eZfwIJK1P0oui+aAtakV3tJ7wwWEOX2Rhb7zmpt30KTLD7op+0H+SpGvTGwYopCogZ
         fcRoYUu2Bf8GIii7UvCoo7g2dTcAGkmz5KyK/A15mpgc5//WCGqussFBq9WNIiZe2yl2
         NynzK2rFJVWHqvQdZ5Wkw9yKlVR+ZHjsdCflAkRmera/U4PBFZ2Ji6vAIrQbUWloR/lw
         YkC+YbQsxJQD2m7CG4+5d/oPPWsXV160o6ZLxfN+0qSYz4AU4Sm7J7UjAHX1Ibr3wQFh
         8XVkfb2qOrwKLikJAz9BLthlgsOA09j6DAWxW5iROQa63VPOwhZ2pridZwHlaCJZVici
         VNKg==
X-Forwarded-Encrypted: i=1; AL+hErHNa4ZH9AxPEDsl0OxncE3JpBKWDuITLGbe0U2TERpreCejrph/t8PP0O4Tyd4XZOZ59LNTWQ9Cqj12jlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH33KnTLSC9Tb9M8Kaz6WKerxNpkOAUlxv4Ajhau/Y6nGELZU6i
	09FockQm2PtuUXRhODd3HQgwDZ35RxAfxQ39yM9w5V1V/JY/3VM1tPPWh/mqcqPmX1DNQxPaK0J
	u/OGGE4c/aLg764V9HPaHP9pq3PtraNS7M+Vev1WR8r6buvuY2jpUW1t79TNpao1KbeQ=
X-Gm-Gg: AZFdTZftdye6AO4ohOeavzxk3JWHAMKBycT3UymPvfL6lagGmFnkGOvWXxyo41iejxp
	2FVZ/MGawux2ToKx76Ex4jL1GuXv8B61gDbzSVTnILle2dqNCvbcwHfVO81yE7yFrNVzoCuENel
	/5UFhEmNowSPSZ9hic7xbipZfAF79w3oUf8VxAKBcLxxJ78fsEW/2R+nDvPSJso0+7rkfAcwBJq
	eYPPzutG5U4oplXBDnrbqb3HFa/pFwHU3sF+K9+IK8E2ZddqaNsu0grXU4V8q7Aqts9OZBQ2Xga
	NgluF+GXWIQ3uq+9n2osQX9Lz8effN+5xBRKW/3xvWY8QcljDJmDcaA6AgFZKtQ/C+56DWCGgM4
	QqjuYkh1bO2BsL0Jiaevw7I49/PmTKs/GI7MZPVf1iledWYRhdNDq8ZAsgqmfF0tXtInJbpKG04
	QFacpBmvl5jc2REZU=
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr17822995eec.5.1798211795535;
        Fri, 25 Dec 2026 07:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr17822955eec.5.1798211794850;
        Fri, 25 Dec 2026 07:16:34 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:34 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:21 +0800
Subject: [PATCH v6 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261225-qca6595-bt-support-v6-2-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=6782;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=ilvv5aVqswIz2DDs8gbD3mk/Uh5TwCZs+LdU5gRNF3s=;
 b=PZ6Bl7pGtuzcSI3JJqdG4DMsKv/UCRe4J8uuHsyZPVEXUhJIYh5dGCCRWZXDcKWF5dIV9YBYc
 BcH77Ccte+wAOF1MLAS8ls66Evox5PE503F1zgdyIoehTq8AcRxr8RJ
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX3Y6CIgRlIED7
 I7DqCwr8lE7FOpxw8pWAn62szlB2CZLhRHWNS1A6kzLBdNVJwq4Xi7RRpuQHX79Dofmo8Q+BwtL
 LyaSay5qIcOPkx3QC25kWR9sv5fFbmY=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e88d4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: fHPxG_ZOCr8g6woWJy7xBiOx8sLAAE6Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXyE4GWjuKLcjh
 XwQWEONhEZGGCh5uRaS77nX/SV/+1xT9bOBj4oyOY9gfpbTmUY5N3nKxmn6gB/Ha3uRQqGPbPXj
 81mWAMbWML1KwyWISP9rRSVCjSL0bPA3UJd5d2+pvJyJaBowncJWmrs55Xe6+vhGqkDk6GMCHLd
 Dr5248Q6/fgziVobt7djCKKWprJCgTgSMUVlqJXtvvTV/+WBWFqgpzrc27r1hTLn2Io2IFjo3Fs
 ECOUaEQaatW4A6BT43oiLWBZVtcufXSPJspEOAjbf9AsIJhy2lxcutWQF62kuF+E4pMnvf5F3gz
 KiWj584miEpLYsvUMFEZWe8MmDtNqs53J3fg7DPSz0U34znjfZITr7qJGNpB+iVi4/x1OTDDGRi
 rCVJvt9Ed5JOQ2jtGpR+FxlP7Jq3zPXxiRcFWG38fpTjQ0d+vDryraqWoZVbDsYq5D6402Lpzxy
 BAupdAxKDQFuTxgbs4A==
X-Proofpoint-ORIG-GUID: fHPxG_ZOCr8g6woWJy7xBiOx8sLAAE6Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.

The firmware uses the "gn" prefix: gnbtfw for the patch binary and
gnnv for the NVM configuration. The chip advertises wideband speech
and valid LE states capabilities.

Also fix a whitespace error in qca_power_off().

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 15 +++++++++++++++
 drivers/bluetooth/btqca.h   |  1 +
 drivers/bluetooth/hci_qca.c | 23 ++++++++++++++++++++++-
 3 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..b364ca9b2c96 100644
--- a/drivers/bluetooth/btqca.c
+++ b/drivers/bluetooth/btqca.c
@@ -793,6 +793,10 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htbtfw%02x.tlv", rom_ver);
 			break;
+		case QCA_QCA6595:
+			snprintf(config.fwname, sizeof(config.fwname),
+				 "qca/gnbtfw%02x.tlv", rom_ver);
+			break;
 		case QCA_WCN3950:
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/cmbtfw%02x.tlv", rom_ver);
@@ -886,6 +890,13 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCA6595:
+			qca_read_fw_board_id(hdev, &boardid);
+			qca_get_nvm_name_by_board(config.fwname,
+						  sizeof(config.fwname),
+						  "gnnv", soc_type, ver,
+						  rom_ver, boardid);
+			break;
 		case QCA_WCN3950:
 			if (le32_to_cpu(ver.soc_id) == QCA_WCN3950_SOC_ID_T)
 				variant = "t";
@@ -941,6 +952,9 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	}
 
 	switch (soc_type) {
+	case QCA_QCA6595:
+		/* Logging configured by NVM, not by an explicit HCI command from the driver */
+		break;
 	case QCA_QCA2066:
 	case QCA_QCA6390:
 	case QCA_WCN3950:
@@ -985,6 +999,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	case QCA_WCN3991:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		/* get fw build info */
diff --git a/drivers/bluetooth/btqca.h b/drivers/bluetooth/btqca.h
index 8f3c1b1c77b3..51acd279d582 100644
--- a/drivers/bluetooth/btqca.h
+++ b/drivers/bluetooth/btqca.h
@@ -155,6 +155,7 @@ enum qca_btsoc_type {
 	QCA_WCN3991,
 	QCA_QCA2066,
 	QCA_QCA6390,
+	QCA_QCA6595,
 	QCA_WCN6750,
 	QCA_WCN6855,
 	QCA_WCN7850,
diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 7b4a5ac4f473..e7406ed08bc9 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1389,6 +1389,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		usleep_range(1000, 10000);
@@ -1477,6 +1478,7 @@ static int qca_check_speeds(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (!qca_get_speed(hu, QCA_INIT_SPEED) &&
@@ -1521,6 +1523,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, true);
@@ -1534,6 +1537,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			reinit_completion(&qca->drop_ev_comp);
@@ -1561,6 +1565,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1574,6 +1579,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			/* Wait for the controller to send the vendor event
@@ -1910,6 +1916,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -1991,6 +1998,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCA6595:
+		soc_name = "qca6595";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2033,6 +2044,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2067,6 +2079,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2166,6 +2179,12 @@ static const struct qca_device_data qca_soc_data_qca6390 __maybe_unused = {
 	.num_vregs = 0,
 };
 
+static const struct qca_device_data qca_soc_data_qca6595 __maybe_unused = {
+	.soc_type = QCA_QCA6595,
+	.num_vregs = 0,
+	.capabilities = QCA_CAP_WIDEBAND_SPEECH | QCA_CAP_VALID_LE_STATES,
+};
+
 static const struct qca_device_data qca_soc_data_wcn3950 __maybe_unused = {
 	.soc_type = QCA_WCN3950,
 	.vregs = (struct qca_vreg []) {
@@ -2329,7 +2348,7 @@ static void qca_power_off(struct hci_uart *hu)
 		pwrseq_disable(qcadev->pwrseq);
 		set_bit(QCA_BT_OFF, &qca->flags);
 		return;
-        }
+	}
 
 	switch (soc_type) {
 	case QCA_WCN3988:
@@ -2341,6 +2360,7 @@ static void qca_power_off(struct hci_uart *hu)
 
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2892,6 +2912,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,qca2066-bt", .data = &qca_soc_data_qca2066},
 	{ .compatible = "qcom,qca6174-bt" },
 	{ .compatible = "qcom,qca6390-bt", .data = &qca_soc_data_qca6390},
+	{ .compatible = "qcom,qca6595-bt", .data = &qca_soc_data_qca6595},
 	{ .compatible = "qcom,qca9377-bt" },
 	{ .compatible = "qcom,wcn3950-bt", .data = &qca_soc_data_wcn3950},
 	{ .compatible = "qcom,wcn3988-bt", .data = &qca_soc_data_wcn3988},

-- 
2.43.0

