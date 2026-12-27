Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397676;
	b=yGxzvQNWEkcnvJXJxwcWo2iiqNlIgrjFN1K1Ki+FCsqwHSb5T4D3sRK8xH0HJM9quX2d
	 MpNWzcXbfhZmuGP54xjlGcPi2K/8DYwsaZHyPf4y1AqV4qSmOtrqBZnp82nSFAH9+bFt6
	 6sF01FTZU2j7lSJcmExmCeaOVwZbOWzd760WaeDOhIZ2nWOn1YYEuUpylAiyyfBRz0TnT
	 OatAeTtFQ7bSzJtdWhHSVuyfwfm7fyJFjoV8ap+ZnJLNGn5NunluF+X+F9/hHzPBaamae
	 qPtC7c/N6DGge0Av8KAmRiGt1tfnQwCB5BvOiWYU8bh+zOgXWc6DSklggfKeLJufE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
	b=jJiqUGIRBWcDWnmGqFh1m3PSiRmAMdsLjmbwRzJjtz779rV9682HHeX4NC3bpdNBaQpH
	 8ln1V9bXbmJwyuVjcgZKzsa9ENObt7WEgwaWdRTjU731snkJ1F5zShiH88DfYVrpNr/sM
	 JOCKNTNw5BAlIGkdtpaRQzDRhOozrcE67ENvKlHganpuSGV89Qp9bcqwQ05Ib+qNo+u4I
	 +Xk9pVjOGCPCJb37PBr558UEwLqtMcY6a5BbLIv5WSaA7aLWzbzMjcVQM9zrl0wAABma8
	 /OfkKhAa9f2PpHA3DWKZ4DDgogFxK9O6HkWvBAQCMs7a8U86TN4Bkyyv9sOxbEvBe/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702E9606A329
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702E9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlvqe3187179
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=CFJ5wVlL8dhx4Cww
	TI20g3e7dl7FLxDv185qBbcmHEuV6A88pL9f7qQSsdMJgb/Nk70hE8iU9hyveT+j
	YcbkM0zpWPNw/noQmECM572kFGbbN4DvwUuA8wpO6FD/DXUNyK0kJJff/8zf2eBs
	663CZGUQOIDDEMnFD++pnRsKbX926hW2KuwFeqdJWqwy6CuEavembS6q1iu0Xjo5
	JnAtn/56cDBo7eyqW+ciYU0AMhBcMHIvI67mLd3R1NHYx091OgdOOhcUlFy4Z8Gt
	9QOGtbytCbO2cmoyFdkQkmaAUE1MCCwjL/BNEoW794Nhs8wAgy2NpiO1HZDBSrZw
	xeeJrQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tuw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593a2dso31267385a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397675; x=1799002475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=FcC8qiAURou9rVUtqT1exAri3wPfe0ZCjLOhjLPSgr3qRnzWtKvIc3siXVcHdaWUS1
         5VgBTZSGF8toG137Fxr0mDAlp7gvEe7dqBmW/GAytxS7ukELJ2oWCmIktt5Dh/dEO3JO
         4yzyFHQl0FjUK0g1RlK2q7CEf5/x41C5sHMeHgaGT1V+dH2jlM8ZJ41umqEE8dJZ5juy
         C0DQnKj4G56JoS0ffQAIfrTF3w2zTSLsf82FHBpPLgkLVimmizDWp3uIFWecRRHCTpGm
         BE35CJDBGkWR5uMPe3EnZbnR+ZGwuwZt6CARN45YhPA8cBvZ2DdfRD6U+plcIgN2koog
         GoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397675; x=1799002475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=BAcWPndWq5kvOQDsi73FeGfPJS4e4gssJHkIharLG9rOwcgO8kCY7hEy2aFJBO4pe7
         f/2uKQB9gq9SsWhyG35CRcR+4gO9jdLCCqxvC08x6wNFDolGQI8tbD8bY4mCUC3MXUZa
         gtp3az85JT/XIXIYBSW8oYn8PQPKsojiLVsl/G278Vd0zRdPjKRPbUcG2NfkKmacFRpk
         8uUOtfjU3cgw40F4s9bXX88KmsNV2prlYMKPrXlW1gvmL7qqv/lYDuyZ8RlR4w7X8s3J
         HYZVwH2UFf93sau0H/wgW4nRfZUDoKJ53MJSD4trmtRr6PPH89CKKBxpYqKtWAO7DO4a
         pESA==
X-Forwarded-Encrypted: i=1; AL+hErFQmg1waEfTz7iDoC+Bx8voCbrlZwVf4atAjdgckkiSo2QTxfqWLdiuQxHdB2F9ZEsIDN71yp3r5i3AcgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeNpjV3w7GuZPAEKXrJ6lNPMvYPrs45LPx8/PQhbKfC4YGMDzR
	buJchMvo9BAoARhsghYTILgz/kXKuVks24lQngXjji+GAC3CgOP9TS/aksenjuKOKM0v1VdxZyF
	l0cTaW9xlLJuOzL0kV3ibtW9DpL1bl/It1nk5t6la269nS7PGmM+tUCXZ9HB/PCeBhG8=
X-Gm-Gg: AZFdTZdhRaPtGSvtwmaEqdhXnt96axouoVRnJdr9tGlwf0NcgN8W9r9QneR5QYfD7MI
	Elu6pvZV7PU0/J4mPuBjsn+Md3Ka8RsEbp27Ln1TlWt9/dcqodVaeuAC8e3IZpYXxSdk9o4MMq0
	880dJRLzGnL1rq6RHqP9keGBRp+F6knobyCmm2rBve8StyJESt0fk6JqqMRO4lrOXkE29IpJfgS
	I0HUJ3qtrn5egufGndg9zKHCP++N6dO5UwKyw6LbELglRa1kedTTb+t5Oy8jrnK5C8xH+zBXfQ6
	J75JlKgJWw9al9YfscXGpSpdS8WtVXv0mDoeyiu5azW4RgNMGv5LU3BrFEWAGDgVXCuMC9C4xlw
	xDStRTSbXM6qcf3l0LKs96uCFFV+yc8PSA1QPDMvhVa5AhHg3bVaRq9T1oc9juRLn3pXE6CaFYw
	zFzLj/Hox0Ubqbhx3JOFFa3GM1P4BLvxP2Zx8awxSOGxWainHtS00u46H7bWn1MaTbK0GGyQSh
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266737285a.1.1798397674891;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266734085a.1.1798397674465;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:03 +0200
Subject: [PATCH v3 2/5] regulator: dt-bindings: qcom,qca6390-pmu: document
 WCN6851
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
Message-Id: <20261227-sm8350-wifi-v3-2-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kp2cEs3gvYn2l/j6FJ5knb6J6fzCy8eVhPFz/NZQNm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7ROrB26MEHxbddAwc+9rcafCXdVkje4Lz5i
 J0sF19fEDmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe0QAKCRCLPIo+Aiko
 1cfsCACrCt1+S/5P4RMVCR8iB3PXHrc35jYeWKsR3Lxx7UynZR4k6TW8QBC+43Giq4LluXsWNMC
 Nt1VAiZaDSN6XaFYCKiVphT9ywWkfIl6/q2aeek8bzua29yFKn4dxOj3BPHBKTivkzyeeuWvjqu
 DD22xJEtDWJE1VQYS1x84p9L+RAhtCnBo37pBn58+4s3UsFiyPwVCYsffSo6xMdBKhku5Vl+1Do
 oNGlZiLZMvVQvPv/WWpbX0hK9MpuSvRAPDFog7C6IVTwBAMrSVmsPq6KR1xPmCMnou/zHX0NaRN
 RRf6CFX79EotkW8ERQEwr1iU5sfU/2QgwVudRWNkc5E0xj40
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b315eeb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=_jZoHPq4qSgluh34qd0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: zaiYBXA--Sm4n18IR0ofCnIrtKPV-XYT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX9eN9uUgfBDw2
 +vGqXGVg4ZZRm8rNIHQv/IVvamiol6+1rXWx8iUx0997Mtg1E3UCluPuV4OhrsDGW7SyvhIT6bM
 1OiUu/LeH2JQlYUviW/YdEXKOnSkhP1mDS5C+J5MDT9tULqQTSc4y+VE0bNh0DTGSV0VsyVmNpb
 9Y+0YhL/RDG0x0f4r4G+20jNGZXh+1RO+7LZwj6tq5w8ly6LrpC0tWH+98EcsSWOrbZF8KOdFO5
 twtvBBGdl/awtM3tu2QueztP+XxFWETKwC1GVG6avTYEbM+np0flJEY8eM7hFJVOjr+0AkxGrDC
 tCOTbhHQcD5LtcLGq2y6CfgnoYew2hQxE3kIjih/0VZW6jk+VFNonvrPcSbWAta2H/XxgPFORZL
 Ct/uIv/6O6jFgLVysy+PkZUXIJ5FwKqRcNUa3Z/stpIJpdbp551RAwl0OcVV41lCzl5ZeAErDdi
 bn2s42xD/zz9RzuZ2Iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX3loLk5hEUNxJ
 juCxBatqELmUfZYRdzjuUz06P5+i5BTvv+6Om/gNbIp7O5Xv6HjX85yM2eaDnGipHmip86QAx5X
 Jd7VopmMpYnpuIp4dGrHfBpG+/DZcN8=
X-Proofpoint-GUID: zaiYBXA--Sm4n18IR0ofCnIrtKPV-XYT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
index 105174df7df2..3d3c6fa7ecbc 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
@@ -21,6 +21,10 @@ properties:
           - enum:
               - qcom,wcn6755-pmu
           - const: qcom,wcn6750-pmu
+      - items:
+          - enum:
+              - qcom,wcn6851-pmu
+          - const: qcom,wcn6855-pmu
 
       - enum:
           - qcom,qca6390-pmu

-- 
2.47.3

