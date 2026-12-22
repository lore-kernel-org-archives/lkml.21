Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908748;
	b=sLNwRATHZte1NSKnorGuE5/YmHfCFdj5onPUWPW0LdVMg6Kua7wvYOita2kB95VwEcQ2
	 K5sKRBlP20bvOKWs+CVS2sGJiT3TgocYQYVP0Mt9bAKkmWGZxYTRnlqmmA/kj0uXv2drp
	 9y5pmfNogiUHSq4+32dDe4PCVS3d12Gu+es91DOdBQmS4P8VQG6OtZhgw81TZ6A3E01zf
	 GSwWqxmQOVwdfweUOkAN0QAM8zTNn2J/NJAPabuDsFyMDBGCZqERGz1tPA+rqPY/eXh4w
	 MUdGYZckXYGEkd/ozQ25lBRSs6Di4ZA65FAoOjzHpjqBvHzvuWhBCjq7oS0qWtjU3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
	b=eC3nsDI+qpL4WRFt+MjppsAx6PvCykzR4vYYXlS32foIUSVIlhQtRV/HL/bmSgelw5AR
	 J35Lr2/iCPssjvddobQjyt+rxctH1Wl5y6tfbZqWAfiWnaoOU50+jsXPvA8dfIBs8y2DP
	 Hot/6IyxC5IHm5XFOIvAFEpIMLvZTCASNiGKRLQEDK+tv/dB+yVHkzCKMnLNog4bFZ5H2
	 ifC8Cp8PVKx3+E/03ZZ7f2Zbzv6DKqbUfA3AJCV8i5mKf5CCDCBxIltX+Nc1Rmrue0oWa
	 +D8FzGIyBO6kbFgGX2S3G0MBKZba76TP0/bXOE2itqeKL5LZzg2+5rtFamXkrrm4iPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnbYtaO8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cay+qj5a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8753606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8753606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnbYtaO8;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cay+qj5a
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kGB91880189
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JwmMchQ6hQE0NuBCUqyZcg
	rgZruVoIt7rbZDDylJTbE=; b=BnbYtaO89Sio/7/rnPrPCk1H5o3rZDHMU6Izz6
	QBJQNuG03RoT3F7AnsO0vOfzgSwiKgW56juMZ1l4g/LnceMsAIAT6nEY7GbuUpB6
	s5Z0nMzdwpMYy+rDXarUf23xamQouGH/eCfhenrw3Ggabp3wjsr69pBFGc1IOINU
	w55HExvB5FUSFn3+WHqD/m0YTq4YT57QE+btPpA6lIoR6e8+hYjMahAq7GnX+yuM
	oIlnc/MkN9y+R+qEg+1UIvtB48/UTj8zCTUsOMkjuM2R1PWd89pwP2MU1cSC60K5
	Zayaw8HOO6BL8ahlIxXrqCHc9WvcRPK2SSvIqWFldXGs/IhA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2am2w9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:05:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so43818185a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908745; x=1798513545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
        b=cay+qj5a2nLmbY2vVGCdTvzkPm1usrz1s2SWoFqxWQJsJbmh8h/HknUPBn/ZojyA3y
         R4uN1iqQWNad5/YFngC/vGXLWuo/Pejc5dfJYUWEAnYrDEa6vTkpY6iR7H2ocdn9f/oG
         gGgo61zpjHoog/zmq5iBjrzIQBm5KGgAtpWGhrpzBi+Mhubg9fPIAwisW2SkjRbZfDRG
         wXtEUT8s/Pk9j7MPRxVpgVNmesrPWt5STo6URVEYeR3JYGSC415DOj1d+5CAzPVvXrUg
         E+qzsOw7VUGR8avC8zYkV5r6NB8PfiFuUkHk2WirOx0O5kFSjaN+2JiIPOek0nMyBNqK
         oTXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908745; x=1798513545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
        b=2mF2AdPt9Wznb0M5zXoOzDM9mza9pfANwLzN6LDSjFiV9G1PXqYm3OEp2hIk9+Vl0p
         jtNBJz4jpIWzmzN0xiQ/1J8psXzDM/jQMARH81ZrTisuWOLd0F9k/DZWeFWYHqaria3p
         m4T20meYN6oplRUbLnVxGdr5XOBZpjKWF0fgmvLIteUgn4jlOU1bYTw5WcmMkKBGnlhp
         jYZ5Wixvn/iHmraF/FLa37m1aDgW3srmwhFzGex1QQ1wIGJLPXhkfFfON8rgGhlx1mXx
         ABZImPlKN+9LNXHmS8oGH4QXdWtrZy3+EuOCpSm74zz/uIVFM1VjQbwuws5LJpG2oCFm
         n9LA==
X-Forwarded-Encrypted: i=1; AL+hErF59QxBNqljDgI4av12bbe4eHyWrfzMl4q7kqiByHkmpgnOzgLtheIQuGkxUHclpbG+/RuPnD8Is7wNDbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg/mciSeRpvbLR2p21muYYT4HsjxqkDNoMv2DKTA8zBWoKf5n2
	P202r8aVlWORa2ST+cOwPS85SHkb9XjIz996PlCtvdfa+FHpekPfg8mL9SkHyft8fRzfqSSl1cP
	AWqNJDim/bHB1tKZ1D2W54iIzIDXF2M0qy4kDp4luigf9eWZX+5a+lmMA09q68lZpyg0=
X-Gm-Gg: AZFdTZf2MZHw0u4OhHXHQMFfiY10I4W3MKVlvz+WwZTYknUX5axRwWROmsNHy+cUmw9
	4lLgqwRkgysuwqKU6zw0y4YZCN9pngzCzDV03y5oPkbXo8S/kMp0nJaTmBf6xxKgtlvJEOpzeRS
	/8q4FNAdlrlNvvQAFrRzChNcMz+Wz10dB/fsfeJwO+ygt+RPy+PngBhHMgCrDMSQ4ujkqYgYaei
	rdcAynvPYofEm06kjIEls7h5r/24caQeQ+r9d5YgDe+aIK/TcavEd+U1gE1zUyb0D16S9+Qo+ZF
	QvEN+2JjOrMXwMWA3xHlQGl7G+DqoO5cN/TB/s3O4r0kNcsCy591ejusK6BdN6dfmHil/WCpO9i
	HJ53rqW0EXmNuLOx6fK+59th6/5BsgsFIPuiV126nfI61ptOxDvdkL2gEG9H2X1oDnOKdeas4f5
	0zE8Y+oChU8+aQx6vHAanCkqhfdzKO+dWZ9ytFbF6G83E/Z0/+6aoIDiEqAd/Ykch3CRvquFvs
X-Received: by 2002:a05:620a:198a:b0:956:3c4d:c434 with SMTP id af79cd13be357-9563c4dc499mr70666285a.29.1797908745574;
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
X-Received: by 2002:a05:620a:198a:b0:956:3c4d:c434 with SMTP id af79cd13be357-9563c4dc499mr70662685a.29.1797908745052;
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/7] media: venus: fix decoding issues found on MSM8996
Date: Tue, 22 Dec 2026 05:05:32 +0200
Message-Id: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAP3oKWsC/22Oy27CMBBFfyXyukYe4yer/kfFYmwmxVVJwJNEI
 MS/1yHbbkY60r3nzlMw1UIsDt1TVFoKl3FooD86kc84fJMsp8ZCK+1UAC0XGmaWIUYngVLUJjo
 09iRa4VqpL/e37Ou4Mc/ph/K0GtbEufA01sd7bYE19694Aamkc2D7oNHtU/gcmXe3GX/zeLns2
 hHH1zZQ6Ta3p6dtVSRkkmuoTIcOslfBJp8gA/YeTQT0OWhve6Uxp2D3ZJSxTfb6A5KSiMkJAQA
 A
X-Change-ID: 20260812-venus-8996-1eb92496a45d
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Iu17QVcTewyuopvuW4Jno/AYFJQLaHsrcFWytNUaQkw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bmi/92EU3tLfu5p27znXNz+x3pzIXTjyo7/vrTKTl/p
 bTVq8fNnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyP2X7H/FM+2EdfbNPvPE
 yt1vj1YdpxLXEpnLMWZdETEVxW5fguU3vG22z13z0rs60WyL/QrzDrn1rz6EGd/P9SjW3FJ5U11
 OJnht52Kb062XimUFPmxN1409/ERo+1o9oUn8Xk+nvFFkMdh4spOnaMNUubDniYv7tZ/579Hyqy
 lWWbzGcHOShm7hxA2G3zJNezdPuXVONGSuzDPzdlZTTu1THvnc/+yfLdkVv/3SNtZMJ86d6aFiM
 dN8VyWyV1+y99aOXfsqUupBZgvXrO9Ovyr7tT+/epzv+GgRR8LZ0hDGyV4t/829ufYkuv+eI1WS
 NPO1eqFXKj9/VvfG+C0ORbqb66Y/lXvJq8R/3qf9ROohAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfXzusCNr+3eOyi
 aoXb7u2xgOYnc0JuVqdIzean4kyWxVeN07QYGcRfF5kzVt3nepr/udSOfJ9yMOZJNjwqJIo4Az+
 WMsFNSISCrGr1l2VQrWiOu7mI6UqY4k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX2/hBTFtazB16
 2h/NQ1PEUXLdLh60ZZJ13kslk2PXD3gCkpF42ANdrz7pc7Fa3kOV7uIRoc8HOR3sjTaWaDi1f+I
 lSqjFcnVNwhDk8C2eqbgw+uw3U1z5qZnwPbABama3BtzO42h8yxwM0tU6vrI1qNqW1eGoqirxE8
 Sb7Cxnisd0ljOBnsTmuhBN7PcZHWQ7vfFm5GPPAlgMXUOXnvId/JTRvFL9TtmrIMDn2sGQnu7Hu
 OpFsHE/z5MqTp4Fl/TCRjq9TEuW4MHM5QrNelaBzh/dW4JSQ/QdAW9+WqWX15SJgjdrGigLhfhB
 atA8KKvD+uD1xXOer75VP1/dlwlj+s5xHUNVbTBGA2wbCP6R6TvGUUemn4VRcDDUt/185vAGr3Y
 u/pmmbNo6RBg6k69vRvbwo1wiBQk4pQsWo21pXv+yJRToF2qG6PwtVxTvISsY0tWtZKQQra3PC8
 m1h3rJ5JSSyD9J0z+AA==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29e90a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=xIJJVGTYkSKtZn3Un6UA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 5wHXquaaXIN53MEOxUkc-vGsHpIK-AWx
X-Proofpoint-ORIG-GUID: 5wHXquaaXIN53MEOxUkc-vGsHpIK-AWx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220009

Testing Venus on MSM8996 (DB820c) with fluster revealed several issues
that didn't manifest on other generations of the hardware. The two caps
parsing fixes from v1 have meanwhile landed in linux-next from another
author; what is left fixes frame size enumeration, resolution changes
while the secondary output is in use, a spurious upscale rejection by
the firmware above 1080p, the deferred buffer list outliving
stop_streaming, a runtime PM race that silently resets the SoC, and the
firmware's failure to re-enter split mode within a session. Several of
these also affect Venus 4xx (SDM845).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Dropped the parse_caps() and parse_raw_formats() size fixes, superseded
  upstream by a51cea23e409 and bd595b745eb7 (Konrad)
- New patch: use struct_size() for the parser property sizes (Konrad)
- Frame size enumeration: reuse the pixel format to codec mapping from
  hfi.c, dropped the frame size numbers from the commit message (Konrad)
- Added fixes for VP9 resolution changes, the 0x1013 upscale error and
  deferred buffers on stop_streaming
- New patches: hold a runtime PM reference in the vdec paths that talk
  to the firmware, and keep a session in split mode once it has entered
  it
- Rebased on next-20261218
- Link to v1: https://patch.msgid.link/20260812-venus-8996-v1-0-6615f82a63b8@oss.qualcomm.com

---
Dmitry Baryshkov (7):
      media: venus: vdec: hold a runtime PM reference while talking to the firmware
      media: venus: drop deferred buffers when streaming stops
      media: venus: vdec: track the OPB size per HFI buffer type
      media: venus: vdec: use the coded resolution for the secondary output
      media: venus: vdec: stay in split mode once a session has entered it
      media: venus: report the frame size of the codec being enumerated
      media: venus: hfi_parser: use struct_size() for the property sizes

 drivers/media/platform/qcom/venus/helpers.c    | 73 ++++++++++++++------------
 drivers/media/platform/qcom/venus/helpers.h    |  2 +
 drivers/media/platform/qcom/venus/hfi.c        |  4 +-
 drivers/media/platform/qcom/venus/hfi.h        |  1 +
 drivers/media/platform/qcom/venus/hfi_parser.c |  5 +-
 drivers/media/platform/qcom/venus/hfi_parser.h | 12 +++--
 drivers/media/platform/qcom/venus/vdec.c       | 64 +++++++++++-----------
 drivers/media/platform/qcom/venus/venc.c       |  7 +--
 8 files changed, 86 insertions(+), 82 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260812-venus-8996-1eb92496a45d

Best regards,
--  
With best wishes
Dmitry

