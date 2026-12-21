Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861837;
	b=z4Bo82VtCJ62nK09nfB3LZCm02YHKdwUkl/4fdZnd+bQol4TE9OG2OQbE8OpMVIazQTD
	 cJRdc6Wdxa1OMmmqUqDlLFmSwo/HpGgB51QA618W/aVpyCX/9CQrJ13oc5GT/8MzV0hP0
	 ftQl9rWbfzb2jI7yE38J6dDo+9Su+mFgbg+QTxk7XVwfMFK3lpMPDiiFPxk+rDDFROzHf
	 cWU5xw3P4DcHy0g2RH3jaGvVOsaP2htZXUaR05F8KWBSjFEgITTVDxzXjECDXLNZ6F1fB
	 XUiemj8DzqHtYrXk1/Dd1KwLywDF1xErERJb4Z53N3qDPF/eWn/TlYzQJN9dPxQi4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
	b=K9LdrM/vE9QKPDRU+4t0cIkCK/xOYZ6i4nyFfLXIcwMEZZ1SPsLHAWoc1HlgtL47ewiV
	 BuKVh7GqeXsTjgcYoDTg61dhuRSN1CXtmJqwSKQA0CNym6agU7j7ojDinJVkQCoyV6zCL
	 zJ0w1xvcXZLi0oO3pzpcq0NVKlz/vYu/Qf3oVmKW8AvZWGrcpJyjjC/MwBLw89jIxm6x+
	 KOtCEstTuR9oD4m3e04LPMxsY138t6qsfmHD0c+iDi/fD8OppGoymqI8gLrHjefb4B2br
	 vwFgDqORYvKADGx4PzdnoJdGumfACy459OaK+5/ESPpK9+nd6QdHXtNo9NBU/vJvx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OP9/oPMt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=egQOakV+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA47606A6BD
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA47606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OP9/oPMt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=egQOakV+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV1hs3464384
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=; b=OP9/oPMtN2rdeO+1
	/wEU8ars7xC4xOlkh/0cKJkf7zEupGOhdzm8+r9N3cPUYmrX1vUnqu8IsBGd5XiP
	XdirZQbq5yQQWtJn5excDw0U0NqqBWezc0rEHo2Iud2XGvROMWR0oUwJMDJQqVaQ
	JljkjfJKlGneCAqWLZN5u/fcM9KmEj2QIEM/JEe2E0Fi1HMVbaQNXipLFjJetK1E
	gLubzlUIyi/94tCq4tGcyxJVkOcxMLqTXA3rkqf/oFCfebHONGeFkOaHNZp1dpde
	7ASupFp4ghlwPDyQxyU5TI/3fRY4j+/phMPgV2Hxlbvg8qXF2ENmM4c2aDblit2p
	dASN6g==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyghjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so1057224e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861835; x=1798466635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=egQOakV+CDFzfI4ssBOZf9BXWUnZjAZe/Fy2R3pCouc0cMiN/IcekumhgTH/wn2HpY
         HamjKwQaK5LcBp/Qoe3COE9vNiW4F6bweCErTm4ipRugARnrJJpj1m/B2rVJhp1bcdHE
         PTWIk80s6Za0EgG2i/DR/KoO97mAI/9HrOBexbRX0ujnA8uuz4dS63ZbtGxAK6sJQ1Ml
         QY5VL4gAzZSuptcdr6J7WY4S4F2udES/OJpoe91BsSGp45WrEnCYIOaSkIcZA7eh8H8o
         Y6HZCvY5gZfsJlfLy+mhlxmrWe9etwBb9sgX5RqzZYeFVehqkFsq/kfuWMeF7YS1Z61B
         o4ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861835; x=1798466635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=QD0qEU1CLRRsPwQKoNF3fv7x36dGvcb1MyRW4U455K5qRqfcqSQphzA0549gEElsS/
         ECgDCIVOdbEkSfRm2ECs/4dc4ozcfKFZM91IiRt4mTyM09tnZIV8CNnCzWeFwys91H6U
         jFG26qWJQDi2tSvSwQEKGbEDuweK9jH3rQysrKS/K2E8Ar2ZKWW+K5MyUW9MMr/HJiZx
         xj5mt8O62kE71irzZlwdGs38JYdBomOYUZgzJqEObnXbRU56kO8VvVTYHxMBAx5DRcmh
         Zd5sd/YMTFdsQ9Dx/PaRoLE+FnrYLCYwd/d4mP6nbF4Wa+D2PTK2bj8tB796P+LU0Pik
         IJVQ==
X-Forwarded-Encrypted: i=1; AL+hErFovi0cdnAsEqQcP4xiu5VaYbKGa1S6UH405HFNXlpEqCF6bi+bfDFTUejOoM7vkOXYHAceJdxBJNLhxiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf1MHq5hNEwuZ82JJEX4xwGuMP6CCOjZ0Eyd10J6L9MZ4I/06l
	wC/gyTFthC6x/lfy6zU+fpoapyMEO17I29S5QaqOfjVqVQgOim3ixt8RXkUaYwt3HrK4zAa9Sxt
	SUKBFMPhAO2WcPIDx/ZUWQFlmFt3Y4RGH79EwB6GQy+KNhVI+ZME0FAeqKRTMH8z3rjM=
X-Gm-Gg: AZFdTZcJV3gq5sppFBarRIIJ7mgDduFp41MQC49ujC42Gz+6h/v0Bn6DLCtlnmzQQyV
	a3GlVI0m7J0Yl2SZCf0GiT4hErd4zkEpgAH06E7GsZPShnxEn16oSaW2sa8PKLBpbc87taRAgOG
	e37D8fqP6WVFYVH7sop4y1ZWr7Bt6g8m0GFXfSwRw6m3RZYTHAGild//zA7P6W1+xAS/awjKDz6
	xJZ1RfSzDUTbQUZ4TvvKRHtHo9dnSXvtRwhJ4BzTHWkKDOsTFEUPt9tiwPHN9FH9ivswS3lzmt7
	naz9/SLyaHG/9uaKlBc+GeeaZI6zAIgLcdiKf4PKboqxaX6LeWEW+WjUVpV5hX5Wzwe36Jx89JG
	ZbvF80NcEcJOzhQLfzboqVmDdxj8qXZ0qif4C+Q/2d4lc+U+4V+jLvT39OPi+pTK54W+stWVq8e
	kpKlB/AA==
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923383e0c.21.1797861835359;
        Mon, 21 Dec 2026 06:03:55 -0800 (PST)
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923342e0c.21.1797861834773;
        Mon, 21 Dec 2026 06:03:54 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm174951466b.66.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:33 +0100
Subject: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3453;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QV6c4D6ZtuGnH+LZXvdPu9W1NG936v5D0ssM8BgW4+Q=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHEOueXl61riOYv66+kVMyko2E1UXJKknROr
 GVVUinb1GOJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxAAKCRDBN2bmhouD
 17AbD/9ikTorHuWB2zLuaPr6uIwFWd6YkDQ02OVs9VaquFIqQFb10aLa7vvnRbYwN7GVvAGzinf
 P3b1Pit+uGPMQL8aJRukaKWM3aqK3e8xViaU47q4fIsh4vJmm08m8FRyQzUzBdclB1jQDikWoUk
 dZps0/UvLtbibGGAtqbqIemgAXey0slh+ZbcHitNTrVgMzYnWwQqprkIwJzqRmzTT8zHGJopLLY
 Lh14hPv3ocpEbPznTaCsT4zOkrVV1jvWMAhO9igu6HclB9Q23kRUc2JERzmooutB8nWIg9fSlAh
 YsgPFe3goUENSQRs4Q2riYTU6RQMCrUh7pw2Y4av4Agq0DXS3VOC36vf7FAGsiMZ/kZqI5TlVsf
 Yjsy5EjrkAYyJG8EH4Tzsf8nqvEyHg8uZw0qxaQJshfsKY3tZf2yCaDFjaqY3B91MehOtP2D7hU
 8Mg4wCHr8PW/JHHzoQ5MHcPQLqR2oxiS+Jd9eyo7mNoF2lTCqBzPXIwyfIwW0b4/Q8o5k30svLg
 /nGP5VVUU2LSiv4lVZ+Mv+zLDKmVGcYJbC8BHIKZDGD5umNjl1cCZ8V/j7oSBdDuIAZPsZpxFGH
 2UQU6GeCBqseVxZFpSKzFUEXQy0d/cICFVQ4iTz0Z2GTii+Ht2hQViH/fAp6fMXY+WNIub21yUU
 xuPylfCgV4wOV0g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX5f0txt7io2ur
 TI6ECGnQzypYW6qy5ePtts3++8hdLbrmFf/E01GYOmNzue3q4Ezh8cl3sfLpT5KJGr3xHmreX12
 Q9Sc0cgLg7Pu+rCUdpFepu3zPYQlINg=
X-Proofpoint-GUID: hsPGq8vo71cstKpu5elIMTeFLbXNg4z9
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2931cc cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX2wKPoVzifjNw
 PYGvMBJ1i2UGVn9yMcsoB7qqPmlDGOfaGbTwi5x/vr/OGXnJNS1CyMdLnBWTZIowgXkuaonBI8X
 rLIe6FA+DQcbO/OyD6r23bNtgUnVUGbIMX86EoGAULhrtCGpVHPJjKgnQEuGrukogz8AJq7p1Ik
 nhTRNKVzIDxjZVYCltHReUjWtn0IABFete/KEvWEWG1OmStnzjIMJsrmGokrgjOp6RqnyzQQc+z
 0pUyFa4IoO4UZnlTHjPDNqWDiEIKQ7OD0Sc/iNcFF5uJWR7j8pfceaDDpAigW9xZcvQoWk1m0qk
 4fxVd6+2s5gtxwR0ugSyXiAPrpPvWR6XSHNQkltUPwaMxAYZT4jrzGnnhXeyti5W18sJbeJcKNx
 BdzLYNsdNJ3aHxDix87N+WWMv+HNcAwXAP0af04fQfaqG9Az2hRRnmkS/+WYjGTKaCWxC5JBwiu
 ECZxovDydKpPg9w50qA==
X-Proofpoint-ORIG-GUID: hsPGq8vo71cstKpu5elIMTeFLbXNg4z9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..7e3687fb6a14 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf11_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,94 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				interrupts-extended = <&mdss 8>;
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+
+					opp-600000000 {
+						opp-hz = /bits/ 64 <600000000>;
+						required-opps = <&rpmhpd_opp_nom>;
+					};
+				};
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf11_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#clock-cells = <0>;
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0

