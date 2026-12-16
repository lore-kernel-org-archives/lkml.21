Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448568;
	b=FwlFFry2wsx1qF190x8bicw8B5RoJwPHoQkKxw1uBrwFBmqFh8Kixp0hJo4bvgvc8PW+
	 mY2iwc9wu3mGpDoPtOaky7ZTRjdh24jtS3bnQr4DdwD4YEFYtWEAKWkEp1xcF4UHhNyjt
	 QjZwGE9TwCgz33P9wxX42Hy/ufIAyBC2rlQY7qcwcArH96LqpR9CHyP3sONR/CnQVbQrJ
	 u2skGrmG7T/LXEN92JySDB9qb/NslHsjXdxl4qJXBNyzP+KeCsmAlf9UpqGMCp6Ah8Shk
	 VJ93PxyUievXoh+VPtr6YTLrTKfHlpN80XjktUM1QOLuC0280vUyk5C3lY+cpx5Pfvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
	b=R65QjbcbPiJsouZ8lKddZMwWZ1egqgHeiXduJHQBXUjBIOWy5Hg1kpFgnS+exMr3uNZ7
	 r448xCxGL0QKKvv5ksXYmPrZfzAnswaQafX5VrvFrnVc9Fnr1TnimbeoUZHb9brHJlM4q
	 J875etuU+2AQkwokaZcPpgkQnc3ZQROcf/hzyXdA0RLdEE8p+QoYg/rIk9rmyBJmILCnm
	 seU6O3TLBKS8PoyIFW8+S24wHqwmbT2aLhGuUEUohNSqEk7n85rPLcC3uK5UCIuedKn/p
	 VlktPyamLdm/AV39/XNyRqE0kBFdyodRggBHyNMfoiqLi87UIBTp5+55jEvYHOXoBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LP5MVx1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfafgzUc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF38606A697
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF38606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LP5MVx1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfafgzUc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp3V3667692
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=; b=LP5MVx1MvMXDiR4Q
	6BumAqe+qWEqaz51Ax1KUIOefJPh2F1N6geF8e/j5Ppb8Lb5Lo2h6PiL9PeDBQlE
	jvfSm9P4aBF3O2TAVLZufXpIO841KS0+BkcmzIQO56RxT1fBp0P8P/v4vSMYKvmO
	6wAAKiL1AZv4NiwVH80Ver2F5521gB3c4PChcOplFijCgy/PTokt3SlK+3MG7Tse
	3POLHYvS0HZOrcujqdd/K1jwQ6cgJZOatwZs34gowzF+1/IUUzixk1s8TRcNFeZ/
	CBpEHgDEkRnDmfPD8dn42pwpWW8Y3MwUgB8eY6I9JHb6PfYfYsYn0OPa4yoruRFz
	+Qf0Uw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscst494-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33bf1d17dfeso294387eec.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448567; x=1798053367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
        b=IfafgzUcvdZGMtby81qhlqClXQZ0PycgEl2XlbEstf/FBIXK7g4P8jq+yMr+fQarRd
         xHwFtR17V7iqDnIlcOEcWRhYo2nZeoECwujEQ2SeGRM0PeDPxeYXBRAU/Y4MGNJ1PhVy
         V0oZKSm5LWBCptwArGIIP6VOVKAQyjWZFnZlP/Of1apZDg/Uy1+KstbSKwR9t+QMUEDO
         AemY9Hnu+o4oF/wjnzVX6zicZIa5robVGBYQ4Cx4VzMkh+3vn9JNeRStdV8XodRH+iL4
         nDZMRoTiOWU2ZeKICbnqBkNKNUADla4Yn9P5NDE04uHZy0ciRs3Uj8Y1TkJRQrWu7wYW
         +dvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448567; x=1798053367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
        b=lft4b+wi+HknJ4jn3r7hCQvwrK6jvqYeZijf9FGh/zT4cg6saMSbK8eqDEM1HORR+g
         Ap/wdpeLgzgB9apI9e76P3sn7vfXugNKr30F0NuWHvBLzedz6zaE4EsPEYhMtJqCKsAf
         o641ulM6Hhxvo6JICRZ1cyBTUJRbq5ORILQe1RwGxvzqjvlnjqA+3fubG6SGZx4vET+k
         dxPOnq6W7/2xXwVinJcaX/SV+V6nnESGtUEWuGDscbiIDxE+/WNs6dnuSBJHFPTravl6
         lMh3gGKn6TouB7KAXewxvmncfObTpCMyMzzEytza4SP8izlP4V9fCRxWOP5kx/Ucj0eH
         oEDA==
X-Forwarded-Encrypted: i=1; AL+hErFlyVc0hCwYsVwCAp6q9ZIl6/A+d8j9+NMp81a7HAUAHkOK/0FnCv5AE271QHz3e+g8ee47cpa5mY6al34=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfEuC0euNhtsXUXpF1e5KGMZn4nCMG0zM9dA584Q1a7v1gj/lY
	jlvFxr6pJlPXIw+blIEAWzZJvDd6Zx9N2uQDNZ9r+2LLUChR8SUri9j1HZPmaOPffTaTwhuFTqu
	7J6g9LhU1MCUh4FSJDUCsdF+T2a5Qz8uUYly4BwyTdaKjAVGxlWpYZ18SoqNnmKMUSc4=
X-Gm-Gg: AZFdTZfZuahfv+OhcyXsyPy8rBn6Vo2ihW5mJs679gjHjefdem6X7iV/PBGcwEzJlNa
	0sY6Fi4gGPGYDmilt3rjiYrviWkIhY/R37uNq6TB3o8fUUzHool1NXPQ33MgjdNytKlVRKRI3DI
	0i6yqGkXHEdAwkqZGju1IgBHhs6qgqJr+B4qDn4MKaq6mMEGG7/h/hPeXmRYCxs7med/EE1fSCr
	uUheiRuPnQkuC63yGg4an7iFuHl57qsYhewXbJC2hdTXXfc7jQp6C3JFXU/LKfdsLa7M1LLUNUH
	KyKHnlvDpGi5s4iPFmpz16JhJ980kVW52XzGIxGKo+4LMVUkQ5RerUTDfBn6F4gE9PSJC7ob1xg
	GfHy8ds+C0qz9gCgQH3vuiIHT2t5ROPibhb9998EBf+9aXHAXt16glM4GLtOmrNoqK1K4HDhhkY
	8U2MaB+rCb778GWdgoQ5tPJ+trSnyfY2WDxZIn8jKkMgFZ
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr4684818eec.2.1797448566682;
        Wed, 16 Dec 2026 11:16:06 -0800 (PST)
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr4684757eec.2.1797448565855;
        Wed, 16 Dec 2026 11:16:05 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:05 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:58 -0800
Subject: [PATCH v5 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261216-mahua_iris_enable-v5-3-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=2815;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=WAvi2o9JhG9cfYplv4+YwGiz4CngvSlgLFN7K+GoQQU=;
 b=V7hcdQ/DY4w64aVO2XQozKQHgr7s+ARQjWtvZNdNFOhkar5JUNMornWSjQkueUq+opBCqm8UD
 7b8EMwfOq79DItGHRJblF5/1MJ9yF6lVhcQ+UIlONI1omRMT1OmSgNL
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22e377 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: Zg80SBwxC3HBM8MikQMCn_nAh66ML4hb
X-Proofpoint-ORIG-GUID: Zg80SBwxC3HBM8MikQMCn_nAh66ML4hb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX2jgGv6XkYxD4
 BF2jvHwq7NpYf3BepJr3YkBMZ00N9+rsbhkHwZHjNrioPJb5wEOLYQQDdk6ZRxKSECoyMXCrkiO
 lUA4lVIz2NP6dSIrNt01bMEgmazXe2C7XNDCPIz9FfHnxGp/FXwLeAj4uXeqL1BErkDV+I4W/+Q
 WWiM1AsZKvQCKfTqrdXh2XAgm799tuuwIYgYhePLOMZQ/97Y4BzdUtY3TO+kdvfql59LVqCVIoj
 hOmf+p+IH4p+1JDv1WelkwTuRZYEMOLocYYB7Jimq9dVuvrr2L7kJRPNmgyShbx1+NUFl6UlJA6
 gRTsanV9UF/nNTSDRJsLrSKvFFzgvMsVj9zjgYRcfZlbEdAy58y4TYZ2IoEVyR8/0/H/vszMWqS
 G5OQ0Ajt6f8vRuKc1uf6B82or8lE/Qy7n3S+ZHdCKbHODllcT3Mi7/gufmJLQYdQGSTV/6bFMzj
 1Gx4gdkP3nYP7ppLnHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX817/hUUNTKOZ
 BxdzQf1EEroPsjrwR7vKWkNcTCk2Hrnm3vyJVvD67MbmPLPitf2T7a1aJYmivRj+BSID8Ammy/3
 0+DW3G+SbGX5251Di55M3WTCcnvc4eU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 76 +++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..cb42db4160e1fdd7b7de5eb6c975b0f0e9322721 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,82 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

