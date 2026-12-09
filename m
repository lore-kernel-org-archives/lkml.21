Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778335;
	b=fYAalbJJWJ4GiMQVtMJigGBLO1PElsSmGzgw6Mw/rPOoI3np+zUAebBETJodintzO8kK
	 UmfN3UL2eEYYwtjupVEMLWOtxFqOv3UBCUadAbtRdZbHfRTcvucWsNK1MibVUH5/d3l+P
	 ofI1mh4FH3EvEzwru8KALbAESF/Zg2bZSRhj6+yelUoWNkpZlDt5gsE+aQI078LPDwaiX
	 /5JuGcPwaapbqhf0vu2MjPwIj55Re0S4QeF1cVZS47ZmwT1okwuFtZ/KAuUB6mwQ+PF9/
	 U0UHleOAs1ktFFgMPKtdQKiANpyZvtl15WwIhJ/Ew+FzccfOQrVTqUyL+l5wZjiujrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qPYt4QAYY7/ve/8mUeIQRQ7eP/ZpN3LEStTOzxSJVtw=;
	b=wwEc/GOwGwg8CYNYRCXQE6xraXsiNBtVxIv2gBEf9i3PRVdB11RG5O4/cwWivCcyFN1t
	 2y7YBnzVO6wf3KpYbeu6LUenaQZ6n7NKXOszJ0FTLsvnJuCkgk4cyloLmw+QuBFyy/x1A
	 ZnzTl5mVj0E+dCMtQ3uDs/LsDwHcsHY+uE9xkpPGQVYN9PaogvbjsAlfhqdV/iFaUULwk
	 qxsuo6TEfwLHcTX2lXL/acuL8YA4lkWor5+iK8QwgFguEtUfpVvOQV1aRIuRAtK6xfrlO
	 zWl2y/DF7kk9y48iItAhwVvnFQaYRXdFFSjs7hsG/cJnOm0W4DlGW06pRy9QgmS6Oyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5Qe1VrN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lapcjs5f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18398606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18398606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5Qe1VrN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lapcjs5f
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90EbNj2291770
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 01:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qPYt4QAYY7/ve/8mUeIQRQ
	7eP/ZpN3LEStTOzxSJVtw=; b=e5Qe1VrNIMXmpUgvLnm2+Dr0bx8dffogG6sPH6
	ZnXeDuUihEnqDWMGFldvmta684tcUWoINab4ztg4RMtcZvuE1/ITAve3x1VrbL7G
	WmAp1pNs94kGMCmZdKQXuLYoaqG5M49UilC6lU/W2U7U95OZax/tO6C+0biqWIWv
	tubqNA/tmqMuBZkT6d8RRq/8LKoR2E3VWyrPsvydl4ixXEJ0F02S/Pp3fvnBoHi2
	CQdhnLkgJWIUy4cQlSceH39P3ypxU2EVf6NfawVVluU8cEd5uwoSUR5stV84nM0a
	DBdLS3fAco6z1JnatjOkoTZ6Oo59pwGuwhdItcfHplg8GjWA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a84cm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:05:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389adbf78b6so53512eec.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778333; x=1797383133; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qPYt4QAYY7/ve/8mUeIQRQ7eP/ZpN3LEStTOzxSJVtw=;
        b=Lapcjs5fyjuWR1ZS8lbwQXKRfyH9M9bOZRk1Uq92zApqeUm2N6JJAeK3VibTSk1/4R
         0vYeVtByse1m0TM2/OK4MfyPbQ8TsD0Z3NdhmHE9y2YmKo/Vm6uT/Og2uGf/fbNqvV8u
         XftVHeNXtOrDImiD/bIOHlzteKSZC2tv2R4SBYNEuSDPm5aoflahSQ2qypb5h0ZxhBOF
         CIGlyw8WNoUlhCT5yxdDrChbheHdo+C5aMOtrQWOml47Nx4ez3TzK1JWZwLqFCpJMdaZ
         6coxdutEhaRhtjslJg0NB7581HDaClUQfhXngv4UJYk0XjvP6+dscoOKQadyp+hzz/uj
         9FoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778333; x=1797383133;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qPYt4QAYY7/ve/8mUeIQRQ7eP/ZpN3LEStTOzxSJVtw=;
        b=rGQN7GFd3WnM8MR4TGOxqlU4hj08jE5tx1tjxS9jWZlM6aHiumnQLMg2j09aws50ZS
         HKegFcacumhEG0jMll2oWqZWQS7qYIeVE4xj3MM5nahBg8onw68ToyVctHrd9omEI6Pt
         iM+tmePk0BOlpSWMb6WVzagBWXWC24cMeuryzNVGGtmCYwku08b7e9OiyTSSZdXcdU75
         p8XhHNha+OQT45X0HAl7TTQ45tMixE+FY5YzzhtJ5DaCCOdzWP0eJ/4oYUArM66ipG5n
         eKDNqaM5jWri+tbwftayGNgNSAEP+5R2ZSodRa/PsVpiCpqx+hyo9/jSBa3H3pNBNzz3
         PthA==
X-Forwarded-Encrypted: i=1; AL+hErGyOgOY4YUpDCDG8K3fmtiJlIqXdMXos2wAPXkmdnyRFzm3aBwoJ/wMN9Q8vHDu8tUwowFQFJRXWdFXoZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2/TQLbs5B88zdEtx0Ay/1hPt8ZanL1YU4VIiDP6HLZZefIs2o
	Qf2ePCjFRhDeunAmIkZgBDiCWZIa3hMXKBG8wAOcPP3V2ruBEIbnT1P+62g5iVhLaQwzrIEf65R
	46GG0P1OLSmh7L2dhkIA/0Pkw/KaDNZtnnw336UV+ydWQnBYJ/fv8PqpcBKria98r1GI=
X-Gm-Gg: AZFdTZdO5RS7zzYDmuh74Ju4fVB4Uq39Gd0Km+8RiVXDyPxfClzFTK6xoDkOCnjxfuU
	//NrSUnTyUnD0GCVFJAks7QHT4xPMqLDQ3mGAru8RxRKokNJXNO+yFqN7+FqLa0I15/HJgA2ozh
	XQkTSTMfqc81nEwTRmCbRQz6eJXoZDIf9zvE8S2HR7LYLuYDt7ndqZ6m1GBIL/97/sIfyI7cqr0
	rgl9dXYdxwGeOs2EGTcT2o54HhA/BPp68eeagMrL6g0PcDkyAamAmW1q9FOp6tqqady6RCY+El/
	K8niiS3wyxxMOFnk2fRz9s6lU4JvLUP6hTcZrA0lDBZC09VYvNUnkzUzmeIK1OdD1CIhs9+1VT9
	K8FdLR2UhD4fz7og+xOs7wCPndggaEblzZDJAS0EJdnIAJoMK2X8wfYR6KD7qrduxPWcCRoq+ya
	ZYzPlzQ1VA/dyVlAosBcjYyi6Tzwf+71DJSg==
X-Received: by 2002:a05:693c:4150:20b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389bc537854mr1792479eec.2.1796778332571;
        Tue, 08 Dec 2026 17:05:32 -0800 (PST)
X-Received: by 2002:a05:693c:4150:20b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389bc537854mr1792412eec.2.1796778331867;
        Tue, 08 Dec 2026 17:05:31 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:31 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: iris: Add support for mahua platform
Date: Tue, 08 Dec 2026 17:05:25 -0800
Message-Id: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFWpGGsC/33P32rDIBQG8FcJXs/iUfOXMfYeY5SjHhshaVZtw
 krpu8+kN4V1uxG+I/78zpUlioES64ori7SEFKZjDvqlYLbH44F4cDkzKWQFAIqP2M+4DzGkPR3
 RDMQbUvkSNQqtWX73FcmH7838+LznSKc50+f7kI2UEm50V7yusmih5ofhMs6RLwBccBK2MbYFX
 Wv5PqW0O8042Gkcd/l4W78xmIivk3DuCuFaJ5zx0jtnvS+bsnWVVNQKi7WyWpRa1hUBWwv1IZ2
 neNl2XmBr9M96y1rH1CBqAmss4q86G7rIB0g+heQKAUJloEJv/4LUA6TEM0hlSAF4Z6BEAHoC3
 W63H6EBIvfcAQAA
X-Change-ID: 20261113-mahua_iris_enable-8e3026a4a044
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
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=7954;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=ZXZDOW0TVnrz5/rrwZjLrp0f9h5SgeOh/hfQGfz/ULc=;
 b=zOQaK0DFcPNa0VAuV8qjFLVhgLpOrMnRhk6mOuj3TUjPFBLKAmYWgo4iv1+qrnoRcurUOF1vD
 QQNfsrplKlXCGYXmg3qcVWyaaChc6QHMXx6DbuXl1pD+isBlVlriDaT
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18a95d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NlngLaH3A2d4KlUMbl8A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: a3XxhVjLx-Po6QYxCxJ9_KkZlR53TKpH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfXzGeLzhEnp9JZ
 uaW9GaT9wlnM8/M1VSoYHu9iMTsu/ckaiaVph0U32tmrOM4l7D9VZqP0wHfc81AW1ccAU2Z78LX
 cQ4VrGBvM0VTrzRTKYsxCqFx7innMfJUVHLt5ZUBLcpfKJ5WsryAR2IjZdvg+lJr0i87xQd4eZb
 3bhRiUO+pKwbNdj6ZnjlS161zZXbwrD/Iw+WsVVk0HvyhQ8MLWBI7XvytSh7I31SUG2bbJb8lDZ
 lleWZNk/jLeFhjZlhUDLXcbW9kfWdSjTC4Q5yzMkyO92q3GOZ2XEsVaJ0/n3pwpVf/J9vyKP9dg
 UORXvXut4CCLgNRWUG2CKSDSJISYTA2SVWLrTxbOHtcFW0ss+80djYrIbIwsS4NExKiSqhev5++
 zYyU3mdaD8VgfsCAa+WiFb10hfX282wW5lRhsat0bWPb+Z+J9MrsQaeWyuv7B0+DLLImMejcSl+
 LwIkycxUra1sq2gAJaA==
X-Proofpoint-GUID: a3XxhVjLx-Po6QYxCxJ9_KkZlR53TKpH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX86qzsdfnR5CA
 IK/xLECpjTuu41//EbnbLEN9VpyyW77omPjVYj3pWNmBEg+8/YNVNYOHtou7bfHlTAExIDM00lG
 BmVsmFysin199e/XUe5Vx/JRDawMgBM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090003

Mahua is a derivative of glymur video accelerator with single core.
This series introduces qcom,mahua-iris video driver support.

This series depends on the Glymur Iris enablement series:
https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/

In particular, the qcom,glymur-iris compatible and the corresponding
Iris driver is introduced by the prerequisite Glymur series. Therefore,
this Mahua series must be applied on top of the Glymur series.

This series adds support for Mahua by:
 - adding the qcom,mahua-iris devicetree binding
 - adding Mahua Iris platform data for the single-core configuration
 - adding the Mahua devicetree changes required for vcodec0
   clocks, resets, power domains and operating points

The series was tested with the prerequisite Glymur series
(and all glymur series' dependencies rebased) applied locally.

Compliance test for iris_driver device /dev/video16:

Driver Info:
        Driver name      : iris_driver
        Card type        : Iris Decoder
        Bus info         : plat:aa00000.video-codec:dec
        Driver version   : 7.3.0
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
        test second /dev/video16 open: OK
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

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (select, REQBUFS): OK
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (epoll, REQBUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (select, CREATE_BUFS): OK
the input file is smaller than 7077888 bytes
        Video Capture Multiplanar: Captured 465 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
                warn: ../utils/v4l2-compliance/v4l2-test-buffers.cpp(2223): Cannot test DMABUF, specify --expbuf-device
        test DMABUF (select): OK (Not Supported)

Total for iris_driver device /dev/video16: 55, Succeeded: 55, Failed: 0, Warnings: 1

Fluster test report:

77/135 while testing JVT-AVC_V1 with GStreamer-H.264-V4L2-Gst1.0.JVT-AVC_V1
141/147 tests passed while testing JCT-VC-HEVC_V1 with GStreamer-H.265-V4L2-Gst1.0
234/305 testcases passed while testing VP9-TEST-VECTORS with GStreamer-VP9-V4L2-Gst1.0
200/242 tests passed while tesing AV1-TEST-VECTORS -d GStreamer-AV1-V4L2-Gst1.0

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
Changes in v4:
- Move child node definition(non-pixel) to the end of properties (Rob Herring)
- Link to v3: https://lore.kernel.org/r/20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com

Changes in v3:
- Update mahua.dtsi to keep style same as glymur (Konrad)
- Delete node opp-table before overriding (Konrad)
- Link to v2: https://lore.kernel.org/r/20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com

Changes in v2:
- Use iommu-ranges instead of memory-region (Vishnu)
- Fix dt-bindings (Krzysztof)
- Fix order of patches and iris entry order in mahua.dtsi (Krzysztof)
- Update to maintain alphabetical order (Vishnu & Krzysztof)
- Update cover letter (Krzysztof)
- Rebase onto latest linux-next
- Link to v1: https://lore.kernel.org/r/20261113-mahua_iris_enable-v1-0-b7107e1cbcaa@oss.qualcomm.com

---
Deepa Guthyappa Madivalara (3):
      dt-bindings: media: qcom,mahua-iris: Add Mahua video codec
      media: iris: add mahua platform data and enable qcom,mahua-iris
      arm64: dts: qcom: mahua: add iris video codec node

 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 201 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi                |  77 ++++++++
 drivers/media/platform/qcom/iris/Makefile          |   1 +
 .../platform/qcom/iris/iris_platform_common.h      |   1 +
 .../media/platform/qcom/iris/iris_platform_mahua.c |  44 +++++
 .../media/platform/qcom/iris/iris_platform_mahua.h |  14 ++
 .../media/platform/qcom/iris/iris_platform_vpu3x.c |  33 ++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/iris/iris_vpu3x.c      |  10 +
 9 files changed, 385 insertions(+)
---
base-commit: 0d9d0dbf2fddcff5859d623e90ca73c4054276e1
change-id: 20261113-mahua_iris_enable-8e3026a4a044
prerequisite-message-id: <20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com>
prerequisite-patch-id: c790c17f7113da72001a1b83fa0dc0fb82e22760
prerequisite-patch-id: 5a2f89fdc7312d46f01aeb1507c3d179203c1357
prerequisite-patch-id: 1e1b6daab984b81b7ad83108fb532ea25345638d
prerequisite-patch-id: dc22e163717edf23b847a79af253c6b85bec58dc
prerequisite-patch-id: 2cc01cddaccf18ead1c1e2506f0182193afc1dcf
prerequisite-patch-id: a1e82173cdbb9c315bb6cce35108a7a4057cb235
prerequisite-patch-id: 4ed1c23d97cb438c917ab31f4193c58e3deeecda
prerequisite-patch-id: facfccd32a2f70f2bae3357106a3fe493b4c8c32
prerequisite-patch-id: 59bcb5096aef6258f4732dc8f8789c3e846e16c0

Best regards,
-- 
Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>

