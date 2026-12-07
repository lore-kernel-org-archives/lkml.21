Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619638;
	b=BuTMqW6qTlImHmM8fTQc9gNGcuK5YK573lQVDU+tA+pnMtxH9pGxwqWuyLAAt1bvjnud
	 l/UxGT86/ACqOuSCJwO7V95gQw7sjXXABmYz+qytBd1q0Y+9kv97d2uYBLFHjgCkfHUvS
	 hcLQQgNRV6flFYHrpqzjhdCQRxkvYslkbRtt0RjUF4Am65cAaUHqnLQRKnYV326QstVuA
	 tmZpM6sWhWUNERwGdIEpJ+kn6vLJ7G2lvaOvxvF0EIbR09/xTMp19hQF7czaxWyqQ+3Cn
	 lDM9Gxy3Uh+rvUQ0EiLWsmEId6zx5rymwTgEBQN3A5a2dNMPu8Fk6mUObqhB5TvlPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
	b=npNWtmjqq1l9V3seA7ftUuidLnNLYE4QbczHNwqa8ERLqOlFvw3XtgIJk6R186GXSE5k
	 xZUcZChKW3qRGvfiMAhpERwtARDi9jlxmxp8bjWNi+2BcqqVZb/FxFHWYAqjoEaA1Pdo9
	 jIukO/Q9wHnBhDZJh2gu5ZvvYvsrnNtdXXGuzPG22b+qrNJqjXjAEqBFOBU9Xf9LdkT+I
	 m6iaQro9rLTm3Zf+n51vNK7bk4/1AsGvZ7DjgJfCAyb8OOzwByeE9sR5CoB+FILj0N+fd
	 3m1VSndYFauslQqaZw1YTe0WCdqC9hCDYhQyO+/d9Z/6mKY40vqX+zy9kPA5RjM/hAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxc7VyFv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhOBsjUQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D56606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D56606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxc7VyFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhOBsjUQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Iki2916517
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=; b=mxc7VyFvzWAmnB/t
	NSkE2DbiIWswROSvwHFzAYmNk6Ozr5bFcWAyfK3FluoXLeVzoxu748AKtxGv/81H
	JAz1PUi3B2OBCrHM6ObScDWo5f3/EXzfwy33udHkJZWhhFYkovLFn5pLlqzUzEij
	W/sa3FiUqqvLrthQUIQ2BpXshHuDGoJ1JUJkNNiKcAcPTJuK+Kj7izob5Gi8LOFB
	tkXkvdRj3nRd2Dcro70PqIdq9DMQYnDQVKHI/9GIvr8kOG70xy6j1ZoA3OQkf2Tm
	9pxgteXPrkkK2KM+AF4jxNVhrqdmEOkwv59JBHU1f6CNJ/sj2ganYmLv89BrI5dS
	ZpO8yw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4wsj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso2825008a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
        b=dhOBsjUQb1885gNx62sG/OspJ9t/r3UP4Z9Lz/Y6CKRRPAqbqDbDpd7tzEM9eRBxG5
         edGwA2RchI+PJh4VdfDJl5agUZheWnCPu6TxSAX64OlLEAFfzEuXzYXHqZ83rzdQ9BuX
         nxco6GlLsC7JnsYcNLh+D+eqoUXIRCm2GHDRe6tzSBtzvzaTMyYCXgPl0yoxKbKn/XdS
         UiKo3fCzIZpccFshxJoDXVFfm8fNlsmAK5DWMrc137lWTWmxD8WkyBBr6bspzZcJ1kbN
         vjHgwNwyvrUaCZFUlNaqvxvDwrpHKnCL26PxVvxWVIdIbZat+aEYZ32pl145FVQliVYq
         A1kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619636; x=1797224436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
        b=eBaLNMHHkrZ12bK7v/oZWuMg14THPSe8N16tJWrkWd1w+wK39RWu3Qxk83s9lmba8X
         jv+5W07XFD+cqCtGxj3l3T7kP+QFrLhPgFbH2i9VYdnKcOdbfjJeAazK1fpCH/ehCswo
         L0JK2koG7bOrXNVCi6f0oMDL/TCZO8jeYDpIFG2HZEZ+t5n1tjc8S30VoWH2BN2HABor
         WIZ0vgUXcxVkzX742j1W4Jw1fa9LHLzFRTAcQTuyDjevMivZcaJhPOCkdwsdukv22CKM
         SDthdgf3YAa5EekyGG3FYysPPYElLWy13mJuM2L5p/laLADG8ZgMKcSDdvWJo23083io
         yZwA==
X-Forwarded-Encrypted: i=1; AL+hErF7SlVEIqWO3ylNWL6RFCnFH3uGwugwRllDWvRV47Ca9qq+SIRWsodV+QHSljvuPQ0EWchcVG7jpFmhbNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6DVkTJlpbHB9XUSePK5u8llf+Kmv7b+CZL4DBl+2gEd5JHw65
	azj442qZvuT+vcb7yhYw1mayy2peveuzE8kpPDFmJoUVB0uYz9oABJee4xX9JRBdm/bimdHmUI0
	PspBdopqbvGtoz0VwjCW17mVc0xXl4kVyRnebMQ0KXo/nzt4ed4Dw+RNuJrk7DH6VYZ8=
X-Gm-Gg: AZFdTZdYO+BIiCslauCw+ORFx3ayUfcFtv1sIgRodPtCpdxHSk7eMABr/4plRnb2tLN
	qjVrVcI06mkKg0FBCDEpoI4smwADfoNu85s9hC9D0iLbzc/CwhpyJegUijQX0NKVmIDMXOBbILm
	2VeQAEYyHAQN6i+G52QgdbTbJu5gd1tTr1fsMDygN9ri7G1j8c5xRC8rkRGO7ekBCr3y1fClucP
	rod9Zq+5+ECZ6KHaTv7DvvFvHydI4lDrc1Ojkd94BAhq1VHU1gMeW7i6viZn1O/OPAVPUPvT4Qq
	ncUWNq7D2hehlTtEORtCPWv9x+sNqQ/8wf8pviUl7ldvQqjLeYiXwTlnFgOxaDetpoHW/z8GGk7
	qZRwWqznvOqoVGbAvkCAb11de6M2mQaJf7NeHF2roIO6VYVuSwwwtlPOUZlbVc1n7VeZaD3hO6w
	g9LiEoM7mVwxXCG5AWIFgyEPP6/phO
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b5e067da2bmr7359180a91.40.1796619635847;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b5e067da2bmr7359148a91.40.1796619635357;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm20044025a91.16.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:18 +0100
Subject: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7945;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=v1uIGRZEKL/g1PmSJNurDpT4iOUGETkcKe0Ma9HtahM=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1p2uyWdRJLqjZWiADp1yqoWLr5ujXlzaFQ4
 Ho+aEfxXXCJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aQAKCRDBN2bmhouD
 10ZmD/9DOKSXuIektyMgJ06508smTQlfN2zECoQLMDTiRfLzZW/AdFDbN+tNrLx+C76CYRsCIXI
 dRb+MlNFcafKUnnK9J21BF6tUdYUThnO9giyOcYq2pvmUOK4c1KiGa768O6qGJ/By+vW8eb1ld6
 IlrOAdzR9qdDuG4aWF+e+WO6cGJWCqZ1m+DMNmKIplby+bzshIicZciiKdVM5Z0Ar7QrK6FVKzx
 NkdxKUvkaq/2kEQvWyRMMaTjM/gBDN79vAbRWyAAchK9IgZMm9u5U7skTgNHoDya5F/Bkhu25rs
 48ViznJ0j8jzNTV24SfoBtv7j5A8xLk4WkvR/gT2XtRU6qhqia7vFBSiX0tffwsjXxwvqBTTrnw
 D8tos5FChamrMhlP7kWR+zGWkxf1BFGk86bm+/Ms44/R4MsTHeFcaOyM2mDffcqxWCfZ1h/nWnK
 tzxuxp0D/LcmW7ebbTzdLN8d402x5FtMW/GywuCHFUaw2Bgn5b4pObqOvMjW2yOO0oTagm8DrAA
 ULd8jafFS3YOt87X8Wjg7mLQu5NaJQ5ABnr//eSRF0DXXQ7QK+23Cb84SOB4ZVexDHQhJ8YKciN
 /GSspTLhVYBeUelM5fXZzpBzBzyGMD4zplxsfU1eLVCfYGLt6Hmwfp5FJDqrc723vPjOhSpObgV
 KgEAgoP22guns0w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: qUSanR3yc5CwFThnojisjzyMgTLZVvv-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXxyY6V/XGWCWT
 vYw1IHy7e+2VUmHJF3C815PJuhzXxGN8wUXvihJiOgJsT5oLIVGP+LyglWj5lFvq7Qr+9npkBuL
 XVSj5GPfJI7OUXQn2+tGZGnQZHbeLQc=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b163d74 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=U2XnKTW_qBCVAJQLEIUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: qUSanR3yc5CwFThnojisjzyMgTLZVvv-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1I7h/YyVXu7B
 9MyYCJjKVozoPry3w0dLNKwuQI2yWaO4Ci0JJeNbA/MyVTzCftLEEH1A7BbvVD9PGeH+dJ46okP
 pXNkpzvX350R8xozTFjruT6EAPQttNHSLuSwSECR8gND7h+2s/ZZEzzGGYJILd+mtJ1MftxpOcr
 amKNFV4V7cN8RbDxGSbVrPCsnkPFPPNO98aZ6sLPSNBKVNpn0ANETceJ2sO7/qEUoNRrOiWo9Te
 x6fzs6LU7foZ7kfl3aijw7dx004hWJ6y9kjpRChWMo+udbhiLo6EO2MEi2jVzdNCnH66Y94awOH
 pRJxCZJpH5LVInCntpkmplz0IYQPEDlaO9aweQlqZvSen7YmacD1I4hWTmvk5hEkwrFmqZKsNff
 2w70k1BVnTmQS08mfUTWX5ivLQXOEsTdd2R2Yvd4LlKAt31XhIaBKRJcimqf54q+Pb9STsbM4O4
 ImCiDGbLYHVeVBCTEzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
previously present in MSM8998.  There are just a few differences in
hardware, mostly about handling clock reparenting, but more notable the
old binding looked incomplete, thus devices could not be considered
compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
not include it in the new device support.

Document also VDD IO supply, which is providing power to external 5V
elements, like HPD pull ups.  This is not a suuply for internal HDMI
elements, thus it is valid for older variants as well.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/hdmi.yaml      | 67 ++++++++++++++-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 96 +++++++++++++++++++++-
 2 files changed, 158 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/hdmi.yaml b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
index 02d27ccad024..9042d093469f 100644
--- a/Documentation/devicetree/bindings/display/msm/hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
@@ -20,6 +20,7 @@ properties:
       - qcom,hdmi-tx-8994
       - qcom,hdmi-tx-8996
       - qcom,hdmi-tx-8998
+      - qcom,eliza-hdmi-tx
 
   clocks:
     minItems: 1
@@ -35,10 +36,7 @@ properties:
 
   reg-names:
     minItems: 1
-    items:
-      - const: core_physical
-      - const: qfprom_physical
-      - const: hdcp_physical
+    maxItems: 3
 
   interrupts:
     maxItems: 1
@@ -62,10 +60,21 @@ properties:
   core-vcc-supply:
     description: phandle to VCC supply regulator
 
+  vddio-supply:
+    description: IO (e.g. HPD) supply
+
   hpd-gpios:
     maxItems: 1
     description: hpd pin
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+
   '#sound-dai-cells':
     const: 1
 
@@ -113,6 +122,12 @@ allOf:
             - const: core
             - const: master_iface
             - const: slave_iface
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         core-vcc-supply: false
 
   - if:
@@ -136,6 +151,12 @@ allOf:
             - const: core
             - const: alt_iface
             - const: extp
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         hdmi-mux-supply: false
 
   - if:
@@ -159,6 +180,44 @@ allOf:
             - const: bus
             - const: mnoc
             - const: iface_mmss
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,eliza-hdmi-tx
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 6
+        clock-names:
+          items:
+            - const: iface
+            - const: core
+            - const: extp
+            - const: phy_iface
+            - const: pll
+            - const: pixel_src
+        reg:
+          minItems: 2
+          maxItems: 2
+        reg-names:
+          items:
+            - const: core_physical
+            - const: hdcp_physical
+        hdmi-mux-supply: false
+
+      required:
+        - core-vcc-supply
+        - core-vdda-supply
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
index bd4ba91a171f..089bc139c395 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
@@ -63,13 +63,22 @@ patternProperties:
         contains:
           const: qcom,eliza-dsi-ctrl
 
+  "^hdmi@[0-9a-f]+$":
+    type: object
+    additionalProperties: true
+    properties:
+      compatible:
+        const: qcom,eliza-hdmi-tx
+
   "^phy@[0-9a-f]+$":
     type: object
     additionalProperties: true
     properties:
       compatible:
         contains:
-          const: qcom,eliza-dsi-phy-4nm
+          enum:
+            - qcom,eliza-dsi-phy-4nm
+            - qcom,eliza-hdmi-phy
 
 required:
   - compatible
@@ -79,6 +88,7 @@ unevaluatedProperties: false
 examples:
   - |
     #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
     #include <dt-bindings/clock/qcom,rpmh.h>
     #include <dt-bindings/interconnect/qcom,icc.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
@@ -405,6 +415,90 @@ examples:
             vdds-supply = <&vreg_l2b>;
         };
 
+        hdmi@aea0000 {
+            compatible = "qcom,eliza-hdmi-tx";
+            reg = <0x0aea0000 0x1000>,
+                  <0x0aee0000 0x1000>;
+            reg-names = "core_physical",
+                        "hdcp_physical";
+
+            interrupts-extended = <&mdss 8>;
+
+            clocks = <&disp_cc_mdss_hdmi_ahbm_clk>,
+                     <&disp_cc_mdss_hdmi_app_clk>,
+                     <&disp_cc_mdss_hdmi_pclk_clk>,
+                     <&disp_cc_mdss_hdmi_intf_clk>,
+                     <&mdss_hdmi_phy>,
+                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
+            clock-names = "iface",
+                          "core",
+                          "extp",
+                          "phy_iface",
+                          "pll",
+                          "pixel_src";
+
+            operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+            phys = <&mdss_hdmi_phy>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+            #sound-dai-cells = <1>;
+
+            core-vcc-supply = <&vreg_l2b>;
+            core-vdda-supply = <&vreg_l4b>;
+            vddio-supply = <&hdmi_5p0_reg>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    mdss_hdmi_in: endpoint {
+                        remote-endpoint = <&dpu_intf4_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    mdss_hdmi_out: endpoint {
+                        remote-endpoint = <&hdmi_0_connector_in>;
+                    };
+                };
+            };
+
+            mdss_hdmi_opp_table: opp-table {
+                compatible = "operating-points-v2";
+
+                opp-150000000 {
+                    opp-hz = /bits/ 64 <150000000>;
+                    required-opps = <&rpmhpd_opp_low_svs_d1>;
+                };
+
+                opp-300000000 {
+                    opp-hz = /bits/ 64 <300000000>;
+                    required-opps = <&rpmhpd_opp_svs>;
+                };
+            };
+        };
+
+        mdss_hdmi_phy: phy@aea1000 {
+            compatible = "qcom,eliza-hdmi-phy";
+            reg = <0x0aea1000 0x1000>;
+
+            #clock-cells = <0>;
+            clocks = <&disp_cc_mdss_ahb_clk>,
+                     <&tcsr TCSR_HDMI_CLKREF_EN>,
+                     <&bi_tcxo_div2>;
+            clock-names = "iface",
+                          "ref",
+                          "xo";
+
+            #phy-cells = <0>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+        };
+
         displayport-controller@af54000 {
             compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
             reg = <0x0af54000 0x200>,

-- 
2.53.0

