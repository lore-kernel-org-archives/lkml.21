Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022744;
	b=ofVeGHyTd1OlRYcgjZD2DwC7Za5VwLBZXnAtYwGTJNXQGpiuXIZxUMcS9pMjwbGWh81O
	 t16PvsZwlh4WhPza/ql12LwsQtJpMr6/r+cNaOIrmAM3p1qxVmG9peVc+ekSwnAFXo53P
	 E6/JY1RV/sK7MpF0EmYQSsbp8qEizkqPTdCAkeUj0T76YBmGaBiXW/Nqmeh9SfoN46ftn
	 VBBFlZ4GvmrueJ4gn5IcR7wz+ToATSOS68V6duI26ppH0nX5b4uha8+/cV4/xlukuwEAp
	 8OY2+SqYI+7GgN+J+qUZVwLEwxRO1Lx4JyS1bwt1rarLU3swBWgdkc6hsmM2OxMMcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OSKJIHH1Lq08Aiq3FNaz9umrVKe2TWdIc8/3hfZk+A=;
	b=zoWJWETHE7O1BTekyj1YqWRvhYeguCzRQXVFdcrK41vQIAE+E75+CD8uVlBPIilKwxVs
	 1OnkPBWGKmvA9c56H8XN4mTdXfFcO4UZe14Cfc/PeCwHPLlpv9URF9TEK0NDC4Hzn6aj3
	 av6Vqds0pnR71p46WlGwVagVJsJCkRt4to+jQEZf8/BNNmtuOKIx8QGEdO3J8sFV1CUh4
	 AcTbE70TX5UIFvfoFBaAGnV/yYq2AB4NHJaWaqMnzd1E2KGPS7e5JyyBxKNpMNhN4lJjV
	 eB356AAv1RYrYtc5LyxxlxY5Zt74GVQhpbxhTZMaRNKPuSbMMb8BPBgpDn+YTe6ubuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFBQ9DBM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoWkoaMU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFA9606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFA9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFBQ9DBM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LoWkoaMU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUDB008271
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OSKJIHH1Lq08Aiq3FNaz9umrVKe2TWdIc8/3hfZk+A=; b=OFBQ9DBMbZ6rba6i
	ETYQy1jTYZFE4PNpRyvC2e4NG1HQWFRPmTMXMPqmh3Ezx1sGvouYSOTAwulkz+2s
	gWcbD4JW/j4qB4PigSVja/yyW1SK8Ix4jxhDpu38ZbLKPrjwkkz5POd4XsxQDia8
	FRFstuWeRj0spZpe/nV5oLJekKdIzlFbB2W0G8+G0+1ddmf0KieEqTdhh4ihnuW4
	VZArRSOmOeeS0lB0v6bmjR5fBTxWwWldQL/8fA8410F1MRuCV9upUPX8U+dz4wmT
	cMZNzP2tUG+1yHKfT12eGmIZmRieEaXwQgert5LlPCgxZaWZ3uBclMOW48g1lpvU
	6WipwA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jd067-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:12:21 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso4893246a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022740; x=1796627540; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OSKJIHH1Lq08Aiq3FNaz9umrVKe2TWdIc8/3hfZk+A=;
        b=LoWkoaMUOjjCn+X6ST8a1nWp/riAXG6115dsz2fSjS5pMRoNrLRlSyWWvrAVJW0bEq
         /uy8QByYIPw8sqCAnHHdRbcyDCD1OUlFU1sUb7wIKVDb7B4xVAYnaoF1LHbF1sR+b22v
         UEFPxjzEct2yobWTI5S9DKh/BenTapSnPSvhCwD/Yl3+QKc+Aqag4uDBA1rDlFOe/b6I
         XIYpnCeDPHE/0XU375+jRcivrwoTB5qmOawU+pBjX2X2ja9B8qWJd8mJ4dSVXHBuOfdW
         aUj6A30Yz3Qd5EIg91I+trAhHGw1ptJKigZL+ctLhLStcifERxR2AJUtOZtZchmKVzG8
         NL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022740; x=1796627540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OSKJIHH1Lq08Aiq3FNaz9umrVKe2TWdIc8/3hfZk+A=;
        b=nBz+wrAzoQB43hCysYt5DLjcBylAG/OmqPzJl3T8sovSrfSnTQOp5VllMdQ3OWqEK5
         S+ONBMQGu//KbeRVueoLMJPzKc8BO40vYc5NE0SQvaxzHvtLk/j6dkLeA3fCJ4SvYQz0
         Jow4Vtf8ygTrkeA57VWoC+36hZqsOZ5Xd6v5eoNU24b2pzhiMwRNe1I2LnkWNlSyDOJV
         MSYXXvv6x1tE+xb+TNadz1tl9g1SoSqOCDXTjn1kQ4Z0/6BmW+b80HJBu4RcacO1yIN/
         onfDsEGyFYzy+XmpHIb3iTEObqqVMTnMQm0pe5i2hCtina0PaPojK9EoXuG3vCMokKXU
         Ri/Q==
X-Gm-Message-State: APuU4Z8e5+8IU9vdWQikFElhTcogoVx8Toe0IFa16ezTQsXlQ07fxGQP
	fEwkEO3t7Dpl3EuhNg9bcmMDeQZxo+ZCeuoy0suL+viaaPw/91znqD6i/Ev8KB/sM41i4rrEQO+
	8oPxJJzqExxkDsjLbobX9EyC4ZRFyvll+zBP834DIv7vhdMEO+wog/7zzX5rlfoOYmjg=
X-Gm-Gg: AZFdTZfGRTvyfUYvy8JELnohLWb/MQX1THuoO9zFrQs3QSdLnNo33ecWj7wkvaM5DoJ
	g1JcDa4PSXOkX6JmeIpguw3t5P6g1T2B21C86nECUBal29jYtPjGTfE8jcI4+t05bfb7lidXj8o
	0vEyRippzcNAU1TCCm/sxkhaw41F4kJILpLK1DNBdituXhYOp1Vf8nyvks7BQFPQb9e4U6c2Xeh
	0oMklNoQLg1oCdrD1rXmdayfck17mQXHn6S8LmznzLiLTdgcKPs1C9njDp/JPbx7Bqeh17FHXfS
	LrRT7iOvvJqU3+xpxmF59f+GaR6l/4NdQ9oAHJdrlVgRKPjrIrLiFDWpxqMrDFDBjEmrowXZEFx
	OlzygrI7CY4ZZgwNzgtks4/zSy9Wg4lBc0MYJN6RBMhOT8wc+8c0Y/g9zOt0exwOISSf7RDX10v
	8vPE5blyOjmks9C14bzZLNVnoPWkVsiP2dbeI=
X-Received: by 2002:a05:6a20:7a9a:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-40205f1edc5mr24525766637.52.1796022739776;
        Sun, 29 Nov 2026 23:12:19 -0800 (PST)
X-Received: by 2002:a05:6a20:7a9a:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-40205f1edc5mr24525733637.52.1796022739034;
        Sun, 29 Nov 2026 23:12:19 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:18 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:29 +0800
Subject: [PATCH v2 1/8] soc: qcom: add QDCP client library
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-1-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022725; l=39070;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=yYt77YVFLGUqas/8JtEsi1c8+DAsO1zWPTynWtaIK44=;
 b=uxyjTf3tgPbeg2P9BLHMbSqEBoZiNcS5HbQxVZnCY30E9j44UHxOoBJ75e6I0UJ+2YRLPQgAp
 ORAfGeb7vywDeJ0Lju03x1iXnQZhArnN5liLjd3+G6x9R/Xjyeg3cDU
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: JurZH1kV6MuWIoz7RH3jB5nBml7laRJs
X-Proofpoint-GUID: JurZH1kV6MuWIoz7RH3jB5nBml7laRJs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX4VRyBnOB1a7n
 BbxXa+qcxcsjotcePk3KgifHdsEEG10jQvV5kfrC8gTWUzzbNdh8Sne4l7VzxVO23RRIrffEWFP
 O8gxrT2Q8QjmEZ7OhlwDMWbmkDX9v61Mpx9r1Ga63cKoUHN8SW4iEOanXNcAJnKS6T5JSvPdOJi
 /iJ/cpuYir14stHbrFxSGZdnLF4pYhki38P75HQjO8S2tW8Dkd4lugyMHsO1ggxmEArGCXlMn7G
 t6GCpBZVGK+UjwYgYQmep+y6gZg0sltf4OBKHqG/mlAcrtFUyCCloRNi+dwwr6OnHtqANZyyMoF
 PHDHhrwJeaoepadonIOhywf7vGbNUGkOVRFHjcapUA8AgMgCPbsH+BzkbhUA9LVUf/GimZUq6nA
 yX3JVI+LFom/aKjgcFq4TZugfGrItdZwTLngGpL+jHODHLjJ8sUcfqYY6a9VtqvA0pMBnCmMi6s
 ewtRWFvASaO110DzY0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX/lmcgBUOwk3x
 BWhVOyikRtCee5n+RHKl4W0RymJI6NyGH4ahvrV/H0ovN1xNbqy0xpusbubySl6SgG2GKWWqcqq
 mZh1ALwuy6uArIWxFPoVKEctLK5cFfI=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d21d5 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=neInaOfeCdiQOmoNB5wA:9 a=4q_Ep0YlfIzoj5F8:21
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

On the Qualcomm Hawi and Maili SoCs, part of the CoreSight trace
hardware is owned by the Qualcomm Embedded Co-Processor (QECP). The
control registers of these blocks are protected by access control and
cannot be accessed from the application processor; the QECP firmware
programs them on request instead. The requests are carried by the
Qualcomm Debug Control Protocol (QDCP), a QMI service provided by the
QECP firmware.

Add a client library for QDCP, selected by the drivers of the
QECP-owned blocks. Each driver creates its own QMI client with
devm_qdcp_client_get(), passing the QMI service, version and instance
of the QDCP server, which are fixed by the platform firmware. The
server may register after the driver probes, so
qdcp_client_wait_for_service() lets a driver wait for it. The client is
released after the driver's remove callback, so that a driver can still
stop its block from there.

The firmware identifies each block by the base address of its
registers. The library provides:

 - requests common to all trace sources and sinks, taking their type:
   qdcp_source_set_atid() sets the trace ID of a source, and
   qdcp_source_{enable,disable}() and qdcp_sink_{enable,disable}()
   start and stop a source or a sink;

 - requests specific to a block type: qdcp_stm_set_port_mask() and
   qdcp_stm_get_param() for the STM, and qdcp_tmc_etr_configure(),
   qdcp_tmc_get_param() and qdcp_tmc_{begin,end}_read() for the TMC,
   which program the buffer mode, trace buffer and FFCR of an ETR, read
   TMC registers and parameters such as DEVID, STS and the read and
   write pointers, and flush and stop a TMC before its trace data is
   read.

The requests sleep and must not be issued from atomic context. A failed
or timed out request may still have been executed by the firmware, so
the caller has to stop the block again before releasing any resource
the block may still use.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/soc/qcom/Kconfig      |   10 +
 drivers/soc/qcom/Makefile     |    1 +
 drivers/soc/qcom/qcom_qdcp.c  | 1118 +++++++++++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/qdcp.h |  120 +++++
 4 files changed, 1249 insertions(+)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index 535c8619197b..6f20a0ecde0a 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -330,6 +330,16 @@ config QCOM_QMI_TMD
 	  TMD messaging and handles QMI communication with remote processors
 	  to exchange mitigation state and apply thermal mitigation requests.
 
+config QCOM_QDCP
+	tristate
+	depends on NET
+	select QCOM_QMI_HELPERS
+	help
+	  Client library for the Qualcomm Debug Control Protocol (QDCP), the
+	  QMI service used to control debug and trace blocks owned by the
+	  Qualcomm Embedded Co-Processor (QECP) firmware. Drivers for such
+	  blocks select it.
+
 config QCOM_UBWC_CONFIG
 	tristate
 	depends on QCOM_SMEM
diff --git a/drivers/soc/qcom/Makefile b/drivers/soc/qcom/Makefile
index bddd6f0a5836..5c2b4e1c67dc 100644
--- a/drivers/soc/qcom/Makefile
+++ b/drivers/soc/qcom/Makefile
@@ -17,6 +17,7 @@ CFLAGS_pmic_pdcharger_ulog.o	:=  -I$(src)
 obj-$(CONFIG_QCOM_QMI_TMD) += qmi_tmd.o
 obj-$(CONFIG_QCOM_QMI_HELPERS)	+= qmi_helpers.o
 qmi_helpers-y	+= qmi_encdec.o qmi_interface.o
+obj-$(CONFIG_QCOM_QDCP)	+= qcom_qdcp.o
 obj-$(CONFIG_QCOM_RAMP_CTRL)	+= ramp_controller.o
 obj-$(CONFIG_QCOM_RMTFS_MEM)	+= rmtfs_mem.o
 obj-$(CONFIG_QCOM_RPM_MASTER_STATS)	+= rpm_master_stats.o
diff --git a/drivers/soc/qcom/qcom_qdcp.c b/drivers/soc/qcom/qcom_qdcp.c
new file mode 100644
index 000000000000..28be1480e21e
--- /dev/null
+++ b/drivers/soc/qcom/qcom_qdcp.c
@@ -0,0 +1,1118 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Client library for the Qualcomm Debug Control Protocol (QDCP), the QMI
+ * service used to control debug and trace blocks owned by the Qualcomm
+ * Embedded Co-Processor (QECP) firmware.
+ */
+
+#include <linux/device.h>
+#include <linux/jiffies.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/soc/qcom/qdcp.h>
+#include <linux/soc/qcom/qmi.h>
+#include <linux/wait.h>
+
+#define QDCP_TIMEOUT_MS			10000
+#define QDCP_MAX_ATIDS			8
+
+#define QDCP_STM_SET_STATE		0x0003
+#define QDCP_STM_SET_PARAM		0x0007
+#define QDCP_STM_GET_PARAM		0x0008
+#define QDCP_TMC_SET_STATE		0x002b
+#define QDCP_TMC_ASSIGN_BUFFER		0x002d
+#define QDCP_TMC_BEGIN_READ		0x0030
+#define QDCP_TMC_END_READ		0x0032
+#define QDCP_TMC_SET_PARAM		0x0033
+#define QDCP_TMC_GET_PARAM		0x0034
+#define QDCP_ATID_SET			0x0036
+
+/*
+ * Maximum encoded request lengths. Each top level element is a TLV with a
+ * 1 byte type and a 2 byte length in front of its payload.
+ */
+#define QDCP_STATE_REQ_MAX_LEN			18
+#define QDCP_STM_SET_PARAM_REQ_MAX_LEN		25
+#define QDCP_STM_GET_PARAM_REQ_MAX_LEN		18
+#define QDCP_ATID_SET_REQ_MAX_LEN		30
+#define QDCP_TMC_ASSIGN_BUFFER_REQ_MAX_LEN	38
+#define QDCP_TMC_ID_REQ_MAX_LEN			11
+#define QDCP_TMC_SET_PARAM_REQ_MAX_LEN		29
+#define QDCP_TMC_GET_PARAM_REQ_MAX_LEN		18
+
+/*
+ * Maximum size of a message from the QDCP server, as defined by the QDCP
+ * interface, used as the size of the QMI receive buffer.
+ */
+#define QDCP_RECV_MAX_LEN			16401
+
+struct qdcp_trace_source_v01 {
+	s32 type;
+	u64 id;
+};
+
+/*
+ * Every QDCP response starts with the mandatory QMI result TLV;
+ * qdcp_send_resp() relies on that to check the result.
+ */
+struct qdcp_resp_v01 {
+	struct qmi_response_type_v01 resp;
+};
+
+struct qdcp_state_req_v01 {
+	u64 id;
+	s32 state;
+};
+
+struct qdcp_stm_set_param_req_v01 {
+	u64 source_id;
+	u32 param;
+	u32 value;
+};
+
+struct qdcp_stm_get_param_req_v01 {
+	u64 source_id;
+	u32 param;
+};
+
+struct qdcp_stm_get_param_resp_v01 {
+	struct qmi_response_type_v01 resp;
+	u8 value_valid;
+	u32 value;
+};
+
+struct qdcp_atid_set_req_v01 {
+	struct qdcp_trace_source_v01 trace_source;
+	u8 atids[QDCP_MAX_ATIDS];
+	u8 num_atids;
+};
+
+struct qdcp_tmc_buffer_v01 {
+	u64 paddr;
+	u64 iaddr;
+	u64 size;
+};
+
+struct qdcp_tmc_assign_buffer_req_v01 {
+	u64 tmc_id;
+	struct qdcp_tmc_buffer_v01 buffer;
+};
+
+struct qdcp_tmc_id_req_v01 {
+	u64 tmc_id;
+};
+
+struct qdcp_tmc_begin_read_resp_v01 {
+	struct qmi_response_type_v01 resp;
+	u8 write_ptr_valid;
+	u64 write_ptr;
+	u8 status_valid;
+	u32 status;
+};
+
+struct qdcp_tmc_set_param_req_v01 {
+	u64 tmc_id;
+	u32 param;
+	u64 value;
+};
+
+struct qdcp_tmc_get_param_req_v01 {
+	u64 tmc_id;
+	u32 param;
+};
+
+struct qdcp_tmc_get_param_resp_v01 {
+	struct qmi_response_type_v01 resp;
+	u8 value_valid;
+	u64 value;
+};
+
+static_assert(offsetof(struct qdcp_resp_v01, resp) == 0);
+static_assert(offsetof(struct qdcp_tmc_get_param_resp_v01, resp) == 0);
+static_assert(offsetof(struct qdcp_stm_get_param_resp_v01, resp) == 0);
+static_assert(offsetof(struct qdcp_tmc_begin_read_resp_v01, resp) == 0);
+
+/**
+ * struct qdcp_client - QDCP connection owned by a client device
+ * @dev:	client device.
+ * @qmi:	QMI handle.
+ * @lock:	protects @sq and @connected.
+ * @sq:		address of the QDCP server.
+ * @connected:	the QDCP server is available.
+ * @wait:	woken up when the QDCP server becomes available.
+ */
+struct qdcp_client {
+	struct device *dev;
+	struct qmi_handle qmi;
+	/* Protects @sq and @connected */
+	struct mutex lock;
+	struct sockaddr_qrtr sq;
+	bool connected;
+	wait_queue_head_t wait;
+};
+
+static const struct qmi_elem_info qdcp_resp_ei[] = {
+	{
+		.data_type = QMI_STRUCT,
+		.elem_len = 1,
+		.elem_size = sizeof(struct qmi_response_type_v01),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_resp_v01, resp),
+		.ei_array = qmi_response_type_v01_ei,
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_state_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_state_req_v01, id),
+	},
+	{
+		.data_type = QMI_SIGNED_4_BYTE_ENUM,
+		.elem_len = 1,
+		.elem_size = sizeof(s32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_state_req_v01, state),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_stm_set_param_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_stm_set_param_req_v01, source_id),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_stm_set_param_req_v01, param),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_stm_set_param_req_v01, value),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_trace_source_ei[] = {
+	{
+		.data_type = QMI_SIGNED_4_BYTE_ENUM,
+		.elem_len = 1,
+		.elem_size = sizeof(s32),
+		.array_type = NO_ARRAY,
+		.tlv_type = QMI_COMMON_TLV_TYPE,
+		.offset = offsetof(struct qdcp_trace_source_v01, type),
+	},
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = QMI_COMMON_TLV_TYPE,
+		.offset = offsetof(struct qdcp_trace_source_v01, id),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_atid_set_req_ei[] = {
+	{
+		.data_type = QMI_STRUCT,
+		.elem_len = 1,
+		.elem_size = sizeof(struct qdcp_trace_source_v01),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_atid_set_req_v01, trace_source),
+		.ei_array = qdcp_trace_source_ei,
+	},
+	{
+		.data_type = QMI_UNSIGNED_1_BYTE,
+		.elem_len = QDCP_MAX_ATIDS,
+		.elem_size = sizeof(u8),
+		.array_type = STATIC_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_atid_set_req_v01, atids),
+	},
+	{
+		.data_type = QMI_UNSIGNED_1_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u8),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_atid_set_req_v01, num_atids),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_tmc_buffer_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = QMI_COMMON_TLV_TYPE,
+		.offset = offsetof(struct qdcp_tmc_buffer_v01, paddr),
+	},
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = QMI_COMMON_TLV_TYPE,
+		.offset = offsetof(struct qdcp_tmc_buffer_v01, iaddr),
+	},
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = QMI_COMMON_TLV_TYPE,
+		.offset = offsetof(struct qdcp_tmc_buffer_v01, size),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_tmc_assign_buffer_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_tmc_assign_buffer_req_v01, tmc_id),
+	},
+	{
+		.data_type = QMI_STRUCT,
+		.elem_len = 1,
+		.elem_size = sizeof(struct qdcp_tmc_buffer_v01),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_tmc_assign_buffer_req_v01, buffer),
+		.ei_array = qdcp_tmc_buffer_ei,
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_tmc_get_param_resp_ei[] = {
+	{
+		.data_type = QMI_STRUCT,
+		.elem_len = 1,
+		.elem_size = sizeof(struct qmi_response_type_v01),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_tmc_get_param_resp_v01, resp),
+		.ei_array = qmi_response_type_v01_ei,
+	},
+	{
+		.data_type = QMI_OPT_FLAG,
+		.elem_len = 1,
+		.elem_size = sizeof(u8),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_tmc_get_param_resp_v01,
+				   value_valid),
+	},
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_tmc_get_param_resp_v01, value),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_tmc_set_param_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_tmc_set_param_req_v01, tmc_id),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_tmc_set_param_req_v01, param),
+	},
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_tmc_set_param_req_v01, value),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_tmc_get_param_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_tmc_get_param_req_v01, tmc_id),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_tmc_get_param_req_v01, param),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_stm_get_param_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_stm_get_param_req_v01, source_id),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_stm_get_param_req_v01, param),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_stm_get_param_resp_ei[] = {
+	{
+		.data_type = QMI_STRUCT,
+		.elem_len = 1,
+		.elem_size = sizeof(struct qmi_response_type_v01),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_stm_get_param_resp_v01, resp),
+		.ei_array = qmi_response_type_v01_ei,
+	},
+	{
+		.data_type = QMI_OPT_FLAG,
+		.elem_len = 1,
+		.elem_size = sizeof(u8),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_stm_get_param_resp_v01,
+				   value_valid),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_stm_get_param_resp_v01, value),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static const struct qmi_elem_info qdcp_tmc_id_req_ei[] = {
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x01,
+		.offset = offsetof(struct qdcp_tmc_id_req_v01, tmc_id),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+/*
+ * The write pointer and status in the reply are not used, but must be
+ * described as qmi_decode_message() rejects unknown mandatory TLVs.
+ */
+static const struct qmi_elem_info qdcp_tmc_begin_read_resp_ei[] = {
+	{
+		.data_type = QMI_STRUCT,
+		.elem_len = 1,
+		.elem_size = sizeof(struct qmi_response_type_v01),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x02,
+		.offset = offsetof(struct qdcp_tmc_begin_read_resp_v01, resp),
+		.ei_array = qmi_response_type_v01_ei,
+	},
+	{
+		.data_type = QMI_OPT_FLAG,
+		.elem_len = 1,
+		.elem_size = sizeof(u8),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_tmc_begin_read_resp_v01,
+				   write_ptr_valid),
+	},
+	{
+		.data_type = QMI_UNSIGNED_8_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u64),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x03,
+		.offset = offsetof(struct qdcp_tmc_begin_read_resp_v01, write_ptr),
+	},
+	{
+		.data_type = QMI_OPT_FLAG,
+		.elem_len = 1,
+		.elem_size = sizeof(u8),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x04,
+		.offset = offsetof(struct qdcp_tmc_begin_read_resp_v01,
+				   status_valid),
+	},
+	{
+		.data_type = QMI_UNSIGNED_4_BYTE,
+		.elem_len = 1,
+		.elem_size = sizeof(u32),
+		.array_type = NO_ARRAY,
+		.tlv_type = 0x04,
+		.offset = offsetof(struct qdcp_tmc_begin_read_resp_v01, status),
+	},
+	{
+		.data_type = QMI_EOTI,
+	},
+};
+
+static int qdcp_check_resp(struct qdcp_client *client,
+			   const struct qmi_response_type_v01 *resp)
+{
+	if (resp->result == QMI_RESULT_SUCCESS_V01)
+		return 0;
+
+	dev_err(client->dev, "QDCP request failed: result=%u error=%u\n",
+		resp->result, resp->error);
+	return -EIO;
+}
+
+static int qdcp_send_resp(struct qdcp_client *client, unsigned int msg_id,
+			  const struct qmi_elem_info *req_ei, const void *req,
+			  size_t req_len, const struct qmi_elem_info *resp_ei,
+			  void *resp, size_t resp_len)
+{
+	/* @resp starts with the QMI result TLV, see struct qdcp_resp_v01 */
+	struct qmi_response_type_v01 *qmi_resp = resp;
+	struct sockaddr_qrtr sq;
+	struct qmi_txn txn;
+	bool connected;
+	int ret;
+
+	/*
+	 * Don't hold the lock across qmi_txn_wait(): the server callbacks
+	 * take it on the QMI workqueue, which must also deliver the response.
+	 */
+	mutex_lock(&client->lock);
+	connected = client->connected;
+	sq = client->sq;
+	mutex_unlock(&client->lock);
+
+	if (!connected)
+		return -EAGAIN;
+
+	/*
+	 * qmi_decode_message() does not fail on a missing TLV, so poison the
+	 * result to make a reply without the result TLV read as a failure.
+	 */
+	memset(resp, 0, resp_len);
+	qmi_resp->result = QMI_RESULT_FAILURE_V01;
+	qmi_resp->error = QMI_ERR_MALFORMED_MSG_V01;
+
+	ret = qmi_txn_init(&client->qmi, &txn, resp_ei, resp);
+	if (ret < 0)
+		return ret;
+
+	ret = qmi_send_request(&client->qmi, &sq, &txn, msg_id, req_len,
+			       req_ei, req);
+	if (ret < 0) {
+		qmi_txn_cancel(&txn);
+		return ret;
+	}
+
+	ret = qmi_txn_wait(&txn, msecs_to_jiffies(QDCP_TIMEOUT_MS));
+	if (ret < 0)
+		return ret;
+
+	return qdcp_check_resp(client, qmi_resp);
+}
+
+static int qdcp_send(struct qdcp_client *client, unsigned int msg_id,
+		     const struct qmi_elem_info *req_ei, const void *req,
+		     size_t req_len)
+{
+	struct qdcp_resp_v01 resp;
+
+	return qdcp_send_resp(client, msg_id, req_ei, req, req_len,
+			      qdcp_resp_ei, &resp, sizeof(resp));
+}
+
+static int qdcp_set_state(struct qdcp_client *client, unsigned int msg_id,
+			  u64 id, bool enable)
+{
+	struct qdcp_state_req_v01 req = {
+		.id = id,
+		.state = enable,
+	};
+
+	return qdcp_send(client, msg_id, qdcp_state_req_ei, &req,
+			 QDCP_STATE_REQ_MAX_LEN);
+}
+
+static int qdcp_set_atid(struct qdcp_client *client,
+			 enum qdcp_source_type type, u64 source_id, u8 atid)
+{
+	struct qdcp_atid_set_req_v01 req = {
+		.trace_source = {
+			.type = type,
+			.id = source_id,
+		},
+		.atids = { atid },
+		.num_atids = 1,
+	};
+
+	return qdcp_send(client, QDCP_ATID_SET, qdcp_atid_set_req_ei, &req,
+			 QDCP_ATID_SET_REQ_MAX_LEN);
+}
+
+/* SET_STATE message of each source and sink type */
+static const u16 qdcp_source_set_state[] = {
+	[QDCP_SOURCE_STM]	= QDCP_STM_SET_STATE,
+};
+
+static const u16 qdcp_sink_set_state[] = {
+	[QDCP_SINK_ETR]		= QDCP_TMC_SET_STATE,
+};
+
+static unsigned int qdcp_source_msg(enum qdcp_source_type type)
+{
+	if (type >= ARRAY_SIZE(qdcp_source_set_state))
+		return 0;
+
+	return qdcp_source_set_state[type];
+}
+
+static unsigned int qdcp_sink_msg(enum qdcp_sink_type type)
+{
+	if (type >= ARRAY_SIZE(qdcp_sink_set_state))
+		return 0;
+
+	return qdcp_sink_set_state[type];
+}
+
+/**
+ * qdcp_source_set_atid() - set the trace ID of a firmware owned trace source
+ * @client:	QDCP client.
+ * @type:	type of the trace source.
+ * @source_id:	firmware identifier of the source, the base address of its
+ *		registers.
+ * @atid:	trace ID to tag the trace with, or 0 to clear it.
+ *
+ * Return: 0 on success, -EINVAL for an unknown @type, -EAGAIN if the QDCP
+ * server is not available, or another negative error code.
+ */
+int qdcp_source_set_atid(struct qdcp_client *client,
+			 enum qdcp_source_type type, u64 source_id, u8 atid)
+{
+	if (!qdcp_source_msg(type))
+		return -EINVAL;
+
+	return qdcp_set_atid(client, type, source_id, atid);
+}
+EXPORT_SYMBOL_GPL(qdcp_source_set_atid);
+
+/**
+ * qdcp_source_enable() - enable a firmware owned trace source
+ * @client:	QDCP client.
+ * @type:	type of the trace source.
+ * @source_id:	firmware identifier of the source, the base address of its
+ *		registers.
+ *
+ * The trace ID and any source specific configuration must be set before.
+ *
+ * Return: 0 on success, -EINVAL for an unknown @type, -EAGAIN if the QDCP
+ * server is not available, or another negative error code.
+ */
+int qdcp_source_enable(struct qdcp_client *client, enum qdcp_source_type type,
+		       u64 source_id)
+{
+	unsigned int msg_id = qdcp_source_msg(type);
+
+	if (!msg_id)
+		return -EINVAL;
+
+	return qdcp_set_state(client, msg_id, source_id, true);
+}
+EXPORT_SYMBOL_GPL(qdcp_source_enable);
+
+/**
+ * qdcp_source_disable() - disable a firmware owned trace source
+ * @client:	QDCP client.
+ * @type:	type of the trace source.
+ * @source_id:	firmware identifier of the source, the base address of its
+ *		registers.
+ *
+ * Return: 0 once firmware confirmed the source is stopped, -EINVAL for an
+ * unknown @type, or another negative error code.
+ */
+int qdcp_source_disable(struct qdcp_client *client, enum qdcp_source_type type,
+			u64 source_id)
+{
+	unsigned int msg_id = qdcp_source_msg(type);
+
+	if (!msg_id)
+		return -EINVAL;
+
+	return qdcp_set_state(client, msg_id, source_id, false);
+}
+EXPORT_SYMBOL_GPL(qdcp_source_disable);
+
+/**
+ * qdcp_stm_set_port_mask() - set the stimulus ports of a firmware owned STM
+ * @client:	QDCP client.
+ * @source_id:	firmware identifier of the STM, the base address of its
+ *		registers.
+ * @port_mask:	stimulus port enable mask, 0 disables all the ports.
+ *
+ * Return: 0 on success, -EAGAIN if the QDCP server is not available, or
+ * another negative error code.
+ */
+int qdcp_stm_set_port_mask(struct qdcp_client *client, u64 source_id,
+			   u32 port_mask)
+{
+	struct qdcp_stm_set_param_req_v01 req = {
+		.source_id = source_id,
+		.param = QDCP_STM_PARAM_PORT_ENABLE,
+		.value = port_mask,
+	};
+
+	return qdcp_send(client, QDCP_STM_SET_PARAM, qdcp_stm_set_param_req_ei,
+			 &req, QDCP_STM_SET_PARAM_REQ_MAX_LEN);
+}
+EXPORT_SYMBOL_GPL(qdcp_stm_set_port_mask);
+
+/**
+ * qdcp_stm_get_param() - read an STM parameter from firmware
+ * @client:	QDCP client.
+ * @source_id:	firmware identifier of the STM, the base address of its
+ *		registers.
+ * @param:	parameter to read.
+ * @value:	returned parameter value.
+ *
+ * Return: 0 on success, -EAGAIN if the QDCP server is not available,
+ * -EPROTO if the reply has no value, or another negative error code.
+ */
+int qdcp_stm_get_param(struct qdcp_client *client, u64 source_id,
+		       enum qdcp_stm_param param, u32 *value)
+{
+	struct qdcp_stm_get_param_req_v01 req = {
+		.source_id = source_id,
+		.param = param,
+	};
+	struct qdcp_stm_get_param_resp_v01 resp;
+	int ret;
+
+	ret = qdcp_send_resp(client, QDCP_STM_GET_PARAM,
+			     qdcp_stm_get_param_req_ei, &req,
+			     QDCP_STM_GET_PARAM_REQ_MAX_LEN,
+			     qdcp_stm_get_param_resp_ei, &resp, sizeof(resp));
+	if (ret)
+		return ret;
+
+	if (!resp.value_valid)
+		return -EPROTO;
+
+	*value = resp.value;
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qdcp_stm_get_param);
+
+/**
+ * qdcp_sink_enable() - enable a firmware owned trace sink
+ * @client:	QDCP client.
+ * @type:	type of the trace sink.
+ * @sink_id:	firmware identifier of the sink, the base address of its
+ *		registers.
+ *
+ * Any sink specific configuration must be done before. A failed or timed
+ * out request may still have been executed by firmware, so the caller must
+ * call qdcp_sink_disable() before releasing the resources used by the sink.
+ *
+ * Return: 0 on success, -EINVAL for an unknown @type, -EAGAIN if the QDCP
+ * server is not available, or another negative error code.
+ */
+int qdcp_sink_enable(struct qdcp_client *client, enum qdcp_sink_type type,
+		     u64 sink_id)
+{
+	unsigned int msg_id = qdcp_sink_msg(type);
+
+	if (!msg_id)
+		return -EINVAL;
+
+	return qdcp_set_state(client, msg_id, sink_id, true);
+}
+EXPORT_SYMBOL_GPL(qdcp_sink_enable);
+
+/**
+ * qdcp_sink_disable() - disable a firmware owned trace sink
+ * @client:	QDCP client.
+ * @type:	type of the trace sink.
+ * @sink_id:	firmware identifier of the sink, the base address of its
+ *		registers.
+ *
+ * Return: 0 once firmware confirmed the sink is stopped, -EINVAL for an
+ * unknown @type, or another negative error code, in which case firmware may
+ * still be using the resources of the sink, such as its trace buffer.
+ */
+int qdcp_sink_disable(struct qdcp_client *client, enum qdcp_sink_type type,
+		      u64 sink_id)
+{
+	unsigned int msg_id = qdcp_sink_msg(type);
+
+	if (!msg_id)
+		return -EINVAL;
+
+	return qdcp_set_state(client, msg_id, sink_id, false);
+}
+EXPORT_SYMBOL_GPL(qdcp_sink_disable);
+
+static int qdcp_tmc_set_param(struct qdcp_client *client, u64 tmc_id,
+			      enum qdcp_tmc_param param, u64 value)
+{
+	struct qdcp_tmc_set_param_req_v01 req = {
+		.tmc_id = tmc_id,
+		.param = param,
+		.value = value,
+	};
+
+	return qdcp_send(client, QDCP_TMC_SET_PARAM, qdcp_tmc_set_param_req_ei,
+			 &req, QDCP_TMC_SET_PARAM_REQ_MAX_LEN);
+}
+
+/**
+ * qdcp_tmc_get_param() - read a TMC parameter from firmware
+ * @client:	QDCP client.
+ * @tmc_id:	firmware identifier of the TMC, the base address of its
+ *		registers.
+ * @param:	parameter to read.
+ * @value:	returned parameter value.
+ *
+ * Return: 0 on success, -EAGAIN if the QDCP server is not available,
+ * -EPROTO if the reply has no value, or another negative error code.
+ */
+int qdcp_tmc_get_param(struct qdcp_client *client, u64 tmc_id,
+		       enum qdcp_tmc_param param, u64 *value)
+{
+	struct qdcp_tmc_get_param_req_v01 req = {
+		.tmc_id = tmc_id,
+		.param = param,
+	};
+	struct qdcp_tmc_get_param_resp_v01 resp;
+	int ret;
+
+	ret = qdcp_send_resp(client, QDCP_TMC_GET_PARAM,
+			     qdcp_tmc_get_param_req_ei, &req,
+			     QDCP_TMC_GET_PARAM_REQ_MAX_LEN,
+			     qdcp_tmc_get_param_resp_ei, &resp, sizeof(resp));
+	if (ret)
+		return ret;
+
+	if (!resp.value_valid)
+		return -EPROTO;
+
+	*value = resp.value;
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qdcp_tmc_get_param);
+
+static int qdcp_tmc_assign_buffer(struct qdcp_client *client, u64 tmc_id,
+				  phys_addr_t paddr, dma_addr_t iaddr,
+				  size_t size)
+{
+	struct qdcp_tmc_assign_buffer_req_v01 req = {
+		.tmc_id = tmc_id,
+		.buffer = {
+			.paddr = paddr,
+			.iaddr = iaddr,
+			.size = size,
+		},
+	};
+
+	return qdcp_send(client, QDCP_TMC_ASSIGN_BUFFER,
+			 qdcp_tmc_assign_buffer_req_ei, &req,
+			 QDCP_TMC_ASSIGN_BUFFER_REQ_MAX_LEN);
+}
+
+/**
+ * qdcp_tmc_etr_configure() - configure a firmware owned TMC ETR
+ * @client:	QDCP client.
+ * @tmc_id:	firmware identifier of the TMC, the base address of its
+ *		registers.
+ * @cfg:	ETR configuration.
+ *
+ * Program the buffer mode, the trace buffer and the FFCR. The ETR is then
+ * enabled with qdcp_sink_enable(). The configuration is not rolled back on
+ * failure.
+ *
+ * Return: 0 on success, -EAGAIN if the QDCP server is not available, or
+ * another negative error code.
+ */
+int qdcp_tmc_etr_configure(struct qdcp_client *client, u64 tmc_id,
+			   const struct qdcp_tmc_cfg *cfg)
+{
+	int ret;
+
+	ret = qdcp_tmc_set_param(client, tmc_id, QDCP_TMC_PARAM_SG_MODE,
+				 cfg->sg_mode);
+	if (ret)
+		return ret;
+
+	ret = qdcp_tmc_assign_buffer(client, tmc_id, cfg->paddr, cfg->iaddr,
+				     cfg->size);
+	if (ret)
+		return ret;
+
+	return qdcp_tmc_set_param(client, tmc_id, QDCP_TMC_PARAM_FFCR,
+				  cfg->ffcr);
+}
+EXPORT_SYMBOL_GPL(qdcp_tmc_etr_configure);
+
+static int qdcp_tmc_send_id(struct qdcp_client *client, unsigned int msg_id,
+			    u64 tmc_id, const struct qmi_elem_info *resp_ei,
+			    void *resp, size_t resp_len)
+{
+	struct qdcp_tmc_id_req_v01 req = {
+		.tmc_id = tmc_id,
+	};
+
+	return qdcp_send_resp(client, msg_id, qdcp_tmc_id_req_ei, &req,
+			      QDCP_TMC_ID_REQ_MAX_LEN, resp_ei, resp, resp_len);
+}
+
+/**
+ * qdcp_tmc_begin_read() - flush and stop a firmware owned TMC for reading
+ * @client:	QDCP client.
+ * @tmc_id:	firmware identifier of the TMC, the base address of its
+ *		registers.
+ *
+ * Flush and stop the TMC, so that its read and write pointers describe the
+ * trace data. qdcp_tmc_end_read() is called before the TMC is enabled again
+ * for the same session.
+ *
+ * Return: 0 on success, -EAGAIN if the QDCP server is not available, or
+ * another negative error code.
+ */
+int qdcp_tmc_begin_read(struct qdcp_client *client, u64 tmc_id)
+{
+	struct qdcp_tmc_begin_read_resp_v01 resp;
+
+	return qdcp_tmc_send_id(client, QDCP_TMC_BEGIN_READ, tmc_id,
+				qdcp_tmc_begin_read_resp_ei, &resp,
+				sizeof(resp));
+}
+EXPORT_SYMBOL_GPL(qdcp_tmc_begin_read);
+
+/**
+ * qdcp_tmc_end_read() - end reading a firmware owned TMC
+ * @client:	QDCP client.
+ * @tmc_id:	firmware identifier of the TMC, the base address of its
+ *		registers.
+ *
+ * Return: 0 on success, -EAGAIN if the QDCP server is not available, or
+ * another negative error code.
+ */
+int qdcp_tmc_end_read(struct qdcp_client *client, u64 tmc_id)
+{
+	struct qdcp_resp_v01 resp;
+
+	return qdcp_tmc_send_id(client, QDCP_TMC_END_READ, tmc_id,
+				qdcp_resp_ei, &resp, sizeof(resp));
+}
+EXPORT_SYMBOL_GPL(qdcp_tmc_end_read);
+
+static int qdcp_new_server(struct qmi_handle *qmi, struct qmi_service *svc)
+{
+	struct qdcp_client *client = container_of(qmi, struct qdcp_client,
+						  qmi);
+
+	mutex_lock(&client->lock);
+	client->sq.sq_family = AF_QIPCRTR;
+	client->sq.sq_node = svc->node;
+	client->sq.sq_port = svc->port;
+	WRITE_ONCE(client->connected, true);
+	svc->priv = client;
+	mutex_unlock(&client->lock);
+
+	wake_up_all(&client->wait);
+	dev_dbg(client->dev, "QDCP server %u:%u available\n", svc->node,
+		svc->port);
+	return 0;
+}
+
+static void qdcp_del_server(struct qmi_handle *qmi, struct qmi_service *svc)
+{
+	struct qdcp_client *client = svc->priv;
+
+	if (!client)
+		return;
+
+	mutex_lock(&client->lock);
+	/*
+	 * A firmware restart can announce the new server before the old one
+	 * is removed, so only disconnect if this is the current server.
+	 */
+	if (client->connected && client->sq.sq_node == svc->node &&
+	    client->sq.sq_port == svc->port) {
+		WRITE_ONCE(client->connected, false);
+		memset(&client->sq, 0, sizeof(client->sq));
+		dev_dbg(client->dev, "QDCP server %u:%u removed\n", svc->node,
+			svc->port);
+	}
+	mutex_unlock(&client->lock);
+}
+
+static void qdcp_net_reset(struct qmi_handle *qmi)
+{
+	struct qdcp_client *client = container_of(qmi, struct qdcp_client,
+						  qmi);
+
+	mutex_lock(&client->lock);
+	WRITE_ONCE(client->connected, false);
+	memset(&client->sq, 0, sizeof(client->sq));
+	mutex_unlock(&client->lock);
+}
+
+static const struct qmi_ops qdcp_qmi_ops = {
+	.new_server = qdcp_new_server,
+	.del_server = qdcp_del_server,
+	.net_reset = qdcp_net_reset,
+};
+
+static void qdcp_client_release(void *data)
+{
+	struct qdcp_client *client = data;
+
+	qmi_handle_release(&client->qmi);
+}
+
+/**
+ * devm_qdcp_client_get() - create a QDCP client for a device
+ * @dev:	client device.
+ * @svc:	QDCP service to connect to.
+ *
+ * Create a QMI handle and look up the QDCP server described by @svc. The
+ * server may become available later, see qdcp_client_wait_for_service().
+ * The client is released when @dev is unbound, after its remove callback,
+ * so the driver can still stop the blocks it controls from there.
+ *
+ * Return: the client, or an error pointer on failure.
+ */
+struct qdcp_client *devm_qdcp_client_get(struct device *dev,
+					 const struct qdcp_service *svc)
+{
+	struct qdcp_client *client;
+	int ret;
+
+	client = devm_kzalloc(dev, sizeof(*client), GFP_KERNEL);
+	if (!client)
+		return ERR_PTR(-ENOMEM);
+
+	client->dev = dev;
+	init_waitqueue_head(&client->wait);
+	ret = devm_mutex_init(dev, &client->lock);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = qmi_handle_init(&client->qmi, QDCP_RECV_MAX_LEN, &qdcp_qmi_ops,
+			      NULL);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = devm_add_action_or_reset(dev, qdcp_client_release, client);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = qmi_add_lookup(&client->qmi, svc->service_id, svc->version,
+			     svc->instance_id);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return client;
+}
+EXPORT_SYMBOL_GPL(devm_qdcp_client_get);
+
+/**
+ * qdcp_client_wait_for_service() - wait for the QDCP server
+ * @client:	QDCP client.
+ * @timeout_ms:	maximum time to wait in milliseconds.
+ *
+ * Return: 0 if the server is available, -ETIMEDOUT otherwise.
+ */
+int qdcp_client_wait_for_service(struct qdcp_client *client,
+				 unsigned int timeout_ms)
+{
+	if (!wait_event_timeout(client->wait, READ_ONCE(client->connected),
+				msecs_to_jiffies(timeout_ms)))
+		return -ETIMEDOUT;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qdcp_client_wait_for_service);
+
+MODULE_DESCRIPTION("Qualcomm Debug Control Protocol client library");
+MODULE_LICENSE("GPL");
diff --git a/include/linux/soc/qcom/qdcp.h b/include/linux/soc/qcom/qdcp.h
new file mode 100644
index 000000000000..4218a9ff63c6
--- /dev/null
+++ b/include/linux/soc/qcom/qdcp.h
@@ -0,0 +1,120 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _LINUX_SOC_QCOM_QDCP_H
+#define _LINUX_SOC_QCOM_QDCP_H
+
+#include <linux/types.h>
+
+struct device;
+struct qdcp_client;
+
+/**
+ * struct qdcp_service - QMI service implementing QDCP for a set of blocks
+ * @service_id:	QMI service identifier.
+ * @version:	QMI service version.
+ * @instance_id: QMI service instance identifier.
+ *
+ * The service is fixed by the platform firmware, so drivers provide it
+ * from their SoC specific match data. The blocks controlled through the
+ * service are identified by the base address of their registers: the
+ * source ID of a trace source such as the STM, and the TMC ID of a TMC.
+ */
+struct qdcp_service {
+	u32 service_id;
+	u32 version;
+	u32 instance_id;
+};
+
+/**
+ * enum qdcp_source_type - firmware owned trace source types
+ * @QDCP_SOURCE_STM:	System Trace Macrocell.
+ *
+ * The values are used by the firmware to identify the type of a source.
+ */
+enum qdcp_source_type {
+	QDCP_SOURCE_STM = 0,
+};
+
+/**
+ * enum qdcp_sink_type - firmware owned trace sink types
+ * @QDCP_SINK_ETR:	TMC configured as an Embedded Trace Router.
+ */
+enum qdcp_sink_type {
+	QDCP_SINK_ETR,
+};
+
+/*
+ * QDCP STM parameter identifiers used in QDCP_STM_GET_PARAM/SET_PARAM
+ * requests. Register parameters use the offset of the STM register, the
+ * firmware reads or writes the register on behalf of the caller.
+ */
+enum qdcp_stm_param {
+	QDCP_STM_PARAM_SPFEAT2R = 0xea4,
+	QDCP_STM_PARAM_DEVID = 0xfc8,
+	QDCP_STM_PARAM_PORT_ENABLE = 0x1002,
+};
+
+/*
+ * QDCP TMC parameter identifiers used in QDCP_TMC_GET_PARAM/SET_PARAM
+ * requests. Register parameters use the offset of the TMC register, the
+ * firmware reads or writes the register on behalf of the caller. SG_MODE,
+ * RRP and RWP are firmware only parameter IDs.
+ */
+enum qdcp_tmc_param {
+	QDCP_TMC_PARAM_STS = 0x00c,
+	QDCP_TMC_PARAM_TRG = 0x01c,
+	QDCP_TMC_PARAM_FFCR = 0x304,
+	QDCP_TMC_PARAM_AUTHSTATUS = 0xfb8,
+	QDCP_TMC_PARAM_DEVID = 0xfc8,
+	QDCP_TMC_PARAM_SG_MODE = 0x1002,
+	QDCP_TMC_PARAM_RRP = 0x1003,
+	QDCP_TMC_PARAM_RWP = 0x1004,
+};
+
+/**
+ * struct qdcp_tmc_cfg - TMC ETR configuration passed to firmware
+ * @paddr:	physical address of the trace buffer.
+ * @iaddr:	DMA address of the trace buffer as seen by the ETR.
+ * @size:	size of the trace buffer in bytes.
+ * @sg_mode:	the buffer uses the TMC ETR scatter-gather table format.
+ * @ffcr:	formatter and flush control register value.
+ */
+struct qdcp_tmc_cfg {
+	phys_addr_t paddr;
+	dma_addr_t iaddr;
+	size_t size;
+	bool sg_mode;
+	u32 ffcr;
+};
+
+struct qdcp_client *devm_qdcp_client_get(struct device *dev,
+					 const struct qdcp_service *svc);
+int qdcp_client_wait_for_service(struct qdcp_client *client,
+				 unsigned int timeout_ms);
+
+int qdcp_source_set_atid(struct qdcp_client *client,
+			 enum qdcp_source_type type, u64 source_id, u8 atid);
+int qdcp_source_enable(struct qdcp_client *client, enum qdcp_source_type type,
+		       u64 source_id);
+int qdcp_source_disable(struct qdcp_client *client, enum qdcp_source_type type,
+			u64 source_id);
+int qdcp_stm_set_port_mask(struct qdcp_client *client, u64 source_id,
+			   u32 port_mask);
+int qdcp_stm_get_param(struct qdcp_client *client, u64 source_id,
+		       enum qdcp_stm_param param, u32 *value);
+
+int qdcp_sink_enable(struct qdcp_client *client, enum qdcp_sink_type type,
+		     u64 sink_id);
+int qdcp_sink_disable(struct qdcp_client *client, enum qdcp_sink_type type,
+		      u64 sink_id);
+int qdcp_tmc_etr_configure(struct qdcp_client *client, u64 tmc_id,
+			   const struct qdcp_tmc_cfg *cfg);
+int qdcp_tmc_get_param(struct qdcp_client *client, u64 tmc_id,
+		       enum qdcp_tmc_param param, u64 *value);
+int qdcp_tmc_begin_read(struct qdcp_client *client, u64 tmc_id);
+int qdcp_tmc_end_read(struct qdcp_client *client, u64 tmc_id);
+
+#endif

-- 
2.34.1

