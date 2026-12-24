Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118796;
	b=jimnSzhfk/nOIGaFkup5mT0CD+0etar+XSixUVf6+ZHj9gUwfYUl/IiYDDsvtoZBglfD
	 XoIRpz2RE7k6M4oTSzO8gUfKATYUAl7iY/HQWfajGRv2Y2Qfbw9f6ftRqLvIyJJpTF3hL
	 yL0EKwDPBm7IpZNwiTiwS30MQ9mya+MN4QJSGx+RjMcjmuHIZdTpShTWKyj8UnAIB9Ttf
	 2epdEmgVBabq2jcKtwuxl5cUkN3tskHVzZACDCv6CKmUO8FXSYSnxYWMaAiW8V/YpeICx
	 i3wuS9PgoBoBTLeVAZAVrxEQ+GCKqFBIvzd2EAdlBCkXcmrXhY2Vrkscx5LMQR8Ub3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
	b=cesQucJekAdf5MZoNt+WqvyuQ6MLaBka1/2SOXdcKqnXbW/H1C9utDpzAYg5RIKslesR
	 dcfY9JL/Vr5s1aIaOPNB4Ujgwdhs6TZzdMaTC8Zsz8vLUKw/2ccLk+/14n+69OY8bVXa9
	 mH247VP9DZTlkPTKcsodPqro7oviyg/Fc2cVWsnGmzp1WJ1M8G+dv1uJAKlHrKETs01Hm
	 2mnwihN/ShgGMvH3KxBT1BlCLNdb3110uMAnMdfaG9MjL94JqGwjnIjqS9Sho95SAu5x+
	 hCTg3kmFr8cUKVcwC18mO8JIm0F+x9/qHHR1ZR3s3iXi2UV2Ui91RDDNE9GA8PrPhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cr+Tm1DY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FDE606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+p5PvG7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cr+Tm1DY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3JiP2701685
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=; b=T+p5PvG74yfZQgVo
	pU5nYsl9I4LcakLWKnlEi47AjtBZA3O3Kwl2AT3Zm0LFlkADXXD5FAP4IWtlCL3z
	13yWnJbicjSzZOVZNOuSiEWgzSh2rCDY9M6a+/913wv04DSntGXKI8nz5paFUYXz
	fPlcqI6XWEZB4X8yAZPnV6efz0n8EzWFkKKexDls4erjGfFch8iJg2rt8YnoEzEF
	WWdDnwjJrpmI/1vsEhlEetxlflJMiFAlcpaXWa0rJPSXBSZEFnMhcKLqwZig9QQA
	k6CdO2uyfsfsg+Ycq2Of1QvneH581AmS0ZFdeTUIEs9B0+pyY8FOvAzayranhIvC
	civ69g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndgeyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso2757792a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118795; x=1798723595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=cr+Tm1DY2OA8qO5YDty1gmeYLynP2gn/C7iAK7Vlt2eh+sRuNvkI9MekmAUU/nuD3i
         vrq8GRKdwkwL3qZzwwjDXOJZmPo2F5PLvVYTKkU1YKmbzvEwco4DXfnpldSAgTkl0rpe
         xL9I/hjr7HRRGTpSc+g/8PNjtCsGHfK0Zz7DL96typVH5t1YMohd4jBMComFLMRH5xmS
         aktN5Q6zkGRC9MSFrg87LQZ52uW40KIrYdOFb0iGqerY3hQa5rBL+GBR0JtdQpuboCmz
         x5CXhNsAUIOB0BYOqposctOV+P/2IJVcQKUhvIuTQVpYCjdY26RfenHRGxlZJswQ/+PP
         QaIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118795; x=1798723595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bx4SE8N/btwgQqSDimwWyv5xP+V6oMSgqKWdAjOZy5I=;
        b=zhIyjCeNF1hFHxkh/0+UZ3Ucbt3ChKegJEXAswpKXPqcJf0GViN2Obu++4nVHJyuAJ
         uHM9hOrVWEqJAJ7CqW77002rzG5dfnbZEFJrMWFrWuDScsYfc+5O7Gk+C9+Kzv/qfQPc
         EGFarsjyrmy/0H8Eg8b3u9LHloi/gxCclOesKx2ln+tIDawuJdX28jybZVKstyYXq1AZ
         q8qNrDy0RXbCkCCdnbULwwyV75L29+I7kCB/jubr9l2TvOxEG6ai7E2f6/2h6aVDEtjY
         WklpSDNxTtPOhjzq6AY5Qoyv0UWkzlhDIX5rESFk6cvNCx6Dc7i5GvZtPeQXJi9dXrq0
         BVew==
X-Forwarded-Encrypted: i=1; AL+hErELxcoyZ3YIZtc3z/STHsKdW5xgbT3DM8LLS3GV/WKWI2SBWcpY9ZyDZaqRlSZumiDfrdVTXUAT7E9wcXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM9r+kXH38P+OeQglIb3r0juocFxriI9D/VMlnrNC7CWvxjuMg
	2GEkX6dzVsfc3BsZrYbpsOdxhIlZQlo6l5sn3rVx9ynkcWBimPLSYj9kOo6lYl/vjZSgVthLnDr
	763LBXaqO0CKH3oFT84X2liO/mubIJ+Fcwtv3ui3pk4lLQOGSl45qQqzUnHPmx9AruK0=
X-Gm-Gg: AZFdTZdEW7Fzra3WVg9990Yv4j4FN5iZMDKqHnVKSylwiaILaF9qFo+Mg+nyCpmY1dx
	lpf0wSjzNRO/d6jAlzQ3utznh6mBzMoaQ1Oy1KV661tdjSDAZbCRrgV52qwHjFQrxKDxLDCob+E
	ebwgCONnOOhASQ1Vx0Ke50/rgYdFGn0UBHNkgRFV7/s4b5SQhrsYTIeBX2RJcns+weyujDQffLk
	SvUUVK1O33sz6NrSnH3sohQugkSRwg4WgpvaaOSqur6f4Hxwq5rTs5ABEwrLVRK9w2EEGozPJD5
	3aoebx8GdSelgwc2Lnvkt5kcvUtDk3FmJjGnp3BwzEeoxzRNAfr1orMB3vACnGIjFwvjEO5Xrqi
	YDiDINfKILJ5q8Gd64P55x9gpcjeRO2PAZG+aCTgQrqlFRG4KjQLQV1Bdn5kKXxicuoydOudtAu
	sO827ySMpWorbGoEikY2TFHDeUYgB1LkNXlIbN3wZBm53KGScQ/bKLTfnhNFEbsePbjELvsiNS5
	0PxPIEFrA==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7197039a91.8.1798118794985;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr7196999a91.8.1798118794284;
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:34 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:52 +0530
Subject: [PATCH RFC 2/4] dt-bindings: mailbox: qcom-cpucp: add channel and
 region encoding macro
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
Message-Id: <20261224-mbox-v1-2-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1314;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=lS1p6aHLEfHk28p9d/ol5vjYw6CNpIKHC/+O4tDpiFs=;
 b=Ex1ff+vKAQdGp+bhV7svNjkiGvRvKsfKb9yQ5RXF6N+rklgjraqi/0zhNa6W4hly//JZDyDcJ
 1zukVqYwgD2BvQllMnuJc78bmuDsCRU6v4LbVlDUu6Pzfw3FORLTQaV
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX4B66PldXYVxq
 CcYvwOgSJ8g8BAM/riFl6VzOYaGbcC7zIGFq8tS0gvMIdHAhmxcrvmmVUEkdjPDqpHaUC73mors
 SasjneqiGy5tqh3GWK7l9pMcqKrcmEQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX51Pa0L6tgtIW
 WlNal41fNv1WaMW6t7dD/GPb2MUECQsZIOtho1CT6SdmFeddR8AzwAF/hUDUYR5ApTxI/7Z2nNt
 okmdbZvxudwr/e7J9mf7m2zX3iBwEzJbqgeYwk/U/q9Jp8KPlJVyHbrhhaW8R2fuHtcfeky1Czu
 b9wh2S5Z9b29VsC7SN4hyOg+gGm0nVn4RVDU5GFkYSAD/5KHmDWsjvk8iFIk2BNWKF5BtCIpNf4
 4kjS+TZhGMTC2HHZo2eU1gwq0M9Ts7NZDi+AGer/W7iytUc+27lzpenrCtBUPnfQqc4J3U+wbFj
 SpYWoyy+X7qt41wAQy3u3VgSA2dgUApJdg8YSRj1dNCCKNfeeQGpZx83RlCGGzDdg/qJlRpvh+J
 jhWcAZmhlJxIhFjood1iotZhuL8cGLQVsTk6shJRYmzBwAu2LiJ9y2Vmu9HbQZMkUTME64alMsi
 +Fk3URDkTVaVDjIdKpw==
X-Proofpoint-GUID: H76DXLr3Hv-R28atgf5N5MfT1ZzZCHc_
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2d1d8b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=p_bnyQuBQKFXe1mSOP0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: H76DXLr3Hv-R28atgf5N5MfT1ZzZCHc_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Added macro to help encode desired channel and region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 MAINTAINERS                              |  1 +
 include/dt-bindings/mailbox/qcom-cpucp.h | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 46c416cadacd..d4e8fad2668f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23117,6 +23117,7 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
 F:	drivers/mailbox/qcom-cpucp-mbox.c
+F:	include/dt-bindings/mailbox/qcom-cpucp.h
 
 QUALCOMM CPUFREQ DRIVER MSM8996/APQ8096
 M:	Ilia Lin <ilia.lin@kernel.org>
diff --git a/include/dt-bindings/mailbox/qcom-cpucp.h b/include/dt-bindings/mailbox/qcom-cpucp.h
new file mode 100644
index 000000000000..8961d9e3ff9e
--- /dev/null
+++ b/include/dt-bindings/mailbox/qcom-cpucp.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+
+#ifndef __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+#define __DT_BINDINGS_MAILBOX_QCOM_CPUCP_H
+
+#define QCOM_CPUCP_MBOX_CHAN_MASK		0xff
+#define QCOM_CPUCP_MBOX_REGION_SHIFT		8
+#define QCOM_CPUCP_MBOX_CHAN(region, channel) \
+	(((region) << QCOM_CPUCP_MBOX_REGION_SHIFT) | (channel))
+
+#endif

-- 
2.43.0

