Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398415;
	b=1yt9pPgXqJYdg3eSRus0uYE6Io/h9B6onb2qwIOMVEcPabhuQRV8X2GoTvpusZ9m/MlB
	 MQUWc2tYrDXWxT1LtUs4kMVg1xhSNoVCDZ2BwavcIUElfeL1ufQch68eHPtcmitb8VWsy
	 IKnfYqvFrKn9pBUnFyNfnyD1QrrBSXQmTM6v1Gj0i51hTncp+isCc6fOE6xdJ2lVj4F+2
	 ywLHOn0s6VHxDSrdUDwQBxE1FzxkYYOxL4KLQgATq9vcNKlW5HLVejMH4ey/5AJe6inaZ
	 LgmgPZ602El8T1HYzBSu8qV+n17uhRC1ygvxLa6JvUXRKubIigTDMcKwZdZxL0T+Wlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=t0PKZrMlx5h2hsi62iEKy0nK/vZt+4QVAkc7sqCNcsnIEy2rYh+wvzSHc6LN3DiPQu+y
	 +DQ4XEfDl7GsZTyT8/5UFhVBvIB8yPzOZpUqQAAZxEKAKEJKbTV8UYPz+gJDTkJWhZZ5V
	 qtZAGbtAlOzPqe/YxgJU4ntcRSp49AM/Sm1JVEwJYCDmWIMwd8EGZ43al9xaGOU3ZtF2Z
	 gqcKK7lGWRFaAHO3m4pgFt1D0Ah2dIIaFjxT9leStY1G/T+8v6Un8ihnDMMJMHdws+cVh
	 pMDfvwjWSZlHTsWGkOhCVq6RTbZmPKXfhUGGay1YtOBll1mw9ouPzxAcsGAdqf3qPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzOn37Lz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CD5606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14CD5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzOn37Lz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2oKjB1906126
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=Kvnf1zMknpKJRHbX
	XlsoMKTLrddprGqHACEOygT7JNHBK1XQGEbCoWzwUqQ5ZuYC0JN9XLI9wEurTfgZ
	mIwoiZfWIsmt/LtLFWVglcM0I9mdwLewehLnCS0D91vy2WJr9eeSA83O3CNlMsVs
	QpLsFD7YgNdKki2MShULyoedRjP+aHNNvGgnjYvwD7avtUEYqvxWEB/EkTGcOXpT
	sRFLDvVsgHDucFm+uopcBUOM3U3BF7Q6Gf1PnadWGT+6zYcozvdpNSl0x9guiqJF
	7vmYqjrFVpc5/RPCCuZ1aXdf52oKQtyWgpLkFbs4cDi2pyl+er7ADvtfEVmDvLbo
	yHmSIg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft0a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:20:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so1994578a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398412; x=1798003212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=SzOn37LzDOf5RUq4xHnmoT5/Y7v8u5Vt7kcHj3hCmv8jqw7pKneanj1Z6wUio1RrSJ
         n/aVGyOL2YJRgLWqyTd8Uh62KQxc8L6v9ZZYFQY9aL3il26CLEoADcNWeYScQpuHXDUT
         taRfF8n/Yzugk1yOQ5W2nFX7EoqeOcwoCz0znk+Nc54ccnLOy2RS1cNdbOcarkJBIoKa
         EALuxZ5rrFZxLCQmHh0q2DxUnj9fjT9pvUHr4pf3PCUlyNqyAz7hSmoo3+0+wKbndcvy
         XhDF/7hVqPjsR22XsIjCBfxEKfB8+kInvNRjZ9nET80SFjqPI2qP6Wde/9lcMuk7WPlC
         E9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398412; x=1798003212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=POJAjsOQQlN29B8NgrMJdobo8m4IMe2xTVn75qtHIXl0KrIZp5OcRviQPT3g+E7soO
         xsLs9QpJJxXEH8I7HojMsp1uv0Sct+WNd3eXfbrGqVqeGD7f71ul78pjzmntY+Q9qrnK
         8Zr24ZMbu+ttfC2jLPIClWdlL8foFYyKIOv8vCnZIOAG6l/nlrdRXrHKJcLYyEeNsoJt
         nczSl6hbSUJImXtPhSRvSKmhqj1t/fBDzQl+915RS/y3tG3HV0ScksSlcOhQjpaI/8Xd
         1QRe9PZxE1y/3YFDra53npFr/FZrQ3JTa43cwLfDcf1LvJZwcR9CE0I+DVVMfqnDe8nH
         L5IA==
X-Forwarded-Encrypted: i=1; AL+hErG18g2JnV5nE4bBqqJr2WsnOpd+YHuxfqwU0/I//vV5hWwUBqoWo3PhcMhF8UTEYCm4KG6mm+kKKXmLGQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfcw3vCFSH/8sX+7HcOfY733XU9KggLl+BfEBLqmxPsfEbwbgO
	DIt7yF2n1p7cZRHd2hHQRkjOdjZkZ9pRpiPA/DtGjdsvHyfCUfoPlvKwYEZEmT9FxkxtGasGwfD
	n4mv6ArY2yIDhYDHk8Db9k4/fDCj7k6M58vqbPa7j2/FYlSPoqLd59VIXODP54kOj/wk=
X-Gm-Gg: AZFdTZc++PrEcZOS3PDS30490fWzE/eqOdvs8axs/cGHuo5CEymPWFmuRxGJQbTWxbu
	so3WZrGl2uDDVYHYlM7T2AOBY3Lp7i3L3IfY22LohGS+speBdJaGeTYAsHjSjb/ZMlJCYqbu4mD
	vR0+TeOkrcxM5lsxOyhm5cHdoybJB6LASjipqtgIkMQgETSqD+EwJx3AfJo4BOu8P0mCGme0FzC
	Tm4uoKks0Rbc+zRoxDRqpsCEmGVs7zL+c4wmrpjV3hiiUBB3GseOjAhWRrzWoBT7MB6ghYaNCup
	kWaS1z67kzL7stVuwx4hF1YNPKBCTA5S7RAOZn+fm+uu0B8l6QEeSPqqjpC/x6JUdfXdhOlJY8c
	cfhicoltjrrupKpXNYC82lPHMrGlxCNivru00z1MqmuRKEXrH33M7njb/Hojxq+IE63vU4ghP+c
	1Zksww+M7DrYgpv2QSMEMe64uLtiePhs9hUilZfgGQfOiHpjAVGA==
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647311a91.15.1797398411986;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647288a91.15.1797398411404;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:20:10 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:58 +0800
Subject: [PATCH v26 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-8-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=rkqpOxU1QMyCWJJmfU4G+s7PA8FyHpRRlGJFttSqGo6XeA091j0uopbAl5IYY1sPl6zAuhWXK
 Q0PTiYopM8qAW3oDjYsfCN2ugScfP/hiH2U8Mcg/0xL68ZPSFoarnA7
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b221f8c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: AI3bWydxrjYDp-jL_Pk2CUHTxyQKtyvf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX++pkyRmoUxBn
 ImD6XfsiAZvXELCr7tgToGnU/E0Qd49EDM98IzlyJVGCaDXDmTedYXM88u5o88GmM65wpHmps4l
 20ZP/Y+I7p+G7wPKJg1FtxEI4pcp4eqTEQAi4ldHKQq3lLpbUmjLx/VcZt1Kgx8z+9lpKAlrF8M
 1Wi1qUfsU67VLmW/fQ1yDjYtiUjx48LHlSX4u+/qUxqJY8XGoOnez+4cizCYVCJayKDmkyCGHjG
 F+bb3GRdBYMxJQ2VPt9p7qE+mR/lKAeoROvNPqCxOLDyePPS5c6FrqwWbUR5GE8lfP5zI5WL2SP
 5C33B+UK9Dfq/WAs/60UFIwM/Bk8YqLOqTeID74ebwznFosedN7N2CXMUyTLgvJFGzD+8oBDGV4
 4A02/DCU4d/ths3Khx4w8Flmp81aBEfC1/n0r39sOj8xZ2RqsGuSQVO3kRxZnvgPk+EbNCrxY75
 TDL4iq94cz28D3k/Feg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX8KdOAeiCXDui
 XNCuX/H3i0OPeBkwX/Ho7pBorvspRPnobaxhYS7pC6KfP7Ayv9/o9UF8LJZCufngg/EgveMaxj1
 KfBshlT9n0v8zWvgKQGIwBgBcIWMi/M=
X-Proofpoint-ORIG-GUID: AI3bWydxrjYDp-jL_Pk2CUHTxyQKtyvf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

