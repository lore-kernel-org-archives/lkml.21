Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599347;
	b=O+C9fbcufnXhA8OxfYZ6t21KUj7QZ3Fwxavdku4S+QSCRGYtOB56gpd5I+IeebOlDQQL
	 uWzGyfikCmox+hgFaJPCPjD5KJbpMXQj1kHHng5JD7Z6b6DrOqTtENaP5v7ElFF+NxdiX
	 A/kSljQr2YCUOGIheKTUxM+sRWuxMmCTzlaEGGcU8QWuw3G81x2PbDlW1welYrUnf/RkA
	 +wgxr0Oqknq6dlktAFtyvrPM9ZOqYy+hRw9Ng95lg7UGSXAMSp7UllXPSUqZUUBg/zj6q
	 NByu4S/MuufRue7TXT8/BS8sMz52Uz+kitTuEEoKutDyugpKD9wDAM6H7ujJ44BOsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
	b=kR/HJkz2r/pD7Jcrwd/y+1sikui4+viyIo5IHUTrmkP36r2I1zx8clQcKACJsRWZpjcB
	 p/uLuI+5IYMT3GngwKgQ8TQs3af84DwgUKsGUdM7+OhgEH4GlrTXHW+qIlGhQ4qS+VPn6
	 Pe08U4pHMwOZKi7R3LgdOYUBDupal5UC+ULaL07zSvfQi+T6RYuX5MF79vZrFgOcbUfUi
	 5OPtJG7G5tnd1mAP3ZIja1W6UcpajICnHiL/BH2qmUe87fLLSVtMEilvsQa68IZu4Eowe
	 QlK5Q5/G6ZBI5Tpt9/XiF6ITLgQrgBnSjj6L2W/aaA0IUI/v9R/Xd16spua4LqyGsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEYdxBIl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E979B606A6AC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E979B606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEYdxBIl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftSo3727653
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=TTv3PGcAIcxPgFM6
	hJtb5AQIWiquDK0+VnpKhYmUbOsgaosrKkUYD78qxFIEKKNRWtMaG5j2rcMr5cVO
	pmLAgvf9zqnUsTQjXIEutVWYiQEE2eE6ywpZvzT1Ag6Qv7JkDVtZ7kqSCryp/EIl
	veKouwVUbKbGBprso5HDd2OHfXELUciEswBVTXMmfi5HwPLB3JsF74+AdYEpENsI
	dMfLCLziJKai4zUDkbNxvHkUySfzq2zZ+WJLRza6Q2m94shAdsdJ8P5tqbwEZ8/a
	RFR3Xe8nC7cmJYe6iOQfXqoNRqufmq6W4WHCU68Dnp64zAQ6f9xXgUJGycVgOnSv
	jAJ1gg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9keq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:03 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2276936b2so572860b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599343; x=1798204143; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=MEYdxBIln9JiTA+Cu6F/uzSMMwV3vzYsKi9bROVCYzqFPhpBce/j7CbNB2rc9Y77FV
         mTQ7/KolU6Ly/D/0/GIMORejjjgfaRwKR/gpDV8qR74RpSWDLBteMG1761ujvyKbS4kL
         smWVAfvhZFHflhLDc2YFESSnVLOWXNTiwHXN2bfbhDYv/NryMA7lJYAIIFzRJ0DH+L+Y
         K0Q9EESJpJZMhYaaV+nPLKsXKVlSRolc/s+8nY91lZ3cVQf7R4/ArCgJeYoev/DmiqOh
         sOko4E6pi6R/4eOyjUkBChcj0wqa5JUyPbhUuK0ZEUcPB7KfIn83ByjqLWI/fSQttZdw
         6nMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599343; x=1798204143;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=YArIW7hFI3Jo+jOGlDSwfqLNAcrtaHUA83zS+vxBVVKsXb6Ew/MkjGuaCfbnVuKrBK
         23GmzbkgICipc/s7emsiQf8xtiFlQGWLhhpRPjgiZS1j+v/kh79QYSj1ryYyLJAvwHrn
         Q29iRGizWUZYFZQEw0BaeEvWsA2R0k0i9NjW6nfQGrgJHJ76uwHArlrD6+DTPVI/H//H
         VmLdKHsy9LfCz2g+dt5Ou340tHUk2W3c4vGZ/dtJYLh0S4zwyD+i7UuNPP5lL6Se+Pfb
         Qlu+SDvzr9PJIt5EI2Jw2vhcGwVxRPOUmnw6t7xUFGZIYfZwuA0TxnTzAfjh6tUL1tce
         UbHw==
X-Forwarded-Encrypted: i=1; AL+hErF6G6imVLDrrAwXt/PStFXnpe/7SaSiORnf8Yax+WBJsmddrkAzJuuGqscgdBvwGo0fzygulZdiQ6u34HY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkouPa4safGuz/74aGB4zne3aPLUkhKr7hLouxTGjvRn5QetJV
	cS8fJcmZ6yfVyOKs0ZYnSTDdDYGXM7VA5wyz7sWl/guXQw2mdaangXuaQ+NKonpk59MmC376BNX
	2e7rkpG0Xm6MBj+sGWsB1PBj/9+fa36FlS2Msi2BPntEj7BjLxC8kukd3OuL89xTmw7g=
X-Gm-Gg: AZFdTZcRl8wX5MwHMVvAOEBm2rs6QkRHURgxYKgmSAXUKsM3e8nrZmYvf3JivvfMNR0
	CZvz3o800KO3JZCtgRBwzCF/Ws5YXk8MMnE6YXybpIEo8RqWUGZCqg/zaOR+CmW+i9Q6k2kLkz2
	Z0zI4ZMe1znGSu45ra3APZIm/Z0Aq7k1e5oDDacS27qD/c+mXQhZHtJ+N4vjyQghmVvD4PN7oUN
	8mJJrOP4ZK72AG7xMGuyDrYOWT6oC28yj+voHMi0dapqZH1yRp2cyWbgQcKbKp1J8Ab2pAZocja
	dKoEuG5EmGDjKNPgFz82ztRvByRL/ZPsmpcVor3YpqFNG/MRoFFxOgEXvjAJSWPFe+u7WZ9sFkI
	KRkL1JPJqTngcVbzUL0dRqADzqpOscFaHQsVDLRYKEEWFsfYdaw3p7YH8UV6mv60HI8TMyVdN8h
	zclvOpkkKV2Qo=
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690495b3a.18.1797599343237;
        Fri, 18 Dec 2026 05:09:03 -0800 (PST)
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690446b3a.18.1797599342712;
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:33 +0530
Subject: [PATCH v7 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261218-nord-drv-dt-v7-2-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=ktYvlONEOnHJekbw6eL2Dv+2Xr7L3NK4AhFLqU800fYxCCmJZCheKst5E/jMPXJ87FSm27prY
 GqurG3GcY1tDwPxVx5cbYhAy9HlGuJi2vDrISAB23Lax4N4qn7ID1LQ
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXxDg6I0bPzZZz
 GVkm6VH4C/o6g9vuzDEkfCo85UwpZCtD3DXCqAvWlutAhP74JP5+f5C+5ynEABZKoxseoy01Q5t
 bbfiYeAtj6ouzFsq9S8bw5vAqFp2SXo5LAAVRtgewsnlvNlm0Pp5fesrLgMPhQGmY59LQud4Vf8
 OmoUtTxWTzsBN9uYoTK3u4I0EdtzJdPPC2cAzLeMFPAbwz+c3gkW//kWvBUxTpK9G4b+PByLVPA
 lt11Jvv42bkEz99HTpmlX7PRKLqf/ROzPPPAvlef5Nl3qQ/5JxOTSjdxZIUBvyuLpys94+dDP9o
 qJT/vUSxax9gq9Gwv2AeO709FTkt2P48+U/8UjWxv2Z5KOEHyGulJeK2OvGaOQ+sGwBP/rAhyHr
 AA3kZO9CGQcQjCIYp3tArpTIWcuAJb1g86baXue87e9RFZJJBMGq6VrmMMjOdrY067bQsXuRPb8
 Y6aC+9KrwiulTDRCFUQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253070 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: h3tS6dOGWMAicj-84bSYHpHTE8Z0fh1x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX2eCoXzReOr9h
 8Cmq6URvTTiwjc5bZh/xgvRRjyZJFqQDhZALsg9iFhBQltDw+wciPhlZJ0svakzRXZQeKVU/xKr
 uH1TjJbQCWyy4jQgABQB7tdP7pwsXho=
X-Proofpoint-GUID: h3tS6dOGWMAicj-84bSYHpHTE8Z0fh1x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

