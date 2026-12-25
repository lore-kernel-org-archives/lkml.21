Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216159;
	b=MMRpoXMDK5CNnmrvNtXJy2sUgVyg7zjR1z6HOKx38BtpDNownAb9L/ZeS9RbpM5xCR96
	 ixqy+0YvX0w2fQlLy3ANGGvg84FLTXQ64EhSjMUHRgPyerLm2GuCr019zdWNttP3yZqTl
	 YQemeG/uUoj7Oy4byVVD+UbxhmKbv3+FLtKWx+9eHyOtC3DiLjvZZdb550c3d/VJJCwNE
	 hoI15miwu1FKYlsoP/wxXAPoxe/GlzmFpFqkE+odXGTyFp+uw90e9eon4Qv1agAWiU7fG
	 oCD2RnzoQVaxG20boc6cmbm2j78wEpQpngP/Z/AofIcLJRJdlvcoP4X5P1kB6LguzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
	b=BUrEUqKzIUr/1ZychITsZBX7ZcLg1A9JvJJiotSQfaFliuicCkHtJzUPBXwrg4q6oWz8
	 hAyH5PF1lzvDwyjWvfy0hAh8VNucNxM8fjJjMo+0cTbIqZahpLJ455jcAwh626pN2fCKL
	 0WjT08gEJYfKJLXMiYTkVAWaKGhDeXINwm346PARwapDUqCfNoLPzojj1Bj+zN3w5CN6K
	 AzHGvKY6tHJ1vfHOy0DBb25tp561mOIzZR0JyVsCWEgPgUhppHNPwR/KZXLxdHCma5VNP
	 QSvfMx5ROAFiXbmxIiOG+tETItdXK5oe1DPpNm25T+ald1AGyEQ8hRyA7Yf3RN7dznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5ED6606A327
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5ED6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdchCffJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kud7MTh3
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1Ca44118073
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:29:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=; b=JdchCffJV362KjZo
	rBHGuQc84raG85lFUcDWebcwr6rWGTezhcVd0j7Yd4Wg/xCuMJDTZC6umiid/V6n
	R+9CAghoZx69wC49h+DzOkgHgdx+fYfUBv9KHUfw4BtDPx1C6R+TQ7CT/Zn5NVxX
	boXeMdY4fGTTZOVbYvqLir+Z3I11eahtzozdfZQG/G25Un9hBETFFcKOr7ZoEITG
	/9Of5QRDZlM/WZFFC2deI7U9ZDnObYLg5eEnOnaeCjQrKaNpRujeIaw43W/Wg2Ll
	F0DFc6hnmuAbt4RxBEvH3ub4529BAElWqvsYyLJpMdg2xYc8/QX/C7H6ipmBxCxa
	FRYfgw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug9wf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:29:17 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3909976c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216157; x=1798820957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=Kud7MTh39qITGz6N+iZ8X4HE88UFUhf0ChU/lTvspgNXWsegoqWvD+Uwm44snLPrz/
         ay5M9qFCwH34TwvsJkXbYjHxAb1ywSIY+l+m5sKIT4fw4BYV89Dq2kPPPda2YRWz67I5
         g7dp8UkWl8j/7JuHtYz/C0HHxmBBH6f2CJyj2oc7oFAg/kaQ4tLQPFmFSg0kM/qrTCO5
         F7YL9vvsFGrvucQMyOuvY5BpI2xVwgrldEANvYTYHtU2osK9MVQ7e4UnaJEJcYIvbJJH
         o3zrwFNQdzyUd/8GmWxy9JEdF3F1mzuwoREo6uqodPgmOOQLBuScr/r3gZuG++vQlohb
         Z2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216157; x=1798820957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qtb1l6slIolH4TI8/B6QZh16f+Eqy+YrbpzMR/lRbeE=;
        b=N1zQ4pY8shsRswBjH3wlHBL4o+Q9OQWbPxFRPGTwJhyfb0PSePFTaVOJ4oMiLoYKmO
         4cJPrGVxpsA4T63ZqHoYqYMEe1+b3RgjML/lkYHeYjtm8PNXVC8Im1Kii6PeEASdsRTl
         oecN86gK39AJIjoZpbGRShAijjyzEmijChe2A9FPTicspY06DFOWF7eIUhu75rYgKax3
         e7+jD/8EGy5WE3pfbMVk5kxZbwcQF9sP4idciTnhBYrNMWTFfsg2mBVntHswBaabrmTQ
         0Pct/oBCGdMvn7Csn7Q6wQV5j5D4NyHE6TKrjf8v6roIbobfjW1E1s+kgW1AbYaUAPfo
         7ztw==
X-Forwarded-Encrypted: i=1; AL+hErF/U/VPims11VLvdRvjseuy8kUKegqSLeAWSs5QMJvGazZU2ZVPVzZ0Yc66t9oNCG7wcP3HVZZwUjnTVyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY5qQ7El++97/y7TCC/miehGZYVQvSDEsb9NIhgGAjR1Um8WXj
	F/BeOwkMsHfTKbHPEssCj8uStKtcjp7aQUOBJbx13uiZ4J93aFEikSONC6P15F3tUKG0H7io35r
	GcNCeqpyZrOOAgqh9irioYQvl0stohyN7QWjH0ZGsm3ezOzMnlcIFytLfTAT5W7f+CNY=
X-Gm-Gg: AZFdTZdcM4Y/CZ3Ki3DHH88yxqJMDM1NXSA0WzVCMQucAJcN/mNyZMEJhVNWOZykjmI
	Le/Li8IoezMr5Pr/C5lWAnQxrcsKSkxLJdy4RXkSCanC5Ni2vASRVeYqKeTWv8PUyzE6fdq2osT
	VdUoP/qFECB94eV/ah/8F1uj/XDEUpcNgjRjTN+8C+SglI00VcN+UFAtZl6NV6RN5FliSmptJ4Y
	0o7isMfQ4vJw2gFc2Z4veW0uWQxMI+sID2wi6DMFekcfj6sPZS33dxQ36nGUYVZuiZeIqHdTGw6
	S7ZUjEa4ovBL4ctaOtwBZsliHUz5yKk0/MQaGc6YB8UOag+TuKJ0YGaEzrMssGAaJMrykdJPB7V
	lEs1v8O4bRLWThQ6XKjNSxG0JmAx21FCA/1U9XgVavAjcng/lLP5QwcOiQbmRF4C4Lu5FcAYLUC
	4HL/+cYS8CGvv7DME=
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191810c88.30.1798216156811;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
X-Received: by 2002:a05:701a:cc02:10b0:1b6:2d0a:d745 with SMTP id a92af1059eb24-1c9b94db96bmr12191781c88.30.1798216156327;
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:16 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:47 +0530
Subject: [PATCH v2 11/11] arm64: dts: qcom: sm8750: Add CRM property to
 dispcc node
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-11-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: UPILNowK5CTM-KQ73PkYjJ8mXkFU9i14
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX9aJe3ti59Ydu
 EDWSPTFSEN1eWCOjhPthVzJDgzOKO12SG0EZZ5vRIkZ3syjIWujR4dVPRS59/mudmmhychPTLaM
 fa0S5FC6B2uHsbsz722f3Bcgz1wjKuAfMSZ0mC7N1RKAZHVpQHfk0+Zrl3jfYMdysDu0WnfUr2M
 gu1MhDFLKJHrnSyF7EKt/UmVXvzCI5XPL54FbGLy0LfCOntl44komuk6rvr1+2xavXGawnFIP7Y
 DpxZ6dpEhjgEMD901H2aHkzJrvYT2NgFC6nQX+MiH+TxwPb4xSId3kFGGOdZFup03jRRzmilVxm
 jm93TV9wVPTkAeYBBYNfZUPm8hBiWLqDWopcuR7P74dd1/bUQG76HzOPzFEKAdqgV7T9Y+s3Zar
 5IrJMxFWsskiGpft6gqe+iOuBHadj2ivxkOwYX7NGPQ3g9E73xVTC0yAZ7su9NaI58qR4y9A8+I
 mDaUcJZLCtxN0mTpPPQ==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2e99dd cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX5BDejZlJX9wT
 JUp7BCvcnQUlVvfHRklyh6rRbpP3OszybdYBrTe/iWo1tCM4jsMzZzcCPuEzg1ublwEFaRfEpps
 ewOQ/y/ujYlne0S7Drn/THYaqhyVHtw=
X-Proofpoint-ORIG-GUID: UPILNowK5CTM-KQ73PkYjJ8mXkFU9i14
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

On SM8750, some display MDP clocks are controlled by display CESTA
hardware. Add the required CRM property to the dispcc node so it can
communicate with CESTA through display CRM node and control these clocks
using CESTA.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index a8e94e222f609175a3868a347ca7d7c94e3b4890..7de642fc7109a6ceba7f2957fba0e50d97be11bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3981,6 +3981,8 @@ dispcc: clock-controller@af00000 {
 			power-domains = <&rpmhpd RPMHPD_MMCX>;
 			required-opps = <&rpmhpd_opp_low_svs>;
 
+			qcom,crm = <&disp_crm>;
+
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

