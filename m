Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339777;
	b=jQpeSmU29OYBYRN2DrZPTi+WqGPPqNqB4Bq5bhIi+0KJLrhz2ShDCYQeuTvfbKCvIIB+
	 pD5Nwi+quuGd0q5mjkndabIEznx2OKlrMU5zNWR3MB+abanNltt+DF8m0/JNvjSnjNcbZ
	 z2dGZsXIUFVI3cFyb27zZ1H9UCafRjmkNtRJbqtya3dGJkf2jycEU+DaV1yBOoo09RU9m
	 OE5LdrCV4FZ9l9qgyXOdwOBUWr6oKnYmz5yBYqacvVZPLmHoyOvR06Lvu9rgcvhy4igrE
	 CkQsXO7TUWoIzGcQMPOxVr+GbluhAD2Qul0BRKNv/7Iquffkj1RTBMcCn4Ow1w4dEHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CwU0RqIBIRZl/gZLb7BwXzQiLwS4BHVuGkxm9wB/pYE=;
	b=PBazCakGyZ4/Nx0H7MKRuifRxsAS8QRmYHv/02yHrC9aRXVpw2i2b2eAcXzzORmi4/8Y
	 5JNYLCqsgU2rZo7ZZABRCpBUwy5H07le3bXQMw5+fHLcw7r/moeqPoAFSlkmp8cWyrjYv
	 U8OMrtReK0S3iOhqG1lW+j1iUku2PlMC+VaC5lcQJAtT8ylYgomkNUS1kSa+ASe0vmbEx
	 VVpZ9C/+neU4i3lEU3v5xHblrLCl28najqDLhDHtyjwhguoaruve+Lc8pGe+tItt5G9Q3
	 lfv4MibiXKb5MFq5UOpdXi6YB/Fj7nb3JBBieC8/IkNRsoMf3mjB48ilUVEFOR73vaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiNkh2bb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9J6BpSx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F4D606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F4D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiNkh2bb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9J6BpSx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6FFp3161630
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 23:16:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CwU0RqIBIRZl/gZLb7BwXz
	QiLwS4BHVuGkxm9wB/pYE=; b=NiNkh2bbrZjybSzBsVOoBKNGveMWDzLanwXkML
	coV93lFPbcqslsIxT6KJBfPpEf7YMoiksJ/QFFEAN0eOhwFK3ED+HxpxKMZ+qXeH
	zaIDLwqRENpe0L4nRuxy6s7aRKMeQ47yGwIDrItEpbIcFUElrnNBO9iqvjrBP980
	b8eYSBCb31gI4+QYUXrbKR8+9xDcrKstK38hk7OrUqpsMSTgJgBaYZEcqDZncS6s
	8NPZcc2EN84qRQSP6qtXP9IWN8WOP7Of6gyRQ6hJscOrc9U8DOUwpiwvW9BKwzzZ
	GqCBEgq2oHWNcGHPcRgZkbvUc/3x+QhMjZCamYH0bdlub6mg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21gjcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:16:16 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c1cdccaaso44648eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796339775; x=1796944575; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CwU0RqIBIRZl/gZLb7BwXzQiLwS4BHVuGkxm9wB/pYE=;
        b=O9J6BpSx+nfsfnKbANRStqwclHoy3kYGmd83nXPXHDUxM9eYJODliO2mz+ApI1wvvd
         11R7MD5kCkVE+/tsIcoJnrYIrN3NDUp9LInt8zqdrHqaImPYhGcTC15WBabwYInHfqRJ
         Q61jelvCWtd0dZTBxO/pBjqlYuZUatKRUrgqU3mCiqLy93I2tkBSxHIeVHWNMP8Jf/nV
         s38wHvVPyy9cxkAIbmBhswu+T2E4qkVwLZB8Dco4Pk30HFiAbEJpENHHwCK/utqcsFfG
         ip2WQW/kVL0IHz6YnRr5zbMnlkr2R5eVgBxD9ilIxboC5u2rg06RNMNL17JCt695xxAa
         jMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339775; x=1796944575;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CwU0RqIBIRZl/gZLb7BwXzQiLwS4BHVuGkxm9wB/pYE=;
        b=LOS1+RsAcnWn+E8gETtGZ+l4QotRm/DO4ARM3XX5aRRrYcwrcpm17HKv1AWAm2/m0F
         Dt0Oiyf2CV3qrWdyWFjvf71B30bGbLl4HpXbOPT7Mu2uAKpf1uTgln/LcXDp/zv6Ru4i
         mv7zYYUN8xU/Qy+oE5KtXKpb3oE2X+ZWV2Quf5BfLgXOJ2jz4evZyCD3qTDpcoKNkJJt
         WSGBlbTnysha+pwH2Q5otPk1/p6k3vfWhkXIGNFK+sE+rSnY2P1jQxuvAIAHkKl3Upk0
         ZaSGVvGhrMZ/qTCecJ2157Mw6fQ9DhwDHaWOT1JY/RF85o3s/8+BZQ/bdP+aLyc2yJ1D
         hQ/A==
X-Forwarded-Encrypted: i=1; AL+hErHjvtgy/Ik00ugio4Y+1andhad9H64skZqFfMAN9E6rHh3arJIpF6TfUhYccvwwHSu8vBNoFQpm1K7uyy0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TnJw5c3znXbvgJss5v8HaPz/TTktrYp6lEBvtOL5VKNiFPkip
	3sKsa9kJmc1reOuE+HQ24x8Wn9Y829Y2CPz9UL9eYtbSHuUdBxMPYCyFnXGN7mhWnLBueYcmK2R
	0snqpnlmFOwJTJnFzfevexnuiPCI0QaSkc9461zmKm/BbpiXEPeNSXf8O12PDunktizI=
X-Gm-Gg: AZFdTZfasa/3w0NqB3WLC5aatxXIWIazlOWPCg2hAc43CmQUxwTceAGZKa3wbbM98Bz
	Tlg1mBjNuGdJmup9V/MfL3fAeakyftGAE/zxhbDsXkMy5iQEIsfd8f4xmQaZquZ8tu1VcoxHjGw
	pBLYtb2b+e+ee/wjdAmo9g0Zn2TDTsEtgok+0F9WL1Omyx5x2fki4ZWow/ubCaKRono5zw0hrAS
	KkDPtri6TPIg7AI79pcTf1YyBrHJrQGeDzv6B3RHwS2VxVA6x1CuwvYTATcUT/roD5R2n+X2Rol
	ArY+1bjdeawO24hA5LCbMdVN3Ykaz3AMz2cLJb0usMszxA24Bz2kHQ5ooCEC/yRZo8kl9Gp44W8
	btP1J0I0HYpmsdgGFYCHa/F2YOEgxZJf/i1POU4rIAPTbpDVCFI2KD64A/HukvDUOjr0wIttr4z
	BQ61FfUeIEnTo58U1Cd499ZzyXNF0ODEgGvA==
X-Received: by 2002:a05:7301:7191:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-387520d3481mr430876eec.2.1796339774884;
        Thu, 03 Dec 2026 15:16:14 -0800 (PST)
X-Received: by 2002:a05:7301:7191:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-387520d3481mr430816eec.2.1796339773996;
        Thu, 03 Dec 2026 15:16:13 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm756186eec.25.2026.12.03.15.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:16:13 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Subject: [PATCH v12 0/6] Implement Region of Interest(ROI) support
Date: Thu, 03 Dec 2026 15:16:08 -0800
Message-Id: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADn4EWsC/3XSzWrDMAwA4FcpOS9F8l/snfYeYxRbltdAm2zJF
 jZK331OD2vA9cUggT9Lsi7NzFPPc/O8uzQTL/3cj0MOUDztGjr64Z3bPuZEI0AYMGhaHugwjf2
 BBx9O3KoorSbVWem5yZc+Jk79z018fcvxsZ+/xun39sCCa7ZKLdhCmzgRKe5MkvJlnOf957c/0
 Xg+7/PRrOIi7kqHqlBEVow0ViYXA3GqKPKuWCgVmRUGGYwQXkRlK4raKIiForKC5NgLBTqEmqK
 3ii4UnZXI0SmVIFFX68jcFfdAMVkRLkZFNhClmtJtFFHOpVunm3ynUPokJFUUu1EkFIpdayEHN
 klgZ2o/7f4VBCg7clmxEknkYjQFrCgIG+bR2kF2AukQZRfy3nHNua8voiibwnV/CSA4zR6DfVT
 P9Xr9AykLFBx0AwAA
X-Change-ID: 20260616-enc_roi_enable-4d385c4783ae
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796339773; l=7821;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=NB50+r6ce+A9I6hmhTstqBhTDQGzfq6QYhnqlhMq/Rk=;
 b=wyNON0IQPBX3WE+vJ/j+4N8lnp9SyrxZ0TNRFn+Zo8aWLr6HFWjiYGb3rBJCWVV8OmNBIb9cr
 FUK6H99RJgUBhi0p2OGXbam1tKpsXV6JTBpmtxwMS3E09fU6GKty6c6
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: gyOV7Sow1qMmmGEyhb629fEMOokb4iQ_
X-Proofpoint-ORIG-GUID: gyOV7Sow1qMmmGEyhb629fEMOokb4iQ_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX4TDGnZAw8Xxw
 +JHQhgYpKyuP3/SHNrwc5VpxxKW5R5YLCYCpnubLPafFEeRhQtdPG8QeMMQoZ01o40MStU7HPIp
 +NuVLH5ql/wVtANggRUvmKKx+OcII4U3RNOJe/81To0zccyXBXcpZHaeQv9GluUHaowXB9XG1ip
 Ovr4naKWOZ1uatAQ/GRUCkr1P8E0KiKmWcLhvE6vuLDOxFZW+jXAC8YrMs+8+Lb2O/QTfqQHKWQ
 x+LAu/GIpGw+4+UyzSoRnPUyfp54qsvkrbzCNNVlIMwAugca+RzdTfmRyUt3cjL/mjgioKBgi9O
 M5iVIusjT4WhOR0qeZ34OGjvae2MjdixDe1mm1Z9LkGVWjP1ulWTyndJdNTRamSkN07Hw3gocZX
 Uva0XNIfwHZJ5XK36pUYauYVAr1JTH3e6DJgOwTGObuATDAOrb+ZA+w6xxbbT76ibR+nrGRB5mu
 CQn47MKgFfZl6tkR0FQ==
X-Authority-Analysis: v=2.4 cv=ZbGIpcVA c=1 sm=1 tr=0 ts=6b11f840 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=l3oWgaDpQndWrbxot-sA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX2YGstXUjIxjY
 1UsrJj6nLZG9gh7FqnU8Rhe1mjG+qDZbMN7p8CLHKnw8YknfkjigA/wS+P9RQ8OPNzNEp6cG32c
 SmE26dHrM8aPiqzh6+v0AtAF6sFQMwE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030092

Hi all,

This patch set implements region of interest(ROI) support for
video encoder to be configured as a MB based delta_qp for
the whole frame. Custom controls V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP
and V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE are implemented to achieve this. 
Corresponding support is added in iris encoder to implement this
feature.

This submission and design is based on the feedback received
from community for the RFC[1] series posted earlier. 
Initial testing is done by adding support to v4l2-ctl[2] to test this
control setting and its functionality.

[1]https://lore.kernel.org/linux-media/20260113-iris_enc_roi-v1-0-6c86eba38587@oss.qualcomm.com
[2]https://lore.kernel.org/linux-media/20260616-enc_roi_enable-v1-1-252792d27894@oss.qualcomm.com

Results:

v4l2-ctl -d /dev/video1 --list-ctrls
...
enc_mb_roi_delta_qp 0x00990b92 (s8)     : min=-31 max=30 step=1 default=0 dims=[139264] flags=has-payload
        roi_mb_size 0x00990b93 (u8)     : min=16 max=32 step=1 default=16 value=16 flags=has-payload

v4l2-compliance -d /dev/video1
...
Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Total for iris_driver device /dev/video1: 48, Succeeded: 48, Failed: 0, Warnings: 0

./v4l2-ctl --verbose -d /dev/video1 --set-fmt-video-out=width=176,height=144,pixelformat=NV12 --set-fmt-video=pixelformat=H264 --set-ctrl=enc_mb_roi_delta_qp=-20,-2,-22,9,-16,-2,14,-9,-19,3,-26,19,-23,30,1,0,-6,-7,7,2,-2,15,-15,-24,-24,-26,-26,5,-1,-1,9,-11,15,-25,-11,26,-11,7,-26,-27,-8,-18,7,-4,-12,-23,-11,22,-7,7,-14,24,6,-8,-7,2,7,-26,2,-25,-1,-3,-4,-6,-26,-11,7,16,-30,-22,-15,30,-14,-29,-11,-8,8,6,19,15,-17,21,-27,30,-17,-28,-10,-20,1,22,29,-19,-2,28,10,12,-10,7,-4 --stream-mmap --stream-out-mmap --stream-from=/media/foreman_qcif_nv12.yuv --stream-to=roi_try.h264 --stream-count=10

Validated on SM8550 MTP.

Thanks,
Deepa

Signed-off-by: Deepa Guthyappa Madivalara
<deepa.madivalara@oss.qualcomm.com>

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
Changes in v12:
- Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test TYPE_S8 (Hans)
- Link to v11: https://lore.kernel.org/r/20261120-enc_roi_enable-v11-0-c00b95ea1b81@oss.qualcomm.com

Changes in v11:
- Fix kernel test robot or Media CI issue.
- Rebase onto media-committers next
- Reported-by: kernel test robot <lkp@intel.com>
  Closes: https://lore.kernel.org/oe-kbuild-all/202610182259.q2CvO4TK-lkp@intel.com/
- Link to v10: https://lore.kernel.org/r/20261016-enc_roi_enable-v10-0-bc5bd37b6f3e@oss.qualcomm.com

Changes in v10:
- Do not enable ROI subscription for unsupported platforms (Bryan)
- Address comments to use BIT, DIV_ROUND_UP, ALIGN and others for clarity (Bryan)
- Link to v9: https://lore.kernel.org/r/20261005-enc_roi_enable-v9-0-831c24135cb1@oss.qualcomm.com

Changes in v9:
- Fix Media CI error.
- Rebase onto media-committers next
- Reported-by: kernel test robot <lkp@intel.com>
  Closes: https://lore.kernel.org/oe-kbuild-all/202610051710.bnOqLkUl-lkp@intel.com/
- Link to v8:
  https://lore.kernel.org/r/20260930-enc_roi_enable-v8-0-2c908f30e963@oss.qualcomm.com

Changes in v8:
- Moved p_s8 below p_u8 (Hans)
- Update Documentation for V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP (Nicolas)
- Update returns to a sngle line (Vishnu)
- Update n_shift calculation logic to ilog2 (Vishnu)
- Link to v7: https://lore.kernel.org/r/20260924-enc_roi_enable-v7-0-6fa7413af23c@oss.qualcomm.com

Changes in v7:
- Add V4L2_CTRL_TYPE_S8 to v4l2_ctrl_type_op_validate and check_range (Hans)
- Rebased onto media-committers next.
- Link to v6: https://lore.kernel.org/r/20260915-enc_roi_enable-v6-0-29dd4c8bccff@oss.qualcomm.com

Changes in v6:
- Update documentation from custom to array, __s8 to __s8 array (Hans)
- Update documentation and handling for non MB Size aligned frame resolution (Hans)
- Rework patch 1 and 2 to add V4L2_CTRL_TYPE_S8 type first followed by ROI control (Hans)
- Simplify handling for V4L2_CTRL_TYPE_S8 in v4l2-ctrls-core.c (Hans)  
- Link to v5: https://lore.kernel.org/r/20260815-enc_roi_enable-v5-0-ded944f0fc7f@oss.qualcomm.com

Changes in v5:
- Fix Media CI errors.
- Rebase onto media-committers next.
- Link to v4: https://lore.kernel.org/r/20260811-enc_roi_enable-v4-0-1c9ea2405bb8@oss.qualcomm.com

Changes in v4:

- Updated Documentaion, clean stray lines (Bryan)
- Use BIT(16) for header version (Bryan)
- Split patch3 in the series to reflect enumeration of
  the platform and adding metadata support and implementation (Bryan)
- Link to v3: https://lore.kernel.org/r/20260804-enc_roi_enable-v3-0-e03b622a2d48@oss.qualcomm.com

Changes in v3:
- Updated Documentation (Hans) 
- Reuse ROUND_TO_RANGE_RANGE for p_s8 (Hans)
- Rebase onto media-committers next.
- Link to v2: https://lore.kernel.org/r/20260714-enc_roi_enable-v2-0-63683f9dbcef@oss.qualcomm.com

Changes in v2:
- Fix issues detected by Media CI robot and kernel test robot.
  Reported-by: kernel test robot <lkp@intel.com>
  Closes: https://lore.kernel.org/oe-kbuild-all/202606171554.03yt9utn-lkp@intel.com/
- Rebase onto media-committers next.
- Update to handle p_s8 in std_validate_elem correctly. 
- Link to v1: https://lore.kernel.org/r/20260616-enc_roi_enable-v1-0-fefcc4e76f33@oss.qualcomm.com

---
Deepa Guthyappa Madivalara (6):
      media: v4l2-core: add new control type V4L2_CTRL_TYPE_S8
      media: uapi: Introduce new control for video encoder ROI
      media: iris: Add ROI delta QP control support for HFI Gen2 encoders
      media: iris: Add HFI metadata buffer delivery support for Gen2 encoders
      media: iris: Add BUF_ROIMB_DELTAQP metadata buffer for ROI delta QP
      media: vivid: add VIVID_CID_S8_4D_ARRAY control

 .../userspace-api/media/v4l/ext-ctrls-codec.rst    |  27 +++++
 .../media/v4l/videodev2.h.rst.exceptions           |   1 +
 .../userspace-api/media/v4l/vidioc-g-ext-ctrls.rst |   4 +
 .../userspace-api/media/v4l/vidioc-queryctrl.rst   |   6 ++
 drivers/media/platform/qcom/iris/iris_buffer.c     | 114 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h     |  22 ++++
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 114 ++++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_ctrls.h      |   2 +
 drivers/media/platform/qcom/iris/iris_hfi_common.h |   1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   |  14 +++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  63 ++++++++++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |   3 +
 .../platform/qcom/iris/iris_hfi_gen2_packet.c      |   6 +-
 .../platform/qcom/iris/iris_hfi_gen2_packet.h      |   3 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |  29 ++++++
 .../platform/qcom/iris/iris_platform_common.h      |   5 +
 drivers/media/platform/qcom/iris/iris_venc.c       |   4 +
 drivers/media/platform/qcom/iris/iris_vidc.c       |   2 +
 drivers/media/test-drivers/vivid/vivid-ctrls.c     |  14 +++
 drivers/media/v4l2-core/v4l2-ctrls-api.c           |   1 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  19 ++++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          |  10 ++
 include/media/v4l2-ctrls.h                         |   2 +
 include/uapi/linux/v4l2-controls.h                 |   2 +
 include/uapi/linux/videodev2.h                     |   2 +
 25 files changed, 466 insertions(+), 4 deletions(-)
---
base-commit: ccf78740d63813c452c035b57d17a650492562fa
change-id: 20260616-enc_roi_enable-4d385c4783ae

Best regards,
-- 
Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>

