Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126849;
	b=a4SUsUa0JU4FL7WjHN27BicHwv0A0apGGg7/HzzqZTUwRzJuAnSv60Bh/IF9Ixdn8zpQ
	 zFmeGsHzIs6gLAE5TquBKIR6U3x0Xrp5eCQma/jP0t1PK4ArjO3tAnRZ1yAd/sgrsei8W
	 SSRr8Xi3/CHTNzKOu9bb/mZrDqXsfyVW52XfA7hp9nMuqtOc5kOWJedZgdossg3iYL687
	 HEgi4gz9kc2S1NTSATw2DQqy4y0kSqGAmhgSwRJdY8L8b7ZXJpDGipCtlpzNPN6hOnduO
	 q8w82UHqhMTwJjlOLqiFo3BRYOVWkdYwk0eo1Nd9eTb3w6kLmTqSkDDpVO+KEQLS4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0VkiuYNTi+WBp8DUnB++VZNN7zYetxIJcu33eg7YP0A=;
	b=D4PIkWVmaYHqulYWpUp8vAfRXl2IGxGfOlws4WGKoO9+eKVBDbdMLtPj6xBNC52ctVIF
	 AiK308n0y+g9+o300RpZHo8jy1tVtvmUDcyX61EFfZZQQ4mrE0UmLJDFqQRtv5kN2jgx7
	 1FZS4rG/3MTnUyijVTLJFIDfsVi3+xqotD1T7iY+qcGIaz6XIeqJdErB4gjY1udcaBcoz
	 KdwXi0+BcAE64TUrlYv/IxZUb3E8tBNXi5ISh2irO8ATcb8CJYZ/ZUDsbjcM9xzrDwDFv
	 8G4Y4zWp7m77f4JcCTa0Vg/p8dNZNQ0xB0y5ngtnsfuJFVyDBATcfzrI/JOekngIZ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bRqZe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDRV348e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B373606A325
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B373606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bRqZe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDRV348e
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaPnG069160
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0VkiuYNTi+WBp8DUnB++VZ
	NN7zYetxIJcu33eg7YP0A=; b=Wv2bRqZefybC60DthexUMNvSoNTlyyJQS02Zln
	l5coqfhwtSRVW0TrUOmj+IIgCmYQX72YHBnt27CnR1bdSGBEiwalUjFIYEIwNQ1I
	cCY081+0+ZQj5tzBNhNkI5EimkRW43aiX+++iRJ9O7nAAq2m9l6kxym0P1iTCpCi
	kG0Z56z38HB/OjIlmezKZL9OGtPimBKo5ST4rEihGtkznv1xAvVybfpXi5ltOcmq
	5qZOQQKSw7bbM2vR54I2fRhSX3LDHkaCXfXaSS0VSHu+MoRXo3fA1Lj8dfHSmdHI
	l9BrPTEUXokR5kOfed13D8oOOg42RxSVkrIulZtJj/6E3rTw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkstkg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:54:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eaf4e5730so5096851cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126847; x=1797731647; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0VkiuYNTi+WBp8DUnB++VZNN7zYetxIJcu33eg7YP0A=;
        b=UDRV348eRG0oN4/x0cdTrSGGw8Vo5EeVrKzpZRDvuDT5GRsKWk2SrH2tjIW7x4HrkQ
         ZP2DdIJtzXv3QdtrtKS0ntRa4iskos8P1VUXDN5MHdX/pk4COqd1KnLFh0ViRegRkfSu
         syWCNBgDjt5Dz/ZmaAEXjrwZnXJZd36ZXNrw197lX39/RiCkP5JXbnUVoScd0Qfa3tNZ
         0Za+HxHO/2ILhPHgHH9Y0s8BfNYyTI1NDWWitIYvjgZOAdjVQDVygDYp3Xqhk0EYQqDf
         FpGtUSSNKZDtEBLWBb7VNVcfc/9dSkqLey8YvEfrHJnsfBQ2XjmX+3w67fM2xN29CMG/
         VNZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126847; x=1797731647;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0VkiuYNTi+WBp8DUnB++VZNN7zYetxIJcu33eg7YP0A=;
        b=1R/wl2KqngQMBGV5zAtBzkw7A38loPiVF0uK2vbwGcrCJ0aVD4wKF21rbpNwcV6LFJ
         zVFtQd7GoEkMKKNlBY6nTmEY5xvgZaI4HapS0Y3lktVXvTLQLzVeiq/36InyTL2QAVzo
         nEpm6ydy5aX4R/0nfqXi5CiDLUWX+k4Uc8EN/3VVXxK5Qlb8o3bjdgaA7ZE1WyUKMj1D
         DP7tzoXFdXPJdT0fHfRLm2Sf/UC5EUVhEIt6bEZh8omoRvKd39RkOKtkMiS1JHrzh5l1
         SLilXzd1XFCfFxQtaLtB1CodxtxnVAkx/bpth9Hp/kikQi6WHypfozfn3ghlzsf++unS
         clFg==
X-Forwarded-Encrypted: i=1; AL+hErG2ppEUWjtOOEufmSj7k11aCUI3jsqoYv9eK/opErbOp1zRMAOLOnwa1wR4GTULSq6+DEhorkVWyiMyCoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TGpxwr6n4sntsgVMA7yO/X07NtWfZO3r25tdPid87akAbOKIH
	uDsjci0oGFC2WY5ng5ID0GaNvLgoAKllWk3hCseizEv49sw8jowUZl0jUdUkEK69CcaQrHOm2Lr
	K06WXRh1W1IWc1WRqFN/PriYCZLieNMIkR6UBYqr25NU/MSMNzPCJgCh4nN+EVAre5Do=
X-Gm-Gg: AZFdTZfe2psbr02qukIFw98Pn4FiTi0m7vLmikDSd54LQ2b6o8FJTsRP6VWg0Otc0pT
	L45vxy86iv1zMQkyyj9bvkkpMF+NOSJdNPYH84ZjPfCgyIq6clQw1qu9SMYWIp/0raJaAWrb58d
	iC9Zsl4nz3msUlW1xBYjqgSr9lG7qhvudv00WR9mlbELqmeCyVDMxiuSddaouq8rNiSdN2w4zwW
	vTo46vvLPLS3UwrvBv5beNMevsSLZJf1o5X/nLxlueHr1cY99lGn0ipsL9wsFSmdfep19t5p4+S
	We8dpz80P//hLFpRQ4b2ae39E9NKZW6EtEBniJWTInP+tS7ell6ax3sKzGuZI+pJ+4ZPGwtE9rx
	Aj16JOkfEGz+RRmErv5h0yWW6MfK75qd2YHOFYuNkOqp9RNOM93gH92F1+bgXrhNm3f45aKDfba
	/0nSq5ikUhrEOOfbh3TvSmCLe+kSx4Atf9YQsbkOVA+nScvw+OokcNmVKyO2AG8Q==
X-Received: by 2002:a05:622a:58f:b0:535:a5fb:645c with SMTP id d75a77b69052e-55eab5e4e39mr44430311cf.71.1797126847036;
        Sat, 12 Dec 2026 17:54:07 -0800 (PST)
X-Received: by 2002:a05:622a:58f:b0:535:a5fb:645c with SMTP id d75a77b69052e-55eab5e4e39mr44429961cf.71.1797126846438;
        Sat, 12 Dec 2026 17:54:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/15] media: iris: enable VP8, MPEG1/MPEG2 and
 interlaced support
Date: Sun, 13 Dec 2026 03:53:53 +0200
Message-Id: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALH6HWsC/22OyW7CMBiEXwX5XCPvCyfeA/Xg5XdxVQjYidUK5
 d3rBAQ99DLSSPPNzA1VKBkq2m1uqEDLNQ/nbvjbBoWjO38AzrF7xAhTRBODc8kVt4vBhnISogN
 rbEQ9fimQ8vdadXi/+zr5Twjjwj8SBa5T3xjvMeRdBRyG0ymPfZNaShRXwkafdCCReK0M0MSVl
 CCCTEFB9BIt7cdcx6H8rL8bXcseF+3rYqOYYOUSd15q43TYD7Vur5P7Wja3Xdauxp48ZUT84Vn
 nhWLJemEiE+offp7nX1PSHzBFAQAA
X-Change-ID: 20260708-iris-vp8-8130cdae989d
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13399;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K6e2niOv+vR5Y/DjuKccBqJLsMQAM3qKr9XADXM1WzM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfqz7YI85gISeMPYw9UxrmRi+UeKux5Q+jybw
 Fque8f9Kj+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36swAKCRCLPIo+Aiko
 1SAuB/4kriAu1bcx3olXrzGYwIFVQ/DA3roHwhaiMHY+wcjjiEXzFpqtpfCsv4IkQh6vsGNOLrq
 ZjPWSviOKXHqsxarrm02n44WKcuSSIrtJ/pP/mlCQiozgOHBnafs/VwvNW8gQe0FVG/GVYQrc3n
 keagjfdWZAjdkvaQQdVpWKmc5fJ80OdJfbW8gWHsDKWsE1nzlWnwVN289a5YMVp04CPIBkZVFM9
 Z0ZTb+MSkdBoS37TEqYZNVVEPI3v4rBUQEAzVnUKw24IGaWxWV5YSsgEI07Bdi4dE2igvThe7Up
 omqxV/33ERHmWWj0hmJH8pRveeBHWmlC16OAbs2WupbJF82S
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX1hnqjZb4t6hi
 vvgCPNVxZoFuvPEqLCTF3pNYn1O2/HwDw0MctIDPJ7bDaBI6BVgUz2q7edNqk6SU9d9zAlWtTGR
 S219f1I9tlZtLvqK138+jpXtNa44t4Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX1enEcC3Z5dt1
 7bYCw0NF7gDvRO8Id+GNoP4GpUYq9XiK5GdOUybXJCO/ZrpQ+TEdbrsGS+OqNi7cTHSRaA04f8U
 YqBAXMbgNgxZGbCv2EZ83Qx76jY3Qsf4ZZYM9lMPeSeZkomjJj+BscCh9jlB//lzkObPYUOYGK3
 SlJgjIZheORghLC+256doCmr0m8I1gt+ZsfbNP2QImaw/01lCFAnPzdr6rZSLKwVHkJp92lwig1
 ivnDXy5WEVo3CAwEeoCNbas32VXFQ7qrkVIu4kvTauAelHXfLFYfvIV9Vn2BMraogF36CO97sPJ
 pxTP7C3ccYc+GiT3pBu3411uLWBX6eEqJAhUxPpmdlgQsKs4zLex0G4eWSfss0cnNdFuZ8w1sre
 D/TWo01Lm6ah8t5yrSQFxEuHbij0xob9OYVmk9XV/DRb5f2/Nq65TKfMULegTAj9tTo1I0El9yw
 fX3TkccXnW+ln+KBwtA==
X-Proofpoint-GUID: le7A5RkPMtfnGmXxbv4lLSA_NsRKsvJ0
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dfabf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=RMdCU-b4EN2aROgGFyoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: le7A5RkPMtfnGmXxbv4lLSA_NsRKsvJ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Bring back features supported by the Venus driver, but not supported by
the Iris driver: VP8 (encoding, decoding), MPEG1 and MPEG2 (decoding
only) video support and also support for interlaced MPEG2 streams. The
Gen1 decoder also gets H.264, HEVC and VP9 profile and level controls,
and AR50LT gets interlaced H.264.

Interlaced H.264 stays disabled on SM8250 and SC7280. Streams that mix
frame and field coding (MBAFF and PAFF, e.g. the CAMA*, CVMA*, CVPA*,
CAPA* and HCAFF/HPCAFL conformance vectors) make the firmware fail
fatally in its H.264 hardware interface (vfw_h264_hw_if.c) on both
SM8250 and SC7280, and the Gen2 firmware fails on them as well. This
persists with the reconstruction buffers sized as downstream does (fixed
here, it was a real overrun), with every internal buffer doubled, with a
single pipe, and with the buffer counts declared as downstream does.
Field-only streams decode correctly, but the firmware only reports
progressive_only, so the driver cannot tell them apart and keeps
rejecting interlaced H.264 there. Venus has the same vectors on its skip
lists. The AR50LT firmware on QCM2290 and SM6115 doesn't have this
problem: RB1 and RB2 decode all 48 interlaced vectors bit-exactly
through FFmpeg, so the last patch enables interlaced H.264 there.

With the H.264, HEVC and VP9 profile and level menus GStreamer refuses
streams the Gen1 firmware can't decode at negotiation instead of handing
them to it. The price is that it also refuses some streams the firmware
does decode but whose profile or level isn't listed: H.264 labelled
Extended, 4:2:0 HEVC labelled Main Intra and, on QCM2290, 14 of the 147
JCT-VC-HEVC_V1 vectors that signal levels above 4.1.

On the SM8250 (RB5):

debian@debian:~$ v4l2-compliance -d /dev/video0
v4l2-compliance 1.30.1, 64 bits, 64-bit time_t

Compliance test for iris_driver device /dev/video0:

Driver Info:
	Driver name      : iris_driver
	Card type        : Iris Decoder
	Bus info         : platform:aa00000.video-codec:de
	Driver version   : 7.4.0
	Capabilities     : 0x84204000
		Video Memory-to-Memory Multiplanar
		Streaming
		Extended Pix Format
		Device Capabilities
	Device Caps      : 0x04204000
		Video Memory-to-Memory Multiplanar
		Streaming
		Extended Pix Format
	Detected Stateful Decoder

Required ioctls:
	test VIDIOC_QUERYCAP: OK
	test invalid ioctls: OK

Allow for multiple opens:
	test second /dev/video0 open: OK
	test VIDIOC_QUERYCAP: OK
	test VIDIOC_G/S_PRIORITY: OK
		fail: v4l2-compliance.cpp(771): !ok
	test for unlimited opens: FAIL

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
	Standard Controls: 6 Private Controls: 0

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
	test Scaling: OK (Not Supported)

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
	test blocking wait: OK

Total for iris_driver device /dev/video0: 48, Succeeded: 47, Failed: 1, Warnings: 0

debian@debian:~$ v4l2-compliance -d /dev/video1
v4l2-compliance 1.30.1, 64 bits, 64-bit time_t

Compliance test for iris_driver device /dev/video1:

Driver Info:
	Driver name      : iris_driver
	Card type        : Iris Encoder
	Bus info         : platform:aa00000.video-codec:en
	Driver version   : 7.4.0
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
		fail: v4l2-compliance.cpp(771): !ok
	test for unlimited opens: FAIL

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
	Standard Controls: 35 Private Controls: 0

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
	test blocking wait: OK

Total for iris_driver device /dev/video1: 48, Succeeded: 47, Failed: 1, Warnings: 0

The "unlimited opens" failure comes from commit 397ebadcbc21 ("media:
iris: reject open() when the session limit is reached") in linux-next and
is not related to this series.

|Test|FFmpeg-VP8-v4l2m2m|GStreamer-VP8-V4L2|
|-|-|-|
|PASSED|53/61|57/61|
|FAILED\ERROR|8/61|4/61|
|TOTAL TIME|11.220s|8.579s|

Failing with both GStreamer and FFmpeg:
 - vp80-01-intra-1411
 - vp80-02-inter-1412
 - vp80-03-segmentation-1413
 - vp80-05-sharpness-1443

Failing only with FFmpeg:
 - vp80-00-comprehensive-018
 - vp80-03-segmentation-1425
 - vp80-03-segmentation-1436 (intermittent, fails the same way with v1)
 - vp80-05-sharpness-1439

|Test|FFmpeg-MPEG2_VIDEO-v4l2m2m|GStreamer-MPEG2_VIDEO-V4L2|
|-|-|-|
|PASSED|35/43|30/43|
|FAILED\ERROR|8/43|13/43|
|TOTAL TIME|69.772s|60.073s|

Failing with both GStreamer and FFmpeg:
 - att, ccm1: frame size below the 128x128 minimum
 - tcela-18: D-pictures only, not supported by the hardware
 - sony-ct1, teracom_vlc4, ntr_skipped_v3: small mismatches against the
   reference decoder

Failing with GStreamer only:
 - MEI, MEI.stream16, tcela-16, tcela-19: MPEG-1 streams, v4l2videodec
   puts MPEG-2 profile/level fields into the MPEG-1 caps (fix to be sent
   to GStreamer)
 - sony-ct2, sony-ct3, sony-ct4: the parser reports the display size from
   the sequence display extension, which is below the 128x128 minimum

Failing with FFmpeg only:
 - test
 - tcela-6: timed out in this run, passes on reruns

4:2:2 streams (MPEG2_VIDEO-422) are not supported by the hardware.

Test results for Kodiak (RB3 Gen2) mostly follow results on SM8250.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- New patch: H.264, HEVC and VP9 decoder profile and level menus on Gen1.
- New patch: interlaced H.264 on AR50LT.
- VP8 encode: version in the level field (Gourav).
- Dropped the unused VP8 case from iris_set_profile() (Gourav).
- Capture field follows the stream, also in buffers; bitstream field
  limited to progressive/interleaved (Gourav).
- Reset the capture data_offset when a buffer is queued (Gourav).
- Fixed the base-commit (v2 listed next-20261202).
- Picked up Reviewed-by tags.
- Link to v2: https://patch.msgid.link/20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261123, dropped the merged AR50LT prerequisite.
- New fix: apply the capture buffer minimum in queue_setup instead of
  racing with REQBUFS (made FFmpeg fail on small VP8 streams).
- Gave the new Milos firmware data its decode and encode format lists.
- Mapped HFI_H264_LEVEL_52 to V4L2 level 5.2 (Vishnu).
- Replaced the QC08C extradata padding with the two-field layout used
  downstream, which is what interlaced content actually needs (this
  supersedes the extradata naming comment, Vishnu).
- Limited interlaced support to MPEG2 and moved it after the MPEG2 patch,
  see above for H.264.
- Picked up Reviewed-by tags.
- Accept MPEG1 streams through the MPEG2 codec (dropped the MPEG2 R-b, the
  patch changed).
- New patch adding read-only controls; the VP8 and MPEG2 decoder
  profile/level controls are now read-only, report the stream's values and
  only list what the hardware decodes.
- Link to v1: https://patch.msgid.link/20260709-iris-vp8-v1-0-6af3ab578a7c@oss.qualcomm.com

---
Dmitry Baryshkov (15):
      media: iris: apply the capture buffer minimum in queue_setup
      media: iris: translate Gen1 profile/level to HFI enumerants
      media: iris: default the Gen1 encoder level to a usable value
      media: iris: size QC08C buffers to fit field-coded pictures
      media: iris: split Gen2 firmware data for vpu2-generation SoCs
      media: iris: move the decode format list into the firmware data
      media: iris: support read-only controls
      media: iris: add VP8 decode support on Gen1 firmware
      media: iris: add MPEG1 and MPEG2 decode support on Gen1 firmware
      media: iris: support interlaced MPEG2 content
      media: iris: move the encode format list into the firmware data
      media: iris: accept gen1 encoder output at a non-zero offset
      media: iris: add VP8 encode support on Gen1 firmware
      media: iris: report H.264, HEVC and VP9 decoder profiles and levels on Gen1
      media: iris: decode interlaced H.264 on AR50LT

 drivers/media/platform/qcom/iris/iris_buffer.c     |  58 +++--
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  29 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 263 ++++++++++++++++++-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 128 +++++++++-
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  67 +++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 144 ++++++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 284 +++++++++++++++++++++
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |   3 -
 drivers/media/platform/qcom/iris/iris_instance.h   |   2 +
 .../platform/qcom/iris/iris_platform_common.h      |  22 +-
 .../media/platform/qcom/iris/iris_platform_vpu2.c  |  14 +-
 .../media/platform/qcom/iris/iris_platform_vpu3x.c |  17 --
 .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |   8 -
 drivers/media/platform/qcom/iris/iris_vb2.c        |   9 +-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  15 +-
 drivers/media/platform/qcom/iris/iris_venc.c       |  13 +-
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |  86 +++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |   6 +
 18 files changed, 1069 insertions(+), 99 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20260708-iris-vp8-8130cdae989d

Best regards,
--  
With best wishes
Dmitry

