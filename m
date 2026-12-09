Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826146;
	b=S1DH02R3jvhocWVtnVZrVXXtTez+LPuzi9sPe9BlZ9xBQp5WfDfCaMpSHhegzLh7TQu/
	 UFL4SV7tq6r8OVRsC7fNBE6VyVM4uy38bIlgI6oqlrR/HcVAWrd+/X8NEKj+luoVGDv1T
	 ahQfMXJh5K4q4bgZcF4DbPTvs8gq9Ib0uF+GKM9bjjjV4XVq4TDCwswi/MtwH8ZwS4G99
	 rYU2VHFIqSwYb9QHHPygsQWle7NDhOzg8JtO4N03/1l75RZher8VcmoUfjoDFDp9tjeel
	 XzAJo6Tc0CJOQqkXQlJFj3oe9yfEk4D/mgKdctx9PxAQ4tTTzMXnbvCzsNbAOhqusDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
	b=SJbxSO0rAOavUpRrC63AOFvyioggKP9wgFELIlj83il8vs/qBas4R6nSxuiAcBR6M0pT
	 SemPuGjokBwp+OJb7L44hAZZjDJgOxBXh12OXtj/izkUh5YY7Vm/07GLOU9esjTqZxshQ
	 ag7ZO9OwHZt2ZtHJh+TYgDtdDyW6dna3t4nDuj5PLpWgmG6KlE9I65naCYAlFS8b39BRG
	 h+NEmYHd9HkF0zYs/d+3j4qc9aIsNxw3p2yxhmOCEv4I9v/DQ8NqI+9VE50EobRuPOeTY
	 fwh2Wmod+p/B/WK01r8kn434Qa2TbLc6TzIAjMDWLgR7ANrT0qOB68nrwCiyRta5GBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA0C606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA0C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATKbh2236128
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1M/TgPOk59w
	dWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=; b=M4bGcbidDFHDblJVDnf9V4usqrc
	ZhXVxMVqZ4XJQ6y+SPmzPBIaYBcosUlNqDzldAkE/tEDcoA67v4786WIDplS9weW
	hTi7n/ZcT7VO3N2iPTkmtZxlaJbHuDWSNYAcZKefgnYFAkSmjpwQXJMkYCna11kA
	x3A13oJVO/ulgoWQNFQ9X9C5S6XCJsn4/xWduTtfEfRLAD9GxPSDQPtmRw+AvL0d
	YWZX/dpGHzu4YbBrWw7W9zECHxOrTJ3UQ5xNF30NfxXIBJCAEXElROtFD8B/uNC0
	rS1GHSIh1jUrwyjTi2ddrHyNDBblePQHkJnYNEYAQ0QKYUMDzHy7e84cnNA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:22:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso9971485ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826143; x=1797430943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=dAvzxAfI33YkiNKd3CEsQOtKiNosek8HoNta1f/QD++F4AZgLbBNozSfJrDh87+gbV
         tSJADODrSxbUv5ANZi7bxziULCi4EDSSi+q8KBE+zrYPQc7/rjTqJ9kDClVdf+nnTg/Q
         I06d+1C3GvmfWeriRD9HcLs1DGiY+042JK6c8KLBKV6UWT6qpdVMoaQ2UpvA9RRhf+lW
         RWUgT7jfD8HXryMbWFbrmwxE7cJDrG1lp03SeHT9fLyE/ykOtXgdqAQGSLsjSqX9BdAc
         S3tuQYp5rCxX8H6xbqw24qaD+irqd3Lh7sAEltykAC4YF1z8snUN+fV0LxaTQM1K7OqF
         luqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826143; x=1797430943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=R+L2/XI9b/J+g8wQ1Xc9lRjsWzMxnTHs+5NxzsLT/qIEx6GPsOvCjd4dpwofuhkkRZ
         EMJ07l+ufcNgTiLlKXs/Xocj2WyeMnTM49gIE54ZfcCZXH72sskg4BnFe/nyegFLHDG0
         KDnAV2gJJ6n9zWZTWsLiwboc+isCMwkC0dnSGdr9huq+KucC08LI7RnvKW2rT1mnxBJR
         1c57SO+L9VmWeNRj1ijzdlrUhQgPwZ9GAIjNKsuWzhP6quFK1IezGNaEabXKN1i3qKgg
         Plkgwaqj//OZxmRq10SIOuAD5lpB9/Tr9fhZFHFLTMrG6WwGcKvJUbqtK6J9egoAhRMg
         CZfA==
X-Forwarded-Encrypted: i=1; AL+hErGzeJPIHhcvUm3UoNWKaBItoyJqxtqkPvo2/j/YghTpzEvEndDRDGscgKBO2yuzuX4zLqrJxcepQSS1yLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ1BnhmlgkXbCfbFvF5M6kpNh3AjwRioxfivixCD7FaL9nIk4u
	NJVB8ejBPf7C5wWWCth4AV5X5XOMWCO/dQtANDAEdkYXvs4YZNjoib6pVRsP0Xe9JTihJriogAV
	FNvTEQ5Gyf1soi/WxxWO+Wf0xhMdmFRSS84pTQ2KroEsw7iApYohShpjZNaCiDnSghbg=
X-Gm-Gg: AZFdTZfxnLlsKTYyxDsrkcUeW3yr4JNoSj6Fxpk5kFdCNexkaedlM4vSMfnrZcQKYGn
	KGtoJZkZd68VXK/w9UZszE/7pw8T16q0F4wIt6SSgD34r0enUe6f3IA8BwPBUKbOaeWHkpBxJhL
	91Ik+cOsjBEXZeBQewG3rqwsxhZPQtkafhd2zPKYcHyPepU+oTk1fO9sQbXh7scO8ORMBOtLKF0
	bwFKOYYPPSVz4rN4kZajgbmRLdfqfdI5Xj8Cxh5HytoWjriIBQmSDJcv2HRY1rD6qJDrXwcF1Rh
	AFhkjKDRX4GHqgte22Z8dHgApIbPIhib3DoUCJaHu3f0EHwp4AyUUSVMkMubUaf6++rciDYJG1A
	1x/XKcc7Otz5n1y9VaTSVjWtrxMg2U9uIjO+bp1OP9px1xFQ+EgGpB1a7G0VD2jpItlQOKgq2qV
	YNOuFewg==
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074925ad.26.1796826143174;
        Wed, 09 Dec 2026 06:22:23 -0800 (PST)
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074465ad.26.1796826142729;
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 5/7] usb: dwc3: qcom: Assert controller reset on remove and probe failure
Date: Wed,  9 Dec 2026 19:51:50 +0530
Message-Id: <20261209142152.3389756-6-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: aVSYNDCoBuBa1ukfJhdPoL16o7Gi-_Yd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX92uK7WHsbmyr
 Ee6hhidjc0N47G/YGeM98+L0+ixHUTDQlNEV75NgiX7FleTCxTiaV567SNOsqFwlJCERsUo9wlx
 rn8011x3rmRl6PbninZZFzA7iO3LLyU=
X-Proofpoint-GUID: aVSYNDCoBuBa1ukfJhdPoL16o7Gi-_Yd
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196420 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=SipdNjeEsZ0rhQ0KXr4A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+OSYoIJwYCRR
 lpHVeS9Z+H/6omArNODOSvSFaK2zkx40zvSzXUrPFvxI+BJF0UHYMcGSfMPq4ff6UDBzq/L3nao
 cDrGiNXcvAWOJTeRarXl4jUWBzYHdyAmHTLv3SPlImmxK+g/fx5/yw525ZSO6jsmefakn0jpbcc
 QdmwA0YFenT6RoOVH0JjpJA+Sf3RfuoH04RD6IUM4uQIXnnlH7OPQChs0RHnBJO5SUtMdXlCfIH
 gjr31ZNkDpV7OlHJbMC/zzo2pT+ZYI9zKitqryHdRYj/sxmx2by8Ggc3MtmwfsWJYumvppvrna2
 PAli9naIwwyfox6SQR7LP/RW5OzhXnw0J4duv7z5XdigAUP2l+MKiRNpGWd7AMuDBkyBAoNC8iZ
 TBvc2XZuevsXHrb9TANW//McNAgfTtqFolrNW2eceb/2ABLM8w0+tsb7tmO9ZWxy6K6zujDMG5R
 wxKPGZ04I75H+9w36AA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller is taken out of reset at probe, but nothing puts it back
into reset when the driver is removed or when probe fails after that
point. The controller is left running when its clocks are gated, and a
later bind starts from whatever state it was left in.

Assert the reset before disabling the clocks on remove and on the probe
error path, so the controller is held in reset while unused.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index f718460936ab..7ce007085e68 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -876,6 +876,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 remove_core:
 	dwc3_core_remove(&qcom->dwc);
 clk_disable:
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 
 	return ret;
@@ -890,6 +891,7 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 		return;
 
 	dwc3_core_remove(&qcom->dwc);
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 	dwc3_qcom_interconnect_exit(qcom);
 
-- 
2.34.1

