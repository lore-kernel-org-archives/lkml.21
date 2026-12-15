Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333628;
	b=XTpur4AUxNpGyEIC0TOaylhaIHmztTLZ3SZOKgbPvFNp7RuvAwb7oP2FRDKuWZkiGL07
	 QWTb0edYIKiN9HKT6WAlJ2/cV6x0VE1Us8mC8mFzUdT8CMT8v3A/hvTkADEIervs4TyO5
	 oqxY9o8bWGwQWrlMYBM+pHxCvnK35EwmEWhdRADfYSiTntXR0J2TUaqtZL80lGsU+ROjL
	 HWm2geVVbKoB9uy7BXZlOqyOaW3+9F/BHLfXD+aClk+0TNzAGE1ro+uSyUy5oRmDbtI5n
	 di4pQQwgzqYNvc6ohb5NFqmjwTBNDVR3Ymxu3sHIIlAmzAwvyIdd7K7LByBRlBgdovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GENTTRkxTD6AkWHG6VcCZxqtJ6lbaCOK2XlI//8Gr+M=;
	b=l6ZQ0DS2FXn4ruSrqQhK7BAG0iv9BBKGd2DdnWON0aIayCJXdbEz8ePfkK7BWVvZg//M
	 yNUXFgJODJIJ5+Lx64Fu/f1aleOxkMT4RmjbP2bqXfHlVDoGl8xkH4aEtF+YyUr+3wg0g
	 Xe2EmcYAhjyVxJAfMRL3tNFY0U4WOHfcMGFUSiCb6C6G2HWUsqLcPPW9C9qJKnHl9H0LA
	 9ZkWuMdziGBUhPmBYeYsmKhCl1lCjVHZZ5kj6YpTOO18DtMiwgbEp1Z6v5FzgUjH4MwXo
	 t+kx5mIPpq90/AgDuiZNSdxzLsjPB9AfknM4TlqBVzD69aiuJdD8ffCAbXFwC9KqOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvUduD4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6KKWVUz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D393A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D393A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvUduD4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j6KKWVUz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U13X2433682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:20:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GENTTRkxTD6AkWHG6VcCZx
	qtJ6lbaCOK2XlI//8Gr+M=; b=TvUduD4w2fnyi9sbEx0sN4ix/mBBwEFx9YbC9B
	Fk4/L3LulrdkV0C5k+YVA+R80RblY2HFpMJrKGsGpnB0Hxy6lMQ8sJw69AYkqRGd
	IOgIyc72VyDPOw5WoUpagUAjsnSNFfq3ctT13u8gUA+NyBX+T7HPefBpruiehb50
	Ihp5XYaieAiq8CSnL3QOJKAYh8kbN7BgMF61fov4ran1CCuHoaVlEyckdq96nHhC
	ZAJTdyjUTBETHSRGk/7B4+zrXKT9soWZR3AG7QJcdUgq7/PijpASAHTzc1i7rvsq
	ASl54deUbErvgGLo/OT3RdKSgrpLkL81Ws1KlkmSlM5LdYAw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e120y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:20:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so551983a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333626; x=1797938426; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GENTTRkxTD6AkWHG6VcCZxqtJ6lbaCOK2XlI//8Gr+M=;
        b=j6KKWVUzUiQBM3farta2yZpvXL32VDZPN1EjRWWh5SVcqRiIgZA4L5FRiizwokXUmy
         HvBFZtDtDvY7DmEjc5QJmjF8rLn+RHwtRGskEp8g7j23pkNldGodAXN2ToDlbS9WHEbC
         q/hasHPv+C5Ggo3qn2CCuIBSM0+9TtKPwFh/N6skFTA9lyQuPYfGw9yCmkKuOaV0eL8Q
         lcazGWpLK+0ZxBCMXTnyISv5yhHVemTdNB8TfmYH8eJ7J8F16kCqIRNQRIucWWsgCuqt
         q5Hs9WF/XDiqmBuhw21awFBpOLsSoOZMGGJM0rJ/dCvQOVjmfHq99VvSjeO7FO3gExcw
         AmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333626; x=1797938426;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GENTTRkxTD6AkWHG6VcCZxqtJ6lbaCOK2XlI//8Gr+M=;
        b=HJXJMPj8c/5TdvFH+Vk2Vy5b/aB6lyQE242lJqVgFCsMdVxAROPlSuhmXVlR6I/U7U
         xlqxulZTKXu3rhloE4wNOw6TxJnuNQkXM9zR+H7gMGueW2uJDOUtIPF33UwQ15fBSHR7
         VU3LPhZgn3hQban4Xiir3/fTxAFhXQI0UqB4nrAPsRz//9eXcJbTu9hpPFnsViLgjXx+
         DyLSh5UQaUAdV5W2cjX0uIjqv/FSs4H5MRaOu7/F09ENCESbSdwWMUHspUGYgNRWu1hN
         PlwXp2klogG8ZEJZwOcS9kvaN1LojpXxSjs1ixrWnbNzxVyq7EX5IhMVMBUtT2uQv2OT
         9rOw==
X-Forwarded-Encrypted: i=1; AL+hErG9/IPi/aCdF5t7+ErPsKC/wz2UjObQMZXSa3tIwOQsE1Xhz2cytEjTNuyVBVAtKECfpvROaCqXkYC4xSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEokz832nSJW3P+leAM4wuoTh2KGT+UzM9hNZk2ymg6cOpQWXil
	S/eqHOFNpsP7wn93D53yfAnAikE41w9sxrxKrGnyXfJT8JNuGBdC8xtJnsbeD1vY7WBfoqqsQbv
	fe4wcE1AXi6YpwJgRYkK3+qTI8TxHEdYbqLpTwpAfex1wIR/1Pzn+i7laVZR44HIWSitRLGhwmW
	Q=
X-Gm-Gg: AZFdTZdc5qI83VZdpX1ih/L+mpXaQLpdjKmyjmAB9imL7+gpVsOajd98IqJem7eyyyp
	rPl8hZpytnHR/hD6pN+5P0IrUcKtxah8hcmO00KEXHY5dCzkWPC5JAuIxBL0KMP5CV074uNb2OR
	Hg6agLuteU1skO1/TonYvvKX0+JuMZviY0LN8muXDYTDTPqch+uKKcTzHkmoZXE0icEyO25Ke8D
	lTbvtP29A8JdMuO4psDGaleHyEVICEzb8zRFsyqFVOihNuPjvJbIsAt+e36hxzqTnrFEZyQatxK
	+Z0jyRngDGTIk69X+YHC1fXG4wO7iLeS98c03IS++EAEFkJG992QW04f7olzngEUqrA/Px2JWs6
	/UKp9zbIOrtlVSVYZbqvq49HCCUO1TkPyA6Gj68kKjiH24aMkV195plba+oarSpSQ3Ke5d3MdcK
	Vh+6T05/JditVY8YDCEw==
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b93147a04bmr1556920a91.14.1797333626000;
        Tue, 15 Dec 2026 03:20:26 -0800 (PST)
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id 98e67ed59e1d1-3b93147a04bmr1556895a91.14.1797333625377;
        Tue, 15 Dec 2026 03:20:25 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm3559976a91.15.2026.12.15.03.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:20:25 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:50:11 +0530
Subject: [PATCH v2] serial: qcom-geni: Add tracepoints for SE reg dump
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
Message-Id: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGoiIWsC/42OQQqDMBBFr1Ky7kiiVklXvUdxEZNRU6qxmURax
 Ls32guUgQ8PPv/Nygi9RWLX08o8LpasmxLk5xPTg5p6BGsSs5znFZd5DcoYCF5pnJ2dAkHnPBC
 Cxx5MHGeIygcouJFFVciyrBVLU7PHzr4Pzb35McX2gTrs23tjsBSc/xx/LGLvHUrBhfxPuQhI1
 7Vl3YqKX1p5c0TZK6qnduOYpWDNtm1fIazN1vEAAAA=
X-Change-ID: 20260927-add-tracepoints-for-se-reg-dump-uart-30d93639447a
To: konrad.dybcio@oss.qualcomm.com,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797333622; l=5573;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FKx6KwpQtzBekutD8FLhmqWs18mNBUiZwNh4cLdZdi0=;
 b=18LeCC+hBeox83EuWdUqV7E5v5/EQHlnzwco0MjcEmgy49SfUa/dflf6H0mJI1XeRgGic9U9n
 o8KjCU+JvQTCYWakYwVgCIeXZWMEk/SpRU9jHJqVW6cTce5pj1FQZru
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX/J2kWkIe0TcK
 r5L3OFthLlFWx8Ch70PdCueXP6e4T57SRUfVOCrG8mcQE0SYkDI5MwvAkSnC0ZzwR6ljK9T9a5I
 O8t12ATmxRsaVjscyK5cKrpIhRJTw6o=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21227a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=iaxmmE-K0EI1Jg5SD7gA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 7Mm54BKk3hZr0rhpk-W1WXUaoZM5VqiT
X-Proofpoint-GUID: 7Mm54BKk3hZr0rhpk-W1WXUaoZM5VqiT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX1YE+cBGY+QAT
 gR7dFdgkLQc7Xnw1k0PAPNKsVMJDzvhQ2uOD49Ydzm6eWmhDSfldJ0zFRLWXqMo51/JCb0zqgzA
 SlNYoEE37CEGIGIF1AjrnLAdSv34jkioY9uwT7TtnvqVrGMLwU1YoK4w8D0dJ3Oc5swE6ttMVd6
 VN1JbAzQFGekuob4KY9GHei+01iO3yOPjSLPusvTqoJ78g7ZEMS6EyKHapD9QRvq8zXUUw1Bm2H
 6WLDteuoZqCVITw3CXfXvkGt/qj8YItsPRdo2ZkRLroTUD5oJOrYiQw2WaOwjc1NU0CYjxXxA6E
 brp8rpCIBT23VBlA+TV5F2h4LCJTiMgzhpcQmwyAYjBlYeXQ8VmHxhUoC8yzbBzDViVGInBbRkQ
 JPlV02/lGW7a1/gUAcDQPBWvuoZV5b4nW3O06VbY3JtQ807WNnXXU0Yc7XzRbGQmAnKn5S7ZMoj
 csPbyrg/2E/Jt9pKc6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

The GENI serial driver reports various transfer failures such as M_CMD
abort/cancel timeouts, DMA TX/RX FSM reset timeouts, RX FIFO write
errors, illegal command interrupts, and DMA parity errors. However,
diagnosing the root cause of these failures is difficult as the hardware
state is not captured when the error occurs.

Add trace_geni_se_regs() calls at critical serial error handling paths to
automatically capture GENI serial engine debug registers when failures
are detected. This includes M_CMD abort/cancel timeouts, DMA TX/RX FSM
reset timeouts, unexpected zero-byte RX DMA completions, RX FIFO write
errors, illegal command interrupt status, and RX DMA parity errors.

Also improve error logging by reporting failures when M_CMD abort and
DMA FSM reset polling times out.

Dumping the SE debug registers at the time of failure provides additional
hardware context and significantly improves post-mortem analysis of
serial transfer issues without affecting normal operation.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v2:
- Preserve the existing WARN_ON() check for illegal commands.
- Capture SE registers after detecting an illegal command interrupt.
- Add error logging for M_CMD abort timeout failures.
- Add error logging for TX and RX DMA FSM reset timeout failures.
- Update the commit message to describe the additional logging changes.
- Link to v1: https://patch.msgid.link/20261019-add-tracepoints-for-se-reg-dump-uart-v1-1-1fb47b1605b9@oss.qualcomm.com
---
 drivers/tty/serial/qcom_geni_serial.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..aa1d6c4d06f8 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -7,6 +7,8 @@
 /* Disable MMIO tracing to prevent excessive logging of unwanted MMIO traces */
 #define __DISABLE_TRACE_MMIO__
 
+#include <trace/events/qcom_geni_se.h>
+
 #define CREATE_TRACE_POINTS
 #include <trace/events/qcom_geni_serial.h>
 
@@ -811,8 +813,10 @@ static void qcom_geni_serial_stop_tx_dma(struct uart_port *uport)
 	if (port->tx_dma_addr) {
 		writel(1, uport->membase + SE_DMA_TX_FSM_RST);
 		if (!qcom_geni_serial_poll_bit(uport, SE_DMA_TX_IRQ_STAT,
-					       TX_RESET_DONE, true))
+					       TX_RESET_DONE, true)) {
 			dev_err_ratelimited(uport->dev, "TX DMA reset failed");
+			trace_geni_se_regs(&port->se);
+		}
 		writel(TX_RESET_DONE | TX_DMA_DONE,
 		       uport->membase + SE_DMA_TX_IRQ_CLR);
 
@@ -923,8 +927,11 @@ static void __qcom_geni_serial_cancel_tx_cmd(struct uart_port *uport)
 	if (!qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
 						M_CMD_CANCEL_EN, true)) {
 		geni_se_abort_m_cmd(&port->se);
-		qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
-						M_CMD_ABORT_EN, true);
+		if (!qcom_geni_serial_poll_bit(uport, SE_GENI_M_IRQ_STATUS,
+					       M_CMD_ABORT_EN, true)) {
+			dev_err_ratelimited(uport->dev, "M_CMD_ABORT_EN not set");
+			trace_geni_se_regs(&port->se);
+		}
 		writel(M_CMD_ABORT_EN, uport->membase + SE_GENI_M_IRQ_CLEAR);
 	}
 	writel(M_CMD_CANCEL_EN, uport->membase + SE_GENI_M_IRQ_CLEAR);
@@ -1006,8 +1013,11 @@ static void qcom_geni_serial_stop_rx_dma(struct uart_port *uport)
 		qcom_geni_serial_abort_rx(uport);
 
 		writel(1, uport->membase + SE_DMA_RX_FSM_RST);
-		qcom_geni_serial_poll_bit(uport, SE_DMA_RX_IRQ_STAT,
-				RX_RESET_DONE, true);
+		if (!qcom_geni_serial_poll_bit(uport, SE_DMA_RX_IRQ_STAT,
+					       RX_RESET_DONE, true)) {
+			dev_err_ratelimited(uport->dev, "RX DMA reset failed");
+			trace_geni_se_regs(&port->se);
+		}
 		writel(RX_RESET_DONE | RX_DMA_DONE,
 				uport->membase + SE_DMA_RX_IRQ_CLR);
 	}
@@ -1048,9 +1058,10 @@ static void qcom_geni_serial_handle_rx_dma(struct uart_port *uport, bool drop)
 				DMA_RX_BUF_SIZE, DMA_FROM_DEVICE);
 
 	rx_in = readl(uport->membase + SE_DMA_RX_LEN_IN);
-	if (!rx_in)
+	if (!rx_in) {
 		dev_warn_ratelimited(uport->dev, "serial engine reports 0 RX bytes in!\n");
-	else if (!drop) {
+		trace_geni_se_regs(&port->se);
+	} else if (!drop) {
 		trace_geni_serial_rx_data(uport->dev, port->rx_buf, rx_in);
 		handle_rx_uart(uport, rx_in);
 	}
@@ -1223,6 +1234,7 @@ static irqreturn_t qcom_geni_serial_isr(int isr, void *dev)
 	if (s_irq_status & S_RX_FIFO_WR_ERR_EN) {
 		uport->icount.overrun++;
 		tty_insert_flip_char(tport, 0, TTY_OVERRUN);
+		trace_geni_se_regs(&port->se);
 	}
 
 	if (s_irq_status & (S_GP_IRQ_0_EN | S_GP_IRQ_1_EN)) {
@@ -1246,8 +1258,10 @@ static irqreturn_t qcom_geni_serial_isr(int isr, void *dev)
 	writel(m_irq_status, uport->membase + SE_GENI_M_IRQ_CLEAR);
 	writel(dma_tx_status, uport->membase + SE_DMA_TX_IRQ_CLR);
 
-	if (WARN_ON(m_irq_status & M_ILLEGAL_CMD_EN))
+	if (WARN_ON(m_irq_status & M_ILLEGAL_CMD_EN)) {
+		trace_geni_se_regs(&port->se);
 		goto handle_rx;
+	}
 
 	if (dma) {
 		if (dma_tx_status & TX_DMA_DONE) {
@@ -1270,6 +1284,7 @@ static irqreturn_t qcom_geni_serial_isr(int isr, void *dev)
 			if (dma_rx_status & RX_DMA_PARITY_ERR) {
 				uport->icount.parity++;
 				drop_rx = true;
+				trace_geni_se_regs(&port->se);
 			}
 
 			if (dma_rx_status & RX_DMA_BREAK)

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260927-add-tracepoints-for-se-reg-dump-uart-30d93639447a

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>

