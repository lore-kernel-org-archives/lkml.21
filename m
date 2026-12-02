Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205619;
	b=lpuFZJ22IXaWKjzrXUdP60RmnUX16k8Si2BVz1MKeQquRalS/grD5/yqgq+eJuRVUjfB
	 p6+3NgD21tXDYxB7/0kaU81WhAKQbU6jolMmHfcVNuF6l+l9JhQCghllC3jAIF99X9jUT
	 zxkv4qb86oZMmAdv1jGwFNXzQztwL84CT2LuCY+vYtf9XS5QCJo72PLs1QfovYz+BEwGY
	 195R+B93SO3Ga4gtC/FmEjmsvpUzbWTUjont93NVtDjE/I89gHm4lXqqny0W/FvdiDQ9Y
	 YaOlX9tbUM5kQRXkHbQOA7xUfIY/dQuj2PzEpQ0/C8K/2t7iLQ4YL4ums703dbtUuIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
	b=ILY1m6w6FUNdAdI2d3aBrw7/LpOUktT2iO8qQlXeGuKDuyJ7rS6p+7HDAroJgtRdD1OE
	 ROx31waY2JAD2QTCagY85F+789Jxsp3yKbzUSCXiJ0pAq+HcATbfPy/hzgRuAuJ3sut63
	 HA/VdMBHvDx3jdiLqAUQEnsNtrjFJQYSg00ptUYmB3pBAFF5iLHTG47s3DTT3it7xARea
	 ipYb8PS55cOeWlcfR1Ljrwx649qGFakDpTHWlryHBfTxd7vIoSzZE55he2p3IN+x/HQoW
	 9TsNrYbwvuO2ocnrq/N3fUb2yhMv0HMGfIwqj/Spd2aHKkV1k1pCEIOK9i7yaENW6Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MJ6yqI/l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEB3606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FEB3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MJ6yqI/l
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMgY672626
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=; b=jrGCyn7gva0KmTEu
	TmSe18jsP4GrdvVBwrOV5c8NwvIuHVv0q4UgvARg/i6mNNgsKOcJ7vO2mP1nsYGy
	MEwKkZD0tukQOizD70WOIKC5Dz+mAPhZwhAD9ePOe1+eiidQsp9rZTqwq4UyWCQp
	mbWBcKoaNF8V52EccPGW3qCzNUc2cM7VT6ANodj3sE2YXpt0ex4pDQIPIIbl8cXo
	OE5QEPV1TZScGDQMsqr5Y9KxRyfwYJ4iOz+XJX/B79FEyJjDSPK9wwXAiNHtTXyZ
	HlS7tDsLnGdH98U7ljHvh37ei/2hYc/da2p6mfgGmMZ+ceWAo+gF5/3cPYG2dFJv
	NXnGeg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2y33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:00:17 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92135a58c91so179441386d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205617; x=1796810417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=MJ6yqI/lcq1VfatfiGNqlKhVKZSloW+m5cmeeS2uQTvwseEt/MtUr+SgUfXVU7BdCf
         AL8sF+/ET+zi7Go8t+95/UUqKXEdQyhKsF+CMS+/AzKDA1kE0TZ7rYysEgGNRvtzWCMx
         8Nj1dhfItG69wwyQsDPcYwV4PFj524JOzlqtaTBuVS/RYl+BbRpQPy2UXQa2CcJXq3St
         OffKKcx2AUZia53e6Q5l8pXzMlbemGZKIEMWcqNxH5iH/3odT7gJOLFIrCZMxu8ol+AI
         1SIIuM24J7ANQpkkxYdMxNf7lH1Uy0XGlp9djUCN+WiNBilIAJRRG1/m4aK4gkfQ3s2E
         ONiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205617; x=1796810417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=aYQLnh3UXAOy6mh6whwrcsKORXYJMRpsPb2/I/rqHe4W6OkRswyPzglKYfjQ/RFvvf
         P+cYOf6T+Zrt4RW4/GmajeW1MPwCoy/Ltq0ZlyvoMV5JSVqGj+a7HoWkPEmHsBsJWc+5
         paZuaAviaB0NoCZ3gcADVgcDmX/aECCHyAk2V+kBuCG3H+KRFZ+lvk5W+70fPm3iUvRl
         mw98wFtkh8kRPD3EoEX/JKwSKemVPCI4yIfsH3kIDuq/bIi4BkSZSG6gijg4RpbS4Wjb
         6AGhWJiwYsqqD8LrO47maXCcsm7vCctd45wnuZ7SVhARz/D2Y9bZBEG8UoYSEBf8fUPn
         70ig==
X-Forwarded-Encrypted: i=1; AL+hErFCi3rpu5W+yV/hWAquONi5Jgaku+m/dl+fYFs7N4vYk2fAgp1dfBAlu6sMyHYzW0pKI/b45RIsK2p+TPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z86F0A8bmJptJdkKm2Kh7poYSe33M11FdRW8JeQ/fngkJkWUMwL
	ICuRp5FcRaNaeH/hOQED7bJ6L0N7WQeQaZHPwI58dJBQ3WES8iDL49seMqHM7G0XncSfIZkU9Tn
	bnTd8nV9dciXQet/IXGJhIPCtXilr/w68gMN3rKuV7+jnImzdeWwxgBHCxcREEI0Uw4I=
X-Gm-Gg: AZFdTZeI2t+iZnQe3H7N/RbxZc+8ga9FLQwTcV8IJUG4trpA/rFfSochtJ1gvihMYfk
	xc+1c5Pja2Ogayn1aw2MoqlGNYVZIEgrcyA29K/PYKPpsN3Zo02d+dlJq6j2kiPVK1oSZ/ifzkk
	87ZeizuDc9rxTHCm/9MydssV20Dg8c+60dDc9TpHa7NMjKdph3VdCDoqPd0SvlZvJGM9HWkSFxr
	6OYzLNQ3difKiAm84H+zZddYorIbS1ZTt2uswEdXXvqT1hs+AaD5EipDMYn6GHInkp4o4C83bsx
	dflwT64gKUm9S6DX9bNrkrZxMvAfm/va8ZltNo9YEJIQ7+9/goOuMdj4KAQtMjiRjWMjRcwKxPL
	IVcJ516qPiGxS53fAkgePTa94ssQkcMag2Pahw7Qk7/Zxj/UIA4zUBJtvLMnZ82ShTAiAawoTaT
	QKDCvhZsp3Y2rjyUtxLvWilXIURHQ=
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750028036d6.50.1796205616759;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750026816d6.50.1796205616132;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:15 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:34 +0800
Subject: [PATCH v8 02/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 Eliza CSI2 PHY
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-2-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1652;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=SpyN4bB/niwBFGAqhdOlRIa1Ze6fqvGRKP0ZRLx2ZUo=;
 b=qOK/ouMXIaZXKoCg1pOYdihG2//Xz+FsbJoa1oVM9lE4GbYg3vjUeANaOEG9N89WCaAkqZ8WZ
 Rd+cWcrYBFRBoUIut3h8mrFBAjClessMxMay217Xu8pTqDc/G2exs3E
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9Lu5wiWqLK8F
 jjiEUU0NpOg15Qn8iJDk0LcfHkrTLcs4C6RvHC9kaxw7mauviVUZUhXO6UPKxyddCUxYRyW4q4h
 M6vppDddJWjS0Wx9rG2iIOSGKSrAupA=
X-Proofpoint-ORIG-GUID: HkYqMJh1IBFuuwa6_EBcdQWOIyJdGrCZ
X-Proofpoint-GUID: HkYqMJh1IBFuuwa6_EBcdQWOIyJdGrCZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9zm1rV+6nf+U
 cboXbRQoCZUxT2zS5K6OYXf3AvcW7dnx9jSUFB9l+Qg9fm3ffPgbLdzKgq0TZ+LsdgFnp+U39uG
 CUYUCUHV5lWXWfTpjyDkkp4ejB3C7GVhmnUwY1kxwZmeQFOoKrDf9xDouj3gF4D1j5F9rbFFkzz
 IYyd1RAqnE85c/HOdzVqFvsIKaoYh4RUTSpkNu3ZAQtAYKd+DnBjeP4kuNPrzuI2Q7D5T8czvLN
 UYmJmQcBoK+QbePqCp4mnybU2uvrExWVDSFfeqxlWzMVP1cKSE4m5boE80Qj/J93rv9qZXH0Abj
 0HQChlHatgT+5k9XSRxxNPASzt/w8c6avXrSZNvDBS4uo6BYBA7ulIBcWw3wFxeBHwhfaH/0aGo
 xzfWPic6cIk4DiUDzQfChOo/eBCv2GIRm7x95nPw5J6b2jTf1w7A/FicVoqpfVRg5fyL1B97d51
 gpTwCNra5fzPKeNe3nA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fec31 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EkbDzaazYXS0S9PKDw0A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add "qcom,eliza-csi2-phy" falling back to "qcom,x1e80100-csi2-phy", as
Eliza integrates the same CSI2 PHY IP.

Eliza has no MMCX and MXC rails: CX feeds the existing "mmcx" input and
MX the "mx" input, so only the power-domain descriptions need updating.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index d410b8fb9a13ca26ddb99ffd22ffe08e0288140b..42718bdc58baf9558a327d2cd72aa16adec56e5a 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -26,6 +26,7 @@ properties:
           - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
+              - qcom,eliza-csi2-phy
               - qcom,glymur-csi2-phy
               - qcom,sm8450-csi2-phy
           - const: qcom,x1e80100-csi2-phy
@@ -53,8 +54,8 @@ properties:
   power-domains:
     items:
       - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
-      - description: MMCX voltage rail
-      - description: MXC or MXA voltage rail
+      - description: MMCX or CX voltage rail
+      - description: MXC, MXA or MX voltage rail
 
   power-domain-names:
     items:

-- 
2.34.1

