Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602738;
	b=DLbIfrlA8mh+kQEdxS455TOW/uerH3TdMypnHlvoG472ulMjZkarc3q1SJdYbzi7PIRg
	 K7OP5s2q+jy5bEXNaKlT4b87lR4I8Gi9JeCl0+FjKE2m2LgEhp7ydsUZudWJbDwFUEzF5
	 LEeNHH2QNCWZg/P9EOuQQrYaC1a9k2M15rmzlZh318UbV8JNtAZAOx5A4KeY3qEcwq3HV
	 vi2FnJAPc5jln6V8GTm38XTLsVupTNO4yrI6kJwiUOLPhtcTDX58s0+OzLlbOsg7Z6buB
	 kvy5ihSZvRH9L4MPvHNrWuWiKnz9g3AYpZqhEJieftMVkM3jHb61um1O9UqpEx4jPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hapo3ZhgJlWeK6FrpK7P9jzpp2NZWVdedlsSC5bNovo=;
	b=wd2qVqtsTYbrpb5UZN7hk0cq55E8ZEvC1kqoIOV4Ua6bTgZ7rcrehgR5wWcW4Egh8fZw
	 3jHDxMg4zKdxGrDmtVRR65AB/tQ4hJTysQD/eZRSy5IM7B0xBxFtZOL18rdlej4I6oHs3
	 CemCpc5oCGUtWk/wE5iP9vFcW1MTwAmBzYZ6UVY7cEALyHcD9QDEQCOxIhoMkynX52oWF
	 mgAj8ew37NAqsfMUfStnRxJjfoSRJSVZaexR6QxoOUJg+RTTpT/EyteJCMEF0cyPBfQTK
	 T7myg7Wm95SREbHxGm+7UzA/qCuSUdt7l29RIuAZ4e7Fx5BAvFsRdKZYwzpWHPOpwfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eryIW8tN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8c7Jfhf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97192606A6A6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97192606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eryIW8tN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8c7Jfhf
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx6XH3972076
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hapo3ZhgJlWeK6FrpK7P9jzpp2NZWVdedlsSC5bNovo=; b=eryIW8tN4IL/BbKv
	cyuHh0xl3v+TtT7W3dqxdXhva3Y6EHD2I4740Io2vqLTuAcLe0h4pUDSfBEHmEHl
	xKQvuhJ3lUkts1W8y5wt/Cqzm4N+oIw4d9QHVxep255lQ+D/6M3jGtQlv2tPelz2
	utL1w6mPYHDIeux7LB6dNdBHHkYrdX46WSqa3tqHvrDnw185KvVXBeTVcN1onaoo
	q1M4Ykjf6pqnY9LcKzd2QwRLKQGCnpA03wcczYBl1RjrFBQxAIPSKFzuwkRjgyp3
	RimAngDGra+QuC58uvaE8XYcSqBwa527HgXR+x/hoydrLVLZob5B4svFHrECS6Fk
	IGOJIw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang7sw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:35 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso637320137.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602735; x=1798207535; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hapo3ZhgJlWeK6FrpK7P9jzpp2NZWVdedlsSC5bNovo=;
        b=J8c7JfhfPf22U0n2GAxhaMsh3Mg+nehesBrnlEAKKUnxB4Vm84/PpbhE+vYLNZjr5w
         meUusVH29EkUhSxKrLpfmLWiPOCYZM51JsVavJScg5uV+vtgRTZ4YEyq6Lb1oeK8iqJl
         EHvConNE2SX9VpeRtZ1Zk4UE4IVHOVOwviWkpzC33LGMTA4JQDohjNcANlv/lc5WnXNZ
         znApblaePLsXdNPb3po3TiIL0ONk9dWSJD4S5mSo1eVGzEGogupm8qxDDpwo/bxNbEX9
         xEyI8EuphxEuFowRexamwr7/tRbd7pUYhE4aenHcWMeDg7G2WveTF/n36G7WPMCgW8oX
         U7Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602735; x=1798207535;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hapo3ZhgJlWeK6FrpK7P9jzpp2NZWVdedlsSC5bNovo=;
        b=pKHmr6PJ+TbQ2Wl/vQ11Ym1PG2pGWwoy2HWNhPzOMVz+iIxvsYXjnx2MAQGyi8UKsC
         1fPC5nJGh7uEiYo+EvOA1F7STEtt7AIXvWR1o9bYTaBAlzMqNQgp6wWxUmNId42cv+o/
         /CK2go5zun+yhRmTPpsvEdmLhD+UaBh5KlBbYnDBcx1slt6Fz/tWu/4b6f7f5mB1lUpQ
         4y5m+7vFt2IkgxHiAZSTegAX2qPfD2ih9y7y4Wr9F3UU4g02DMVBCyb/6jZm0tSVOnMN
         FpYONRf+ez+8jWxoc53+f+IoBy8jCT604wMXK3eIInPZPfb5y9uSRwNbdjJcqQA8e/r4
         9wvQ==
X-Forwarded-Encrypted: i=1; AL+hErGcxCkem2S/GxrOo0tM3ZnQa4NoGZnXEVNoF/EskaDsExncfI9JodVe1BvoL31IWC0xKCMOKJbztxBzfqg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFndsxlGXvr2a1SD3cFLQylNF2smcbpSYWdWP5/ijYdRvqAX9hl
	m6PEbXlcNx5fiSl33pUHe1Sh+mZM2E59sv9OGEjZnj/Vev/nHyW8drJID11rXpIZ7bYAZnk59zh
	Y7qQrpaHII8r+9tUecJspeRcz2Kfk7GxXg7wXBrdzxzDLbrXiaPeambghri48lBUQZPc=
X-Gm-Gg: AZFdTZccTyHynSnWaqN2Qw9QwVIU1xMvxl4BN/vFDvRhP8rdJdUb6y8khXUL9hh+5XW
	xK3pYpBEt2okRZe8bx9vASN3uDyKJqZ41BXK7L/RzQ5mJHT+HPvavlJS/4FVQTKcSUCpfdS4ymc
	KfpkuTeT0tgMMeafV8lfITGarzpIYFuGWtMHkNQXP9oQwGggJj6gdXgwU1xtOAnPcpvB28yXkML
	flNIR9M2qPo3Y15T9mA827pnuS7PBLWJ5GamrHLQnKCrJNYHcZCFjF8S95StzS/7YDn661SgUG4
	41MPv4qEwQiDSRmwIBVsfK7LjneLq7d+xco/kXIVaV6AQWVgxXFVkJ03zM4Tpz+uVTPeDvv89Ve
	8hCsxy02e0GTopQgAE1a3RavJTiFJ2wR0hCuQ0IGd5LcXZGyXio2/aMZrelMkYP6I4EuZMCNYJt
	K7tDTeSx3eoD01dROiaESKAVf7hLQFPabSY/7iOMbYwMuwY82aHlAi/UPGzZO5omko+PmY4hcv
X-Received: by 2002:a05:6102:6890:b0:7db:b519:83d4 with SMTP id ada2fe7eead31-7dd5fd51d63mr2310530137.44.1797602733646;
        Fri, 18 Dec 2026 06:05:33 -0800 (PST)
X-Received: by 2002:a05:6102:6890:b0:7db:b519:83d4 with SMTP id ada2fe7eead31-7dd5fd51d63mr2310440137.44.1797602732686;
        Fri, 18 Dec 2026 06:05:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:54 +0200
Subject: [PATCH 7/8] media: ci: test venus on db410c and db820c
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
Message-Id: <20261218-media-ci-base-v1-7-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=47831;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=J35OGJSA+NsOwKimlDCC+1VaWz+Xb4YI55+Wwg1tH08=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2YdJ/XcvnV5DvDBLv3+FFCprCe5MoJByz3H
 1sm3x12bg+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9mAAKCRCLPIo+Aiko
 1Y3LCACnIZx2v4CoG0Kqy5WIidZ8pm09NOEwvWYeFoKsK2sHbqByHjzVg3CqdBLIE7uGFghRfPb
 KTSp+HH3PwC+kb/TJIY9UctZOidgdGvhWAHk9LA66qEsOvoDKsWQUlkmhKPR6OGEA6H7Y4tbNCg
 yYUJBAlx1QWillOdr3JSRMoQ+wsVYyKdeZG5lupiDW8ElYB6jz4J9IVyosVGwoj1W0/jqhdaMbn
 9D4vb0NCc2A2uxoJeeTIR4tQ1OJxoS1AY+XYFhuZecOGeDFnuOdUbgpNe+S7rM6mlxS+I2mFy9F
 DO1sSmsOlsCtskdWMvKJpwNAUc6fkGTzfR29PZj+MoujnP66
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b253daf cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=Q_u1x0ReAAAA:8
 a=EUspDBNiAAAA:8 a=P4KjmdxSlsUtcW3bxpYA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=XNJhX_fGXC-CSv008sx5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX0j6Le3Hcwm4x
 rhjDJOkux6jVbulzYcLwDKmZLjn0nV831YqBxkdWnxr7Ty2jZcVTePPYOTWjcpMabsR+dH3WG1A
 UmQKvxeSeK3YCjietjHo8jolfZFljmlF8cpjxerLq3mWOg9QDYYE3SIiX5kfLmMMQyUNPVrR438
 3UzJCEKkTpesdF/ZsvVfWDlafSWYdzPlYnMEFJomDbylqPEIBy4RED0ggqsNSyyAUetybBLq0E8
 bxHCx+9XiRmx+pi5V1K/xY5s1a2jB3mcXrK+E+FOPL66nPai+Yk3tRzDJ1qzQNorrStOnnY8WIy
 ca7rH6MHkMb0L0I2Ih1HYF3qA4MsfRJ8T/FuvIiUQw8ykX1tmJQKjs78OHuVOd6XR/jDptrw+/N
 2zi0YoTo23aBNzeo5+6JVHF6WuTDr4Or+LBcLV8ova7ObtG3z148H9PvpMy6s8h5n8Emg9MmcOu
 1XGmwuJblpsMSfvDzTw==
X-Proofpoint-ORIG-GUID: YEPOtjRf95agGLVDU6mZsR_UwgehsmZo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX0AYG1cA/8/If
 ugJgPP6n0sd+Fb4U8pWaYDRXCduY1FkbmlF+z3J59f+w41ceDRYSrHJvXwyvQ81wp84fY7xLIGX
 F5NrsdhHJ71PtDFig3IeeVL0WDVutdQ=
X-Proofpoint-GUID: YEPOtjRf95agGLVDU6mZsR_UwgehsmZo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

Nothing tests the venus driver. Collabora's LAVA lab has the
DragonBoard 410c (msm8916, venus firmware 1.8) and 820c (msm8996, venus
firmware 4.2), already used by drm/ci, so run fluster on them: H.264,
VP8 and MPEG-2 on both, plus HEVC and VP9 on the 820c. Venus also
decodes MPEG-4 and H.263, but fluster has no V4L2 decoders for those.

Venus is built in next to iris: it leaves the SoCs iris handles alone
when iris is enabled.

The DB820c in the lab has an APQ8096SG. With the APQ8096 device tree none
of the CPU OPPs match its speed bin, so cpufreq does not probe and the
CPUs stay at the bootloader's rate; boot the apq8096sg one instead. It
decodes five codecs and needs about an hour per backend.

Neither FFmpeg job can fail the pipeline: on the 820c too many results
change from run to run, and on the 410c the firmware crashes on a
different vector in nearly every run.

The expectations and skips come from runs on local boards, one decoder
session at a time as in CI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm64.config                      |  11 +
 drivers/media/ci/build.sh                          |   2 +
 drivers/media/ci/gitlab-ci.yml                     |   1 +
 drivers/media/ci/hooks/qcom-venus.sh               |   7 +
 drivers/media/ci/suites/fluster-msm8916.toml       |  13 +
 drivers/media/ci/suites/fluster-msm8996.toml       |  17 +
 drivers/media/ci/test.yml                          |  53 +++
 .../ci/xfails/qcom-venus-v1.8-msm8916-fails.txt    | 259 +++++++++++++++
 .../ci/xfails/qcom-venus-v1.8-msm8916-flakes.txt   |  31 ++
 .../ci/xfails/qcom-venus-v1.8-msm8916-skips.txt    |  21 ++
 .../ci/xfails/qcom-venus-v4.2-msm8996-fails.txt    | 365 +++++++++++++++++++++
 .../ci/xfails/qcom-venus-v4.2-msm8996-flakes.txt   |  98 ++++++
 .../ci/xfails/qcom-venus-v4.2-msm8996-skips.txt    |  21 ++
 13 files changed, 899 insertions(+)

diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
index 0f7074034bfa..82991d05ac5e 100644
--- a/drivers/media/ci/arm64.config
+++ b/drivers/media/ci/arm64.config
@@ -5,6 +5,7 @@ CONFIG_MEDIA_SUPPORT=y
 CONFIG_VIDEO_DEV=y
 CONFIG_V4L2_MEM2MEM_DEV=y
 CONFIG_VIDEO_QCOM_IRIS=y
+CONFIG_VIDEO_QCOM_VENUS=y
 
 CONFIG_FW_LOADER_COMPRESS=y
 CONFIG_FW_LOADER_COMPRESS_XZ=y
@@ -48,6 +49,16 @@ CONFIG_USB_NET_SMSC95XX=y
 CONFIG_USB_NET_CDCETHER=y
 CONFIG_USB_NET_CDC_NCM=y
 
+# apq8016-sbc (db410c)
+CONFIG_INTERCONNECT_QCOM_MSM8916=y
+CONFIG_PHY_QCOM_USB_HS=y
+
+# apq8096-db820c
+CONFIG_MSM_MMCC_8996=y
+CONFIG_PHY_QCOM_QMP_PCIE=y
+CONFIG_PHY_QCOM_QMP_PCIE_8996=y
+CONFIG_ATL1C=y
+
 # sm8650-hdk
 CONFIG_SM_VIDEOCC_8550=y
 CONFIG_USB_CDC_COMPOSITE=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index 46bfd6bf7662..b852fd8fc9e9 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -21,6 +21,8 @@ arm64)
     DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/qrb2210-rb1.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/qcom/sm8650-hdk.dtb"
+    DEVICE_TREES+=" arch/arm64/boot/dts/qcom/apq8016-sbc-usb-host.dtb"
+    DEVICE_TREES+=" arch/arm64/boot/dts/qcom/apq8096sg-db820c.dtb"
     ;;
 arm)
     GCC_ARCH="arm-linux-gnueabihf"
diff --git a/drivers/media/ci/gitlab-ci.yml b/drivers/media/ci/gitlab-ci.yml
index 9fd84071e08f..4ca88e892133 100644
--- a/drivers/media/ci/gitlab-ci.yml
+++ b/drivers/media/ci/gitlab-ci.yml
@@ -130,6 +130,7 @@ stages:
   - build-only
   - code-validation
   - iris
+  - venus
   - hantro
   - rkvdec
 
diff --git a/drivers/media/ci/hooks/qcom-venus.sh b/drivers/media/ci/hooks/qcom-venus.sh
new file mode 100644
index 000000000000..bd72d3b42514
--- /dev/null
+++ b/drivers/media/ci/hooks/qcom-venus.sh
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# venus (Qualcomm video core) hooks for fluster_runner.sh, see
+# Documentation/driver-api/media/automated-testing.rst.
+
+FW_CRASH_REGEX="qcom-venus .*: (SFR message from FW|[Ss]ystem error has occurred)"
diff --git a/drivers/media/ci/suites/fluster-msm8916.toml b/drivers/media/ci/suites/fluster-msm8916.toml
new file mode 100644
index 000000000000..fb53eda5fc22
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-msm8916.toml
@@ -0,0 +1,13 @@
+# deqp-runner fluster suite for venus on msm8916.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-VP8-V4L2",
+    "GStreamer-MPEG2_VIDEO-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-VP8-v4l2m2m",
+    "FFmpeg-MPEG2_VIDEO-v4l2m2m",
+]
diff --git a/drivers/media/ci/suites/fluster-msm8996.toml b/drivers/media/ci/suites/fluster-msm8996.toml
new file mode 100644
index 000000000000..0de9dce8bf92
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-msm8996.toml
@@ -0,0 +1,17 @@
+# deqp-runner fluster suite for venus on msm8996.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "GStreamer-VP8-V4L2",
+    "GStreamer-VP9-V4L2",
+    "GStreamer-MPEG2_VIDEO-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "FFmpeg-VP8-v4l2m2m",
+    "FFmpeg-VP9-v4l2m2m",
+    "FFmpeg-MPEG2_VIDEO-v4l2m2m",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index 4d7cc06b6723..678e9bee5add 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -140,6 +140,59 @@ iris:ar50lt-gen2-qcm2290-ffmpeg:
     - iris:ar50lt-gen2-qcm2290
     - .ffmpeg
 
+# venus jobs are named after the firmware version (qcom/venus-<version>),
+# not the version of the video core.
+# Status: https://lava.collabora.dev/scheduler/device_type/dragonboard-410c
+.venus:
+  extends:
+    - .lava-fluster:arm64
+  stage: venus
+  variables:
+    BOOT_METHOD: fastboot
+    DRIVER_NAME: qcom-venus
+    FLUSTER_BACKEND: GStreamer
+    FDO_CI_CONCURRENT: 1
+    KERNEL_IMAGE_NAME: "Image.gz"
+    KERNEL_IMAGE_TYPE: ""
+    LAVA_FIRMWARE: qcom
+
+venus:v1.8-msm8916:
+  extends:
+    - .venus
+  variables:
+    DEVICE_TYPE: dragonboard-410c
+    DTB: apq8016-sbc-usb-host
+    GPU_VERSION: v1.8-msm8916
+    FLUSTER_SUITE: msm8916
+    RUNNER_TAG: mesa-ci-x86-64-lava-dragonboard-410c
+
+venus:v1.8-msm8916-ffmpeg:
+  extends:
+    - venus:v1.8-msm8916
+    - .ffmpeg
+  # The firmware crashes on a different vector in nearly every run.
+  allow_failure: true
+
+# Status: https://lava.collabora.dev/scheduler/device_type/dragonboard-820c
+venus:v4.2-msm8996:
+  extends:
+    - .venus
+  # db820c takes about 1h per backend.
+  timeout: "1h30m"
+  variables:
+    DEVICE_TYPE: dragonboard-820c
+    DTB: apq8096sg-db820c
+    GPU_VERSION: v4.2-msm8996
+    FLUSTER_SUITE: msm8996
+    RUNNER_TAG: mesa-ci-x86-64-lava-dragonboard-820c
+
+venus:v4.2-msm8996-ffmpeg:
+  extends:
+    - venus:v4.2-msm8996
+    - .ffmpeg
+  # Too many results change from run to run.
+  allow_failure: true
+
 iris:vpu33-p4-sm8650:
   extends:
     - .use-debian/arm64_test-video
diff --git a/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-fails.txt b/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-fails.txt
new file mode 100644
index 000000000000..154aa118a6ae
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-fails.txt
@@ -0,0 +1,259 @@
+FFmpeg-H.264-v4l2m2m@AUD_MW_E,Fail
+FFmpeg-H.264-v4l2m2m@BA1_FT_C,Fail
+FFmpeg-H.264-v4l2m2m@BA1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@BA2_Sony_F,Fail
+FFmpeg-H.264-v4l2m2m@BA3_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@BAMQ1_JVC_C,Fail
+FFmpeg-H.264-v4l2m2m@BAMQ2_JVC_C,Fail
+FFmpeg-H.264-v4l2m2m@BANM_MW_D,Fail
+FFmpeg-H.264-v4l2m2m@BASQP1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@BA_MW_D,Fail
+FFmpeg-H.264-v4l2m2m@CABA1_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CABA1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CABA2_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CABA2_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@CABA3_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CABA3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CABA3_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@CABACI3_Sony_B,Fail
+FFmpeg-H.264-v4l2m2m@CABAST3_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@CABASTBR3_Sony_B,Fail
+FFmpeg-H.264-v4l2m2m@CABREF3_Sand_D,Fail
+FFmpeg-H.264-v4l2m2m@CACQP3_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CAFI1_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CAMA1_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CAMA3_Sand_E,Fail
+FFmpeg-H.264-v4l2m2m@CAMACI3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CAMANL1_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CAMANL2_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CAMANL3_Sand_E,Fail
+FFmpeg-H.264-v4l2m2m@CAMASL3_Sony_B,Fail
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L30,Fail
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L31,Fail
+FFmpeg-H.264-v4l2m2m@CANL1_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CANL1_TOSHIBA_G,Fail
+FFmpeg-H.264-v4l2m2m@CANL2_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CANL2_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@CANL3_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CANL3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CANL4_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@CANLMA2_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CANLMA3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CAPAMA3_Sand_F,Fail
+FFmpeg-H.264-v4l2m2m@CAPCM1_Sand_E,Fail
+FFmpeg-H.264-v4l2m2m@CAPM3_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CAQP1_Sony_B,Fail
+FFmpeg-H.264-v4l2m2m@CAWP1_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@CAWP5_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@CI1_FT_B,Fail
+FFmpeg-H.264-v4l2m2m@CI_MW_D,Fail
+FFmpeg-H.264-v4l2m2m@CVBS3_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI1_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CVFI2_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFI2_Sony_H,Fail
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G,Fail
+FFmpeg-H.264-v4l2m2m@CVMAQP3_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FLD_L30_B,Fail
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FRM_L31_B,Fail
+FFmpeg-H.264-v4l2m2m@CVNLFI1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVNLFI2_Sony_H,Fail
+FFmpeg-H.264-v4l2m2m@CVPA1_TOSHIBA_B,Fail
+FFmpeg-H.264-v4l2m2m@CVPCMNL2_SVA_C,Fail
+FFmpeg-H.264-v4l2m2m@CVSE2_Sony_B,Fail
+FFmpeg-H.264-v4l2m2m@CVSE3_Sony_H,Fail
+FFmpeg-H.264-v4l2m2m@CVSEFDFT3_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@CVWP1_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@CVWP2_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@CVWP3_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@CVWP5_TOSHIBA_E,Fail
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Fail
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@FM1_FT_E,Fail
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@HCBP1_HHI_A,Fail
+FFmpeg-H.264-v4l2m2m@HCBP2_HHI_A,Fail
+FFmpeg-H.264-v4l2m2m@HCMP1_HHI_A,Fail
+FFmpeg-H.264-v4l2m2m@LS_SVA_D,Fail
+FFmpeg-H.264-v4l2m2m@MIDR_MW_D,Fail
+FFmpeg-H.264-v4l2m2m@MPS_MW_A,Fail
+FFmpeg-H.264-v4l2m2m@MR1_BT_A,Fail
+FFmpeg-H.264-v4l2m2m@MR1_MW_A,Fail
+FFmpeg-H.264-v4l2m2m@MR2_MW_A,Fail
+FFmpeg-H.264-v4l2m2m@MR2_TANDBERG_E,Fail
+FFmpeg-H.264-v4l2m2m@MR3_TANDBERG_B,Fail
+FFmpeg-H.264-v4l2m2m@MR7_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@MR8_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@MR9_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@MV1_BRCM_D,Fail
+FFmpeg-H.264-v4l2m2m@NL1_Sony_D,Fail
+FFmpeg-H.264-v4l2m2m@NL2_Sony_H,Fail
+FFmpeg-H.264-v4l2m2m@NL3_SVA_E,Fail
+FFmpeg-H.264-v4l2m2m@NLMQ1_JVC_C,Fail
+FFmpeg-H.264-v4l2m2m@NLMQ2_JVC_C,Fail
+FFmpeg-H.264-v4l2m2m@NRF_MW_E,Fail
+FFmpeg-H.264-v4l2m2m@SL1_SVA_B,Fail
+FFmpeg-H.264-v4l2m2m@SP1_BT_A,Fail
+FFmpeg-H.264-v4l2m2m@SVA_BA1_B,Fail
+FFmpeg-H.264-v4l2m2m@SVA_BA2_D,Fail
+FFmpeg-H.264-v4l2m2m@SVA_Base_B,Fail
+FFmpeg-H.264-v4l2m2m@SVA_CL1_E,Fail
+FFmpeg-H.264-v4l2m2m@SVA_FM1_E,Fail
+FFmpeg-H.264-v4l2m2m@SVA_NL1_B,Fail
+FFmpeg-H.264-v4l2m2m@SVA_NL2_E,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_1_B,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_2_B,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_3_B,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_1r2,Fail
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_2r,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_fld0_full,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_frm0_full,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_mbaff0_full,Fail
+FFmpeg-H.264-v4l2m2m@cabac_mot_picaff0_full,Fail
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Fail
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Fail
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b,Fail
+FFmpeg-H.264-v4l2m2m@cavlc_mot_frm0_full_B,Fail
+FFmpeg-H.264-v4l2m2m@cavlc_mot_mbaff0_full_B,Fail
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@MEI,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@bits_conf_lep_11,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@conf2,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi6_bit_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi7_bit_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@hhi_burst_short,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mcp10ccett,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia6_dual,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia6_dual_60,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia7_dual,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct1,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct3,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-14.short,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-6,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-8,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-9,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@teracom_vlc4,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@toshiba_DPall-0,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@video,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-003,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-004,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-005,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-006,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-010,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-011,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-012,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-013,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-014,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-015,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-016,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-017,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-018,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1400,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1416,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1417,Fail
+FFmpeg-VP8-v4l2m2m@vp80-02-inter-1402,Fail
+FFmpeg-VP8-v4l2m2m@vp80-02-inter-1412,Fail
+FFmpeg-VP8-v4l2m2m@vp80-02-inter-1418,Fail
+FFmpeg-VP8-v4l2m2m@vp80-02-inter-1424,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-01,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-02,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-03,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-04,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1401,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1403,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1407,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1408,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1409,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1410,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1413,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1414,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1415,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1425,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1426,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1427,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1432,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1435,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1436,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1437,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1441,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1442,Fail
+FFmpeg-VP8-v4l2m2m@vp80-04-partitions-1404,Fail
+FFmpeg-VP8-v4l2m2m@vp80-04-partitions-1405,Fail
+FFmpeg-VP8-v4l2m2m@vp80-04-partitions-1406,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1428,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1429,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1430,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1431,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1433,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1434,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1438,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1439,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1440,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1443,Fail
+GStreamer-H.264-V4L2@BA3_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFC1_Sony_C,Fail
+GStreamer-H.264-V4L2@FM1_BT_B,Timeout
+GStreamer-H.264-V4L2@FM1_FT_E,Fail
+GStreamer-H.264-V4L2@FM2_SVA_C,Timeout
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Crash
+GStreamer-H.264-V4L2@sp2_bt_b,Crash
+GStreamer-MPEG2_VIDEO-V4L2@MEI,Crash
+GStreamer-MPEG2_VIDEO-V4L2@MEI.stream16,Crash
+GStreamer-MPEG2_VIDEO-V4L2@TI_c1_2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@Tek-5-long_conf4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@Tek-5.2_conf4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@att,Crash
+GStreamer-MPEG2_VIDEO-V4L2@bits_conf_lep_11,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ccm1,Crash
+GStreamer-MPEG2_VIDEO-V4L2@conf2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi6_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi7_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi_9_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@hhi_burst_long,Crash
+GStreamer-MPEG2_VIDEO-V4L2@hhi_burst_short,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ibm-bw,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mcp10ccett,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mei_2stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mei_2stream.60f,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia6_dual,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia6_dual_60,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia7_dual,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ntr_skipped_v3,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct1,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct3,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-10,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-14,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-14.short,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-15,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-16,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-17,Timeout
+GStreamer-MPEG2_VIDEO-V4L2@tcela-18,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-19,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-6,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-7,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-8,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-9,Crash
+GStreamer-MPEG2_VIDEO-V4L2@teracom_vlc4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@test,Crash
+GStreamer-MPEG2_VIDEO-V4L2@toshiba_DPall-0,Crash
+GStreamer-MPEG2_VIDEO-V4L2@video,Crash
+GStreamer-VP8-V4L2@vp80-01-intra-1416,Timeout
+GStreamer-VP8-V4L2@vp80-01-intra-1417,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-01,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-02,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-03,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-04,Timeout
diff --git a/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-flakes.txt b/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-flakes.txt
new file mode 100644
index 000000000000..c773ada1fb3d
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-flakes.txt
@@ -0,0 +1,31 @@
+# Known-flaky tests on qcom-venus-v1.8-msm8916. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.264-v4l2m2m@CANL1_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CAPCMNL1_Sand_E$
+^FFmpeg-H\.264-v4l2m2m@CVCANLMA2_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CVMAPAQP3_Sony_E$
+^FFmpeg-H\.264-v4l2m2m@CVPCMNL1_SVA_C$
+^FFmpeg-H\.264-v4l2m2m@MR4_TANDBERG_C$
+^FFmpeg-H\.264-v4l2m2m@MR6_BT_B$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_fld0_full_B$
+^FFmpeg-H\.264-v4l2m2m@cavlc_mot_picaff0_full_B$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@MEI\.stream16$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@TI_c1_2$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@Tek-5\.2_conf4$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@ccm1$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@mei_2stream$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@ntr_skipped_v3$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct4$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-16$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-17$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-19$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-7$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@test$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-001$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-002$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-007$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-008$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-009$
+^FFmpeg-VP8-v4l2m2m@vp80-01-intra-1411$
diff --git a/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-skips.txt b/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-skips.txt
new file mode 100644
index 000000000000..5f438b3c61b7
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v1.8-msm8916-skips.txt
@@ -0,0 +1,21 @@
+# Tests skipped on venus / v1.8-msm8916. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only for vectors that break other tests (firmware crash, IOMMU fault, ...).
+# A vector that just fails on its own belongs in -fails.txt instead.
+
+# Firmware crash (vbuffer.c:1200) when run on its own.
+FFmpeg-H.264-v4l2m2m@MR5_TANDBERG_C
+FFmpeg-MPEG2_VIDEO-v4l2m2m@att
+
+# Firmware crash in nearly every CI run; the next vectors can then fail.
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@Tek-5-long_conf4$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@mei_2stream\.60f$
+
+# Firmware crash (decoders/common) in 2 of 5 runs on its own; the next vector
+# can then fail.
+GStreamer-VP8-V4L2@vp80-03-segmentation-1436
+
+# IOMMU fault and firmware crash (AhbVbifErrorIRQ) whenever it runs after the
+# GStreamer H.264 suite; on its own it passes.
+GStreamer-VP8-V4L2@vp80-03-segmentation-1425
diff --git a/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-fails.txt b/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-fails.txt
new file mode 100644
index 000000000000..a3859082734b
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-fails.txt
@@ -0,0 +1,365 @@
+# Expected failures on venus / v4.2-msm8996 (db820c), from local runs of both
+# backends with one decoder session at a time and from CI pipelines 1823641
+# and 1824371.
+
+FFmpeg-H.264-v4l2m2m@BASQP1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Fail
+FFmpeg-H.264-v4l2m2m@FM1_FT_E,Fail
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@SP1_BT_A,Fail
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Fail
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Fail
+FFmpeg-H.265-v4l2m2m@BUMPING_A_ericsson_1,Fail
+FFmpeg-H.265-v4l2m2m@CIP_A_Panasonic_3,Fail
+FFmpeg-H.265-v4l2m2m@CIP_C_Panasonic_2,Fail
+FFmpeg-H.265-v4l2m2m@CONFWIN_A_Sony_1,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Fail
+FFmpeg-H.265-v4l2m2m@EXT_A_ericsson_4,Fail
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Timeout
+FFmpeg-H.265-v4l2m2m@IPRED_B_Nokia_3,Fail
+FFmpeg-H.265-v4l2m2m@MAXBINS_A_TI_5,Fail
+FFmpeg-H.265-v4l2m2m@MAXBINS_B_TI_5,Fail
+FFmpeg-H.265-v4l2m2m@MAXBINS_C_TI_5,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_C_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@MERGE_G_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@MVCLIP_A_qualcomm_3,Fail
+FFmpeg-H.265-v4l2m2m@NoOutPrior_A_Qualcomm_1,Fail
+FFmpeg-H.265-v4l2m2m@NoOutPrior_B_Qualcomm_1,Fail
+FFmpeg-H.265-v4l2m2m@OPFLAG_B_Qualcomm_1,Fail
+FFmpeg-H.265-v4l2m2m@OPFLAG_C_Qualcomm_1,Fail
+FFmpeg-H.265-v4l2m2m@PICSIZE_A_Bossen_1,Timeout
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Timeout
+FFmpeg-H.265-v4l2m2m@PICSIZE_C_Bossen_1,Timeout
+FFmpeg-H.265-v4l2m2m@PICSIZE_D_Bossen_1,Timeout
+FFmpeg-H.265-v4l2m2m@PMERGE_A_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_C_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PMERGE_D_TI_3,Fail
+FFmpeg-H.265-v4l2m2m@PPS_A_qualcomm_7,Fail
+FFmpeg-H.265-v4l2m2m@RAP_B_Bossen_2,Fail
+FFmpeg-H.265-v4l2m2m@RQT_A_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_B_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_C_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_D_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_F_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@RQT_G_HHI_4,Fail
+FFmpeg-H.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1,Fail
+FFmpeg-H.265-v4l2m2m@WPP_A_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_B_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_C_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WPP_F_ericsson_MAIN10_2,Timeout
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Timeout
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Timeout
+FFmpeg-H.265-v4l2m2m@ipcm_A_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_B_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_C_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_D_NEC_3,Fail
+FFmpeg-H.265-v4l2m2m@ipcm_E_NEC_2,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@MEI,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@MEI.stream16,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@TI_c1_2,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@Tek-5-long_conf4,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@Tek-5.2_conf4,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@att,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@bits_conf_lep_11,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@ccm1,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@conf2,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi6_bit_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi7_bit_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi_9_bit_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@gi_stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@hhi_burst_short,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mcp10ccett,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mei_2stream,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@mei_2stream.60f,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia6_dual,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia6_dual_60,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@nokia7_dual,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@ntr_skipped_v3,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct3,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct4,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-10,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-14.short,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-16,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-17,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-18,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-6,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-7,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-9,Crash
+FFmpeg-MPEG2_VIDEO-v4l2m2m@teracom_vlc4,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@test,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@toshiba_DPall-0,Fail
+FFmpeg-MPEG2_VIDEO-v4l2m2m@video,Fail
+FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-018,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1416,Fail
+FFmpeg-VP8-v4l2m2m@vp80-01-intra-1417,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-01,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-02,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-03,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-04,Fail
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1425,Crash
+FFmpeg-VP8-v4l2m2m@vp80-03-segmentation-1436,Fail
+FFmpeg-VP8-v4l2m2m@vp80-05-sharpness-1439,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-02.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-04.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-07.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-08.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-09.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-10.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-14.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-18.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-20.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-21.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-24.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-27.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-30.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-31.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-34.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-37.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-40.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-41.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-45.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-46.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-47.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-49.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-52.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-53.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-54.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-57.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-58.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-59.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-60.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-62.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-08x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-03-deltaq.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-03-size-352x288.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-05-resize.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4.webm,Timeout
+FFmpeg-VP9-v4l2m2m@vp90-2-15-segkey.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-18-resize.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x180_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_320x240_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_1-2.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Fail
+GStreamer-H.264-V4L2@BA3_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFC1_Sony_C,Fail
+GStreamer-H.264-V4L2@FM1_BT_B,Timeout
+GStreamer-H.264-V4L2@FM1_FT_E,Fail
+GStreamer-H.264-V4L2@FM2_SVA_C,Timeout
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Crash
+GStreamer-H.264-V4L2@sp2_bt_b,Crash
+GStreamer-H.265-V4L2@BUMPING_A_ericsson_1,Fail
+GStreamer-H.265-V4L2@CONFWIN_A_Sony_1,Fail
+GStreamer-H.265-V4L2@DBLK_A_MAIN10_VIXS_4,Crash
+GStreamer-H.265-V4L2@INITQP_B_Main10_Sony_1,Crash
+GStreamer-H.265-V4L2@OPFLAG_B_Qualcomm_1,Fail
+GStreamer-H.265-V4L2@OPFLAG_C_Qualcomm_1,Fail
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_C_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_D_Bossen_1,Crash
+GStreamer-H.265-V4L2@RAP_B_Bossen_2,Fail
+GStreamer-H.265-V4L2@SAODBLK_A_MainConcept_4,Timeout
+GStreamer-H.265-V4L2@SAODBLK_B_MainConcept_4,Timeout
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Fail
+GStreamer-H.265-V4L2@WPP_A_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_B_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_C_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_E_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_F_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WP_A_MAIN10_Toshiba_3,Crash
+GStreamer-H.265-V4L2@WP_MAIN10_B_Toshiba_3,Crash
+GStreamer-H.265-V4L2@ipcm_B_NEC_3,Timeout
+GStreamer-MPEG2_VIDEO-V4L2@MEI,Crash
+GStreamer-MPEG2_VIDEO-V4L2@MEI.stream16,Crash
+GStreamer-MPEG2_VIDEO-V4L2@TI_c1_2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@Tek-5-long_conf4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@Tek-5.2_conf4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@att,Crash
+GStreamer-MPEG2_VIDEO-V4L2@bits_conf_lep_11,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ccm1,Crash
+GStreamer-MPEG2_VIDEO-V4L2@conf2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi6_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi7_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi_9_bit_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@gi_stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@hhi_burst_long,Crash
+GStreamer-MPEG2_VIDEO-V4L2@hhi_burst_short,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ibm-bw,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mcp10ccett,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mei_2stream,Crash
+GStreamer-MPEG2_VIDEO-V4L2@mei_2stream.60f,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia6_dual,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia6_dual_60,Crash
+GStreamer-MPEG2_VIDEO-V4L2@nokia7_dual,Crash
+GStreamer-MPEG2_VIDEO-V4L2@ntr_skipped_v3,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct1,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct2,Crash
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-10,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-14,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-14.short,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-15,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-16,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-17,Timeout
+GStreamer-MPEG2_VIDEO-V4L2@tcela-18,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-19,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-6,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-7,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-8,Crash
+GStreamer-MPEG2_VIDEO-V4L2@tcela-9,Crash
+GStreamer-MPEG2_VIDEO-V4L2@teracom_vlc4,Crash
+GStreamer-MPEG2_VIDEO-V4L2@test,Crash
+GStreamer-MPEG2_VIDEO-V4L2@toshiba_DPall-0,Crash
+GStreamer-MPEG2_VIDEO-V4L2@video,Crash
+GStreamer-VP8-V4L2@vp80-03-segmentation-01,Timeout
+GStreamer-VP8-V4L2@vp80-03-segmentation-03,Timeout
+GStreamer-VP9-V4L2@vp90-2-02-size-08x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-08x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-10x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x16.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-02-size-18x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-lf-1920x1080.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-05-resize.ivf,Fail
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-2-4-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-1-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-1.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-2.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-4.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8-4-2-1.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-2-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-4-8.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-1.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-2.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-4.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-15-segkey.webm,Timeout
+GStreamer-VP9-V4L2@vp90-2-18-resize.ivf,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1280x720_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_1920x1080_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x180_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_320x240_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x360_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_5_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_5_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_7_1-2.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-21-resize_inter_640x480_7_3-4.webm,Fail
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_1.webm,Timeout
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Fail
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Fail
diff --git a/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-flakes.txt b/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-flakes.txt
new file mode 100644
index 000000000000..d7735fd607ed
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-flakes.txt
@@ -0,0 +1,98 @@
+# Known-flaky tests on venus / v4.2-msm8996 (db820c).
+# One POSIX-extended regex per line, matched against "<decoder>@<vector>".
+
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b
+FFmpeg-H.265-v4l2m2m@IPRED_C_Mitsubishi_3
+FFmpeg-H.265-v4l2m2m@MERGE_A_TI_3
+FFmpeg-H.265-v4l2m2m@MERGE_B_TI_3
+FFmpeg-H.265-v4l2m2m@MERGE_D_TI_3
+FFmpeg-H.265-v4l2m2m@PMERGE_B_TI_3
+FFmpeg-H.265-v4l2m2m@PMERGE_E_TI_3
+FFmpeg-H.265-v4l2m2m@cip_B_NEC_3
+FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-00\.webm
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2\.webm
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8\.webm
+GStreamer-H.265-V4L2@ipcm_C_NEC_3
+GStreamer-H.265-V4L2@ipcm_D_NEC_3
+GStreamer-H.265-V4L2@ipcm_E_NEC_2
+GStreamer-MPEG2_VIDEO-V4L2@sony-ct3
+GStreamer-VP8-V4L2@vp80-01-intra-1416
+GStreamer-VP8-V4L2@vp80-01-intra-1417
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.264-v4l2m2m@CVMA1_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@cabac_mot_fld0_full$
+^FFmpeg-H\.264-v4l2m2m@cabac_mot_mbaff0_full$
+^FFmpeg-H\.265-v4l2m2m@DSLICE_B_HHI_5$
+^FFmpeg-H\.265-v4l2m2m@LS_A_Orange_2$
+^FFmpeg-H\.265-v4l2m2m@MERGE_E_TI_3$
+^FFmpeg-H\.265-v4l2m2m@POC_A_Bossen_3$
+^FFmpeg-H\.265-v4l2m2m@RPS_C_ericsson_5$
+^FFmpeg-H\.265-v4l2m2m@RQT_E_HHI_4$
+^FFmpeg-H\.265-v4l2m2m@SAO_C_Samsung_5$
+^FFmpeg-H\.265-v4l2m2m@SAO_D_Samsung_5$
+^FFmpeg-H\.265-v4l2m2m@SAO_H_Parabola_1$
+^FFmpeg-H\.265-v4l2m2m@SDH_A_Orange_4$
+^FFmpeg-H\.265-v4l2m2m@SLICES_A_Rovi_3$
+^FFmpeg-H\.265-v4l2m2m@SLIST_B_Sony_9$
+^FFmpeg-H\.265-v4l2m2m@SLIST_D_Sony_9$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@hhi_burst_long$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@ibm-bw$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct1$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@sony-ct2$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-14$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-15$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-19$
+^FFmpeg-MPEG2_VIDEO-v4l2m2m@tcela-8$
+^FFmpeg-VP8-v4l2m2m@vp80-00-comprehensive-008$
+^FFmpeg-VP8-v4l2m2m@vp80-02-inter-1418$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-01\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-03\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-05\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-06\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-11\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-12\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-13\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-15\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-17\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-19\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-22\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-23\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-25\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-26\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-28\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-29\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-32\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-33\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-35\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-36\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-38\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-39\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-42\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-43\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-44\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-48\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-50\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-51\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-55\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-56\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-61\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-00-quantizer-63\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2\.webm$
+^GStreamer-H\.265-V4L2@IPRED_B_Nokia_3$
+^GStreamer-H\.265-V4L2@VPSSPSPPS_A_MainConcept_1$
+^GStreamer-H\.265-V4L2@ipcm_A_NEC_3$
+^GStreamer-VP8-V4L2@vp80-03-segmentation-02$
+^GStreamer-VP8-V4L2@vp80-03-segmentation-04$
diff --git a/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-skips.txt b/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-skips.txt
new file mode 100644
index 000000000000..f57d3fd86525
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-venus-v4.2-msm8996-skips.txt
@@ -0,0 +1,21 @@
+# Tests skipped on venus / v4.2-msm8996. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only for vectors that break other tests (firmware crash, IOMMU fault, ...).
+# A vector that just fails on its own belongs in -fails.txt instead.
+
+# IOMMU fault and firmware crash even as the first decode after boot; recovery
+# fails and the SoC resets.
+FFmpeg-H.264-v4l2m2m@CVPCMNL2_SVA_C
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2
+FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3\.ivf
+GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3\.ivf
+
+# FFmpeg: the 10-frame resize vectors leave a buffer done after stream stop,
+# break the next session or kill the firmware.
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-.*
+
+# The 4096x2304 resize vectors can reset the SoC silently (no oops, no fault,
+# straight back to PBL), taking the rest of the run with them. Pinning CX and
+# MX to their top corner avoids it.
+GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-.*

-- 
2.47.3

