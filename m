Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954522;
	b=HELzlVBanvB1byevFIl81hCgvF5DS51nNKE9KUS3gIIHXD7tyso+5uju09pl1OuApzL1
	 f7OKy3NQilVNECtoHF/PGtvT+blaDml25wzYDEyXmZjFPa7ocJFyTPELMWePnoMXjpGK8
	 9qQhLBceRqAPcdwuK4wrJQtZ4t5jlNjsRNWH/QrG7HARvxeUMK/1KnIjR3enNq6y/fP8l
	 4AD6ZDvi3mzjK2P02htcxm7SvTUA86vMsYBTfm7uQYbX3MT4ptnQM5XAjkHgi6rDAv+4D
	 z1FYITIil+8uTbTXuDRzyrqscuTWzkQUWS3O0TFBWMY0H7XCe22epSz1xujVkcnC3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
	b=ZNEwgozjgaxYBvHdRTY8PaVyS2KdUIO9Y7957DUiyYQhmg8N4U4mRfuG7dq9XH/mvyZ+
	 Bmi5klu5eyPPreU8Fb5qbXM7DE9Xyo7qjFfBo9+IiXe1+SB3MGT2cYcmkj3HmJWHvg5Fy
	 SEphiKj+sP6gcBmxObnuoiU5kgsOQwXd4Nd3pKqYrlMQAhaj6rYL7bIZea2q5jczZc2/Y
	 7pJNEjG4Y6LHdijUGCwcIkegyw966jiXg5u4npV06TXjw3DDeKZcBfochoCHZy/pfxIcD
	 YZQ6ffQiKpcotEgIXTt4csYjXyWQXKZIX+1KJxkDmeooatUY1cGJrfxSSnUvPXUQP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0017A606A6A3
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0017A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KqMuYxOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOWo1ROv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6NES3584557
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=; b=KqMuYxOvW3gxvwYp
	4ZYWukSnTJzrBbTZT3qI+BdE40dSx/zPlCcO40yWJY33KUlXlQTNCkVQop2iAyTs
	HQmNNZiY5WGwH4ablrvUB9E+7Xf+SdvV6b50YGrJ5RYEQgsAYKEuG5WhqPBcYXvc
	NI+yE0W2BwVtOAIUSb2HFy06OXxKf0y1fBBNlzou8bWSpJW3+mcDtKpPdUIPqprN
	pAULd/BIrLWm9RpYggd7p00uJuofozYkNy7kpMZFo8MEHxJxcoI8SCkSMZhBO/zJ
	SJ9mVS2BSJ3GgrfqOCUBQtXzEXlvUL/bpyjX1Gw3ELgVy2c29NARQfgfgN51W7yt
	iz52HQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb0564-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so159213285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954519; x=1798559319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=GOWo1ROvPfB/NrJ6x7uCQiC8ysrs1/KUy081CTyNnEMSVkaj/z2Pie+SaA6UmPIxzt
         nJW+wE33ioLtOaTZEN2ZIy8GN89HSiMiFGCQf2ls2c9bocPCFOaKQfBCQ2Zdd1GrGdss
         kUWTBiCjVpq/4t2Dxp33TGvwhv1cVTAeHbr6bCa/kvBEexs4YhqcMG21iU8WbKiF+wxP
         5+9fIW4m3ORlJy5Is6afhSyv8yx+8LH3pVVqQgZXbSvCxd2JKi1pHyOIjMnToJtZwYYr
         gRseLlM1rnEheVnzZb/jjI/bZEEgU7Bp6b7KIsuFqw/sPJmO4eyBWHRpUcIecFBU6GTg
         0cpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954519; x=1798559319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wncLweB59RuMT4+9SHyQUEcKTF0aI06p8wCDlQDaYyg=;
        b=nS5PBJG4Iog/Mo3paNENSWBoSCF80ga73huJ9bT6os3tODEZWVX1BrcmeYFLIgTjKK
         yZRYupWtd53Rfb8wFMiCY4djFNSSy2KxxVjfvSSTQWm3yb07fRxfB2NUpHfC++leHeO8
         juIa/Xbn/D5H3YI6KyQ8UM421MCcux4ZNIiDH3wv64ZgHF+oKBsav6kZFB+sMyIIhQZQ
         fXXuat1GpZpqfkgnBX1GUI980BOuQecWMOITtR1JGwhwbdUnY9C6USzbHy62O+1kWipb
         YbADJd8tZEhFy5ozvqYfNLLZ+nuhqfDBlgfJLiorxinhC0yiVoJJfUXLUYyXffSNN7gV
         z6XQ==
X-Forwarded-Encrypted: i=1; AL+hErEtefsWTaJ3R9S7Q++tUlGaB9US0dJsbZQM5YqAwJi/E/t7B/bH+o5i4XNrL0WZ7w7hiYlKm6pHZ/SRg0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtMJrQIXQxHQ9RNp2LUfwomTU6+yKw8PRckWOlbV4uJVbahVUc
	/U0fWiDetzMIAVNOVkSFNyzG7tMjG6ysdq7yuj0MsEmhfvoXJca86Yz9SbOniBwQediZeXwWsB0
	V4g2mgbLzck8OzBxabgtZtOp2lDfEd8Nl+huTlmxN8Vvr/ibsu6b8bUcMHg9F8tjfvPY=
X-Gm-Gg: AZFdTZdrVh06dSQe14RbHfW1nZ7rOXoH6Y/5bldVHCR4v88j5UZMcdXd1pbUlwPAog7
	+yX8CftX70FTSBo/MEbq4csqEgbtNNJLqrhM8kUWfzGK7K204rOLIzeCXGriM8+1j7LpwKVMla6
	Zfi3Af/aiCxCxgonwYS2mdmwGezSWkeNBH3yBssgxRRFTki8NJ/j4S/uQUdV9mv5HZPWefbWH8/
	5ES9PbYgdqDO7lEOdbCUlQXtae2kUAZIekAZDVC+WmB9NElGjVLLjAVBQcRfzhqXeqXLpby9ZED
	mZTOKtwzXPur+ZioX8iRhFUcY1t8hJmPFutkH+aS3rFwWhSDNEtK+Xq6vyAPitWPJ5lH63QaVjj
	sDXvJrOw1HuYBlIMUHrjywPXk5IkigiLgTd8mbKB7LX435pf5MwpABhuRzh9fFaGME9wNNy0Wsm
	Q1eHJvMLfZ1JseYFV3xweajKBJPsjgHE7g6wQvyi4fH1bOBIjSJwD+iVFNwcoXGGsOoDgPuWxqP
	/twMdj9OrrzNw==
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287064385a.67.1797954518926;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
X-Received: by 2002:a05:620a:a8c1:20b0:94a:b576:ee1e with SMTP id af79cd13be357-9562c6cc0bbmr287058885a.67.1797954518354;
        Tue, 22 Dec 2026 07:48:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:37 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:28 +0100
Subject: [PATCH v15 8/8] arm64: defconfig: Enable Qualcomm CAMSS OPE driver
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
Message-Id: <20261222-camss-isp-ope-v15-8-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 9Inx7SGlXPtIsaG333A8kbMvQ3n3jlwJ
X-Proofpoint-ORIG-GUID: 9Inx7SGlXPtIsaG333A8kbMvQ3n3jlwJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX7NKCBevRNikG
 J8EmkmQELvG/9NDM1/DXTBOfr4ERE2Oua1B2GtFFJKIrW6VjSim/1+JoKtcNdYI2voZ9tf6WuxB
 q6kLw4m5PFePKrN/Wl6dA9L7VyaGE00=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX1L8QPHODbRgc
 WNuFBzotMuQjQ4mv/ehz5qBD3jbedEVa1L0vpuME3VxVdl1wNk6bH2sR72l2keBewfHNID7TZe+
 3tC3khRJgPZ2dT2TODXCJgGaUU1aqXtwbncQPh4Wb4LxGrTSJsv56gOe6YLe5jM+BJgFsVIHhbH
 qZXWJyBQzidr+HqDeLYJRYgwzVPXX30sw4F+Csa9OnqSd1/bD29xrci7urJ2WvG8GiVLoRqXxCi
 hfuLvSZjk1GPdRQDLsb+TL82vmgPxuAPU26uqUCWmKdHbkzbVFPp5Tfmca1VWKoZUpb95ovlkO1
 EFMRVRJChmye+8vIoVSIVq5mLs4NW93mWSprTYK85vUgHBUubnzHgmdOfTOGb1wY0os22lXoNdb
 7tQFMQvbzp3jpNTsYaGr6Lg8mxkkEglJ3Uv8/hs0f/4z2s+/+ZmSD/gzPXaGtIYfsmB0Wnj03n7
 T/vy/0es944D4hKPEBg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a9bd7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=MWvNLhr-pL88feDBzY0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220046

From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Add CONFIG_VIDEO_QCOM_CAMSS_OPE=m to enable the Qualcomm Offline Processing
Engine (OPE) driver, an image processing block available on Qualcomm Agatti
and Shikra based platforms such as the Arduino UNO Q.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Link: https://github.com/jwrdegoede/libcamera/tree/master
Link: https://github.com/loicpoulain/camss-isp-m2m-test
Link: https://github.com/jwrdegoede/libcamera/commits/camss_pipeline_v2.1/
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..270895231544 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -948,6 +948,7 @@ CONFIG_VIDEO_IMX8_ISI=m
 CONFIG_VIDEO_IMX8_ISI_M2M=y
 CONFIG_VIDEO_IMX8_JPEG=m
 CONFIG_VIDEO_QCOM_CAMSS=m
+CONFIG_VIDEO_QCOM_CAMSS_OPE=m
 CONFIG_VIDEO_QCOM_IRIS=m
 CONFIG_VIDEO_QCOM_VENUS=m
 CONFIG_VIDEO_RCAR_CSI2=m

-- 
2.53.0

