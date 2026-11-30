Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020224;
	b=zZpzd0ewZDfy3aPfDr+MHlI6ZhDmsUa/1P1RlqFSUuMvmLq4elaG980neXh21XEoqCwG
	 dma5xMOid/RZsuLL/i/DEQLH/oT1A0peST+x/azaFXnmt1MDYly81tZZmAnGhMAYsceTy
	 L38YYbCXnBOTf5RHKBrTGX9XgW9E0pjRSG1XoAU4ljqgQk+rp+kqWKHQC+yCU+l+IVr0w
	 HQs0N1qK/kIaiMPKOV4atFcxQyqiZ5Qyl7Qz0Roxnxhl9QCuHQ0kxwajixiWows0dltVT
	 ERZN3CSMyRs5f1xF/v2XjhdDza3pbx/ZaHYh+57qpe5rW8zkWbDi5jTREzPDMnQP1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VlYPlCt5qme2uJcz2QtxPemifTnUpp7BAxTfyNrN98o=;
	b=w+Ph71WzyIuW7GWaBrogsVhwv2LhAmrvF4cu8NRUpDlslqPlmwVPAnFJ6rCfpsL3dOnS
	 aj+0bmRTYtwv8Wfs4RoIyeH2umGoIUOkYAiHgavKBOJ7/FJR9dNsRaBdE4daf3RtK9W9O
	 62Hw/tKgpq0mrhHHI909F4RFFeOV5IcKe610nQtIpezXnFNjZSOOVMovbpYcpSOPSOUOt
	 kKtlwPu+jw6/ilEWKzLQB/3YzGInu+4+uGrxHyFOZTQ8hFNPzDL/vosN042iWU9tncBWE
	 uCTNRlR+I3JVg0zqMHa8rpohhIlb7KUnqzmY38+uIOHfJGFjIgwbt+AzWIAlkSD4HdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6hjsa5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HiPncHLb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69B0606A69C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69B0606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6hjsa5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HiPncHLb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GNvr3992381
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VlYPlCt5qme2uJcz2QtxPemifTnUpp7BAxTfyNrN98o=; b=Q6hjsa5gIzqmT5dJ
	b/vUGFHPe2pQYbAvXtS2uhRjPKVqYCzkDqweCbI4D5io76zqzhHMR4VJSfZGEZWX
	hRNdUT+bU+X4jCfv6K6yg9ls+ofFrq7aEzC10Kzm7LcL2OsbIU2ounuJtrJtzewW
	ASgkA+8esgdWm6J1URuoyg/ot3Tg9vliltAT2W4VfHADLp7sfLTAENbZeClg4Rfi
	m2HbcTLBL8uTOF3+DaywbmMg5bCymH3ZL6fEQ6O9gWQX6mYkRBdAiIe5DaJkkcH2
	+YiJ9o+VxGDxi9zdQN1LlNZZUkg0pS7Y8QiErYN0OKrsu58HLbWJ7h4osikHpVL0
	WdP1wA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1rntb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:30:22 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so5138413a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796020221; x=1796625021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VlYPlCt5qme2uJcz2QtxPemifTnUpp7BAxTfyNrN98o=;
        b=HiPncHLbYDI4CsNBo8RiMmWxIneUTckvQvb4/ILy7cLMjU5JN/OFGLF9Sp5n7Auc0K
         a+VF9xxtaLwfzAjIz3DFX6Mckg3+ySvEYIWpMU6548uCco2Lq2VgDb0Qf1O/xm1fDu5Y
         RFk3749BqkIcE/9QlON5OkrP/fALvyscplTUD5lUpL14KwxYYoy/X+d6xorxMtsPVd0/
         cQyxljltcSdnhD7C0/71r9P36j87mH3qPs37ZUwb2+WcF0Lor2wJ95lXDkvidIVsudLM
         Fyv9cH3dYLkOHt6F+pEcK6EA2xs+Gv4JuBFmifkFjjBD+fA0EcgLEdVcIfVZDRQow9Tf
         gPmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020221; x=1796625021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VlYPlCt5qme2uJcz2QtxPemifTnUpp7BAxTfyNrN98o=;
        b=Kbci+c5hbJBXfhkq1Ii28tCqEGFbOTZ24GVRMZHpHSztduue5ALDZlXV5fNd7m524M
         8DlpLQrGB9Bl7I93tlobaW/DARiBSos/5MP6fUfqt3zq7NhabKfFP4zR1LtYn619uM7V
         O0GtmUUQTIkXRqwQd0kz9wwUEDKRdqMlQ5m3bo3VIaoph+3f3o5nIw+vOiveCqFfHFvp
         Pz/jetcJt9t1h/B2UE48kB2/HmADAkFw3J7KWCJNBeiTdbLShmbXPGZlMF88RFiM2Eg4
         9v4E2SzB/MZAjSvJdpyQL83/+PbteIAqabqLzXDO3eP9pbkw697tzqJvS6KMQS1iHUi+
         75cg==
X-Forwarded-Encrypted: i=1; AL+hErGcfLALTKxqSv/lOKQ3PcUsXlkj5hdg23IcjR/thaQp5kPfZowATOqoIrfMl5YqXCKs7Sz4todk3rssFak=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tMTCTsi5X0faTXd8s6VfrB462lqZ7pL8NTVD5WBRXl57IJ7E8
	5R+BjB/u9z9YlsHSG3HY/dn7mXgJ8Cn0LW6f5b84yNNosksSBWpJwGWgyqs0IzreW9D3DutdGvp
	WvUd6AmDzx0+EMde1nYEEvCgs+KOHmNw8k5a3grnKLgWeej96hZGmadw33XJQffaMsn8=
X-Gm-Gg: AZFdTZeJXA84PWmVz2vqh2Ux6D1rwnarc3slbIHQQXgkGg9yg1Xh+dlZI1KGKjGn+Cy
	NedArWY3euhveqUo2F5MObsuVnRph8kXc/hXgBd/DIeBxF6eEuLo52qzY6LMep7gEpzXy+eVW9l
	YHYUW71kGBeKVMI325rvH17X1EkL6jNjE6oj5dvGVEYN03fzECSEpJWqHGgoEMSm42duxiryinA
	0YXuLqMc5Ge4llzpniae/yQbyy6deSFweIaXjKd3qLSBRkwNPC0hrE1WZPy4LXir4WwoorUG7sF
	yr+ew6ZNh0pMhc0DWsfH7pRqckf2OF8SwBxylWSEiGF3u3qAHQaVW1D4fT7vVBxvUR+Kmc5HeRI
	M/f0bwvHYMg4QHY7Lqt+lNXwrLcvh5AP4kyKXAbRzZGSBaNbax2TGzX1Vez3dnOqxFyNLJ00Me2
	l3Ow==
X-Received: by 2002:a17:90a:d607:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b41c9759a5mr30722724a91.61.1796020220924;
        Sun, 29 Nov 2026 22:30:20 -0800 (PST)
X-Received: by 2002:a17:90a:d607:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3b41c9759a5mr30722682a91.61.1796020220100;
        Sun, 29 Nov 2026 22:30:20 -0800 (PST)
Received: from hu-mkshah-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50553850a91.9.2026.11.29.22.30.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:30:19 -0800 (PST)
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:00:03 +0530
Subject: [PATCH v6 3/3] soc: qcom: rpmh-rsc: Output debug information from
 RSC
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
Message-Id: <20261130-rpmh-timeout-debug-v1-v6-3-72c91b569a26@oss.qualcomm.com>
References: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
In-Reply-To: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        "Raju P.L.S.S.S.N" <quic_rplsssn@quicinc.com>,
        "Raju P.L.S.S.S.N" <quic_rplsssn@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020206; l=10249;
 i=maulik.shah@oss.qualcomm.com; s=20240109; h=from:subject:message-id;
 bh=eUJRqPpuNRNQ2yvla1WWTme7jYJngg2uM7yHAusW77w=;
 b=kHp6W+xTaegp/4j/Oudn9hrwN0LkPWGMuFfX2YTNwq/1RKudIINYDtCZZEdG9eex99IqR1XGV
 RzASUQEhv8YDr4uJw/q2HE/yYM1Fl7uglEw+PTXLq5RoPKy9MKGdj9j
X-Developer-Key: i=maulik.shah@oss.qualcomm.com; a=ed25519;
 pk=bd9h5FIIliUddIk8p3BlQWBlzKEQ/YW5V+fe759hTWQ=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d17fe cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=LpQP-O61AAAA:8 a=EUspDBNiAAAA:8 a=F-uE_sQUYSVF5F84g54A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-ORIG-GUID: _iDDtRPjUAZF30tqO3hbGJ9-Gbm2yo2k
X-Proofpoint-GUID: _iDDtRPjUAZF30tqO3hbGJ9-Gbm2yo2k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX4BdX6TAe4mWz
 vtlJmlTdkGqjGA6vPffqgvaJnSHmmkD8yBrU0FDzKQHhEiBbk6W55lxI/0JLNwNV9m0YFF5dPCU
 68SxDcGhBl/RCLxKz9m2mZHui9r9AuzYo7fkCbAh13qRKWnmV9TfEGJUZQtG6wVx92SEBaJSbJl
 X3HWZovaAnOEf65ywOXGe76wNZRv6t7ni0BIwhcKM9YvGMnvhJ2hda7OzwDa+eGyd/9R3m2m0DO
 9N6QmLWM2aPDtGy+HQs/hS2rzK2IIdqx9LBrys/XsuOvwjKFZ5U6hTfgEXSpSfIbGiHeRopIUks
 XA4h+u+BZY/uQ2RRCTWpayfluixqVKhf5u/G5vA1HNBCNNW9xbPiu9xUvKgidwlfIkcfmOiwx2q
 umhyS9z5xLvFEiFFP70xo+o3kWgxB93Q8ii29bXESIJFeXaRKlYpL4xfNVr7zPUjIUGjs9PW/1R
 9+YSXaHGCkhO0se3Y/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX26rJWp4TC968
 bBeI1baSDfBpHuvqOTHahg4ti12On6vN1AXTrsep4lvgvIXsgpuoO6wqAR5NrefzYZ2dURt2L4y
 +lEktq7OwngjxtWjFQ2ja1RGv+waUGc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025

From: "Raju P.L.S.S.S.N" <rplsssn@codeaurora.org>

When an RPMh transfer times out there is no visibility into which
TCS was stuck, what commands it was carrying, or whether the
completion IRQ was pending at the GIC. Add rpmh_rsc_debug() to
capture this state at timeout:

- Iterates all in-use TCSes and dumps per-TCS control register
  state (controller status, AMC mode, IRQ status) and per-command
  register state (address, data, message ID, completion status).
  The accelerator type (ARC/VRM/BCM) is decoded from the address
  using cmd_db_hw_type_str().

- Queries the GIC pending state for the RSC IRQ via
  irq_get_irqchip_state() to distinguish two failure modes:
  * AOSS firmware did not respond (IRQ never fired)
  * Linux lockup (IRQ pending at GIC but handler never ran)

- Reports the completion object state to cross-check with the
  IRQ status.

Store the IRQ number in struct rsc_drv to enable the GIC query.

Wire rpmh_rsc_debug() into the rpmh_write(), rpmh_write_batch(), and
rpmh_read() timeout paths so that all three blocking RPMh callers
produce the same structured TCS/GIC diagnostic output on timeout.

Signed-off-by: Raju P.L.S.S.S.N <rplsssn@codeaurora.org>
Co-developed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 drivers/soc/qcom/rpmh-internal.h |   5 ++
 drivers/soc/qcom/rpmh-rsc.c      | 106 +++++++++++++++++++++++++++++++++++++++
 drivers/soc/qcom/rpmh.c          |  14 +++++-
 3 files changed, 123 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/rpmh-internal.h b/drivers/soc/qcom/rpmh-internal.h
index 39441a25af9b..4e465bdb5a27 100644
--- a/drivers/soc/qcom/rpmh-internal.h
+++ b/drivers/soc/qcom/rpmh-internal.h
@@ -104,6 +104,9 @@ struct rsc_ver {
  * @tcs_base:           Start address of the TCS registers in this controller.
  * @id:                 Instance id in the controller (Direct Resource Voter).
  * @num_tcs:            Number of TCSes in this DRV.
+ * @irq:                IRQ number used by the TCS completion interrupt;
+ *                      stored to allow querying GIC pending state for
+ *                      timeout diagnostics.
  * @rsc_pm:             CPU PM notifier for controller.
  *                      Used when solver mode is not present.
  * @cpus_in_pm:         Number of CPUs not in idle power collapse.
@@ -131,6 +134,7 @@ struct rsc_drv {
 	void __iomem *tcs_base;
 	int id;
 	int num_tcs;
+	int irq;
 	struct notifier_block rsc_pm;
 	struct notifier_block genpd_nb;
 	atomic_t cpus_in_pm;
@@ -149,6 +153,7 @@ int rpmh_rsc_write_ctrl_data(struct rsc_drv *drv,
 			     const struct tcs_request *msg);
 void rpmh_rsc_invalidate(struct rsc_drv *drv);
 void rpmh_rsc_write_next_wakeup(struct rsc_drv *drv);
+void rpmh_rsc_debug(struct rsc_drv *drv, struct completion *compl);
 
 void rpmh_tx_done(const struct tcs_request *msg);
 int rpmh_flush(struct rpmh_ctrlr *ctrlr);
diff --git a/drivers/soc/qcom/rpmh-rsc.c b/drivers/soc/qcom/rpmh-rsc.c
index 02b74c510c3f..93ab6d6700fc 100644
--- a/drivers/soc/qcom/rpmh-rsc.c
+++ b/drivers/soc/qcom/rpmh-rsc.c
@@ -13,6 +13,7 @@
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/ktime.h>
 #include <linux/list.h>
@@ -90,6 +91,7 @@ enum {
 #define CMD_MSGID_LEN			GENMASK(3, 0)
 #define CMD_MSGID_RESP_REQ		BIT(8)
 #define CMD_MSGID_WRITE			BIT(16)
+#define CMD_STATUS_TRIGGERED		BIT(0)
 #define CMD_STATUS_ISSUED		BIT(8)
 #define CMD_STATUS_COMPL		BIT(16)
 
@@ -701,6 +703,108 @@ int rpmh_rsc_send_data(struct rsc_drv *drv, const struct tcs_request *msg)
 	return 0;
 }
 
+static void print_tcs_info(struct rsc_drv *drv, int tcs_id, u32 irq_sts)
+{
+	unsigned long cmds_enabled;
+	char rname[CMD_DB_ID_SIZE + 1];
+	u32 addr, data, msgid, sts;
+	int i;
+
+	sts = read_tcs_reg(drv, drv->regs[RSC_DRV_STATUS], tcs_id);
+	cmds_enabled = read_tcs_reg(drv, drv->regs[RSC_DRV_CMD_ENABLE], tcs_id);
+	data = read_tcs_reg(drv, drv->regs[RSC_DRV_CONTROL], tcs_id);
+	dev_warn(drv->dev, "TCS=%d [ctrlr-sts:%s amc-mode:0x%x irq-sts:%s]\n",
+		 tcs_id, sts ? "IDLE" : "BUSY", data,
+		 (irq_sts & BIT(tcs_id)) ? "DONE" : "WAITING");
+
+	/* All TCSes on a given RSC have the same number of commands per TCS. */
+	for_each_set_bit(i, &cmds_enabled, drv->tcs[0].ncpt) {
+		addr = read_tcs_cmd(drv, drv->regs[RSC_DRV_CMD_ADDR], tcs_id, i);
+		data = read_tcs_cmd(drv, drv->regs[RSC_DRV_CMD_DATA], tcs_id, i);
+		msgid = read_tcs_cmd(drv, drv->regs[RSC_DRV_CMD_MSGID], tcs_id, i);
+		sts = read_tcs_cmd(drv, drv->regs[RSC_DRV_CMD_STATUS], tcs_id, i);
+		if (cmd_db_read_name(addr, rname, sizeof(rname)))
+			strscpy(rname, "unknown", sizeof(rname));
+		dev_warn(drv->dev,
+			 "\tCMD=%d [addr=0x%x(%s/%s) data=0x%x %s sts=%s%s%s]\n",
+			 i, addr, cmd_db_hw_type_str(addr), rname, data,
+			 (msgid & CMD_MSGID_RESP_REQ) ? "resp-required" :
+							 "fire-n-forget",
+			 (sts & CMD_STATUS_TRIGGERED) ? "triggered" : "-",
+			 (sts & CMD_STATUS_ISSUED) ? "+sent-to-aoss" : "",
+			 (sts & CMD_STATUS_COMPL) ? "+resp-received" : "");
+	}
+}
+
+/**
+ * rpmh_rsc_debug() - Dump debug information on a transfer timeout.
+ * @drv:   The RSC controller.
+ * @compl: The completion object that timed out.
+ *
+ * Dumps registers for TCSes observed in use, without dereferencing requests
+ * that may have already completed. Register and IRQ state can change during
+ * the dump, so the output describes observations rather than a definite cause.
+ */
+void rpmh_rsc_debug(struct rsc_drv *drv, struct completion *compl)
+{
+	struct irq_data *rsc_irq_data = irq_get_irq_data(drv->irq);
+	DECLARE_BITMAP(tcs_in_use, MAX_TCS_NR) = { 0 };
+	bool gic_irq_sts = false, snapshot, done;
+	unsigned long flags;
+	u32 irq_sts = 0;
+	int i, ret = -EINVAL;
+
+	dev_err(drv->dev, "Timeout on RSC %s\n", drv->name);
+
+	/* Do not wait for the controller lock when diagnosing a timeout. */
+	snapshot = spin_trylock_irqsave(&drv->lock, flags);
+	if (snapshot) {
+		bitmap_copy(tcs_in_use, drv->tcs_in_use, MAX_TCS_NR);
+		irq_sts = readl_relaxed(drv->tcs_base + drv->regs[RSC_DRV_IRQ_STATUS]);
+		spin_unlock_irqrestore(&drv->lock, flags);
+	} else {
+		dev_warn(drv->dev, "Controller lock busy; skipping TCS dump\n");
+	}
+
+	if (!rsc_irq_data) {
+		dev_err(drv->dev, "No IRQ data for RSC:%s\n", drv->name);
+	} else {
+		ret = irq_get_irqchip_state(drv->irq, IRQCHIP_STATE_PENDING,
+					    &gic_irq_sts);
+	}
+
+	if (snapshot)
+		for_each_set_bit(i, tcs_in_use, drv->num_tcs)
+			print_tcs_info(drv, i, irq_sts);
+
+	if (rsc_irq_data)
+		dev_warn(drv->dev, "HW IRQ %lu is %s at GIC\n", rsc_irq_data->hwirq,
+			 ret ? "UNKNOWN" : (gic_irq_sts ? "PENDING" : "NOT PENDING"));
+	done = completion_done(compl);
+	dev_warn(drv->dev, "Completion is %s\n",
+		 done ? "done" : "not done");
+
+	if (done)
+		dev_warn(drv->dev, "Completion raced with timeout diagnostics\n");
+	else if (ret)
+		dev_err(drv->dev,
+			"Failed to read IRQ pending state (%d); cannot determine timeout cause\n",
+			ret);
+	else if (gic_irq_sts)
+		dev_err(drv->dev,
+			"IRQ pending at GIC; completion handling may be delayed\n");
+	else if (!snapshot)
+		dev_warn(drv->dev, "TCS state unavailable; cannot determine timeout cause\n");
+	else if (bitmap_empty(tcs_in_use, MAX_TCS_NR))
+		dev_warn(drv->dev, "No TCS in use; completion handling may be in progress\n");
+	else if (!(irq_sts & tcs_in_use[0]))
+		dev_err(drv->dev,
+			"No completion IRQ from in-use TCSes; AOSS response may be outstanding\n");
+	else
+		dev_err(drv->dev,
+			"RSC completion IRQ observed but not pending at GIC\n");
+}
+
 /**
  * find_slots() - Find a place to write the given message.
  * @tcs:    The tcs group to search.
@@ -1116,6 +1220,8 @@ static int rpmh_rsc_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	drv->irq = irq;
+
 	ret = devm_request_irq(&pdev->dev, irq, tcs_tx_done,
 			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND,
 			       drv->name, drv);
diff --git a/drivers/soc/qcom/rpmh.c b/drivers/soc/qcom/rpmh.c
index 360242a315e3..1f10b85514f1 100644
--- a/drivers/soc/qcom/rpmh.c
+++ b/drivers/soc/qcom/rpmh.c
@@ -224,7 +224,7 @@ static int __fill_rpmh_msg(struct rpmh_request *req, enum rpmh_state state,
 }
 
 /**
- * rpmh_read: Read a resource value
+ * rpmh_read() - Read a resource value
  *
  * @dev: The device making the request
  * @cmd: The payload having address of resource to read
@@ -240,6 +240,7 @@ int rpmh_read(const struct device *dev, struct tcs_cmd *cmd)
 {
 	DECLARE_COMPLETION_ONSTACK(compl);
 	DEFINE_RPMH_MSG_ONSTACK(dev, RPMH_ACTIVE_ONLY_STATE, &compl, rpm_msg);
+	struct rpmh_ctrlr *ctrlr = get_rpmh_ctrlr(dev);
 	int ret;
 
 	ret = __fill_rpmh_msg(&rpm_msg, RPMH_ACTIVE_ONLY_STATE, cmd, 1, true);
@@ -251,6 +252,10 @@ int rpmh_read(const struct device *dev, struct tcs_cmd *cmd)
 		return ret;
 
 	ret = wait_for_completion_timeout(&compl, RPMH_TIMEOUT_MS);
+	if (!ret) {
+		rpmh_rsc_debug(ctrlr_to_drv(ctrlr), &compl);
+		WARN_ON(1);
+	}
 	cmd[0].data = rpm_msg.cmd[0].data;
 
 	return (ret > 0) ? 0 : -ETIMEDOUT;
@@ -308,6 +313,7 @@ int rpmh_write(const struct device *dev, enum rpmh_state state,
 {
 	DECLARE_COMPLETION_ONSTACK(compl);
 	DEFINE_RPMH_MSG_ONSTACK(dev, state, &compl, rpm_msg);
+	struct rpmh_ctrlr *ctrlr = get_rpmh_ctrlr(dev);
 	int ret;
 
 	ret = __fill_rpmh_msg(&rpm_msg, state, cmd, n, false);
@@ -319,7 +325,10 @@ int rpmh_write(const struct device *dev, enum rpmh_state state,
 		return ret;
 
 	ret = wait_for_completion_timeout(&compl, RPMH_TIMEOUT_MS);
-	WARN_ON(!ret);
+	if (!ret) {
+		rpmh_rsc_debug(ctrlr_to_drv(ctrlr), &compl);
+		WARN_ON(1);
+	}
 	return (ret > 0) ? 0 : -ETIMEDOUT;
 }
 EXPORT_SYMBOL_GPL(rpmh_write);
@@ -438,6 +447,7 @@ int rpmh_write_batch(const struct device *dev, enum rpmh_state state,
 			 * the completion that we're going to free once
 			 * we've returned from this function.
 			 */
+			rpmh_rsc_debug(ctrlr_to_drv(ctrlr), &compls[i]);
 			WARN_ON(1);
 			ret = -ETIMEDOUT;
 			goto exit;

-- 
2.43.0

