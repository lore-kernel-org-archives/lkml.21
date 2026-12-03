Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314922;
	b=jruoVMKAwgZrXpgpNJvfzVrKzeYzbrOO44n1RVAx+EoTvLEjku55aU6P8Tzxv7PzLFWy
	 tBZbKQHTLfO6NMxFiAVOX+ANnIt47aEOmB/PjoM9Y+U1TO0Kzu9iVKdt8hbRUSkMwCD+S
	 v6/EEMo6Wpo9KgYhnWj1afBA0nxq+O2sDHnbzk7pfA4FO8A5PAVcD3bWLBhXjUStTVKEm
	 W0t+fuWOqb4ceeL8EfEFIJBFFwuceI51gdtDZ35xhpv/TzhR28NCCPxrx+9w85b/2nybd
	 plZT0e3Av/wW+TlHhiu2H1GdPpEZcjePZV03bO2kii4oaXu0n+6W3Fzw+dLZhhMScVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
	b=KZrC3/ZejS4C9q2vcmGaI/VOqb7hvSMeD0xzrfPZBjnR/jrh4oUrajfl7nlYwIAMdKYi
	 UvCEaol/y+TRNWzv8JIYkbRbTaNRE/6gxWcVYl1sfjT8ILVvZgqx5Eb+ISnh2R9NP7DSt
	 kAvgD0IgpbqXS3iR7oFr9YWnVqPDReIXCB1Ty7Xrn3n103N8lwY2NW7XYgobRqjWRc0Lc
	 psLHhKMTIwq6F130oXUwtEiqxAZFyN8/suOhoIzAp2NjOY9yurUxl/+zjw+e057OlhaLw
	 DD8sM/iT7ngs9XtjGvV5ga7Eq3ozGbKKaB34ndkLfXlU6TRn8HqlY3yWTSqF4CGXvOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7eoHWcA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcnTcZ30;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E018606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E018606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7eoHWcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcnTcZ30
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmZYU3830299
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:21:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vhUhg6PL9HSEFJknnCQS2c
	hwzhmuVxiVm6FmwKPSb40=; b=Y7eoHWcATU1k9HK/dxQgqZo4ci558V6AkOHRjC
	cEGSYlwV//BEYt3A9TjRIT4xGTo3xVAOwXc6j00z+gd6Bb7o4c1vtPDEDgG+mQIM
	Y7diZwv4d/9VcO+e8AIQHP2YzVGerpM+KrcP1juhcginIOtWVE0VCXzT98QO2JW/
	ndM9v7j4ogNOF/YtRRWtb+6YoXlyVCXjikC2X6D9VXSK1KSGIG/gjJgOelGk7W4Z
	/Y9tzJVDlFcdX3qrZgNXdbDuszmu4fExiHcmwiX0/bv8N4TZY2bg6jJg1dY7wKHF
	CnswCFul93Fv4eivcB29EXya+coLT9y6vi1z4aHYpcuKIYjg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42f40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:21:57 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a064f294cbso11542211b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314916; x=1796919716; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
        b=dcnTcZ30E/td92CTnuYDLZj4qvIZUxk2Yd0zosfLEKjxb/Th0M2iSEBmGHQhV4ga9Z
         VrN3uvLoMFwM6OoDfKHgnsBn6jg7zBfHg3i05KyTnJTHBhL1teLEAVEbxnk0BOGtgDg3
         Lvqr1sUwng6Pqqzo4FHGPI/9AVM0o/UIitBgQ0wfH8RnHYkDRSU3OUHHsOLOo6l7ZTWr
         U52v5M2m7hgHAZmMaovPgJsq70RyXbVqNWbam9lcRrYQ1qWU2a4NgEveZy0K1jKmJSq6
         txeM4eQ1qEiWSb9ZpUnWtBcN1bIvao57MQOjKCMHGPc/t/rnRoMXTqoLfrhupeUlUTvA
         pc8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314916; x=1796919716;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
        b=t+jN8H4nDOKqCE63Mcz5J9ngsJMKN046yq0FxX+H+/hCdOcAdDr0jq7zTFsT5o1ZES
         EJx8q4e1kPIbTJcZY6YfDWmvHS8yND4Cx5E3O0gh4IP+QMjsK0P8hdnrL7ZeP/r/l34t
         4/W5tJ4Jf4MoPHJViV9qd6pq6HP3vPz3LIoXaNnyRAwDR5+8PQlXQ/DCzpBDUvd0I4vH
         PCnvzCKnOHAsoaXk+C3n4x1G6YueNMQxdEWry6sv07GZ1MV5XrM3O4W/00TqACHdYQkn
         Xhpjuijy+SYRzei4l8ilnLCv6UaYDf6PCswQZ9SqFBDSZ4OH4zONcnbCsIvHmcnITI5a
         geFg==
X-Forwarded-Encrypted: i=1; AL+hErF9VmUhd8X6Lq+e1BbAHUW/j6bI7AJeClYFVevBkA+HzqJsb9btkYf6a+Z5f2bVSdTWPfD+O556abWH+T4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8oqfh6qEuLmiDBjkpd92uBEwcMjgXWEOo5YvQVcLb1QWzJuE2
	jJpHHp0pPXnEjNB0VasL5ey1jcHWhLd3DKvVLJ2zxTJ5joD+fdx1GcoJ1Ech3qjOhHJaH2L9WNv
	a1W+0uchpUuS9L/WLzsqm/r+NUvqTq+cymbAwHYZre1CuYYlmDxLQFxF4LMUI2HEuzus=
X-Gm-Gg: AZFdTZey2pfHlqh/GxP6ups7JnLNrmmFGMX66lAyIcDqEuZU8r1i3PaWd+oxCQfHSi2
	5gjIpf4kDihEIf9ht3kgXoLOp9BPOh5VBXWdXOF8+YCaw5hqoLA8rnQovFUVsT9nULfRcaUqv/Q
	S/3jZxYo9c2AfixTT7TaFxXzpuMiT9U5jGRTxJS/w4odp6pGqA7m6shFDrc4JgR4RrF5VEKRC2L
	F0UmWpyv+zBECfMszceHobsSWfSeDcD9dj9tfXJAexdUPr4F7dW5jhWIApXG/jg5MRrH/Ou7tXL
	UCaju0W23fpdEfAdVccG85ylkW+OV1ppqWhBdCA/fILBR8c0oi12cyyBqX/ae0G6+WLhahdZcLe
	HQB/NsgFPWVRcT0ZK1xcRh/oRKEwB/FGp8uzPQ4jCwVK9bTcMvRPNe4hdyffRd4jhUsZVoyr2ed
	LJJ0yh
X-Received: by 2002:aa7:9067:0:b0:8dc:f1e8:5c43 with SMTP id d2e1a72fcca58-8dcf1e86a94mr2357376b3a.35.1796314916343;
        Thu, 03 Dec 2026 08:21:56 -0800 (PST)
X-Received: by 2002:aa7:9067:0:b0:8dc:f1e8:5c43 with SMTP id d2e1a72fcca58-8dcf1e86a94mr2357325b3a.35.1796314915699;
        Thu, 03 Dec 2026 08:21:55 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:21:55 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v5 0/2] media: qcom: camss: Fix Glymur CSIPHY topology
Date: Thu, 03 Dec 2026 21:51:48 +0530
Message-Id: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAByXEWsC/3XOwYrCMBAG4FeRnI10kmliPPkeyyLJNNGAtZrYo
 kjffaN72FK2l4F/YL75Xyz7FH1mu9WLJT/EHLtLCfV6xehkL0fPY1MyE5VQAJXgx/Oz7dOBbJs
 zBwpbGdAi6sDKyTX5EB8f7uv7Nyd/64t6/1ueYr536fl5OcB7u6APwCseyCkwgbQEs+9y3tx6e
 6aubTdlsLc3iIkBcmaIYjhwWtWVIY24YMipYWaGLIYG64xShEBLPXBiiHkPLEajG6cx1MYL8Y8
 xjuMPTUvb+pABAAA=
X-Change-ID: 20261102-glymur_camss-1cf83f4a447f
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=2306;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=6jpRQypWpKUlnSoKT620WKUGQ58B5RE9Axi1kmMxpW8=;
 b=GlrvGAG4Ug5ZPkJXpaY9+cH0nna6gwalnHpFn/OkIyIdwetO66UEk214/SWtdBBgreNmLOXr6
 sg2Xkkk/uNqCZJbiqF7zzrLV6nnRnK2WYyO1JJegWDm0X96QyMzImvK
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b119725 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pK6S4gnYQHT-astzFysA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXzm59aWV/Amf2
 FWZpnTA71w60BFrW7QMuCw9PZxY/oAoyTUDM1Pev9L28g/ZByq6Lg0/Na4s5RY8WgrD1TGk9gmT
 Kl4j7IUn20YRWZByk47QQ7OscdE6xVyK0tvCkP/Wax7OFZ39/u0JACesUcWbdYfktBVT/0UE7Ir
 ChPrBUNMzyDdZDI/ZMgZzXKeXw4oqVFuHwIo2xAXI2NS653wkG6b0ZiCE8Pr2AM6JglI8MQC+um
 k0dG8MO18ece91LYPBhDoKQWv34ZhLZtz8uNVSOc5nnYzQziYdlqn6Lp46xYTYrpYrCrHbFP+Jp
 Jy0Vwa8YXMLmbUwq5CYxY0Hkh4obVvSXEUrjYbHlu/CWYE0VPOrpzZOQU0b5sijyiJDnBRJf0wQ
 lJl/mwgCbY54+jJ692PYLWLB6LZe24gDhZqEK+UdpJyGC7IfwH+92G3l1VM6Um2pmrpzXNv3W05
 UlwDJjX2KSMJVK3nN9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXz2sg+Vt+G9f1
 dkPQSsAH1scZVajgI8PqByUQMK3+VBTNxvsGwU+wKXCvNXrv3CUZ6Tmfehu5347fOBGpZqMzQRQ
 nzmYd/LDpAZxnUVGdT55TuIvXp9jLiw=
X-Proofpoint-GUID: KGkytbRFtjRHaT0waj7LkMm9qe1aUPdG
X-Proofpoint-ORIG-GUID: KGkytbRFtjRHaT0waj7LkMm9qe1aUPdG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030065

Glymur reuses the X1E80100 CAMSS block resources, but has only three
CSI2 PHYs instead of four.

Update the binding to describe three logical CAMSS input ports, and add
Glymur-specific CSIPHY resources for the PHYs present on Glymur while
continuing to reuse the common X1E80100 CAMSS resources.

This fixes the Glymur CAMSS binding added for v7.4-rc before the old
port@3 ABI appears in a final release.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v5:
- Rebased on next-20261202 and resolved driver file conflict.
- Collected Reviewed-by tags from Krzysztof, Vladimir and Loic.
- Collected Tested-by tag from Jesse.
- Reuse Glymur CSIPHY resources to CAMSS_CSIPHY_RES_PHY_API(); no functional change.
- Link to v4: https://lore.kernel.org/r/20261123-glymur_camss-v4-0-d7db74f59e22@oss.qualcomm.com

Changes in v4:
- Rebase on next-20261120
- Add Fixes tags and clarify that this targets the current v7.4-rc cycle - Krzysztof, Bryan
- Rework commit logs to describe the ABI fix and Glymur CSIPHY resources 
- Link to v3: https://lore.kernel.org/r/20261119-glymur_camss-v3-0-71ab966c41c9@oss.qualcomm.com

Changes in v3:
- Clarify the binding ABI change and why the old port@3 ABI worked - Krzysztof
- Explain in commit dropping port@3 does not affect in-tree users because
  Glymur DTS support is still under review - Loic
- Link to v2: https://lore.kernel.org/r/20261113-glymur_camss-v2-0-b1b76509c744@oss.qualcomm.com

Changes in v2:
- Rebase on next-20261112
- Use logical CAMSS ports 0-2 in the Glymur binding example - Krzysztof
- Add Glymur-specific CSIPHY resources for the three available PHYs.
- Link to v1: https://lore.kernel.org/r/20261102-glymur_camss-v1-0-fcb619fc7319@oss.qualcomm.com

---
Nihal Kumar Gupta (2):
      dt-bindings: media: qcom,glymur-camss: Use linear CSI ports
      media: qcom: camss: Add Glymur-specific resources

 .../bindings/media/qcom,glymur-camss.yaml          |  6 +++---
 drivers/media/platform/qcom/camss/camss.c          | 25 +++++++++++++++++++++-
 2 files changed, 27 insertions(+), 4 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261102-glymur_camss-1cf83f4a447f

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

