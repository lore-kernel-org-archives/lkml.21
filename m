Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234635;
	b=avjDoEVPUposjVYOW6BwjA73U5Klt0yXqeArm116ZzO72CRDMAShX7qtSzjCJvrxUkwm
	 s6HuCEoRzFRycOrvnJEV8XWAUoGw6NADZSClOSgJC4EMpjv/jaj9HZaIJTWwuFAc45Z1v
	 uBI1xP/nePcX2VbuenpDsgQuyxQQDgw+WGu4CzqpO9zItVLGAILcZXWDFqMFFUNSo4wau
	 5q8KQMCqakCRVZRgTZ1I7CCIb6dPkNqJUOVyLcxfNL5aSxktQEh1fHJlcgkBT303PxknK
	 b7iwI5Kk7Sf0um/wvqkA7qAYVbaXPBXOGA7htTpOKIwD5qkUn+CuvnduB3W9xb20ZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CVqCp4Wp05qTMfbNcqN6jJ1343VJMRfT0IqV2nd0iY8=;
	b=3/oKLh3sigHXh71f3zbO/6f+0bhPcIzXWTb8+gzkP5Oazt4oQd3+2yLQ155tWWbvPg0i
	 CPakX7stlh/eRjKBH0q2fAq680I+66FbrtlU2AxYIk8N1H5lyR3dYtpJ1TocJdKRrcp3/
	 4UNkpGSK2otLV1sbOv4/FnXE3knp3NtAeL48QOKTO1ypsAcwbRJ2gTX/pyaiJp1sDD1G4
	 Kf2Qw4wX3+dpJQNxUKKkKYQRa0xJocS7+mRbTLT/6bpaPbIWWDWnb8QPDBwFzl8Ujpimt
	 engfTac8D2FtV4F/zoHAxhE3x4cwol6ftBH/8IjqyRX49CaG7OKUcaGdJFvpoT1Z7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gutmPdZB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXjNcEvE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2AC606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2AC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gutmPdZB;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXjNcEvE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V3VL286267
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:50:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CVqCp4Wp05qTMfbNcqN6jJ
	1343VJMRfT0IqV2nd0iY8=; b=gutmPdZB+l5eNz0Kkhs294Y/MdwkQczWK7IJqF
	xkW9ktIpi7SYsyXukQ2CamOCP2EoX/nZTOTO5EA+j0qpVwui/A2UoBrDoaXLByVD
	63+eyjQHxTtnpmta2Vmmx4MWt3sKAWekWrd6LVYUCPWFTz01FkXmrd0AxkESGRRI
	/0klOA17IUAApHlegolNjTmz6wgqDFCqW7H8fSb0WOkD2QPHlm7jkndaJa/PFWkS
	a9on8sVunHmfY2P75aH6sFb0J5/+IxllAK7jv3goVjiX1uD37xKp+hZ2RrU4qIGj
	9/6T95UCdgZ2gq0NHOPBNat2TIjMrOwdzQVBXXzeHgKfaDiA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcwbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:50:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3838b531addso551196eec.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797234633; x=1797839433; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CVqCp4Wp05qTMfbNcqN6jJ1343VJMRfT0IqV2nd0iY8=;
        b=DXjNcEvE+I9SA3Ie/qyVUF4a5cvLngPuAyNOmP18epVcfqvRjDaQKQs1nfxsfw8Iyy
         SiIMI67pd+4GPDC/2XfzIkQMOIVIiAbsuXKs9O7BUCZgpn2QSgibTqnvu9jeIUGbYWzl
         UYrHLABE1fnnRK2xplMnOO9/jmbh2uBvlA43yHRoLJ4L/zaiqySx1X13npvea/ygeJq5
         RtAJP6yIFc0lrOCseAo3PBstYYDFzsY8dKr7jqppNzZbmJzVwoceI40qXhnOS7Vqcnb3
         ihk2p83Kw07BPwPhN/uf2yBHogczK6U8OSdL+aZx4Tp6qZXlwe0RmJpSUZPGJnFHI4mR
         Uh6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234633; x=1797839433;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CVqCp4Wp05qTMfbNcqN6jJ1343VJMRfT0IqV2nd0iY8=;
        b=BAofF9AZVpDNCuCx3ejooOFO5lk47cJo7xmFfYZx20u2BCafdv0wNHHsePXBgbph7Y
         4PXSW9su5Qm0xyaAR3s77oCFGxyTeYoyA+6NFtctrnr0avjIVL3ndMnVQKIPMzfEluvZ
         IB7RVMaGdimC+Z1YNeAbidVAHruiBAwu7pYl2Qq/a759P95Fb7K/Ly6I70A6RcmeVhYB
         81lm799C9k+PFdcX5KAuqH8o0RWAnWpOby8AKNlp36Emkn8K2EfkZh6iT9E0oog4D7Cl
         onYk6lHO9DEI+MC7BrSfFwHr4uN/oONiUZJOXxX1Dgq49CtHQXY5irFtEhyM5dKi9Gqz
         eUOg==
X-Forwarded-Encrypted: i=1; AL+hErFFIT4vBV6+rgBiHL97FZNlbqEnkc3IMOwp/x7CMQ79E+xQaaei8MBhAfxhacwpGZNI+8EN11tzOoS62cI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHubJ30u5yk11+N65DVN05CEsOSLU03+ihf9HHusMuOkmtkH8wa
	sRerZHnQtlBL1KZk3Yg9UaVCI0RVJb56sc0adhJklFzjn9m6JZNVEqtZetT3QeArHe93pGfeKZg
	Pi1fJTbbU/NsAersBIyikmYJWVRk5HIWYaaJxbaGq+4Osx3Lnsb+I7wkYSFixv3zk3H4=
X-Gm-Gg: AZFdTZd+eY27Le4oozxDYg3T4kjT3CnKXmY2yb4R57X8UZmMlUJaz509QMnH85iYidj
	bup9EVwxGbyo7v3V+FSHQ/czrrwR/eWzzTdZG9+pXbg0By4A7cNiNVSzR037ntBJ9nINoPvvysa
	OqkhIvfn2Z6ZlKmliFmG7WA2kUJz29rS/OXEgbxtHyuqdGNGdHV2FIB8kG4MDNGhRYBCxbhFTaU
	LwsaogFLArc6TyR7ZExU2JG8yUS6er6yj2VJtD/sIuzIdtq/fie3Xa+j6zf7vINQb5sxF4V1NxR
	VUH4sCE5rwH0MB5I9GevRe1ZMVvfU5b3uV8wqRfjRvyqX5nZ33vRUShw+MTt+sIIffO88hcHZ1O
	Zi6ANL+45Jg+R//2n9HCfQsBfwaO3wru7EA4g/Zrt2XFNrzCHFX8e/Ov/RsJZ2PyPLsLyxp8B21
	DepLJQWOe/4cAfiXGipjKZ
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr12344220eec.0.1797234632596;
        Sun, 13 Dec 2026 23:50:32 -0800 (PST)
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr12344190eec.0.1797234631967;
        Sun, 13 Dec 2026 23:50:31 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm24757663eec.2.2026.12.13.23.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:31 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:50:29 -0800
Subject: [PATCH] Bluetooth: hci_qca: Break endless crash and recovery loop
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
Message-Id: <20261213-fix_qca-v1-1-d19d2caf9d39@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMSfH2sC/yXM3QpAMBgG4FvRd2xlU8KtSNrmxefAz4aU3Lvh8
 On9ucjDMTyV0UUOB3uepwAZR2QHPfUQ3AaTSlQmlUxFx2ezWi0KtKbIU+QGkkJ7cQjR91TVv/1
 uRtjtndN9P9xOH+hrAAAA
X-Change-ID: 20261213-fix_qca-9edb983e8be1
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX6/izzW7VssWr
 L53UnmRiUEKlt4L2Kj+hWBS+YFXTqDFPWkHGlfhH+uhUEXfBhwnrfiU1oslW1hTrnWUVOkPAHWS
 ZSPQRuYW31w7u8VzMkzce8BVN6qvqKgo/jij0ab1JM7Tgi2R6qpnIhOGc0OyMFnxRm2Rj++At+F
 hpYGVf4uYwk4c88l/l4VhlN/bLZTqXI5AfTermADcFycbY+Ytevj+2Meg3/EEkFBPheDslwJKD9
 1W8tPu1ozKD1uclbV8ZEgBWugHlN4LyB3SyW7rAQG/ob+mBM3sMLow2arQbuscrlrRioBiqF2J7
 CgIc3vzIEEHUVD1Ew6fjVGRmiw9scqCMym5b+um2jBHQRIYvmYhphDhFqsOogLwXDOZQx4TE6k6
 Ul7oecjHeLepBJrsipyrl5ser/VsgJF71ozBlRNNweFJb747f3kLjdxB9YppfDQi4nfFhE6Qgyl
 5UDxAh+trglJHgr/XfQ==
X-Proofpoint-ORIG-GUID: GKJeC4lw-zvcgrkVxnbfqMbvy1bdqZTg
X-Proofpoint-GUID: GKJeC4lw-zvcgrkVxnbfqMbvy1bdqZTg
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f9fc9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=k8HdRYD2M1i7CFLMLtoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMSBTYWx0ZWRfX78dqXwOifWbH
 qr1LYpVoifXNPAI4z9V6wk3Hlsa9cudhEzTGApuG2aAyYrEwJuNTTiiT0W4scGxautY0T/4q6zJ
 UOeoRhTadKhI9d0wBahvgocndxbd+yU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140031

A critical issue is easy to hit on the Glymur CRD with WCN7850:

// First download rampatch failure and retry.

  8.900156: hci0: QCA Downloading qca/hmtbtfw20.tlv
 10.911913: hci0: command 0xfc00 tx timeout
 10.912045: hci0: QCA Failed to send TLV segment (-110)
 10.912058: hci0: QCA Failed to request file: qca/hmtbtfw20.tlv (-110)
 10.912178: hci0: Retry BT power ON:0

// After a stall of over 90s, the version read fails and setup retries.

104.030471: hci0: command 0xfc00 tx timeout
104.030639: hci0: Reading QCA version information failed (-110)
104.030674: hci0: Retry BT power ON:1

// Setup succeeds, then the host crashes and sets up the controller again.

105.651125: hci0: QCA setup on UART is completed
105.677538: hci0: mem_dump_status: 0
105.677545: hci0: crash the soc to collect controller dump
106.148809: hci0: QCA collecting dump of size:589824
108.125891: hci0: QCA memdump Done, received 589824, total 589824
108.130858: hci0: setting up wcn7850

// Setup succeeds again, then the host repeatedly crashes and sets it up.

109.660188: hci0: QCA setup on UART is completed
109.687902: hci0: mem_dump_status: 0
109.687911: hci0: crash the soc to collect controller dump
110.160784: hci0: QCA collecting dump of size:589824
112.140129: hci0: QCA memdump Done, received 589824, total 589824
112.147450: hci0: setting up wcn7850
...

Fix the version read failure and the endless crash and setup loop by:

- Flushing pending TX data with hdev->flush() before closing the serdev
  port. Otherwise, the stale data would make the version read fail on
  the next attempt and cause a standalone hardware error event.

- Cancelling the pending error_reset work, which would otherwise crash
  the controller after setup completes. The hardware error event that
  follows the memory dump would queue error_reset again, and the cycle
  would repeat.

Fixes: bb2500ab0270 ("Bluetooth: hci_qca: Retry btsoc initialize when it fails")
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
The initial rampatch download failure and the >90s stall will
be fixed on the UART driver side.
---
 drivers/bluetooth/hci_qca.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index f695fe3c70e7..d9ce066e5b07 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2103,22 +2103,28 @@ static int qca_setup(struct hci_uart *hu)
 
 out:
 	if (ret) {
 		qca_power_off(hu);
 
 		if (retries < MAX_INIT_RETRIES) {
 			bt_dev_warn(hdev, "Retry BT power ON:%d", retries);
 			if (hu->serdev) {
+				if (hdev->flush)
+					hdev->flush(hdev);
 				qca_port_close(hu);
 				ret = qca_port_open(hu);
 				if (ret) {
 					bt_dev_err(hdev, "failed to open port");
 					return ret;
 				}
+				flush_work(&hdev->rx_work);
+				if (cancel_work(&hdev->error_reset))
+					bt_dev_warn(hdev, "Cancel hardware error 0x%2.2x recovery on retry",
+						    hdev->hw_error_code);
 			}
 			retries++;
 			goto retry;
 		}
 		return ret;
 	}
 
 	/* Setup bdaddr */

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261213-fix_qca-9edb983e8be1

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

