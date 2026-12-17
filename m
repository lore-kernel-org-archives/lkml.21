Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501895;
	b=K73l93sxxD2hL004x8vLS7rljlP84QT59F/GO+WF2Nul/ZQ5AIjMupMzOTEi+frmPDP6
	 VG1CKJB8jXDBGnCmHGVK+FJrAEPuKc01IR/XebyTnLjhriL47dJ7iwTLBX2EFI556MQgt
	 QIeh6zrwOzVK1/QEykOrkKepX5u4kJPPPlHWe4tIXWFqAcZziOBVeU8t3ieBYTYPtraeq
	 FyvVePv/rc8it7p4rjQVVWbmihCNgRGjOeuxi/X6cB3E31LgDmzk0styXunYLWlyE3dWj
	 GrrEJ3pAt1WdGmasCD/nZabCcJv8/rl90tjcA2fBlHcrefePJ5dmprmetYxqAF6tmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=tt94Hq9O9x41bqyS6HFD1qjhx4IE4cLT8haEKNx4QMSFPjA+A/nc9dKsAoOdgiijuBhM
	 J2jimpnXs6TOd3padSLsY+83YnHT8ygzLUhgxrvivegP7f96XxQt6AXodQW2OeXvSuZgt
	 xfttKH/DKp6D8pO2mWdfdY0MKgzWvHIehUFYUYNhgYJf5Zf/GkJi/8YEs+sVUQIqCyGZj
	 gkJD7ru8AwPeoatvbCMmC8toX2gw44FRTSj3eMyvvl3FvsgDFsNNdcSCj8SrIBQAYWN02
	 KpsSzHip65MOZJLpkqrrkY/r+JIdg72ryFeeGV0lEHptHYI90re/ECknmUY6Zq2rQ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0m21jMC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBBE606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FBBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0m21jMC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cCH92944074
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=NZr9aTRX9qwbeSUf
	Cm4Pi/O1o/qRf3niKyVgFWbnfEH66oyaGRZXBk5l+BMFzXIMZ12IgOkZ3rw9W9m4
	/3olp2bAX/2LwOTQdbydVgcpJpVbggVTO765+NOsqJX/JGMFnkXMsxDVDVLi6atc
	ptTl5Pm/YCuTcYqIJToxKgeT8VbhZiUI3lvmiG7hxySamZmvEG3mAO7PZzOxxVpV
	/H1GWHABNOaMwuksT8UXrhRn7l0JTzGiInRDwV7gVE1JuZl1Ie0vvz1BYi95GUAq
	voYLC54e53aW+7Z1UMlpqwvnHMfLK8EvKfkBes/yHHcsRkpv+CPh0MvaslZPQbdk
	W9ZyKA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghj0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f533b196e9so7633065ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501893; x=1798106693; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=h0m21jMCAB68rlaM38E3sZ7wUFTvLf+5opNb4cOMwrIaOC8v/k87kCo+Ftxjy+B3Bx
         RRah6GQLcViM7c2EEoX5NDYIS7c2Semgp9YmUkj8sL/p//RogPITSjF7BBgZVO0zWVvo
         OX5ty6SN7x2BOzJbU23XHxJoKjPS1A4/ul3DPRMY31VszryGafpelPFgEGauCHxa8kjT
         Ev15R00sFL47Bl0+wppS7P8NbIkXZUMZcoWxR6dXnYzI05sfIeYdDzxHeQP+kkTbWCr6
         30u3vEeDamyPep37Qb7uXSGbtIPH27Zwgyk8VlwblEoPHWpaDY3fMZJCRXbi4zP/HGtu
         6rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501893; x=1798106693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=S0rQawtTXURSahEUQaOXJ6ytuxF5yMR2r6zPhlX8k7mN1Kx004SihCQyilBkEgDRWo
         X/1NeidmcYKPgiiJrThajabFdDV8fItx7LHvcWA8zh0JyxxXX0cwNFjoyexp4TvMODpu
         0zyRamvX98b11TEVdWNaVrg3kVin6b09Q+TK/pnInlDLwxaRw3AgFCJLgJbJHlX1Jbmp
         OdOo93a9MrXu3E4kB6saMByc37PQXlAen9xk2LqzcCaW5LshkRINgLALIaPbcn5u/887
         yhGRC/1rWIrodDP0PuE6ViYGC4A5sFfCjIODhLePmLpTARylfUGhK+5rc9cTwD4V8+Wh
         gVzw==
X-Forwarded-Encrypted: i=1; AL+hErEu6QA4jRYT99kg6IX4DyCx2b4M13YtS5FrY1MNnSkhgimHJddzPp7DVO8uWNwK3BiZiLsaof8HGDYvMPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcbmmOJVClcyJPafb9dM/G5ZPyvc1ii0kBsrJnu5VRhmyiv5k1
	p40bDTP49kL2aNEWIxEYx5MDnNpNookKSDn8tv1FuyFt7TJIOx8D9FBZZwOZgnQz1lu4MmLR8UK
	IcEsvz6dYeQLXPNec4b4s1L1Xo8z0UZd1xi113qsrGQUel/XFa+1YkCJltXB6HkEWNlw=
X-Gm-Gg: AZFdTZdF24gfNr0EiAPus2rkhNV9dqzobufVEAmHef3YxdUhM17bno3liGySJ6wWeF0
	+vtmCn1fZX3JJhoZZdO6UMrHyacgzMD3PLGhmDGJeTh8CSqhuzLFwReA2kM9/UPEdGZVu2il4Kz
	kD11lGuklJalukC/hgdo5+KI7cWT3RShcROn2F0ss8tLOjCT1YnPyMF3npn8XfhtJjRHPIpgSm+
	rQhTT28yYG+zGgT6qfmlH2yjl3ooogPVkbO5HERxDsySipRapl9SbSoGMvLr3ZIgjHkbSn2U2Nd
	NqqSccxG2NpC76w338rIySDiEyufR+xg0jYnF8r9LxT95c5FSqKZVjjT7pxeIaCejB9QIsPLbPs
	kwQuy74MbX+gVQTNcSyoXYr10whyFoUPFl/Q2M4sSgG8l+1AqLUO+trKR6vH68X4FZ6LtPy0Um2
	jyCv7dzp0DVhm53E4jSl9/g0s/xoZQ8vBnyabH1l+o0amDGJF6eA==
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422575ad.43.1797501893033;
        Thu, 17 Dec 2026 02:04:53 -0800 (PST)
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422335ad.43.1797501892576;
        Thu, 17 Dec 2026 02:04:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:31 +0800
Subject: [PATCH v27 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-8-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=CMA70WN+5kRZHm3vyCEqQg2LJBfh4i0YNiSoy1/jQixfP3aZDRd2F0PlqGeeGwxkq7fC2OnPj
 JwPSeli/HPuBVVVCPeBF+5c+z2UabMfFGgbULuoTzl1S6YgG6MHsf7x
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: WqYxK95rpkNfy9zbGiqwizb4SziANrvG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX0pf+y+6qtZ99
 0sCdGRkbTer38S8e3p1k5eBVyJGUOrIjtvTpYTsd8D//Dq0FZ5HRFWYdNun0BFBjVB7zKte1UWf
 51sA+1w0IX7Y2C8f/IUKAK9S/XHPPKheh0c8VpSdwGcRIgdBo0biuJARAtlJX47MeedDNsD2sHU
 ZXd7BPKprGY1362mJKpSBxIQja7fqh0OQ0T3FrqhK9ZF5sD6WwdteKRKTvcOmJ9n1wZyb7Mpl78
 QZ9mW4Cjag1+1X29nozAy7/pVYz6CI8RxUFSimNeFktAwHKZwO+mHSvvz1zPzTFB3VsOyF18pM1
 rJt78wp9RC6CDnpJJQB5KiBCvr2YtExr63Un94uVe5TGgFi374vw3AOtHnVy1GjY/LrjlTNa7pR
 Q13tk2SkPvA5BjlJXpvDx/3gFvL6ai2V6RRA8Mfp+HjLP5wwjJQ9RyjEHi4c7J1cdNBtzKV2mrX
 EeJ2D/xtqS5wd1+WDSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX6yEcO3A861Cs
 PGz2ctA5zpDgtjNtilP+5ibCF2JDztZxSjBvmX7t6lDhqzqAkkHu/qoLQxrm6u7D1ZpCKlzYjou
 ot7R8JeNDSRZx0MryxpPkMIv3VOV8kU=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23b3c6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: WqYxK95rpkNfy9zbGiqwizb4SziANrvG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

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

