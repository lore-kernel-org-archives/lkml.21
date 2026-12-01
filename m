Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129955;
	b=hgvnhhhTcPeKjg21uA1LHOKPpbn1MKRz+WWZYP2nPaVKmy5Yr2xjoB+Kpde9EYA4gQpB
	 MJu4oU1h8GPCNOJswbc1KwmgXC63nR/PJEvyAipE0E0WQqmFR4fpeeRMoOoGBkYlnIT0e
	 8+mL2yMxy0PI6I7pMcg7IrtLSPROKHsmUCkfXM6Xbm/M3oJV0LceHO9e9OzepwZRE1Smw
	 D87l15SXFLktiWocRTZDkId5OErwQPzZSjn3wJHHXWjJOLYmfe5qNhXmnfONTyjGPPJ1o
	 h/saEUyc3xJiGVO6jOLF6Lka0pXnL1MVup5/flvJaZXG+6ldNXlj2scBtjuMVqQ4Jqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Koe+J8zTYNYTdYkjEEy4jm06qUe1+8yOlBITEvWveXs=;
	b=cvv+QzlHvlQkA6SBDt+6+XecfUkeo25ncXydmTXUfXOep72bn2D/G7/YGWKaExQ5zVDS
	 uqoSmOEA0w5cBz9lzmhZDRNYVn2FX1YKGAaNS+3yLkPPKScFAvuXmNL0el1DeN0llCXAe
	 7QbTWt1hjK1qUVGyXktLPQYXFtJWtBLX7bTYpGSoQc+ijImN1+SefSr49CSmf9WD+wntI
	 526v14b3glzIn44nDN5vZRc5t1E7SNHRSRzrnhAxUw/j6eCF4Lr2izf0+Z8aTTI91MFBV
	 dYTRYvbiCVhs2l+pHUFy+O4GC7Ew/cuILbn8s1dx3BY6d3d4JCMwXJ94mD8kRs2320w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TV5dYy01;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UWZII/Zo";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8B6606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TV5dYy01;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWZII/Zo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ8iG1099055
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Koe+J8zTYNYTdYkjEEy4jm
	06qUe1+8yOlBITEvWveXs=; b=TV5dYy01yJ/BMlJrb4PLn0MporZyQEU72yGgvu
	6i90cLZBdkTu5fRDgf4XcIntExHMwDusNEvSttXZB+QRSpPqv/a/4r2IO37IYfJP
	iIVco+0uNRIFhVqxoUa68FYYGJiPv5KyTnqh/uiz/Y2UWge2J6EwgMzgm3EMES1i
	B/LPI5oTG5YsSii5p30u6OqRhJbR5XF9RP/4h+VVdfyNmhAyPuAR9zv2G2X70B++
	e1o+QaJLuHhjAwFwq33uD8iA3fqMWju47TDy7zx8MlI75TnN5/Cb3uPLkNqOTAC4
	I77Yx/9W/nFgEKhi/6gCSBa1QihNxwfOhtr7QbyyPtvKqmjg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg929a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:59:13 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5d8de9619so11038064b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129953; x=1796734753; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Koe+J8zTYNYTdYkjEEy4jm06qUe1+8yOlBITEvWveXs=;
        b=UWZII/ZoFf8GaBZW7dPq23aHuNJgeQzmTViNJ8NXFjqOgwv7Wnf8CvSvcTok2CXzfn
         jOOgG/TgYgoSU4PI8HMKbwK4VPqhVMK+DEBPVJ+FfBzb/v772rfGoZEqr6avchwh0Xjo
         bicS5G27C9ezSNTIcp0Lz2rqB+D7VwbAB2H8dv/VhpKOOQOUEq7QbT600ODirh0cyyzf
         qLv6zYo01iHesa4etXgXHWzQgL39mjfi1D7aaM7E2JMQzjuyOwfKfnrULmjFRJ2w8Sn1
         Gp/JDmytqvGiLt4wmO/VjJMqHfltvQb30c0UpOsMxyeoF40zhnLzLnmoCMnLnmgGhcXy
         v/tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129953; x=1796734753;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Koe+J8zTYNYTdYkjEEy4jm06qUe1+8yOlBITEvWveXs=;
        b=BNz3jUX1y8WUUWNtpWIa5F6quOwlt4lyAfXf8m/Z75h8uT8JAH+AVCJ3ModjujvQ+J
         H0reOuGLnBLeCygOKSvJkDVwaVOowZNHmy7mP3IzYJtadMXBidRem6zIkUG7TbfxTtYd
         cz6xk6dqev4TZobJeZ2mfI+/m71K5zVovUfYCicysmqJpxI1HD5Cbub7yBckyQ2KqER8
         1ut/ofMuiKuDfCihp7ZJzmA6ylxic8kzJ4QXF1Mip9xDRTlwDmjoTvd6WAAEsCiG/T+S
         wsYVfSvZbuQBr1Zc/+3WUEJ/3GccqtIa80FiKdWxt+aDlCQGn6RUzlGfRBBD/8Wge1ut
         dQ8g==
X-Forwarded-Encrypted: i=1; AL+hErHnAR7A/VgeH414bHkqySsgv2GI1mROmUI6CV4dUJuWQUnavzKQSBvM1kr4UyJz9i+p6thTtZGnsiXWsPo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bg8p7yKYX559jA6JrTpmNCfU5p5oBb04anFgNAXOysBVdqV5s
	QAJGi0jfrvNtsPzeZKH0o+mnFZmadpHmV9DiCLzHmyJCf7jwTFGVA97E5WHO+NA/HJfEtefAwlq
	oqIHK85KrGgjDAP4T4mzJJt1dyKI47ODujaUCGHvy3tjeR3pX1NGqcK3WVrkzPsd1TI8=
X-Gm-Gg: AZFdTZfhJ4uHYKs0w7v1PSdX7BKcUK3tnRhpKbJpc7Isolcu0pdiKj8mcLGqqLh3PQg
	6wdDb7KEUJNkR5pTEVOgg6U9q61ahQ5IaFPuTSJecQsZ1fAV5EAnxTNaCmLeWpxc1jgpSfrK3fK
	JN3KYee1dCNdLNYS7Ko/QmPYqX+rGo2ROrLTWdxNump+FMu6XOKNnf22er2i40AWnJ54peuMv2P
	kUeC+2E+VBHZ4nYZGhSpO4j0B9E4CN0VchIis4CzHiGfrXOEBUozNHCS3lSPj33wQHputawdP/y
	1sCDpsgjKMEX7yhwgQF3tuWsMoQBPtAkpFpVcBqJrORFaKWs3WgPM6tpnLt0sQQK1TvVf+hHvvK
	SUzo/gVuPcMQ4l38mxcSwfL7hYwbdjFpe+r8BhaI7mBLMYA7vBb149Va8CsmaB5Hms7Ut9S8YXn
	JEBRhB
X-Received: by 2002:a05:6a00:bb8c:b0:89e:2a91:4fd1 with SMTP id d2e1a72fcca58-8c8794b8c20mr34326891b3a.6.1796129952513;
        Tue, 01 Dec 2026 04:59:12 -0800 (PST)
X-Received: by 2002:a05:6a00:bb8c:b0:89e:2a91:4fd1 with SMTP id d2e1a72fcca58-8c8794b8c20mr34326865b3a.6.1796129951954;
        Tue, 01 Dec 2026 04:59:11 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:11 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH v3 0/3] arm64: dts: qcom: nord: Add iris video codec
 support
Date: Tue, 01 Dec 2026 18:28:54 +0530
Message-Id: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAI7EDmsC/3WNwQ6CMBBEf4Xs2RJYFJCT/2E40HaRNUK1C0RD+
 HcLnr1M8pKZNwsIeSaBKlrA08zCbgiQHSIwXTPcSLENDJhgnqaYq8F5q9izKDuKIm1ztHgs2uI
 MYfP01PJ7913rH8uk72TGTbI1OpbR+c9+OOPW++eeUSVK67K05lRmSM3FicSvqXkY1/dxCKjXd
 f0CgMKXl8MAAAA=
X-Change-ID: 20261126-nord-iris-dts-ebd62d247f79
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=14718;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=Y/yYXydYrd2+Rp8RZs4siR2J+AkedoZuwEFfp4LOddM=;
 b=ti/lRh8GI5mBZnr75Z6F8EKLfXlU52BtdXYopo7IPwBb0zrHt/nMfoNaGv1o6ngwWCWK87iFj
 B3bmAk8RVuOAhwyUCpdNwgHAHXPz3JR/v8Hx+xvo02XvjvzaSBVZTfm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-ORIG-GUID: 3IV_8ECcD56J-N87o0c-KKpOg9kp69Hg
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ec4a1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8crZZIfrwKMuBbymnsQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX+kOFSZdJYAqM
 fP92XQ0yJB1VD/0YwcpWXv7kFLmYRAvRSE2DIWT2YmNXkRJNW3BV5zLGhdR+e7MF1frGgMn3veL
 R4lBUVaFxwYhcFIKMrmQZdyQOI32+N5hSI/ANIpaJ0BHSFCaluUl8qLyb8y+IweBrmJn7Qzcg++
 s43Hi+Xwx8fWU5hM40z++3eoA6DU6YP19Bii+18UMdnHVpIDi9FHM/VZ3QUdP8/vgYkxP7P4GF4
 ywGOUlauNLS7AhgCRdWwfq579Wi28mEBE+gCF1wqCRiPqHwp4MhqvRVKksZ6YhYUCSqxLUhBapg
 1hGRMW266ny7TfcUzlSNSCpn9qHed0/D5WT14EDjWKcgWJn2dPqTanKSxfzEPjKId84Wmc3m/wa
 2zLxJl2b4p2UxjGR0a6Q6fminEvdE412I1jHAiCE4aFN2dqiuT4gpGav08TpoO+UCe/oOmYRpCK
 I1u2n9F8GkHox/+VfVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX3NHFoDUsFB5A
 YSTEOiy4RBYmjnkQRbIK/9+dpNOuOCX072MByVT/0xo3DU1VdP2sdy/6FJrFfEAlwlieZdBwYeP
 q4clj8aD+bV5cl/CQ26Ilt6qKP/1XN8=
X-Proofpoint-GUID: 3IV_8ECcD56J-N87o0c-KKpOg9kp69Hg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

Nord integrates the Qualcomm iris video codec IP, which is compatible with
the Glymur iris IP.

This series adds the iris video codec node to the Nord device tree and
enables it on the Nord Ride Embedded and Nord RRD boards. The devicetree
binding change is sent separately for the media tree.

Dependencies:
- https://lore.kernel.org/all/20261126-nord-iris-binding-v2-1-95c960de80ff@oss.qualcomm.com/
- https://lore.kernel.org/all/20261125-glymur-v12-0-5c34dfd73fc2@oss.qualcomm.com/
- https://lore.kernel.org/all/20261120-vpu_iommu_iova_handling-v7-0-25a771235a7f@oss.qualcomm.com/

Test results:
v4l2-compliance 1.28.1-5233, 64 bits, 64-bit time_t
v4l2-compliance SHA: fc15e229d9d3 2024-07-23 19:22:15

Compliance test for iris_driver device /dev/video0:

Driver Info:
        Driver name      : iris_driver
        Card type        : Iris Decoder
        Bus info         : platform:aa00000.video-codec
        Driver version   : 7.2.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video0 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 12 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK (Not Supported)
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK
        test Scaling: OK

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (select, REQBUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (epoll, REQBUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (select, CREATE_BUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
        test DMABUF: Cannot test, specify --expbuf-device

Total for iris_driver device /dev/video0: 54, Succeeded: 54, Failed: 0, Warnings: 0

v4l2-compliance report for encoder including streaming tests:

v4l2-compliance 1.28.1-5233, 64 bits, 64-bit time_t
v4l2-compliance SHA: fc15e229d9d3 2024-07-23 19:22:15

Compliance test for iris_driver device /dev/video1:

Driver Info:
        Driver name      : iris_driver
        Card type        : Iris Encoder
        Bus info         : platform:aa00000.video-codec
        Driver version   : 7.2.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Encoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video1 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 64 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        test blocking wait: OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (select): OK
        Video Capture Multiplanar: Captured 61 buffers
        test MMAP (epoll): OK
        test USERPTR (select): OK (Not Supported)
        test DMABUF: Cannot test, specify --expbuf-device

Total for iris_driver device /dev/video1: 52, Succeeded: 52, Failed: 0, Warnings: 0

Fluster test report for Nord:

77/135 while testing JVT-AVC_V1 with
GStreamer-H.264-V4L2-Gst1.0.JVT-AVC_V1
The failing tests are:
- 52 test vectors failed due to interlaced clips: Interlaced decoding
is not supported.
- cabac_mot_fld0_full
- cabac_mot_mbaff0_full
- cabac_mot_picaff0_full
- CABREF3_Sand_D
- CAFI1_SVA_C
- CAMA1_Sony_C
- CAMA1_TOSHIBA_B
- cama1_vtc_c
- cama2_vtc_b
- CAMA3_Sand_E
- cama3_vtc_b
- CAMACI3_Sony_C
- CAMANL1_TOSHIBA_B
- CAMANL2_TOSHIBA_B
- CAMANL3_Sand_E
- CAMASL3_Sony_B
- CAMP_MOT_MBAFF_L30
- CAMP_MOT_MBAFF_L31
- CANLMA2_Sony_C
- CANLMA3_Sony_C
- CAPA1_TOSHIBA_B
- CAPAMA3_Sand_F
- cavlc_mot_fld0_full_B
- cavlc_mot_mbaff0_full_B
- cavlc_mot_picaff0_full_B
- CVCANLMA2_Sony_C
- CVFI1_Sony_D
- CVFI1_SVA_C
- CVFI2_Sony_H
- CVFI2_SVA_C
- CVMA1_Sony_D
- CVMA1_TOSHIBA_B
- CVMANL1_TOSHIBA_B
- CVMANL2_TOSHIBA_B
- CVMAPAQP3_Sony_E
- CVMAQP2_Sony_G
- CVMAQP3_Sony_D
- CVMP_MOT_FLD_L30_B
- CVNLFI1_Sony_C
- CVNLFI2_Sony_H
- CVPA1_TOSHIBA_B
- FI1_Sony_E
- MR6_BT_B
- MR7_BT_B
- MR8_BT_B
- MR9_BT_B
- Sharp_MP_Field_1_B
- Sharp_MP_Field_2_B
- Sharp_MP_Field_3_B
- Sharp_MP_PAFF_1r2
- Sharp_MP_PAFF_2r
- CVMP_MOT_FRM_L31_B
3 test case failed due to unsupported bitstream.
num_slice_groups_minus1 greater than zero is not supported.
- FM1_BT_B
- FM1_FT_E
- FM2_SVA_C
2 test case failed because SP_SLICE type is not supported.
- SP1_BT_A
- sp2_bt_b
1 test case failed due to unsupported profile.
- BA3_SVA_C

140/147 testcases passed while testing JCT-VC-HEVC_V1 with
GStreamer-H.265-V4L2-Gst1.0.

1 testcase failed due to unsupported bitstream:
- TSUNEQBD_A_MAIN10_Technicolor_2

4 testcases failed due to unsupported resolution:
- PICSIZE_A_Bossen_1
- PICSIZE_B_Bossen_1
- WPP_D_ericsson_MAIN10_2
- WPP_D_ericsson_MAIN_2

2 testcases failed due to CRC mismatch:
- VPSSPSPPS_A_MainConcept_1
- RAP_A_docomo_6

235/305 testcases passed while testing VP9-TEST-VECTORS with GStreamer-VP9-V4L2-Gst1.0.

64 testcases failed due to unsupported resolution.
- vp90-2-02-size-08x08.webm
- vp90-2-02-size-08x10.webm
- vp90-2-02-size-08x16.webm
- vp90-2-02-size-08x18.webm
- vp90-2-02-size-08x32.webm
- vp90-2-02-size-08x34.webm
- vp90-2-02-size-08x64.webm
- vp90-2-02-size-08x66.webm
- vp90-2-02-size-10x08.webm
- vp90-2-02-size-10x10.webm
- vp90-2-02-size-10x16.webm
- vp90-2-02-size-10x18.webm
- vp90-2-02-size-10x32.webm
- vp90-2-02-size-10x34.webm
- vp90-2-02-size-10x64.webm
- vp90-2-02-size-10x66.webm
- vp90-2-02-size-16x08.webm
- vp90-2-02-size-16x10.webm
- vp90-2-02-size-16x16.webm
- vp90-2-02-size-16x18.webm
- vp90-2-02-size-16x32.webm
- vp90-2-02-size-16x34.webm
- vp90-2-02-size-16x64.webm
- vp90-2-02-size-16x66.webm
- vp90-2-02-size-18x08.webm
- vp90-2-02-size-18x10.webm
- vp90-2-02-size-18x16.webm
- vp90-2-02-size-18x18.webm
- vp90-2-02-size-18x32.webm
- vp90-2-02-size-18x34.webm
- vp90-2-02-size-18x64.webm
- vp90-2-02-size-18x66.webm
- vp90-2-02-size-32x08.webm
- vp90-2-02-size-32x10.webm
- vp90-2-02-size-32x16.webm
- vp90-2-02-size-32x18.webm
- vp90-2-02-size-32x32.webm
- vp90-2-02-size-32x34.webm
- vp90-2-02-size-32x64.webm
- vp90-2-02-size-32x66.webm
- vp90-2-02-size-34x08.webm
- vp90-2-02-size-34x10.webm
- vp90-2-02-size-34x16.webm
- vp90-2-02-size-34x18.webm
- vp90-2-02-size-34x32.webm
- vp90-2-02-size-34x34.webm
- vp90-2-02-size-34x64.webm
- vp90-2-02-size-34x66.webm
- vp90-2-02-size-64x08.webm
- vp90-2-02-size-64x10.webm
- vp90-2-02-size-64x16.webm
- vp90-2-02-size-64x18.webm
- vp90-2-02-size-64x32.webm
- vp90-2-02-size-64x34.webm
- vp90-2-02-size-64x64.webm
- vp90-2-02-size-64x66.webm
- vp90-2-02-size-66x08.webm
- vp90-2-02-size-66x10.webm
- vp90-2-02-size-66x16.webm
- vp90-2-02-size-66x18.webm
- vp90-2-02-size-66x32.webm
- vp90-2-02-size-66x34.webm
- vp90-2-02-size-66x64.webm
- vp90-2-02-size-66x66.webm

2 testcases failed due to unsupported format:
- vp91-2-04-yuv422.webm
- vp91-2-04-yuv444.webm

2 testcases failed due to unsupported resolution after DRC:
- vp90-2-21-resize_inter_320x180_5_1-2.webm
- vp90-2-21-resize_inter_320x180_7_1-2.webm

1 testcase failed with CRC mismatch:
- vp90-2-22-svc_1280x720_3.ivf

1 testcase failed due to unsupported stream:
- vp90-2-16-intra-only.webm

Changes in v3:
- Rebase on linux-next master.
- Reword the commit message of the node patch to explain the differences
  from Glymur (Shawn).
- Fix the non-pixel stream IDs, use 0x0940, 0x0944 and 0x0960 with mask 0x0
  (Shawn).
- Link to v2: https://lore.kernel.org/all/20261126-nord-iris-dts-v2-0-bb88dc5832ea@oss.qualcomm.com/

Changes in v2:
- Rebase on linux-next master and update the dependencies to their latest
  revisions.
- Fix the AXI clock and reset assignment of the iris node.
- Split the iris node: common resources go in nord.dtsi, Nord Embedded
  specific ones stay in nord-embedded.dtsi (Shawn).
- Send the dt-bindings patch separately to the media tree, so this series now
  only contains the DTS patches (Shawn).
- List the dependencies explicitly in the cover letter instead of
  prerequisite trailers (Shawn).
- Drop the display driver series dependency (Shawn).
- Collect Reviewed-by from Abel Vesa on the enable patches.
- Link to v1: https://lore.kernel.org/all/20260919-nord-iris-v1-0-94428761ec06@oss.qualcomm.com/

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
Vishnu Reddy (3):
      arm64: dts: qcom: nord: Add iris video node
      arm64: dts: qcom: nord-ride-embedded: Enable iris video codec node
      arm64: dts: qcom: nord-rrd: Enable iris video codec node

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi     | 88 +++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts |  6 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts           |  6 ++
 arch/arm64/boot/dts/qcom/nord.dtsi              | 28 ++++++++
 4 files changed, 128 insertions(+)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261126-nord-iris-dts-ebd62d247f79

Best regards,
--  
Gourav Kumar <gourav.kumar@oss.qualcomm.com>

