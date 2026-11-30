Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040619;
	b=SllfCo1lJEusvbJa74XjTkjKoEwkAJk3H282ShGNUL4NerQv2NN+rzeHFhcWAd6BJtA1
	 /KQBHOmhV84CPWvB7yOjxm08HnSilePURQk8d/rUyDoKZKIKg3jG3CkYJ9elbQsfcBO+y
	 DVn1qXy04UWcGW3DpuowSuYgWdUWWEN9CHVpgc0pNZRITDDcCbFSaWKtEh+NSKaq0uoSB
	 mdYrOY9VSuA1DnBKirjciuSXChF39ykT6Tgl0r7Hc01DC4V1qsgpY13zH07k73hoxm8r/
	 cIgurD/XzKV+JC2exSpxsExmun/lyFuTT2R7DmSxdxa1sMBTUEGsJESVgd5L9kHkbzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
	b=wDAh7BHDd412rHwjFEv2YJtFIz4KRkFTopkEP5LcqEXFBvE1wQ2MzK0l9TDWNREm4hPu
	 DmiSJhcp2++gBCR8l+XDigIadUWU36DtuPcZMQk1lL8ODVxpDhUGK+y3h9DS5nHI6n4Bk
	 zoRPZp/hIRqntanzwf6QHaX5JmTJVboiP8AYVrHd2fyqyjcR1st2M3cFvEiJkJ7rUvByB
	 48F4xDQb+anTLCgkmIfK8XLoMElbw+E2My1Enjl84D4MeLvf27QaVauDhoHCDYCrYW7Sm
	 +6YdIXmQnjGBf7DxgOpJ9GP3rU0hHo6uTd+Rt6hwQr/QAanGCEvOs2NMOQG2rO650PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D54fkBCw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIS8uQjY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D06A606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D06A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D54fkBCw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIS8uQjY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UpEv2375728
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=; b=D54fkBCwQDxLF2Hs
	6h4kP6jZd9vyXOFFD4ndE3ex1l+Jpzpc/86P3z1dOr9kWK5ux0txV26OEtp2jFcg
	RqZCAQzIQPslSQHsk5mDIhaWyb80YzttjdSCVq0QtLSdzgo9ZsNCos+jL3tVftho
	hjzh+0w7Ifi5vQRRHkAnbwLFQP0dqRJP0fy6a0ehggvl6kWgbNOFPZcV49INv9/a
	lZj6j76nv7U6afwJeLJ4CJdHrh5s1nhMwmY3lq+vlCqkSwKXmM2AmQtLV8NwCwCe
	p1knuFSDAr/e1xzx4nv5NOlWI592AQq4ZT7JNuVK3jYBGtN30qi4uufzo45bDcy5
	mvrzkw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rpke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:10:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so15331841cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040618; x=1796645418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
        b=KIS8uQjYWLxubltcHRps52WvAvmcJqjSMsQRTEHoIRuSWfD7DRymZYIW/j9Fk3M0A/
         56DG7f4YfcXPYjUbCVpVWSSjdhXWqf2M4ed41xJJldQKvRjN77caLtuHmFK186/VoYZY
         opEcYlzlCq18nvGnpw2eETfj35TcItO77wspsgX2ujqVe+BhH6Ps0mL5M0Chwe4B0Cv/
         6ZoDztfyUGMFiVG51Zx4+Lkaxwkacfiwiho2c57mRjFhB3BaqRHadzwqy5hgqgDLr8MH
         G9AW3tZci9bL54/6BjOM0s/6Dt3hh/y9T23Zt3nVy1607n6CabJ0LIe8hS2ug9tj7rP2
         udHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040618; x=1796645418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30SVLq52DAJRqABIZS6JyC5fO+VNtb+nwXQkQQCBaBQ=;
        b=f6Fs0eKmtejLQhcCO84A0PQo4sYG5yRiphYbIjwDEkizsj8n0N9TN5OhNRIr4CJh3j
         UMEKgoocAhBbpw8EQGCI2RT/gJ3T1C8UN8WbmDhNj1JuxhP62RUeujGIoXQS6ZGRpqKS
         N/1Za/i3rmc4fZ0qAQxCGL/Ctb6S0st+W1H0eCcFaGg75rbrzR2vlA/rYj/AP5bT1wbX
         oM1ipi0JJ8ao5fxdUIgbolaVBUuhxPDPUodBxUrf7HwxWcQ75MPE9A63qCThQelygd9R
         ky69K1hijwB7Fw1pUkCOiL9oakjmPXs4Ie9etFQFrms7keJOLaK4TW9UJNfz/H1onsLY
         6tYA==
X-Forwarded-Encrypted: i=1; AL+hErGM1/WofdDS7cxLDJHnc9vPjwJU9bpBHdObHEKuKcrZmWx3xL8O0Vn2zVIKfh210MVxsFc9EolUQmNiCYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1l2ySR4Gvnb7yNYrSL+XUT/OeI3mabogEltaffBBLEtJRzoiX
	vCp6f6E626hcFNIkwHgbhH0RLaB03k1kmF86YyWocEvRuD+BPQcMbtR7SPh1metUkeeDHey/NN4
	oz1mUKH31j6RkOuii7s33zgwaVgZK1P+sPKghKzs1laKKAunMx9OafEAw3ITA2i2bJZU=
X-Gm-Gg: AZFdTZc+WXWh/sHyt1B5aENXdOiTYvYFTYpWviMSdmszCfplvUARGRzaskTgQqmA0Yb
	caPgVf2sSBcLA/Isrd4qt0HoXB1KofiR5KG/WfUrYBxbE9abd0KNH0ig/CQvgtdkaqx+5K5mOQl
	r+RQ0tmNQMSTAT6qMdiYnfxGf2pvlyuqoIFRs2V+76Og3O2RGxDj83YiEDtERFULhgXFDRQJOgD
	GTZQmDIb5+IVeAURHc5L1HcQvrq+JahRWfIKAiQ5xeS2NCpsJRmO/WeraZ3sXR8Qi/3LIapAXcS
	+RxXZyIwL81vR/dfYOBt7TCyMG+QWNlbaze7qm4WezHF9HdUFnvBUgygPhTyd9HBbuDvWFArxev
	/EGf4cyT/2cFeC90CZPyZF6v8dfP8CtTTU7rcooEa0hns8m8J4f+UP42ipr91DdISY3f5tPM=
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5446105585a.6.1796040617601;
        Mon, 30 Nov 2026 04:10:17 -0800 (PST)
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5446101185a.6.1796040617089;
        Mon, 30 Nov 2026 04:10:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022b2bsm1161537466b.83.2026.11.30.04.10.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:10:16 -0800 (PST)
Message-ID: <337eeafb-33ce-468d-ae93-7a76eb82958f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:10:12 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm7125-samsung: add grip sensor
To: Erikas Bitovtas <xerikasxx@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-sm7125-samsung-grip-sensor-v1-0-d45dd9c845e7@gmail.com>
 <20261112-sm7125-samsung-grip-sensor-v1-2-d45dd9c845e7@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sm7125-samsung-grip-sensor-v1-2-d45dd9c845e7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IBSiR-aSlt6ftRZEmKHzzcEMEd2Vv4ku
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXxMAmEpAgxPx+
 vGdJ9TOEy1b9kV/4B++dEhjp0kCuDADLTMBXd9p2h+uIoDDWD25JAzPPGlW4wHk3MJfC1OyMuLw
 Utz59SsV9LaEqMTFNbRBGTIZkacuEc4=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d67aa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qex7-HbQ-9tnDZ91_pMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX3wIayZtcIxIm
 B2Hp+ypYwdWzt5N3VQTc2RBZtriB71YCl8QVpnZ1TAxid0z313PX1bwBH4iwwtliPOXE1BsnbUW
 S76q4UGDYIVVSWJVCQqGKe03LgqBcpDM5RQ8mLo9JAA8ZW5s+QONDuo2YGOegS0bXpNTbPN8tdE
 ORSRQk/wxtjDm3aLZECY9QarSh/l31TIXBBlyeZF2kw1LQG20OqYkBb6wtmkaRvO3XF5LCmUHMH
 q+DcOMUE7EnmYyICZQFUUhGvB4R4QErKj/eCAGfMGkHsaCxu344NiJDW8N94XMr9J/lUev2bhnc
 eDtlFDVIAPVnnD1Ljh0HPWqk7lxsEKoG0rgxL/BWlPnCem+DvpQdAXdyApPPCL6uJpL9qU1ARnb
 LH3IX3JX2tiK/Lv2Idok05sM3Ik0ZwbTwZbXctXR3gh1hTI8TXrpUzChepr5/SGKVBFzJ8i0zWC
 4qAjuS8LWTLae3OCh8A==
X-Proofpoint-ORIG-GUID: IBSiR-aSlt6ftRZEmKHzzcEMEd2Vv4ku
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 2:32 PM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use a Semtech SX9360 SAR sensor to detect if
> the phone has been gripped. Add this sensor to the device tree
> configuration.
> 
> No I2C bus is being muxed on GPIOs 51 and 52 on SM7125, so we bit-bang
> instead.
> 
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
