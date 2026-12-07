Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639760;
	b=Kow31WZm6GsWyTXIuqN/OVMaD90LQ3/oMpULXjCE3TA5KeQyIkwNqloe27iIq0CNzD0O
	 saQFlygPbdxEh+3S4Q++TbUOHu0FmzoL1VR7AnWnRnDvOSnT+baNkGDvylHPqtqZ0yYcc
	 HF6r/HUHzjr/e70hGdfFhDKY7pI2S43zV07ijsVqyxnGsyAHdyNWZxxtjUvCUFq3L71s4
	 CE/DnoY9HqmYjF5Tyv/2uigSBrm3WoPyqvgSNv4IsgglsNvAchoyP7jfwcVYF4r1RujCu
	 GItgnOFCB9GaKDHbC0jrJW+pECGuC8ZS83bB3Tklj8EVEOw5D41LOLINu9QgC71I3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
	b=5RtDZtWuWmMRrfi2wC0xEf3P43cHSPvS4tu6DqVOq9nf5s7UqZ4ktJ79Avi4GXXXXmgI
	 vUNzgopEe3yuib/5+mEdk6xWsRCDVjNB+mfQQHBl6I+Vt94Pwr/1PAaF/Dk3dGlP9qBE5
	 QRFbyFp0e5hlKj7EKgP5ACmjJaL2sIENW4G0iZt/iKSZva2ZaUKwzmIyR5IW3h21fkxFB
	 POHQpgJEH0ERGoTBucHXd6Ozp+Uc46/F/v27M5vUXGTnIKeOUFR6L+kTB99xyv8vM1BAl
	 l5ajMV3a46fGxyXlb+MV0xdTwq3iTgtWT8EmfLwt6bKXQus6LkZ5PIte0KJRQtNZzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C3C606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C3C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ0nK3047935
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=; b=WdXhMD1A/jGbaRIN
	LxgnHfbfrB0rFvkJsI+UyegjBGwvdgb7oKkEcBA1sc3pCFgWVEqm2GcFRTLx1wzV
	JE2xSD9TuoDPc4Mfdj0T1GMftAumAftZFMtd+zmlbdCz3go05DfjDt/esEDn/c9D
	heGhPf9ihFRU/5hDBgBwuDSF2XtuPTPvY+HyZ8DA623hDG7OmCJKO5UGj6UPf4CR
	xfFvy3qAkK9mZxRX6vnfOh3dVoQJoLBx+OL1xC54SJxMWi7W+tSEOhGC4VWGM93G
	WOghn77mSLcEHgtCv5y+sURPOKlw5G12bb5uxVR13F9wquKc1U4mYRDEo5yuWdPr
	UdncJg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtq3vg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:35:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f074b87307so30613255ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639758; x=1797244558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=TCpj5xLRkgeFghY0xGpKlqFNhKQ0NPgPoyKykBsdu1ibBinTkDftunXLfJ573zFaoQ
         PGk01AZt0I4bb8bSbNYkCUgiIRbYi3+jldDT0qIkbGh2P3GOVjU72O7X3T7ysI5agcyp
         DLKWLfneG3LFuZdIkmLhD351qPPqiPR/x+oZUa8HKoNprHVUQLEjYad32egpU19eFE3J
         DN/U7mW3GWH13IAwiRN4feactz+tyfSir6HQjtzk3FSpNwqVPX6Mnw/D6jdzIX2Nn7G9
         QAfVCRnrM5ZxvI++3bGad/hZ9K+rlqyfsabpPxETaWnez06zM9mH7gJ+jWq2v7KAX1In
         YjhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639758; x=1797244558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=Q4WE8h47MfUeOyx8nYz6GWmqku+tUc6LK+0XSuGTov7RbV6vcCs9MiQbyN5mBD1Efb
         kxKK978vyfGSZQIJuRQglUlXXRaDOT8s7joiSqgTKEb2wX3j6Kccsq9iIqgLZNnB52ZV
         dBOokSaSYhBK3ip+nDa91p0eh1RXP93o3bSIzxZrT7wMxKUpyj75L+FjSNVWy5ANuwiT
         6fqRCH2wJ0LJbhcmVSwCX9Diot7+R5by75RWcReXX214zxSIxVv3k8b6LZM+1KDCfTWO
         pm62j1lB+2e22VcRavwb0HW+/WusGjqBfX51upPwoVi1T9JNsHbOdxfJS6FVS2GfSuZy
         P27Q==
X-Forwarded-Encrypted: i=1; AL+hErFhg3pjljmPgtcvmVtkDEFg6JvlQ9+77S8UICxkZrI1pmJBCxBkveeIIrH3V2lR6JnTsDNe+wzulWtcK40=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB9q2GJD3C6NCwMV817icAHm54tOeoHKZYNr+6RhEBmDZCDwSD
	4kDrXqgDd9kLQjkmkO7ai4MuKaiJjKFrUWZAlWtiMln676ZrWxYTVnZQAExRE4RJ9WOLbhetdxR
	bgTmY8vGK+4AF52/QLfrPYuwR1kKrziwNc/VhZ2FtyLyO/1Qxqc+1tCNXdNKMLrYURkw=
X-Gm-Gg: AZFdTZeYoegu1mMx6N1wRee1GU/i1FuwpTkgV7qKgoDNspfc1Ed0VcOgRCoOvt2ygYW
	cUkXH7gCLcttwMKr32LdtaDLjYoknkbF/zwxDMNLt9cyMFlJX8+QGqB76Bc8TDkLzY0ebw7uMLV
	J651YZ+QB/MlEFkNSL1hTK6kKuYJqljBjbImR8Pp9bKyS3/5JKq0MsNWSvcyjy+fQUH24n0goMk
	DRcdHqdWjEfLZaDZvrB9HpO5zkT3gZUGvw3fmofnqaOgoJZNLouLKq8vXosz+kY7PPGjd69Lyig
	I5Df5lhb8SLyJ7eTYtuqhMpDiY/gEOptHLTC5nwq+S+2Y0FNNMD2Abd/QA9JezHQd6PKG7/q5uF
	OIiV83jH11n6Mv31OK3muSguJNmOjQ9BiZHat4QTyuc1HQ3ycCSTLt/dy6CDOc79hYd28A3uaDJ
	KB7eD6ADpz2uMJOgslgah797/8bxxxboXRvV1flrOios7eEGh4Co0+WlxfN1Mq
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507305ad.43.1796639757755;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507135ad.43.1796639757279;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:56 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:33 +0530
Subject: [PATCH 1/2] dt-bindings: remoteproc: qcom: glymur: Add secondary
 GLink edge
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
Message-Id: <20261207-glink_support_secondary_channel-v1-1-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=2497;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=TIWH4KyfFD4KJ9Su8WCM5n6ewetK6W3/eCxznE29n4w=;
 b=jDa/hKrH5zBPahgrShRTJGmDFSIQ/6MJ0DMcHT/ILi+YJ/MImKe4qX99Rxu7UOwcgN/qgD3jt
 tYtZ8y2QL2wC+0KXl0APuIwqnhhC0RwJACy/x06/DFRQEgDZOJSg9Nj
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5dG0/gOk3dJJ
 6b++eTaqSWq6mV0/6qjVDtNm5xMoigXp0bJt9lXbFegRtRBeaqOAjcZPnxAqd/D2fr763LkFM98
 T4/s2k+Id3hanafgtVu80uj27cYaZGXN9KvXmXRpfqE9T3VBh7rTawX0gy52mKrF2gME95MTIl5
 4DftSWm5zcR6zrMYs7/abdPfp8KuV0kR6DRVZ44GruUhiW9HeCJ8lH8N+mCh+8JNhTyTwY9qRzD
 L5WuvRy2qOoFQZJGoIeQi/DG84Z02+zS9Omdk204COaJCLUyeEwK0mSlZb4ZrKbUQ71m9epe5Me
 ua4686N5QHqps8eFmEUOORiRBeQKSu8Fo3CZDZ9n3kbDgS7mw+0LXIfmTOtK1VGVz+OJFa6Tdcx
 pPOayYToKJYsLvNH21zBwO/NTlu92yn5GNW3nDi2zmEdeMyUdbwUbctsgZ6NMIYq25/nFDs0+xD
 cSmm9B0T2iSXWcZdYvQ==
X-Proofpoint-GUID: nFiUEBprdJLs38Hpc3d2yiPrtEY-1_CL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX+jC9wFQ1nKJl
 mRgRV0NX8HnXHiIZlIUnxVoiA27pE6hPYcCD5b4ZD92K9ToSNVOq4O7n1rzaPfWikIoWVMT82lU
 06aEmIPU10F1I3xVBJnIVNlpXz/HsfM=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b168c0e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=B3H3sj3Z_bBaOepo9eIA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: nFiUEBprdJLs38Hpc3d2yiPrtEY-1_CL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

Glymur OOBMSS contains two processors running Zephyr, OOB-TEE and OOB-NS,
managed together by one PAS remoteproc instance. Each processor exposes its
own GLink transport, so the auxiliary processor needs a separate edge under
that remoteproc. Describe the optional secondary GLink edge connecting the
auxiliary processor to the host, reuse the generic GLink edge schema to
validate its transport properties, and extend the example to describe both
edges.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 .../bindings/remoteproc/qcom,glymur-oobmss-pas.yaml  | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
index 3aa96d2262f1..c74abc0fa418 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
@@ -24,9 +24,9 @@ description: |
   OOBMSS is booted by earlier-stage firmware and uses an XO clock and the
   CX and MX power domains. Shared Memory Point-to-Point (SMP2P) provides
   boot, shutdown, handover and ping/pong signaling, as well as fatal error
-  notifications. The subsystem exposes a secure GLink edge to the host,
-  with doorbell interrupts provided by the Inter-Processor Communication
-  Controller (IPCC).
+  notifications. The subsystem exposes secure and non-secure GLink edges
+  to the host, with doorbell interrupts provided by the Inter-Processor
+  Communication Controller (IPCC).
 
 properties:
   compatible:
@@ -94,6 +94,11 @@ properties:
     minItems: 2
     description: The names of the state bits used for SMP2P output
 
+  glink-edge-secondary:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description: GLink edge for the OOB auxiliary processor.
+    unevaluatedProperties: false
+
 required:
   - compatible
   - reg
@@ -151,4 +156,13 @@ examples:
             qcom,remote-pid = <20>;
         };
 
+        glink-edge-secondary {
+            interrupts-extended = <&ipcc 55
+                                         IPCC_MPROC_SIGNAL_GLINK_QMP
+                                         IRQ_TYPE_EDGE_RISING>;
+            mboxes = <&ipcc 55 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+            label = "oobmss_ns";
+            qcom,remote-pid = <21>;
+        };
+
     };

-- 
2.34.1

