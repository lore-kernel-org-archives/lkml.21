Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505399;
	b=1VO0Pso1Q1Dy+aINzU6bho2vMUhtzT6tFt9mf2nCoDhoJWbL+vWaopxmyQsITIytYAHI
	 b6AI7skl/hVdL0qzcq4bXvT3W/TQUoiEhYAPLnD2aFV2pChqBlw/4Wv2yg695/jJ4Vmv9
	 l2deZ3d3s+9xLV7rVuWf6oooNYrHF/ki++Wx/LTdEfd4zxLRW3eM8UpHqBvmvjNiiA+cu
	 AOLcQltFnSCjVP6hFrpny/j3YyIV06aqkZdgJLvvOZb5OZQgSYS79lnUedbaMLXlTt1Jw
	 Wtj9p5zUkPkgW6RXwW3nEzmsgBaVpvYaW5j+RLR+lMm95hqTa7Qb9wFZyl+97Co9I5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
	b=YZVSc/svJBQETDRocddyZEpj91XkyxXA9ZUS1+KXCyXRyHJf82pv8jh0fklXxg8X4PcN
	 JOdX9RzQCjywylkcdSfFvqXZXJu6zmP3XYo5FMSfG6URuwLgIUNmTdHKfJ1VrZGPoD3BK
	 Oka1/X6biuEKDINbUVQjqI/ww1Ls7OlDUfBm6nTdneuZ2z3LJHwORQmeSh5GT6ZT8vhOb
	 dVL/55eQlQYIcEwNNLweO4ZJZWp/3I0TCYISljMkk+KwJHrwa0+km8p/IC1UeUXxMvooX
	 01Sqb3wZv7w2iZVwDC1HUijROMPgaXGAUFJI3sJdo8rU+RVgJv4uUYCGTk7z+uw6Ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye2OaFMS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSh9q2i3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CCC606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CCC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye2OaFMS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSh9q2i3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K866s922952
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 21:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NtVBK84TbaiGsWLf0KFrbuK0
	tYRkWBjiQTbwKW13/CI=; b=Ye2OaFMS/5qygd8lC8IVxOnGQL5w7KPPA33GDSG4
	p2hAIrmODn89A94NrkQ89R8Nb8wKPGWM4bmJl0LKtjrtt8aNBe49QxlUOKU8sr1p
	Yb8jd4u/wXisr1l5HS+l00SE5RnqOCFvxdpAxdcot+yuqI3XJJIl6i5LaMyCq3SR
	1kVOI/9cupRz1R95BC4HrNLHlyf6aUjKiVQUDslDdOF2kRbu2e0QsjjmIF0RqwdD
	aguw1W3Vh2KJVM/mLbAuh2gEP9ZUyo1sZ7SKMLxWxDPgLAIBWfLydjM3l7T+6Wo5
	qAzkcX9P9cv/MqowT53i3bzNRVRhGD/wd1MHaFd1IdhyBw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshj2w5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:16:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so414807285a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796505396; x=1797110196; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
        b=FSh9q2i3yECQvbjrJBAsuFR2ruvWYi/TMNSLMZLGTldI1T3EkHYpwyaAQaPGFQRU1Z
         ptymcu8WNicYdOTmfFEpsNIH8GYZzn6NroKviUbOx/VdII+wpiukuSuKPeeDFf2J49TU
         eVTMNEzYg0k9Ot1pvQzTpj8w0QG6Q33hbduHyo5z3foaTCvsufO1XE42w09zz2UrjOy+
         MA0podH5nwaTI245a0TIP2C7YVgNQzG0n88rhiRD5EXI24p29LFPKTNmPJ05dlO6z+TS
         kNAVVu+FqGJWdRuq1/ejM0sZMgUV6bAx9d3ylPu5r6L6VD5AbWPYtffuvp5CPI67L0w0
         lsrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505396; x=1797110196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
        b=bXTqgdPQmnCXxCI2EyxM1jG7WWMQK8Zt/kllJT8g+iqd9cIZbnjE98nerl5zZETZYN
         pmEUSNjQMyBaeT+UjKuWPIPiqDGbfv/uKt1g6UY+aJLEMGQqPAK3yegBk2yffCmSSoe+
         150CGb8su0ce4OpQHVWaUbp2Hpjjc/0txLnex90FlOWczI9VecHJmrOXsxBpgvOE6aPF
         Pfh+cEt4kzVcXbNMMRr9TByFoAYsbUeuv8XwQYateOYqmliKvrRvbc2GZs+Blj8kmOpw
         rBgXNCdW+167/rfAjmspV5DdjpGnHnrKn2F5uiuy0v0alarZbXHcZcx7nz4QnTirQl6E
         rxwg==
X-Forwarded-Encrypted: i=1; AL+hErFiq63Ghyc4cXlvTuLNZ4hocqtLs/hweZ5Ac6iHHkDyMtIEN1IFCkKK6WWmeKwCyBsBY8FjsXak15PHyPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z87ZZ1NjucB/r1/hlruHWT2eAZmkfebwL49lvDBGPNi+wVh7pGf
	mCJZ24cpVsL5LWUNdU3AocDdavGMeb/sTiJiBemUXMvJebKvcW6iqF25b4giutbzBJkLeXLgYGU
	rG+irPN+lSyolALyauiNGLBaDOqAlsUXyZmYNTxgktwLMes/twD68F0BTj7S2y3Vvdjc=
X-Gm-Gg: AZFdTZc6pZCTUpmbPAhSUp9LEZ1UPsW5wos+kmP5OEaqPgaY77GDoxTVmh6kmu5XsqN
	50t/Cr143EhQi5eg+URJjJcs/qCaYhzyDDhLft3tdVX9PQCFGPEwomaI2u1rKvk4PAETjZUY5Nj
	WF5S9PNo6lU9E9Bsv1JLrB4nEwv71aq3TFqa4UXfJ153N0BkDvfpaKevV8pNj9rA0GEyuoAmA35
	pfa5ldRhvJTYBdh6bSu+4oPdg6LvIydNEGMHDBoRvxP1KRwPu48Hyl9H/rbl4Z2rMeGEd43427h
	U0olG0UTpo3xE3iIoZOspItv3Mh/Sv0FnvBUUAKDOuf6SuKsbtBfD9CLUbaXd7ne/+jfnukXFVf
	aknmE1alOwHjURBjS23m6sgqVpiTTw5nciJLNHzEz7Oza1q1vV5IRMUj2QRKgVg==
X-Received: by 2002:a05:620a:29c2:b0:94a:7ada:a2fc with SMTP id af79cd13be357-94a827e169cmr956179985a.20.1796505396354;
        Sat, 05 Dec 2026 13:16:36 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94a:7ada:a2fc with SMTP id af79cd13be357-94a827e169cmr956175985a.20.1796505395611;
        Sat, 05 Dec 2026 13:16:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf168b1fcsm56102805e9.0.2026.12.05.13.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:16:34 -0800 (PST)
Date: Sat, 5 Dec 2026 23:16:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
Message-ID: <ujentvcp4e24ukswehwznancwdgdzjoevguvbqzokz4xedkdl5@p352bqjy2cz6>
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NCBTYWx0ZWRfXz+uCFAUPTV1R
 mA/HZXY1V/IPev34hH+lGVkD5c0mTLwguRWvheK3825TNgj1TaOcp43vDv4NlI5j1a+9sO1DGFK
 ej/i78uldojp68+zqK3dly+8mX4Z4lE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NCBTYWx0ZWRfX2Xy+5A/OTV0P
 QgE2RmG4ktskLlixVtbjT2bmGUu1G1i39Ipq2jAVvR/QdZyv7IJaaF4j644lMOwxmTICm1t4/HT
 qHmL5kgqR6q7c/MWZFTCO2U5Li5m52rCYMKVVV0Y527ogLvyKpYDkufHtlmpJLUmkRA4iDI+gbI
 sbkZ4xydH2cLwgsN4ItmNbLsJ3Zuv9FiCz4I/wy2Ni/wgvicGs85KLPPKQeN902N/BjCOLJJ1vc
 brbJtLiYSBUwx251cdgcC64sdRSpk7RUlimmVLNh+KMngM+PXLFXf5tRXxNgkSBPZar45vhGjr/
 6s6Ct6+O8PathJTf5V2G460E0k5tbn0XiNViqGS+BaY3I6geZy7CwqbnAqU2hHLrMkcQxqAlyeq
 XpgmxrrDqeWu5oY1bYyCEM4rfzVz4JMXzbeXEQnL3wLgaXIgwU4sb4GHN1cPCrlhAyF2aR9I5WO
 uR7fA0kzI1Y6qJWrKzg==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b147f35 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=aFnrYhuI4gMcc6hoiRcA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: sQXM3DcsolkAcsTL1rwHgTq9zPpMBQqh
X-Proofpoint-GUID: sQXM3DcsolkAcsTL1rwHgTq9zPpMBQqh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050084

On 26-12-05 18:51:41, Christopher Obbard wrote:
> The ThinkPad T14s Gen 7 sets /chosen/stdout-path to serial0. With no
> console= on the kernel command line the kernel uses the DT stdout-path
> as the preferred console so /dev/console becomes ttyMSM0 rather than the
> framebuffer console.
> 
> Userspace that keys off /dev/console then ends up on a UART the user
> cannot see. The Debian installer, for example, detects a serial console
> and starts the text frontend on ttyMSM0 instead of the graphical
> installer. The panel stays at the fbcon banner and the machine looks
> as if it has hung.
> 
> The laptop has no user-accessible UART so drop the stdout-path like
> the other Glymur laptops and the x1e ThinkPad T14s. The serial0 alias
> is kept so the debug UART can still be selected with
> console=ttyMSM0,115200n8.
> 
> The patch was tested on the device.
> 
> Fixes: 300f5c59beb2 ("arm64: dts: qcom: Add Lenovo ThinkPad T14s Gen 7")
> Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
