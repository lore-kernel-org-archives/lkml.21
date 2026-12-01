Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083223;
	b=RGm3+blq1lzzAPsW1jNeGTpIUXEXKQcSZFYA4Q8l1NqDQNLwOH0MiXdOdtn0VDH1S7rQ
	 C7wgEbfp4iWscXjN/klSzMNko08PKAYGwIGK5fs2cW639vmRKCY3mHdzIyiHxRm04QPUw
	 AU7dnE1IHuTVhXDAx1rq1AMgpXGXjuVCJHFCqz7oj6uT74gxiH5+eSg/pYVlkvgHYkJ2D
	 gTftQpEPAPRDELBj5mUZ6kHAHkCWYFcvfdyxPR30Ydj2chkcjLw+7QGG8C1TzMLX3mIu+
	 rmwu9QmyNWO92SIlY1TUZnPYTDUbQi1wc4KuZwmnjzZ11tDBM5dhLszdp0Oj4+nknJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K9mwggI8W05y5q7ryJ1iLUjYYJScD81S3BA9qHV9j5U=;
	b=Omonz8Vs4iDMSx10JL4w+2+6WhEk/Dtcv7AZrf/bRO0jutYhH5Rccof/APc+143g2S9E
	 6g5ZDW4HYIeZZM1mx2jEXTkiTYeRtAt1KrDMeTxjhOy6Hey1VI9WwP5ZdsTM2L+bpOLWg
	 zuXS8dUjkSsUa213g9D6LX5G9aw3M7LPDEQym/TdgrAYrVd5uGsRnCnSSbD2ndWsykpPE
	 Hjqsp3cR6hRhmxga5O/O1k1qWFZz2PwS8ZCIw8eWSEGdsFVev5zhwvlHv8VPe8NFZ88tk
	 UrMpeLJxOqLGLSOblNF1cDpF/LTK02diUsbD9uIr05z5lkcF6Jk4i2Y+dsP1FYe7vAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KvaXRSK0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2NbfQvC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4BE606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KvaXRSK0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2NbfQvC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKRZ3838645
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 00:00:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=K9mwggI8W05y5q7ryJ1iLU
	jYYJScD81S3BA9qHV9j5U=; b=KvaXRSK0cAz4AyVvVtUrNCtrFSPrGwb0mpVWMa
	Zt1wkLzdUEdJkseyF/3EtaRIHbhwttoncbaaF5S3rogg/pSnduzbnuGB5hyiryc3
	RFXgDF1tE3xHlvGP7YKT5ZQeZYE07dx+OmN43BmEdtgfNc6xwnt/4Ns7TLDCHYzv
	5V+w6WYajqPBkrVk0S+WRD2Ulh9CS3HCPzJ8oRUZ/YIVn16XJ9RVlVZAKqxNrEvR
	nQgvQLBbI4ptZDg6YPFmW48Z2OIRMCcKG9SIpGd17AYMWRxVlE+9XAT5Av4R0ItR
	IAeyn5Yd8tHQrV3cSQ2P8oj4H7MF8gXT1mk7IjCjIFFIXKRA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ubj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:00:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c1cdccaaso775486eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083220; x=1796688020; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K9mwggI8W05y5q7ryJ1iLUjYYJScD81S3BA9qHV9j5U=;
        b=N2NbfQvCdApDsgnZad4wih1cFK7PaBfa/DKtID2eveY7qfTFWjwNo7ZfBMUsJD3O2f
         QnOtcd+2pG0vdlZmO98h8lHE4CEdS5/WImfd3FXvsAk9UIAqL1rbIL2r3jCXHWWDWbZh
         O7VfH+crEfACYQwClIBhAX0ssga0jwAOGx9kS4IC5ScqjjVPh7P9NqT/x/ra/oubvYM5
         /ZQ3lnOxvItnuHyvBPZCSn5upMi7xniHhLWbyKj7CtyyDc88jqNv2ck4RwQ9fAokOjC8
         hLp3/jll+J6E60DbqGSHClAL5gzwsb3lGPbk/cU5sckMsL1PF+0iKtflkpAXDtKJgdWr
         aAbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083220; x=1796688020;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K9mwggI8W05y5q7ryJ1iLUjYYJScD81S3BA9qHV9j5U=;
        b=bGSxTJt06107yMTbRAvOcgQkeoHOZafgBVGCNYlDg0YFRiJsadxgaUGjdYEcyeeoFy
         ZJGmUp7Ze+jhGY4GWrHbAHl/8ow2IVv7WTB7JYtzRnw6aV01Cr/WIDuCE6q5ZxVXj+Sv
         9+bkj/FB9rRaB+EI4oZywVNjmex+S7XBmG5rVv4Vs2sCqZNN9dF8vsM+cmotl8IJJ1Yf
         N6DwYHL4aHZsvBtudWLs4mEkzMIbS5IaBRM2dvFQ3455H6yXXI3LfQePYX9K0SnD5TzI
         voeWCUgmK0upN9lltVwy+gh0zg+UbaKZH4gmChbKDZAOMkgvBpfWnId3rf4cE/1mumWh
         d59w==
X-Forwarded-Encrypted: i=1; AL+hErE09M7iA0lpey0k8s9rG8OKPc4kb/cAy3yNUrRwjZSo/QACxH3MbDmKglQBu9VQXEJhE7UBKr9sjggxM1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V5aI6IIS6Q8FugEVAeLcfa8+zmQd50WrokJbzeHMk8fMaxOei
	87HzmNriQRgmKauVj1X5oc5UicbOACR9kDD4W87OAKTWlbu23eLm6jEc5A7km+9SLh6UzIFFnZg
	io3BnzrPpUionKE8avUyS/ESJMLDAmAZDtP/mbBVC2VqgcGIekZGSQs7kXKaJBgqYtDc=
X-Gm-Gg: AZFdTZemDa/6zvPxqlnkx6g4XPlR4mKxQDjeyhcnhvepYlC+YeIRlSV3ThRoVNQVKDS
	wCy2XDiaQSP+JIbw5Kpr+Yp5GFSkP8Zo9dtqL1p8GAPIqa5aXFuhKANW5egvDvcJ7sE55NtN4Sm
	weSIuefrIIIRkPsfxsV0LSLSSHP3HWXnu0qd3MPWilI1Nu3WivcouJ0NnFbeU8BW+1feK/aJZ5F
	xvFeKpxv9F84TGwr0Sy9WdLeenpmOfS1oLsvDFCdjjGofxDum7r3Mzf2PaHujVWp1LWT9vHEcfG
	U7EPh1tNIi/TmQs2JTbkTgTmkvKXHDUHkxFuHt/6LB4lvZf16f4r1vPDY8gZ3y0YGCh6EXK37+u
	OqV0T+xuUc2ObQyH01c6QxY1NlZ1nd5ZmyjCR/1tBIX+U8f2tWam41N9HkEMCKRiS6E345G9AWg
	Hb77HgzXg5TWb4eWa5q3lW0fveLBIFn1KlHA==
X-Received: by 2002:a05:7300:1c24:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-3856de58f7fmr56559508eec.1.1796083220134;
        Mon, 30 Nov 2026 16:00:20 -0800 (PST)
X-Received: by 2002:a05:7300:1c24:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-3856de58f7fmr56559412eec.1.1796083219194;
        Mon, 30 Nov 2026 16:00:19 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:18 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Subject: [PATCH v3 0/3] media: iris: Add support for mahua platform
Date: Mon, 30 Nov 2026 16:00:15 -0800
Message-Id: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA8ODmsC/33P3WrEIBAF4FcJXtfFMSYmoZS+RynLqJONkJ+uJ
 qHLkndvzN4UuvRGOCN+nrmzSMFTZE12Z4FWH/007iF/yZjtcLwQ927PTApZAkDOB+wWPPvg45l
 GND3xivL9EhUKpdj+7itQ678P8+PzkQNdl52eH0M2UIx40E32mmRRg+aX/jYsga8AXHAStjK2B
 qWVfJ9iPF0X7O00DKf9eEvfGIzE08TPTSZc7YQzrWyds21bVEXtSplTLSzq3CpRKKlLApYKdT7
 OU7gdO69wNPpnvTXVMRqEJrDGIv6pc6Cr/AXJp5BMECCUBkps7TNo27YfIzqjhJMBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083217; l=7754;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=okNsCgSFWncGRmpO56Ir+RGk8k8npoTXuclt+ksFbrk=;
 b=WDz0metPIhNWPboF2tENeflnyZTysER226tVqlWTZ2Pii6Dbqtg/ff8oa2dIfV+OrReV3F2tV
 KcXJnmqEWZiCN1sLsdtO4buIBvoK0aG26pKsd10TLDeX39cvueybunH
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: kSCrP-HgrUTa-qK1bHijkPhIDx-rnOV2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX7lITiYw5LYO6
 MFMXVji+gD0s+DL30CE5Xq6BHUOeK3gbROVJJLcEPp9jPpWbPIrdMbsgZhCf3ep5/+mvsge2j4o
 WFz+necJL/+ZWkvr2haPeYNgS7PhpLc=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e0e15 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NlngLaH3A2d4KlUMbl8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXwOpXje7KW3Nm
 0iR8ztQRwlLkJAUHiE+dZqZBV2PCw7pPqkraQuUHCm2uQA1s05nb/OBFHpit3etfLRB4WMPspCK
 kiQIJ5sgZp4z3icYZb0PyTpPM2tQW6uglcQaJEricLRc9DHdNT6/RXB8BllGWh5IlA8q5cpsU6/
 QlqzqmPHLDDKoqK3p9CIP6Z01TzGeUCU89FFJcS/OQ6XTwLOlf0tp2FoBmMNjmhexhkn4/XxoJV
 KdDCQo+83FpGvPhrMycFd9ZYQqw1386WWUDN9BznreMBGX4KasVMfi0UtbyZUO8VN5YL5J4GXy3
 UHPm8SjkUs+CDrKxssZgiBB14QP44bWjdRSLyTZaYxwDTKvvmPLQktH8DzbtKK1V+kYoSyAUw/W
 /c1zRbpyCCp+Asya+d280yMrQ0ZLhLxNw/CAOoHfzRV76O5+i6G/xMBlOz9yuCdmVCAed/l4j57
 fpVmP02tKnq2oLmNl+A==
X-Proofpoint-ORIG-GUID: kSCrP-HgrUTa-qK1bHijkPhIDx-rnOV2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095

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

 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi                |  77 ++++++++
 drivers/media/platform/qcom/iris/Makefile          |   1 +
 .../platform/qcom/iris/iris_platform_common.h      |   1 +
 .../media/platform/qcom/iris/iris_platform_mahua.c |  44 +++++
 .../media/platform/qcom/iris/iris_platform_mahua.h |  14 ++
 .../media/platform/qcom/iris/iris_platform_vpu3x.c |  33 ++++
 drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
 drivers/media/platform/qcom/iris/iris_vpu3x.c      |  10 ++
 9 files changed, 384 insertions(+)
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

