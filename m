Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397680;
	b=1OSTr/vWnqNfcbW8R8JMwhuoOs3Jk5UCOBKYrF9A9ONhz7QSzUiOKogwVYFb2VyPKZF3
	 M710PGnmNoPJqNHf6ORgi9UbTV0ja+QZKfIDAYuUERaguHg0U/rYIiwxQBERTIuL3K21H
	 3V4YQWwFDotEp0OduurDW9Ef61Dd2BADNWF8NN2KWySnLlALCShHRnH8FGGGRPqtutr17
	 NRz3KNwx9R/z0U8xj9Q4q0vHf1tVS04udSHUVDfIHCkFLOMul8gbBS1ypL1hmeAge62n4
	 YcLiWQnb63qqTj1A8/yR8QrnjSaXBrPcXxg+4Qk/TlwSf1tbW9Yu+u27xjeUi5lvfQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
	b=tG/cldm+IdGJtKpS90H4o9n9vdoOf1qEd8duU1K73fJkOPDWLaj9jXxC5Xso72A97cMg
	 WvejRrPMmeYACdUcLkyhGZ4Y68gOpvnAG8EWDfCgFrbzaquyov9QEexrag1NcJaytUXj5
	 zkmImdDUTeYq1QHXve78tnNcdT540ZEJ/L9dUyOrypBLZfJxfRVhMNEGCVvPxRCQ8gQjV
	 gkgd7zeucMQIRaDOB4tEPMNhEAHpsnrj75WFUZhLujXE6hhWmNtSQZCd2XrEtgWwXEGBw
	 sYMCR6Y/ZV6OjYcDGM1Jj0N3FBs3GwBVzdVZ4SH4fdkEOMK48HvTS6WhE19lcAxyA1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h/x0Xt2p";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822FC606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/x0Xt2p
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlO5m3186743
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=; b=PVg2tx3G9a9h7zGA
	wMcDbYEWFTzWfUf/6SfiVYu8vbeSs58MU15GrPbD/XX/c6+N514RSxJrYXYrNNZF
	FsTlJ9NsZAfCJcg9vm4v815bNxPTYdwQTO0aRZXgBIQqYmAWqCfxd1ZODTEjpvF+
	nxZzgCC27B0CJvzTWNxj2RiEYiLA4WHW1RT2vb7mMnPPpCIfU7/yDU2hh6vBorTB
	t26ZhK6E6SBOJtvcfWKNzCSccspRy97S19VW8jqQaYjDWYlwkir+gouzbKZRwHUk
	DtQEuAJw933CUfgTNhnPo/wPSkggrEaQCQf3aacwzXVVGOKUHFwGYEc/bnN6CMA/
	uif2bg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tux4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so321509785a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397679; x=1799002479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=h/x0Xt2pNR401fyRaAFXdrl//2BcFzzWsG3O4himvHXc0ru7wOIvHGei9nuyB+Lyxf
         Khqrxr2yTljFoWJ56ljdAPaqvMPkSXpMky7SVK3qrvxwugggF+ZUWjCIQOzLVwP46nrF
         p5ch+P2vGaMDPqXl18yAnGLeHgFbrfvMOSbazlMKjsm4vzPviSpcKaWV015/cPQRiiK9
         EJLidF+CUTtLrFLMP71QdY8sgkbIPoF/ejEUhqzAicjYasKNPPBcedAe4eZ/uHV6/qEs
         DEk3z6c0wVQLWqRdKHT5NvFybLI9xiScs6E3QYxJQ7p9ZC3hLLJ0xhSue5wj5o5earSo
         AqDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397679; x=1799002479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=EQU1cvHsRM08stccnau6quKWCvy+rSiky4X8wD2xtAK9eLb1vRCDBAmsg873XLwbT4
         mTFdAx7wwqSheGhA9Xm6Czpx5jGwh7s0n6cw/pQhX7ev15HGwf8EiqKo4GJae5pQKMsA
         nhKKEDxpj8I/KlEqAjZA3d1XMgeLBrfQV/JYzu893oHHGvxjPbau7Ri8jBB1Pflqbgax
         Mr9FE5haOZUeMaVNOD3lYslavLOmvW2D+mhGXFw9KUI7vaPjyfvYj5AXCsliwJiIC+sB
         WFm7bZDVOoOgUzRFa9T3e06zyfvOYu+BekbvOvcJpB13wjX+bKHOG1EfphBFDWHc3Tc/
         kQPg==
X-Forwarded-Encrypted: i=1; AL+hErFmxtDzTwWtv+9jJ8ebBvpv4e/LRjnam1mna6nsb7N1e0sXwkhSGD45kHwmEkPGsjJUVHaYo/o4LYYXVpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFyuKNfN4cZ5Pw2pU4NF2zXL5GEOI0CP+36VDaPCcv0J5BiG3/
	/k6ndzyOH1OX3OswrxMRkuhTsreLX3XYh6WAXBjM4S4tHI4MX6pj72ImgmiY48Ukgtyz2AmV4wS
	NQ31ZaWO/2TbjSEpP+9qirhrsFO0Wa/fcHtzOVVHI64hDqZwLfahtaIhuC6L9joERWk0=
X-Gm-Gg: AZFdTZeekU3KV/JEgCfqaf7rbcuczG59UwFKwvu1SVWZUyuOHSKG/5y1QLeSrgeA0Ug
	Dpn/MLQf9VdP5ypA191k5lO8NSlxcHcUeob2UF7pU24PraHiOIzEPq6r4nP+R67FNYnY1G67Kdh
	kvrqdG58AniJHuBMQDSRrLWK1scj+PTvUpQTTSwtqmyyPkP7q8lxU0MTXeZLhONol9RXpvESlnC
	fI0lHiqS2bSBatVaBop2OAoanK39y5Sq21wbERyRR+gr9gXkrZWFlTYiDzuOcPE5pssV6cFYdVz
	KXjtODIaSFK9CO+eeSnKHV/flsBkwVin6YssCIjjWexg9mV8ZxuovsAtdwo4Ve/hWaKONYtV/Gv
	eSiokOhjIO9N8dCgtZgH6P90Zq2Wysq5HYfbeEvb7HOJPWaTgJy1wHL5PF8O7wcs6r3y8WV+ZnH
	2wKWxbc1zgU9z7e7kuS0UwaQdIbgxN0kjsSwAv/ZTKYXpNY4CzPYIi9hceyMypXJBJ3qTu0Y3l
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175993885a.45.1798397678644;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175990585a.45.1798397678208;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:05 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sm8350: expand UART18 to 4 pins
 config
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
Message-Id: <20261227-sm8350-wifi-v3-4-855d557c8922@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGZBJUJr67bWyB9wjmk36uPSsJMgKsH1VQ1XbwwsbSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Wsq4MLXZUUUl9n/W8K/etxmeeD8hnvpOdK
 0U4BkDEI32JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1gAKCRCLPIo+Aiko
 1Ug5B/4tCFZPN/+2iamCqx0wup9jmmVQVgMxubdnKEDDkpSjMdkaesUmUhKX7pP0c6y8r0zFxV1
 r+NaF4x/GoUExXpQTT3OLdRHUohoHoW6Y1CyI3QhleQjvOyhCrdkJHWfgJXT2meAbiJozgM8+Ho
 eKBtyn6zuYWZMsU6dyCMhaSyQPB7ZeIRkQI3JtxEfi6pIrbI8+p4XcTkIpA7qxHKgT4dimsihI1
 pThwjTMJSRcrSnpwS8N1+fL4SogSqPphFJSGQg57UmjeF8beO/T+tRiWMeM44dRyqqtkegKRBtl
 cFa389a+PDsosjCxG62EOmGPuW+4FbYuWhov56uqPBlKirBC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b315eef cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=GNmHCbt0ONPBLg8daWUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: vSObrsjSiB6hmT_nUQVrg6M6V1W7o6Cb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX5z7N+00cZkqK
 yXvPJWt/QywWxRJcfXUy5QCswnEl3Zfxca/fAErbKiGNKd1N89vBMD0PjAcrXCP2hmKzNcKKUW3
 4Jn3OKCAfWpNe63LCZt2DWKJOou/HqfyMzNseYFymfqmtZiZBZOXCr4YRjcEBJpZcPk/25vcmNF
 9jkwevgr0DptJUpH7ESv3UHYJNNmIuYmi6B37DUMHXoKDtVG/fvgKvpkHGud5EKitUliyZBuPeo
 8B8SJD1UjTkJKJVtFC74f0cmZBWttY28BX0KInbUPtYmNw7gXDQ9utzQH8AyhcYUVvEXdokblao
 ftzBK91UKq9pDYLn4sl5FOmWLCoIwi1WdUZOHR/f0roGVePQ3o6f+/556y+lsJpjxqUup0MnAkn
 G+yMt60plo3lhDH8zA43TCIyde4PkUBwyb3m+be/fLzyteZsQcXHE9DCCLLpXklK7eOiWJQg4lZ
 pNOLblw145weSXDJPWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX4/vSpgb4QVm5
 wqZGzKJtOfkDjHYJbt+PhFkPiWqX9hFAJGiRuFUP/KVEoEzRcrsJGH9uGMsGDVZPcwr5BtCwVAm
 DncyrOrfiffF2sYusw/Vak1z9lkF+M8=
X-Proofpoint-GUID: vSObrsjSiB6hmT_nUQVrg6M6V1W7o6Cb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

On SM8350 platforms the primary use of UART18 is a 4-pin UART (targeting
Bluetooth or other similar applications). Add all 4 pins to the default
pinctrl entry for the UART.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f664..f1cd8f4aedca 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -3862,7 +3862,7 @@ qup_uart6_default: qup-uart6-default-state {
 			};
 
 			qup_uart18_default: qup-uart18-default-state {
-				pins = "gpio68", "gpio69";
+				pins = "gpio68", "gpio69", "gpio70", "gpio71";
 				function = "qup18";
 				drive-strength = <2>;
 				bias-disable;

-- 
2.47.3

