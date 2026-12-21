Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861836;
	b=C71LBCWOWLDBE0/okqahmYXSuA4BU3U0IF/m1SXKTxIZDS2HuWCORtlWIiFHc+eaA0/4
	 tm/1qwsrmJpfrSkck/VgJDKCK3Cb2Ns8lOWnfeM20JacnsY0TunZd2XQcvKFSn7RA4V52
	 GZIF8ccPSR4nWE7tchMGoxsmjp2PsYJG370/ViSG1DoBzGCZtKTUPhVK7Xo0/p3+6v2d6
	 hicC+7blkW+3smI9xb668ESxU71108Uk1uqDy6QYhv16roW2Z+HTQQyFb1zGrXrucVJKW
	 2NBjIUI++ufV6YJ46WnjeeEBPn93lAz34mP8GkJsnMD35NXe7GzUT63F8OTIvIPVqbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=;
	b=ktXm8u78hgaZlB1wrJUOoLNmGsNPGbVLr3PL7Z7gYeaTIZUojttEg5FJN6Z7OHEMZYr6
	 Km24zWU2S/vmK1IqBR5XzQ/Qdt0cExRd5RCJuJQB88tPfT5gOENIZQKS/JsO75dqzBVRL
	 LdLrxV52wfz6NNgDVhKYyePDgo0FFcyR0moWUCBUTfTsm4mTjV/M7AcAy+wFvfPAW16gw
	 QF3CA6NLC5J7Md1gB//rQWATNT+tNd7bldaSt20s9E8arOYK1up8t3S7fVnZDA8a5HN7z
	 GDEjBFKcE9Q4L2R7gSPAnPJ0GDKblgM/8n9MRvPskql/g8OC+gtFq5gkLVlUozk+PxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCLCj7Fn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2D2A7UP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32595606A696
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32595606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCLCj7Fn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X2D2A7UP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVBi42349950
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=; b=bCLCj7FnwO/TIqM7
	41ME0fPmWU4XTXxCdIFfvZ9DL/v4vnJ0/yt03au6Ec8JU7HoHm4eGwkbnVZMhvZL
	2CWX7N+Pe3xEoNclFCVT8WrJ2KfQtVbFRLeoaHZLO+6zKx+yQdFGrKuMjaD0+YWD
	ercz84IHig/H5ngpL8b5VjduxyXDKdwPxQXz2rPSrtsZnuMih2fztFPEdZz3bdlg
	UR7ImqA+fIoGhfXDWyL2sepOSrRW+tcEHVhzG4WQJqph/+wAGwUyW6aQtxVFTBMT
	NG4Uy3m9OL7vsS6yXKLelTIZjxCIXJtdnYyDnNV/lHXIsRMW2Jw82z+1AcG8QUur
	ju1/rA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9f12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd9945d25bso1255084137.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=;
        b=X2D2A7UPeR2JUJHtWe3su08BmYqmMbKu/dUloo2aQ0+W6N5nrFeEGWTQ3bM1PFWR6+
         FYLLJ69jj0TXhbMFwVQOfH2th91qsDlgIqzueQQkiFif27fglrIZq60DdjbEyVn7QWa+
         wLk3r/pAliBqjpPEKkJHRQ5b8WdcitZKyYaDYR/7dmJevYGpmMNgBSOurQUo+MA9IeU/
         TxZ1YsfxFa/tFXLMtK9wiqiLIEIu8mHa6ywb3MDn7KSC8NUT1QWMIRNv3P6JUAdjiANV
         vnErqt4Nd912ueBzkBibd72dVNapMzVPkzhkBoJdIBHPVFkomdtvrBIxI3E5nZ9SNXZ1
         hLFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861834; x=1798466634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Us4fItCFLtraHWGGr6W9QBsxH9Bzda1GM3wBj7xJVU4=;
        b=OI/rqgtycN9bCCK4oBQLFJcP/GzKLu/sd2YE+EutSRbIlRTraEbLA28h8bzWmBKlUn
         MwGoAufz3estBYsczIskkoTd637j8pUPblSIAf5fuRnT8Oipse7eyPY1I5kmEN1ohKU7
         75AT5dLxneIV+gWNEzu7dfszNYBfJBvRSwPcJxQxeBZUv6oRUlDpMu5xk+kIvRlv51r2
         /a/jMgJmxTSVJxhZZ1KkwL5YZCcpCI8Uyk5ReenyP9bKXGBspDYBMCgt2g7m/7Ss5GJq
         fYzu7JgIfnS4RZvDKfFhNNZCepLK1CXEW/nj4aHjujDatyeBOI9gku0YP3H4YCWZWj5a
         tMFw==
X-Forwarded-Encrypted: i=1; AL+hErG07xuzG42JEE+DmX8x6gyfdXH/RRIi8PyV++/wDYukgcY2OpouolCEHwMlwc9LjKnKpwFXQ/i4qF3A/7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPbYM406cVLkTcyl8pi371wOr0Of1BZ/NxmORr9GXJVvAOqVBZ
	pZ/DDjQ3QcgFMet7lXv/9mEMWaiYW2fAAZrBJO8Mmf12WjIeBb3db250b8SGZFSGJSpRSDuywhn
	keY5tMA7hsNVuye1kfP5wBDTZWVh4GaebYIRqjZnVAeQjQs9sUxq5EaS76CArGIwsxEI=
X-Gm-Gg: AZFdTZfbYB68Sy+sbFwDfjEMDgHr3dAuW0AWGqA2ygWwJ+/rThHbhQMDXXpG3zuXIB7
	jKQSlW0gezeDTLeFQtrrJqDSSiqEJv6fx+yBo8d1b1W0tjF1ZEe/3fIX8hXcfRzSVMA63DR/lTp
	XIx8yV16IPoVcT15i5qR9wzdLBr1W6uXvAivqXnIZ3f/EWfH4oSAxtA9CKNvOF4SLACP+4B6wh0
	6mRUuH5wQhcOAUB6nPXj8StbPE3uhpOgVlALtdbH7NBPo0G4Mq+aCc6Xj73g6pmWbjf+fTsKLZ/
	e1V+tMcMbnskb0t6iSdbX0hdFYz00BG6DmyX1zOc59+yZtSsDX+2sRQlYQVTrkSTwHqLQ+lYfjX
	c0zzcE8KEyxOENo1pPHYDP1PTtBp0IENuBLWGEhKstApdJn8Q6tD4lO1MH7QDgGkAjQlSuzj/tl
	oKV+zsiA==
X-Received: by 2002:a05:6102:2921:b0:79e:373e:8216 with SMTP id ada2fe7eead31-7dd901a7b0dmr2156836137.0.1797861834108;
        Mon, 21 Dec 2026 06:03:54 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:79e:373e:8216 with SMTP id ada2fe7eead31-7dd901a7b0dmr2156742137.0.1797861833359;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm939442a12.26.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:26 +0100
Subject: [PATCH v3 1/9] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8533;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=i83taTxliXAVuJXfbymli7c8Ek7KRJutCAeR04XA3HE=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG+deJcfRT+3cOs0h8ZfC4vsIc8a126Dx6PN
 6LfE6Q+5W2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvgAKCRDBN2bmhouD
 186mEACPU92mcc79qlu7CT1VaP2UZfD3mpJA0T0nz7yCv8qOvSPxyxzSnJYx91ZCSpB2ywqAcR9
 DkGgkBKbOJ+ETcPBKHNWKj5PfbHfzgX0E3LlmzXOSj6d6cLEU69kjZ9wxNGlBNHJ6zKxXyy3s37
 6ufiZImwc/L0JtVFsPbN5x+kAoUzCH1OFVr9vWP9Y3Gdl7APaCvhOZnGEo6PJ9x627aFhYft8dm
 WJmC8rfwSKYsk+JPvpc+OGbkTytyJa17MzKYXuwbkKZp1E+DEAbnk6E/a1+H5fTyqZcwgwwJpMV
 ChcxyZVUkRK+7qUu8BFw+A17rDvnMGRAm3fdQJaTLt71RZGbOGx40tq8Lp/JNCBv+dpwYBBAC8o
 UkviJsBZJFP3AF5PbiA8fz7WWd6iWdL23Ifi2CymOnprjrbBCNiTC0nXQ80QdO5sf2wIa7bi7hc
 fynuAyCB7wlmz+5wlJ5ZF5Oe1Zr0pDmtRF7P7sNwYmok9ADJ4+tOtKCkKn7pX8n1NQ4MiVv7v3Y
 v0mx7A33UqQAIidO9z2z5Tdd6SE8Fue2y14gO4+xPP+ib2EViZy1WC81LY4ng+oRDkH/adjUYDt
 T/bWKPASVx2lB0AvwWzDeTCREx6REcRo4hDRoP4fxPxFa4dZN1GBnmuua60J0oSXEGFaExqiBxL
 QpmAxPr2quijB5A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXx9C6Jw5aywgJ
 +no2p/Z6/teGiTi8o7XIQg9yuewxz4Yl/GVE6PT9V4j+UO4qvRAztYWhsmnBVcPbPHMd8zDtlk0
 Gjudbsze8wRv6nGxUyjT5sbO4eegUr0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1hLsWi08jKgY
 j0jFa6Lz9c0n2sCKlxKOYzpitWYUv9wpy3cVQtLzK8s5r6Suv/T1zPrJIbhIJqgxwk81DmyZ2K2
 jU1YMhPD1WVYhS1kmrA7fs2wcPkXpig69VW+OMRutAWXCS+NDMCiVUaqe2iHgN+ZHcXRFnwVvz+
 IaG09aSHI1cNI6NXwDh4D9LqIOLiLmWlXmpqSWfLSR0KlCodvCwRotkWCfiMcMythh0/aRLUOB8
 gYROQzT4D6V8FPLn0Qc4F9j7nq6Pu5AlRig8hyGnEwt15umcyRsWvPXeJbFSE9vACMeGAULx4me
 2qf9o/HVfKdZZJR1rqPasFYUymwguY32OsMhYDcURwERyQgwCRRjo+2zq0909m+UNaRTBsnys7w
 +PdeQ1f5CKqIUqsQKzCAlk25SbkKIXPQr9t5LuBYTWK/NyaCVh/W1XI2UVOk13yqSUDbyN7YDH9
 DLdB9/u3oyEUYvRoL+Q==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b2931cb cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Of2u6yHCujnh1AVMifkA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: QJDFZfAulnrapsfebSpWPHTr2gJjC8G4
X-Proofpoint-GUID: QJDFZfAulnrapsfebSpWPHTr2gJjC8G4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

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
 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 ++++++++++++-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++++++++++++++++++++-
 2 files changed, 171 insertions(+), 5 deletions(-)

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
index bd4ba91a171f..df2e8143fc1b 100644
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
@@ -170,6 +180,14 @@ examples:
                         remote-endpoint = <&mdss_dp0_in>;
                     };
                 };
+
+                port@3 {
+                    reg = <3>;
+
+                    dpu_intf4_out: endpoint {
+                        remote-endpoint = <&mdss_hdmi_in>;
+                    };
+                };
             };
 
             mdp_opp_table: opp-table {
@@ -405,6 +423,95 @@ examples:
             vdds-supply = <&vreg_l2b>;
         };
 
+        hdmi@aea0000 {
+            compatible = "qcom,eliza-hdmi-tx";
+            reg = <0x0aea0000 0x1000>,
+                  <0x0aee0000 0x1000>;
+            reg-names = "core_physical",
+                        "hdcp_physical";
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
+            interrupts-extended = <&mdss 8>;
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
+
+                opp-600000000 {
+                    opp-hz = /bits/ 64 <600000000>;
+                    required-opps = <&rpmhpd_opp_nom>;
+                };
+            };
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

