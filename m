Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593225;
	b=qHyxOtoKcfwyzuReHGiyZ8lVos5FZJlxZvrdANjQbcI+T9Iz2CnK2JFiTat/njPBa392
	 gYAuVkTHakyX1VrqxZMuQqjJb+f6Z8KT9mFp8NemflQLOyWPiP4gOn4LUtlSJb8pncliI
	 YgCGHELbG9H4XsNkxB26mrRd+MGb8TE9nMQuuc1pe3QyOglrS6k5N4jb4hB+1PMFhZk3B
	 oNif9J+vm4/K+mPWi1LNx7duOUehTPDmbjiRQDU1h/YnBbe9Y7MdOXw0GcsMRQSbSiGIy
	 PXqkV41j9FYJ3gf3dSvdln73AKy28gXppFjjRVJ5uNMQ2G7NwWIR181FY14Owl8OlWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UwB+P18o6fFcpcepxT6AbP/eVaeBTlKV81JQY7rp5UA=;
	b=bCkOCClPY6iwaZHxnh9TnaU3gPzRSSaE8sA+Mh2B/egvDMXLDSenzkm7HMEQ4FGsK12D
	 xV87nL1/UhwXLAVQEOCbka4qN2MaT4Z4g9MdGgNTPaPnAhM5+FqX8BIE5ctjoYqdnjkvE
	 fx+0tvSTog6CkPQXtdz8T5pkAGb3dK9YrPCTs6RWUGhGbrDVSJkc3YjGZ28w59pnuFTiV
	 5RyeZPu2Q/FkHtk5kchu9gP27UYD8fEdKw0tj8bbViOLirg0XZQGeH6LimLRbpmD7dUwT
	 3qgh1ulCm5jvQkivzv3Y6O5g7bAJPLj1v3cVTY7jGzDuVa79Sk5pY8YDCnkvMCdo4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5wdP2gZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABJ9Pa+P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E43606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E43606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5wdP2gZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABJ9Pa+P
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5j43189083
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UwB+P18o6fFcpcepxT6AbP
	/eVaeBTlKV81JQY7rp5UA=; b=n5wdP2gZH1upL+NFgXyYQakF+WPpBtlFymqoih
	QwV9QEO9NVV/nrgwP5f0C2WbmuwAa1kfzAQvx73CSaykXQqrIPS7c2EJ+9Yt3fJV
	K48I373RgJGHews9rpnHwXlvt/7LfAqYXTH/WWafeu0H3BNZucch0H5icMT6cXVe
	YxxjPv91xDZmCkbbnCPZ1CLftSt41TGaOHsv2kfr3fbncoLFGD8/ZoshprPPwgNo
	c7bMW0SlplDa3ndFdxn47o72GQhtKs9AhX4cKH87cb7FkSpjdOUW6cji3mpXMSpK
	lRMZGGQZQVc5PJDfNfHJ/MaR4GZcTNNeD2STtD7l5Q33ZcUQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313yf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:27:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so197068585a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593223; x=1798198023; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UwB+P18o6fFcpcepxT6AbP/eVaeBTlKV81JQY7rp5UA=;
        b=ABJ9Pa+P6w/OOfFocfnj7iw4vqBg90ydnms0++w8aOztQHIDgVSTVDPyL4mWWgpTYY
         eU8HmN3r7tmkM5hrBAyhAXZLFywWsXceOZ+lydG8y/XvZv8jMBchoH2I8eOGSOd3KfXs
         eF+5jQx68+Zzd96FSyDaWY2vfXxfHZLpLAT80IU0Lh469TMQ9Jpvx2Nc0mFOQgbyDnF5
         xZn9K+aC1YBtGoPPoIPAvTNyjIZhpG2TZCpFplDp3MGmPYikjddu9R3cdKYSiFdMqdeV
         YMhWT0+wzbLfgFKSDii5Jpoa80Y6nEf4oY8LiqPCKDf+2g+ljnlTiAdiDYSLSQzHEr9q
         yGXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593223; x=1798198023;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UwB+P18o6fFcpcepxT6AbP/eVaeBTlKV81JQY7rp5UA=;
        b=lyDrSXa5Rj0O/8OddbYYNpB94RX7Q2aHqR+7TMPVCNSjtgA/nH+19aXU5AlZ6Bnmi0
         w83eLC4wA9ECHcMufwrhuP+JtalOd4BtJWwDGPBvadTPs3VHPha7upq2VA6hQt/Rh85U
         E2PP1Hzb4iIdHruElx3AulzJuuoDFWyFtJiAfwojzxzQXTOmBkm5BjMrhJS1DIhWiUmJ
         Xdkx1xFfOcuEWAGcvu/FyAn3k+OlangB2iX2dTrQwwdtiRgfXlfL0SI6F7zF2CLiT2Zs
         tA8Qlv3PvnmkYyZE1xE6h5qsfWp6Paz6I58KaIRUcCG7XBKYbzxgxZihRTBKzt/xF+8v
         9ffA==
X-Forwarded-Encrypted: i=1; AL+hErFVaX6BJptAk8v1FUjv7G97BNaUKio1VED1EYOlWUS6Zb1nIOmfULrChM1tHvvw1ydPCyXVzQHg2BKe3ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtbNQvvB/9C3r3v0NUla8lydzaC2Y+sZcxQKJXEsesFa7awAhB
	DIlkXu54wM1GZJAIaT76QLlR3jdi0+XYKhYz0deasbbmiXoaXV4dlU6pQRLYpXofkosFIbWuq6C
	sWBILKqlgnAMkXFpCkixBnyIECL6ovNHDJUXUtCwgnw4SGI2EITlRFm/7wZ70HapnnrY=
X-Gm-Gg: AZFdTZf1nRf7W6PTDdQEO7XqF9P76xHY4xj5NlEdeSLPwDeSKM2WAP+8dtQc2oFD0dZ
	VWnXGin/Ct6SWybW53texN9DysV/fyL4w1Y/c9cVNK/6nV00j4RCTHb4GeiCGMWh1/qoTHLDJMU
	n9NtyZRc1m5dqd5T4kO/UEzOc8uBMVpZmzPSRAqjQJlvP4yqFOSaP9RBEmx1BgvDIwrxLkbag/L
	KR5ExHQDFJhioAfYzCJWPmhHLTgvM5mNOJHlYOIIlNQeFpppDlQS9YAVJiq3zoJpO5aGFuJ9dv6
	tGN+dy+lmVuqgfd5dlUMXlxRa6/hqmbGzIgmu9i8td7Xm+7zGV/7T8M6LWUFVPcftau6Ndh2Cnv
	RV4Luw9OVa0uzCwnEsryGuutZ5QWW8ClvmvIi0QPrN5MzeQ/I762tH4iAU7xVM2UoMBTDuTrfwo
	gRdjUf9PsXoLT2KgWAI937NECAW/mJtBBv+gRKYQUDwMQ7/ceqGIf1h/0Bw7wjs9C0+cq6Rqxy
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr667048685a.50.1797593222360;
        Fri, 18 Dec 2026 03:27:02 -0800 (PST)
X-Received: by 2002:a05:620a:540f:10b0:94c:945c:9a10 with SMTP id af79cd13be357-94f11e05d57mr667046285a.50.1797593221735;
        Fri, 18 Dec 2026 03:27:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 00/11] media: iris: add SC7180 support
Date: Fri, 18 Dec 2026 13:26:41 +0200
Message-Id: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHEYJWsC/yXMQQ5AMBCF4avIrDXpdNGKq4gFNRgLpINIpHfX8
 nbf4v0PCAUmgbp4INDFwtuagGUBfu7WiRQPyWC0sWiwUhxYlHiHlVbOWYeUZxHSYw808v3Vmva
 3nP1C/sgJiPEFG+umPG8AAAA=
X-Change-ID: 20261218-iris-sc7180-77671eeeee61
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7419;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ej+1lZ+gYuMYFomgjuLEUYACzZBx/sBbiWgop1JtY2A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRh7sOXYqKyf99vE3HidotJP0xA/17Go+KQ+5
 Jiu+GYH5xuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYewAKCRCLPIo+Aiko
 1cHGB/9tVbMcvb3h7oGIUmdSWTuaiGY51/+ni1klPwihA2GWnAui81pPj3v6/WgnLUzjawEYCI4
 7fJZmRO7VsOMfyK837xSnq3jCJzrVTx4eJyzZJk9S6e/tO7kZ/d8A4+1vtLeNQp6ozH5CWR8/BZ
 R5gTSk62JQjffjhNZxL44IYisKmx9rDLvcg8Hu12Q0bh+5Qs0qrInczEBIndu7pr8VoPxbSha1p
 2PwEwjwQZKVcDPy4Z1Cb1rt38F9GtZQHv+HNWdcr8/O8G8VArs7O6xO8ufXEd1oUiF4fZkrB9O1
 HnDdjuh+WtRrTfYahx+JAcoVKh7x4kA82YTyi6zzGSPjLVhB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX3pdeDpXtWLtg
 cDucR6oPtI3Zu+6Fmn8P7ktmGupoGkgJONsqH54j0BHh3vvp19+kxx+xnmAd7MfpvMAHDqioRXH
 0AJiZa9ced3hszajhG9xFLNtvxU2dN8=
X-Proofpoint-GUID: 1kLcm855wQmGH4_yoQeaghwTGIhdnXFg
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251887 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=EUspDBNiAAAA:8 a=iDfVRHO4aW93ZTX3HN0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXzMjv+9V8qsiQ
 7lg+eJagnKV056YeH/q42PPMjJXiTlejorIRPq8i6urp/HsJqYAYNJCLkIxugL7k6hkZBOd2xm/
 Dr6nO9w4e3b1eg5TBlud1GUVShVvcakyQyl2N/RZZ3jvDXHk71YicOzo2lREpmDk9yc0IOqA8lq
 RBYhnAq56dGXF7tNQxoZmfN0ler2aCf6JBTVfVtodqchd7dH1nYGprcWIhFvjbCtHOL0WeZWfSC
 JttJUR610PnJXNhOQRXudbbORbe3wc5CVs3Dqm5ZYbHWFQdiO02iMkg4kQgUP41nFDPFWgTs/QZ
 PLGnn80aM7Um9mS68enk7lyuL88X2uidhOF/Ivhme+LTD6CfzMtkVnFB7YhWyrMnXa6V0x20Cqp
 nbxF9hT+BpBi+Ljfs1fnS7VEPiuXB9s+Hs5K3p5PGGz+kLTfnMHaKaj95WsiZFwTr/Nl0Zdm44V
 UFjS5ylVxh3LXAx4lZw==
X-Proofpoint-ORIG-GUID: 1kLcm855wQmGH4_yoQeaghwTGIhdnXFg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

The SC7180 (and QCS615, which uses it as a fallback) video core is an
AR50, so far handled by the venus driver. Add it to iris: VPU ops for
the AR50 register layout, platform data for the HFI 4xx firmware
(qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
which the trogdor Chromebooks need. Venus stops probing these devices
when iris is enabled.

Patches 3 to 5 fix HFI 4xx handling found while bringing up the AR50
code on SDM845: the minimum buffer count after a sequence change, the
video core of encoder sessions and the encoder's SCRATCH buffer. Patch 6
enables the sufficient sequence change event with the firmware versions
that support it (VIDEO.VE.5.4-00051 and later), as venus does.

SDM845 has the same AR50 core, but it has two video cores, like
Glymur. It will be enabled on top of the Glymur series, which adds
multi-core support to iris.

To allow testing on SDM845, the last three patches, marked DNM, add it
on top of ports of the per-block clock and power domain patch and of
the core selection patch from the Glymur series. They are not meant to
be merged at this moment, unless Vishnu and maintainers agree for those
to be landed ahead of landing the Iris on Glymur support.

The decoder offers H.264, HEVC and VP9. Venus also decodes VP8 on
SC7180; iris does not support it yet.

I have no SC7180 board, so on SC7180 the series was tested only in the
media CI, on sc7180-trogdor-kingoftown in Collabora's LAVA lab: jobs
iris:ar50-sc7180 (GStreamer) and iris:ar50-sc7180-ffmpeg (FFmpeg) of
https://gitlab.freedesktop.org/lumag/media-kernel/-/pipelines/1825141.
That tree was based on v7.4-rc3 and did not have the iris Gen1 fixes;
patch 8 has since been rebased onto the PAS ID change, with no
functional change. Only the decoder is tested there.

Fluster results, one run of each job (FFmpeg passes include vectors
that passed on retry):

                H.264       HEVC        VP9
  GStreamer     78 / 135    131 / 147   199 / 305
  FFmpeg        76 / 135    126 / 147   157 / 305

For comparison, venus on the same board passes 77 and 80 H.264, 133
and 92 HEVC, and 175 and 130 VP9 vectors.

Known issues, from the same runs:
- The 52 interlaced H.264 vectors and the 3 FMO ones crash the
  firmware under GStreamer and fail under FFmpeg.
- HEVC Main10 vectors fail or crash the firmware, as do PICSIZE_A..D
  and WPP_D_ericsson_MAIN_2.
- VP9: the resize-fp-tiles and resize_inter vectors fail or time out,
  and the 4:4:4 profile 1 vectors crash. Under FFmpeg 64 of the 71
  vp90-2-02-size vectors crash too.
- Under FFmpeg, starting some H.264 and HEVC streams hits a WARNING in
  vb2_start_streaming().

On SDM845 (RB3, with the DNM patches) the series was tested with both
the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
(VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
on both the decoder and the encoder with either firmware:

  Total for iris_driver device /dev/video0: 48, Succeeded: 48, Failed: 0, Warnings: 0
  Total for iris_driver device /dev/video1: 48, Succeeded: 48, Failed: 0, Warnings: 0

Fluster results, one run without retries:

                           H.264       HEVC        VP9
  GStreamer, venus-5.2     78 / 135    131 / 147   113 / 305
  GStreamer, venus-5.4     78 / 135    131 / 147   198 / 305
  FFmpeg, venus-5.2        59 / 135    124 / 147   157 / 305
  FFmpeg, venus-5.4        46 / 135    121 / 147   157 / 305

The FFmpeg H.264 vectors that differ between the two firmware versions
pass and fail both ways, so the gap looks like run-to-run variation
rather than a firmware difference. Concurrent decoding sessions are
spread between both video cores, and decode the same as a single one.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (9):
      media: iris: let the VPU ops override firmware boot and interrupt handling
      media: iris: add VPU ops for the AR50 cores
      media: iris: use the HFI 4xx minimum buffer count after a sequence change
      media: iris: select the video core for HFI Gen1 encoder sessions
      media: iris: refresh firmware buffer requirements before allocating buffers
      media: iris: enable the sufficient sequence change event on HFI 4xx
      media: iris: add SC7180 support
      media: iris: boot the firmware without TrustZone
      DNM: media: iris: add SDM845 support

Vishnu Reddy (2):
      DNM: media: iris: Replace enum-indexed clock and power domain tables with per-block structures
      DNM: media: iris: Add support to select core for dual core platforms

 drivers/media/platform/qcom/iris/Makefile          |   2 +
 drivers/media/platform/qcom/iris/iris_buffer.c     |   4 +
 drivers/media/platform/qcom/iris/iris_common.c     |  10 +
 drivers/media/platform/qcom/iris/iris_common.h     |   1 +
 drivers/media/platform/qcom/iris/iris_core.h       |  36 ++-
 drivers/media/platform/qcom/iris/iris_firmware.c   | 153 ++++++++-
 drivers/media/platform/qcom/iris/iris_firmware.h   |   2 +
 drivers/media/platform/qcom/iris/iris_hfi_common.h |   2 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   |  55 ++++
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  27 +-
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |   1 +
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  12 +-
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  19 ++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |   1 +
 drivers/media/platform/qcom/iris/iris_instance.h   |   2 +
 .../platform/qcom/iris/iris_platform_common.h      |  45 +--
 .../platform/qcom/iris/iris_platform_sc7280.h      |  28 +-
 .../platform/qcom/iris/iris_platform_sm8250.h      |  26 +-
 .../platform/qcom/iris/iris_platform_sm8550.h      |  26 +-
 .../platform/qcom/iris/iris_platform_sm8750.h      |  29 +-
 .../media/platform/qcom/iris/iris_platform_vpu2.c  |  20 +-
 .../media/platform/qcom/iris/iris_platform_vpu3x.c |  32 +-
 .../platform/qcom/iris/iris_platform_vpu_ar50.c    | 185 +++++++++++
 .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |  37 ++-
 .../platform/qcom/iris/iris_platform_x1p42100.h    |  27 +-
 drivers/media/platform/qcom/iris/iris_power.c      |  20 +-
 drivers/media/platform/qcom/iris/iris_probe.c      | 155 ++++++++-
 drivers/media/platform/qcom/iris/iris_resources.c  |  73 ++---
 drivers/media/platform/qcom/iris/iris_resources.h  |   8 +-
 drivers/media/platform/qcom/iris/iris_utils.c      |  58 ++--
 drivers/media/platform/qcom/iris/iris_utils.h      |   3 +-
 drivers/media/platform/qcom/iris/iris_vb2.c        |  10 +-
 drivers/media/platform/qcom/iris/iris_vidc.c       |   6 +-
 drivers/media/platform/qcom/iris/iris_vpu3x.c      |  37 +--
 drivers/media/platform/qcom/iris/iris_vpu4x.c      | 137 ++------
 drivers/media/platform/qcom/iris/iris_vpu_ar50.c   | 360 +++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vpu_ar50lt.c |  70 +---
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 119 ++-----
 drivers/media/platform/qcom/iris/iris_vpu_common.h |   9 +
 drivers/media/platform/qcom/venus/core.c           |   8 +-
 40 files changed, 1345 insertions(+), 510 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-iris-sc7180-77671eeeee61

Best regards,
--  
With best wishes
Dmitry

