Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347688;
	b=pZE9+LzPBUbJMr+jp+1A04WaCDsdKLIGj75k0EMY3rwzbP7SeI9x5oe2HhWzPkNf3rRy
	 0u13ZfQuQeOnGp2X1jczpY4HxdvNMX+TF90Je5CpB7mdTyagx/vQVHyeWveKXWuAqY2OK
	 B4PUP20cKnmvK7bwG/nLvwBOf/3LT1z8/FdAyLAglDo/n3ASGjq1YZdUKl7WZ4mJvNgvZ
	 FjJ7YXzO9ZfhIHzI99bsbvLGo+fWtHrHl5iIrf2axEYNYRbxaibK75RXD7uGJaoMdMjwp
	 fejmAC7kDyWmiHsxllPPhpWJtwcb/BbsJ+GG+S10auoKz5pKhU7Dl1IxuJ+JlMnDPAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=KoDSre5NeKSlxZbpLy+4a0oIrXHf5hUhjtVeBt7yb+h0/2kCLwS9/g9gngtDdAbvNPtG
	 HRuXBztBZw8YI6Bw+x8N7O8MSNYzUPyOWFJJgYBdgkPhZVTqxRiyBeDEB3hj+LegjKAzy
	 AzZGlGb8eKrwtplJCtEnu6ly+3vlBg4v/fCLA2Ci0C2aydKu0P7gQPerJD2j2FSNMltSn
	 bINdQyxD8Su4ZJGRT6dAfcAoFRime4ee/Byta5StG1pZeIxTesQ1bbcHtxc6/ggAPOq3c
	 8yN10+QSl15UxJW5MCSpUumasFtv0bERGygtBYavXii4ZAUO9mQbDNR9bIOHyR15mmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD46C606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD46C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1qPA469260
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=BspAZDGSUYIJxU83
	QqL1h/J4yt2XF1RK+kNl+9rpnMvtAzAPuQJFxw02d5WJNKkeOMKnz78qoZM65PsC
	CX3N1d1sT0TyMKBOr0Iokk5PiWX3xiX8ENwd7PDpvFW8vIR4H3ipD00ehmvHVqbK
	VngGO//qi3iUOxgYwdyDFjbjoFm0BhTpgUcfjztu56h+Rtl9XY3gaTkb4zUedwEH
	OxdLRJprRHpJZDu3qxYYvCfBgYYDIFFzpaLDHeRHhQALHG0BONWLpr571wqGiyv8
	PTNyTxccsKfVyG5/37+QHMML/xL5DD5qKvlIxJTQZCtxYtQa9dJNuKJdrhJzafI/
	aUv0xA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt1w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:14:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2edd25534afso10993035ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347686; x=1797952486; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=gsleIXzeP0M0BVdkL+Hf+iWirt3Ep7ZYQgmVTbTQtYvcOnmIU0PN7khSNblxpANYk3
         k4NtgzlsFA2hKN9xkUBoI/NNz6i8f3XyMYXlOGKoQLL6DWy6p/eJFUfxuUNLzwprkL2z
         myvcmw8BgA1sBCFex1PqHY5r0d8jEiDtIUTNqgJVJ8uImzQA/EZwVmbLkIyUFJgV5b1z
         pEfyKkoyAlQDcM9sbBJElUa9/sf9jS6kQVioQt7BWlCsRoov3AEqJSWTTozZes+Fy7pk
         VU8Ddz2DVwHeC9zoXbL4VAXF4AIeJFVaLvlXfqvqXIDkNf4Qxpd9MhdxH2uRPo3lIx0K
         gEJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347686; x=1797952486;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=BfsC77pV+Bstycky7lXs/oKzqDgZve9wizxJRaYA5p23OkvNt/DrLaTg8DjlDsQFNF
         R41NjTo4aP4JWbGVb+pDLCPox2Aqvjlx9PPsax0eSZq3XMiktDB5jBf7Mv3fmQ9RlnBJ
         ioYXAZfW2mVCBKsQgz+cpU2nVEdg3BoKtxyppfrKn70pS0c9Mass5i6omgSQEVhlOvIa
         vK7YXxW663LbI97uE3kRoQoqoSpV6Do1SS2nn8GjBH8y1yChU3FulDSGLp4x9ZBf6G7H
         w2+PSRY5zHBHmlnbCTDWclReZNWtyQtic579zS0/dLPjLbm8WIM0PXA0fFdLy1823fX4
         SEjw==
X-Forwarded-Encrypted: i=1; AL+hErElE1g2fbcv99fphlfQbY0pXU1Y5CUpNh6+O89jWgWhjrzuJqgUvWz+N4UMDWUDFQgkpmnGgjQ9Frty/Zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs3T/yuABCbtdSFOK1WSZNaaRznsP3pGul2qGRynZRdvkqHKwS
	aOxe76s4CY+T2LaqeytfVkswZpaprWPhf+yNhiqk52sErxOFXu7NuyYn2gqQEmgb/WqPetimmLt
	qczDCLiWC5sDZr4MwpnQdqEDuV38t7+KXjFrS+y5K3K8jd1lSVrj5a9e8MypGqyTPVe8=
X-Gm-Gg: AZFdTZctL+ySg3gCuZv9KoUZCt7Vs+wDQcD2HZK/Jbo3lSutL8yPbGykQT0xWvAg7aq
	Eoffl+STk+wnrN7ZkvdnhAFKk2BdQ0kMlrxXImU4kJfBY6JnRCirlJk24rlk3mX2v1tcIGVHf5k
	64vNJ0BPs/wirkUyu06WGghdHLgz9aQFbd45O5WxRQm3CCewBJ/JxLjP0P1NkNATReZ3VTLQuIP
	WR+FPPR5il3tAmIG9XHxbwhvERRTMSTCpqw0kpKceyliW0XYC5PNATQSTYvwT0YYwm62cup/+fI
	MoyT6Gz7HZFuGI8mQ3pwfBftv6cwdYBABWtZdfdIgIDgoUVdI86PnoHRxPmDPSjIWmcL4ETOjZM
	dOAdkl1a9Oc+j5HfZnpot6FTEmXJQWRxccNT5bdy/i84KFWCBxzsrv9jCgiLyEMcFi8NFRrAanl
	7AAk5x1NdA
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306655ad.45.1797347685850;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306195ad.45.1797347685081;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm23329355ad.13.2026.12.15.07.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:44 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:43:59 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347664; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=OYNYK1c05UiHU9jI7kfgV58H1wyhPF2yCJ4Ja5XYJinnXJI3ONPR7CFIaG4iVQey8J4mRZiRb
 ucVtEKE7he7CBlhnogIH5COqa50xoXfCykWbhxj4UXuPfgK8MiIufrl
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: qluVwVwfJEt-Z6B9XPtzsEkFwNmA5ZLY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7u1OuL4afONB
 i2wJ1KhaN5GXIT2u9CxnZrnqaNCqbHkQGBrqmfDRh/sX5le8LUhS5Ux4Go3Z4rtspejwJcxYxPC
 ouPnVsC5txtHIjX7Q2kj+4LA3oVAfFg=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215966 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXxAL7T+ioTJ2a
 bl9aXQczEVEMqhEWZGqhgXkMoqDqdmHRy5Ey9WwnmT9ZXbCAnO8uhwwbS/3KDCTfdmTqvTXnQk0
 g02Kqy5nM7MmqQvy2o+ehlHMAT+5z66lN0eooW/mrwk6yIpQWVrbl9GNCsezGf7FOCi3K2vDzuF
 ExP8aO62LMczQ5fvcn/rRa6JuuwCzQhaXfKUz63nnSA0uzkxg94hONXFErDazGab3pTOVPsVVWa
 NXZ/EMgzD8ssiTEDP0nXDu0eYVT3Y/Zgchi4ZBF2cLGINghuG6veas2/PteihFEQoP/nidwy3oo
 Gw8ox/SweqGesaQtBFkNJ8sp+G7aKBAGdBdv7AICgKtGHdGsVnpSIh/nvcoPiTo4ogA839NXfj4
 zlpulPh22p8J3Q+q1kVwdNjOYT3DJOq7fEv67gE1WyhoNRZiyI6b8GqMM+gmo1ZLOVtsUNZZGGD
 A/MeTua5w0zVMtVOQlw==
X-Proofpoint-ORIG-GUID: qluVwVwfJEt-Z6B9XPtzsEkFwNmA5ZLY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

