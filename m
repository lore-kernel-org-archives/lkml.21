Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602730;
	b=MOqyT+DMDD5/iv+xPWDjc2eOkBrbK9cV+TBcGiiHr7WA3hAMA3HixzwgLmMt7hMXHXT8
	 fQ9/GxcP0ergIeD9nChL/Wn0d8TZokM4yVXKHl7Bh6d6yB23854oDZPodnV1h4QPDCQ0B
	 s/iwZw0hxijLUMQyW/97BgpsRDDg2HQNyjOv5feOx8Zd1ud6SLQ87cVE1HMzuDLHXS1eA
	 i9OSTNyA+7vzfU4Ma+kyq7t09piVphzpxdQ/1A3+raVEYQnNjcOisRCDgjeO/pT5M/sec
	 iEPbK3ND1nWaXwKuf3LwhQHF49HYkNEKnmlbO7IH0+9FBUvhEj7uLWr4278SMBWkVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=;
	b=XqbYiVGTBk4ri1U8qklFgsWlbew5mNItVI1fVcxEt+8xMsRmYW9CdhzFkmqQ6my0Dcz9
	 NhjmiXU1iYQiBl4QUM3NXnBvpVOCsq+EgerH7CWzci4w5iktkojd9czpeXokVB+baAr3j
	 5/WpXJKPZ+RlnVLkSdXaw50iiDo5Rg6Qh4y5b3nA1Zl0XuJoIutgIpTmvlQkbUU3cfjWr
	 0oYdTPdvIkslglfnTwmuxuXN5/7Lw5tnP+JdK5Y/k+zVN9ThuIv8xhiavp6I7WlBFYXS1
	 ZASJ5ipPRZggQ9vOXW6+UJXK/rHlmpsNpCze4CVK6U1pJtYCQEy0FQ/iuS+NgcNmrMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtvQviQQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L9/o8DUH";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346A3606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346A3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtvQviQQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9/o8DUH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfps03235543
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=; b=LtvQviQQu+cUgzXo
	k5voSsropnqqltNn9Yl7AKrgSaxx8KZOpgkyniS/++lDMRHtmSRbc6nYN+zt7wFx
	cjFYo6VHi5kDJdwzOQFjBvnv6ZW/AkyhzKlQqwCYAVSBOV3Pouz8+qyCe/x7N/L5
	yTO528uu7iSaA3hbul3BIW/flxhfyK6+af+xmn3G5VCva1VJ/40ELfSwmch29sX9
	S4m0boxsvQkyNl/YeyZWtPoJ7wwsddIkwBzUfPcIrnd6LQ7+j9TAD9VGpxXCCVsY
	m3zT7cPJPSYBvWSeGQQRok4dDTB6BjmaSKhT0JYpVf4YE5te/BrWxSUZ0JKo4//8
	PtTxMQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygwnf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:28 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db29d66e9eso192664137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602727; x=1798207527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=;
        b=L9/o8DUH3cOwPCh+iu1JQMOL4k6EPQ/GWD6bGCC/UNTAZXIiVHJcTPXHvufESlSbcl
         VQ1oMDwIyJeh7UMyl0fpBrPPfvmVmMBiZluDbJNRZZyTCI6LFJFLmZGAP4o3gZUrxqWw
         Pg7FS9/4PX87tdVVZceQ4dLxG8l89BaAAKIDI5XVmQyNR43qwrIPn5gt5EHC98MUjui1
         WOe0e2RJUyUX+MOL8gaWcoSMkgrRHJH0vwJMzYKYm8VJvI50ChmZ+o2njYxdjXZMe1+E
         nafAacmCAMBAC/wLI4TDWEvMKAoLJgqBgGjcwrCcYpxC9CSKOCWxDHSCPicFUj4euolr
         RSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602727; x=1798207527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygna9i6jXEq07ccA8jCdlSKc2MTKQZ8ogla4ABVx3zg=;
        b=ktg6Z0tD2AGsh9u95xQkUmCEQiRcAX3wftHw50lMRgJRxwFhUM6RyAYk/xYwG6IRqN
         XwHmt6RvkJo2994irJbUxIf8hvIVGcn5Mv/VjGljwBrMbeMisb22sU+dzGrGfgzANtiN
         lwcdnw2ZchC+GTUC6x6mtLou0ll4i6HhrrJToqH/KWmyMPRbtH+yW3FxTz5VURhKVjx6
         FB+6+vKcD9ladpv9zVzgvGqTSSizxMsG35ZPonnQBkOo0zKQAF0fD//RfgEmWhz25Io3
         ZltOS7Do7WKyJgzf37Q1FqmnmFccnrE0l0Gv9eBjy0sQEgkCTjJBlFAm7QDlWaYr4Vuh
         27YQ==
X-Forwarded-Encrypted: i=1; AL+hErHU4gROxMEQlDHoGqofF2V0r4gP5d2w3jpSar5yOR4nShjzYL4L7l6PKnXR/JijfPOmWnrr8gII/47+BZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeYop90lvtNhvU/41gW/BU6SDkPHcuqIgYictfXlbPDTsBqmSH
	hNC0zh6Yj2Y0XzSmkjGXmqgSsf8U9fxGIOAlQAp1fHebk/6oOWYGYZt9jDNxjrlacE5p1hmxwIw
	W+OrW6IpSl5wt05f929eXxjNr0EwFQxaC1gTAJY7enCLeFIJ78jazNVq5SW0yMCDBAbE=
X-Gm-Gg: AZFdTZf1gVgCa8cxXMDUvVyR3FpPosoKNWfliZwR6/wzGWCMA+Ijv8Qr3riiBaANxxT
	VMNm8/UFw49ofWWHgBlM3gHkhMZ7Gi980ywhznjLxWheCEWfxYbLh+GRDjF4Z5LEUSHQnTTolYG
	SKBOCG2JumGyMaGzQgzf/lgTSHvJIPxHyH3bWhTRQZGPn5e+PKr2lsv2a4wSwKqSuwyfuMndefE
	ms2lNG8e2ewDuSMemekLzYnx2K7TWg9x1rtb41S2U8MMVReAjSdH08FM5fBDyHR/6UWWYl2/CH0
	pozcuXx11trGf4OzsMNUeHWJJMeVEhm87QidTSssoaGDCPHBBBBDYtmUgkixThEcboeasXHDie0
	NIjR5v/Ebde1tSfVsnju4kkUgkDV2X6I+XqIzvh5oy6xQEGI/HJeLLHiL/DgG58xN3rYW8NN6RG
	cT1e87aln2KLruTXAoRAOwcmpPO70a+JeCWsKa0MAs+DiL4ZBjyiYA5Sd2u4HfS4QRAbXTjv2T
X-Received: by 2002:a05:6102:54a2:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd6c2fc62emr2077724137.22.1797602726622;
        Fri, 18 Dec 2026 06:05:26 -0800 (PST)
X-Received: by 2002:a05:6102:54a2:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd6c2fc62emr2077619137.22.1797602725662;
        Fri, 18 Dec 2026 06:05:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:50 +0200
Subject: [PATCH 3/8] media: ci: test iris on sm8350-hdk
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
Message-Id: <20261218-media-ci-base-v1-3-61d2f4bc3964@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=26501;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d2TFIX6YnVzWsfvsrFWEXrGUzeiXCBW3MXRQ/JR3Dh0=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslPZajXTV8safxpsghQHCC4wvRAp5MDre2lp2xkb2tZwJXW
 okBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJT2WAAoJEIs8ij4CKSjVw/UIAJEU
 j1wELsGYDmvqAxfBR5cgqvVUsDyOCMAijD/Z8arjHxweGrLe0J8S/KPp5cuyRx7tI2T5C7RtqLf
 VRry5IMVZJONrXiiqH7TQ7zqlz0/K8+8FnnYl7WPUTawqXA2ns0xy/O8hi6giTrSrjZlp/j8ytn
 PINbBd6m+ADIS509HkYiLbAWL5oU+PufbsbEUg5vb9llJP4rsqJVnJbKOah8Iy8v7U3JdTrQtB0
 81zOyXoS5wQ3KcowCkLyys+C682yhWueYQHYXnfFnAOky6xj1ndrvzBNdGtec72X/Eytks5/VKB
 j89HKm9iBExQWxE1dWC4Ayykxf01yKLlBvtRsTY=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: u9_aSuI5ZpuZIlsfHqY4tKyrNzrQnGxu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX0u+fCohn5ecT
 jU9fx7VI5Gy0UdLuAaPYQAP3ea89e2toc0aOP3c/E3thAUuzB6mf9eR11YNkQm3bLKTot3FyWLB
 5ZdfSdw6Ztmj7ldC22iv/59Imadv2zusNOdQvUatuQ4iqTm6r4ipRQsKfezNVLIAX8sDwljUj4V
 g+GxXnXtS9flFXDupoUWHZcBakvY2AoJEIUwBGnsuFrnbtMglnwH5xHF48fjacLS9as0n+P+MeO
 J2NVdSmeGcfeZVzYNf4srWDSVPL8euh4Uwi4u0b5VhtZOLH+vAJeY2Qu+QsGP/fqHiJ2SaVT/nC
 I8C5g5zYrRhFts+/PWktRxg0W4g2K3e6V7bQSgE/xcePuJquZfVXdLp7ft/c9I0hi8W8hCUVAUh
 0B0i2QzBSqGQ5Eaktl9OBolLhMxY4zhrfr3RWqpdfrbnVNmJyH3UF8/PYJWtlXel9S4wl1RXFiE
 rF3/Ii3vn64+WfMGMeQ==
X-Proofpoint-ORIG-GUID: u9_aSuI5ZpuZIlsfHqY4tKyrNzrQnGxu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXwpwC3RZJHDtJ
 1Z+rBSjPUJWSbMgcw6W4y5B3Vg3Ou4va446TVqf2Z54a5gmihnU38wkWfZWjgT7MjitGC0KNmLZ
 jRIa1eGwcoRHVDjwC3IjCAIFjn+pCac=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b253da8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=1DpPwDPRSWlKfl6Tsh4A:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

sm8350 has the Gen1 iris core (vpu20 p4), which decodes H.264, HEVC and
VP9. Test it on the sm8350-hdk in the Collabora LAVA farm.

The board's device tree asks for vpu20_p4_sm8350.mbn, which the
gfx-ci/firmware tree lacks, so the iris hook links the linux-firmware
vpu20_p4 image under that name.

The board runs one decode at a time: with two concurrent sessions the
firmware crashes about five times as often.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/ci/arm64.config                      |  16 ++
 drivers/media/ci/build.sh                          |   1 +
 drivers/media/ci/gitlab-ci.yml                     |   1 +
 drivers/media/ci/hooks/qcom-iris.sh                |  19 ++
 drivers/media/ci/suites/fluster-sm8350.toml        |  13 +
 drivers/media/ci/test.yml                          |  26 ++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt  | 298 +++++++++++++++++++++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt |  77 ++++++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt  |  21 ++
 9 files changed, 472 insertions(+)

diff --git a/drivers/media/ci/arm64.config b/drivers/media/ci/arm64.config
index 6709bd049bee..656212f4dbcf 100644
--- a/drivers/media/ci/arm64.config
+++ b/drivers/media/ci/arm64.config
@@ -4,6 +4,7 @@
 CONFIG_MEDIA_SUPPORT=y
 CONFIG_VIDEO_DEV=y
 CONFIG_V4L2_MEM2MEM_DEV=y
+CONFIG_VIDEO_QCOM_IRIS=y
 
 CONFIG_FW_LOADER_COMPRESS=y
 CONFIG_FW_LOADER_COMPRESS_XZ=y
@@ -12,3 +13,18 @@ CONFIG_PROVE_LOCKING=y
 CONFIG_DEBUG_WW_MUTEX_SLOWPATH=y
 
 CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
+
+# Qualcomm
+CONFIG_INTERCONNECT_QCOM_OSM_L3=y
+CONFIG_QCOM_LMH=y
+CONFIG_QCOM_SPMI_TEMP_ALARM=y
+
+# sm8350-hdk
+CONFIG_SM_VIDEOCC_8350=y
+CONFIG_USB_LAN78XX=y
+CONFIG_USB_ONBOARD_DEV=y
+CONFIG_PHY_QCOM_USB_SNPS_FEMTO_V2=y
+CONFIG_PHY_QCOM_QMP=y
+CONFIG_PHY_QCOM_QMP_USB=y
+CONFIG_RESET_QCOM_PDC=y
+CONFIG_QCOM_LLCC=y
diff --git a/drivers/media/ci/build.sh b/drivers/media/ci/build.sh
index 843091250a18..81cb012cb021 100755
--- a/drivers/media/ci/build.sh
+++ b/drivers/media/ci/build.sh
@@ -14,6 +14,7 @@ apt-get install -y libssl-dev
 
 GCC_ARCH="aarch64-linux-gnu"
 DEBIAN_ARCH="arm64"
+DEVICE_TREES="arch/arm64/boot/dts/qcom/sm8350-hdk.dtb"
 
 export ARCH=arm64
 export CROSS_COMPILE="${GCC_ARCH}-"
diff --git a/drivers/media/ci/gitlab-ci.yml b/drivers/media/ci/gitlab-ci.yml
index 6cb2f2826267..845600caacfa 100644
--- a/drivers/media/ci/gitlab-ci.yml
+++ b/drivers/media/ci/gitlab-ci.yml
@@ -129,6 +129,7 @@ stages:
   - build-for-tests
   - build-only
   - code-validation
+  - iris
 
 
 # YAML anchors for rule conditions
diff --git a/drivers/media/ci/hooks/qcom-iris.sh b/drivers/media/ci/hooks/qcom-iris.sh
new file mode 100644
index 000000000000..8407d60850ba
--- /dev/null
+++ b/drivers/media/ci/hooks/qcom-iris.sh
@@ -0,0 +1,19 @@
+# SPDX-License-Identifier: MIT
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#
+# iris (Qualcomm VPU) hooks for fluster_runner.sh, see
+# Documentation/driver-api/media/automated-testing.rst.
+
+FW_CRASH_REGEX="qcom-iris .*: (sys error|received system error|received watchdog interrupt|cpu watchdog error received|error booting up iris firmware)"
+
+driver_setup() {
+    local fw=/usr/lib/firmware/qcom/vpu
+
+    case "${DEVICE_TYPE:-}" in
+    sm8350-hdk)
+        # sm8350-hdk.dts asks for a name gfx-ci/firmware lacks; the
+        # linux-firmware vpu20_p4 blob works under it.
+        [ -e "${fw}/vpu20_p4_sm8350.mbn.xz" ] || ln -s vpu20_p4.mbn.xz "${fw}/vpu20_p4_sm8350.mbn.xz"
+        ;;
+    esac
+}
diff --git a/drivers/media/ci/suites/fluster-sm8350.toml b/drivers/media/ci/suites/fluster-sm8350.toml
new file mode 100644
index 000000000000..933a6839aceb
--- /dev/null
+++ b/drivers/media/ci/suites/fluster-sm8350.toml
@@ -0,0 +1,13 @@
+# deqp-runner fluster suite for iris on sm8350.
+
+[[fluster]]
+bin = "/fluster/fluster.py"
+test_suites_dir = "/fluster/test_suites_ci"
+decoders = [
+    "GStreamer-H.264-V4L2",
+    "GStreamer-H.265-V4L2",
+    "FFmpeg-H.264-v4l2m2m",
+    "FFmpeg-H.265-v4l2m2m",
+    "GStreamer-VP9-V4L2",
+    "FFmpeg-VP9-v4l2m2m",
+]
diff --git a/drivers/media/ci/test.yml b/drivers/media/ci/test.yml
index 7ca16635aebc..c4b05e74e6f5 100644
--- a/drivers/media/ci/test.yml
+++ b/drivers/media/ci/test.yml
@@ -43,3 +43,29 @@
 .ffmpeg:
   variables:
     FLUSTER_BACKEND: FFmpeg
+
+iris:vpu20-p4-sm8350:
+  extends:
+    - .lava-fluster:arm64
+  stage: iris
+  variables:
+    BOOT_METHOD: fastboot
+    DEVICE_TYPE: sm8350-hdk
+    DRIVER_NAME: qcom-iris
+    DTB: ${DEVICE_TYPE}
+    GPU_VERSION: vpu20-p4-sm8350
+    FLUSTER_SUITE: sm8350
+    FLUSTER_BACKEND: GStreamer
+    # Parallel decode sessions (deqp-runner --jobs). At 2 the ffmpeg backend
+    # sees 5x the firmware crashes and many new timeouts, so stay serial.
+    FDO_CI_CONCURRENT: 1
+    KERNEL_IMAGE_NAME: "Image.gz"
+    KERNEL_IMAGE_TYPE: ""
+    RUNNER_TAG: mesa-ci-x86-64-lava-sm8350-hdk
+    LAVA_FIRMWARE: qcom
+    LAVA_FASTBOOT_CMD: "set_active a"
+
+iris:vpu20-p4-sm8350-ffmpeg:
+  extends:
+    - iris:vpu20-p4-sm8350
+    - .ffmpeg
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt
new file mode 100644
index 000000000000..064c0cc25e90
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt
@@ -0,0 +1,298 @@
+FFmpeg-H.264-v4l2m2m@CVFC1_Sony_C,Fail
+FFmpeg-H.264-v4l2m2m@FM1_BT_B,Crash
+FFmpeg-H.264-v4l2m2m@FM2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@sp2_bt_b,Fail
+FFmpeg-H.265-v4l2m2m@CONFWIN_A_Sony_1,Fail
+FFmpeg-H.265-v4l2m2m@DBLK_A_MAIN10_VIXS_4,Crash
+FFmpeg-H.265-v4l2m2m@INITQP_B_Main10_Sony_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_A_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@PICSIZE_B_Bossen_1,Crash
+FFmpeg-H.265-v4l2m2m@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_A_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_B_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_C_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_D_ericsson_MAIN_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WPP_F_ericsson_MAIN10_2,Crash
+FFmpeg-H.265-v4l2m2m@WP_A_MAIN10_Toshiba_3,Crash
+FFmpeg-H.265-v4l2m2m@WP_MAIN10_B_Toshiba_3,Crash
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
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-10x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-16x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-18x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-32x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-34x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-64x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x08.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x10.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x16.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x18.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x32.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x34.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x64.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-02-size-66x66.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2-4-8.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-4.webm,Crash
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
+FFmpeg-VP9-v4l2m2m@vp90-2-22-svc_1280x720_3.ivf,Fail
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv422.webm,Crash
+FFmpeg-VP9-v4l2m2m@vp91-2-04-yuv444.webm,Crash
+GStreamer-H.264-V4L2@FM1_BT_B,Crash
+GStreamer-H.264-V4L2@FM1_FT_E,Crash
+GStreamer-H.264-V4L2@FM2_SVA_C,Crash
+GStreamer-H.264-V4L2@SP1_BT_A,Fail
+GStreamer-H.264-V4L2@sp2_bt_b,Fail
+GStreamer-H.265-V4L2@DBLK_A_MAIN10_VIXS_4,Crash
+GStreamer-H.265-V4L2@INITQP_B_Main10_Sony_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_A_Bossen_1,Crash
+GStreamer-H.265-V4L2@PICSIZE_B_Bossen_1,Crash
+GStreamer-H.265-V4L2@TSUNEQBD_A_MAIN10_Technicolor_2,Crash
+GStreamer-H.265-V4L2@WPP_A_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_B_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_C_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_D_ericsson_MAIN_2,Crash
+GStreamer-H.265-V4L2@WPP_E_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WPP_F_ericsson_MAIN10_2,Crash
+GStreamer-H.265-V4L2@WP_A_MAIN10_Toshiba_3,Crash
+GStreamer-H.265-V4L2@WP_MAIN10_B_Toshiba_3,Crash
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
+GStreamer-VP9-V4L2@vp90-2-02-size-16x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-16x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-18x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-32x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-34x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-64x66.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x08.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x10.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x16.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x18.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x32.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x34.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x64.webm,Crash
+GStreamer-VP9-V4L2@vp90-2-02-size-66x66.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv422.webm,Crash
+GStreamer-VP9-V4L2@vp91-2-04-yuv444.webm,Crash
+
+# Interlaced (field, MBAFF and PAFF) H.264 streams: no interlaced decode
+# support yet.
+FFmpeg-H.264-v4l2m2m@CABREF3_Sand_D,Crash
+FFmpeg-H.264-v4l2m2m@CAFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMA3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAMANL3_Sand_E,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L30,Crash
+FFmpeg-H.264-v4l2m2m@CAMP_MOT_MBAFF_L31,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CANLMA3_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CAPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CAPAMA3_Sand_F,Crash
+FFmpeg-H.264-v4l2m2m@CVCANLMA2_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI1_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_SVA_C,Crash
+FFmpeg-H.264-v4l2m2m@CVFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_Sony_D,Crash
+FFmpeg-H.264-v4l2m2m@CVMA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMANL2_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMAPAQP3_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FLD_L30_B,Crash
+FFmpeg-H.264-v4l2m2m@CVMP_MOT_FRM_L31_B,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI1_Sony_C,Crash
+FFmpeg-H.264-v4l2m2m@CVNLFI2_Sony_H,Crash
+FFmpeg-H.264-v4l2m2m@CVPA1_TOSHIBA_B,Crash
+FFmpeg-H.264-v4l2m2m@FI1_Sony_E,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_1_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_2_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_Field_3_B,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_1r2,Crash
+FFmpeg-H.264-v4l2m2m@Sharp_MP_PAFF_2r,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_fld0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_mbaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cabac_mot_picaff0_full,Crash
+FFmpeg-H.264-v4l2m2m@cama1_vtc_c,Crash
+FFmpeg-H.264-v4l2m2m@cama2_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cama3_vtc_b,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_fld0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_mbaff0_full_B,Crash
+FFmpeg-H.264-v4l2m2m@cavlc_mot_picaff0_full_B,Crash
+GStreamer-H.264-V4L2@CABREF3_Sand_D,Crash
+GStreamer-H.264-V4L2@CAFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CAMA1_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMA3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMACI3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAMANL3_Sand_E,Crash
+GStreamer-H.264-V4L2@CAMASL3_Sony_B,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L30,Crash
+GStreamer-H.264-V4L2@CAMP_MOT_MBAFF_L31,Crash
+GStreamer-H.264-V4L2@CANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CANLMA3_Sony_C,Crash
+GStreamer-H.264-V4L2@CAPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CAPAMA3_Sand_F,Crash
+GStreamer-H.264-V4L2@CVCANLMA2_Sony_C,Crash
+GStreamer-H.264-V4L2@CVFI1_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVFI2_SVA_C,Crash
+GStreamer-H.264-V4L2@CVFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVMA1_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMANL2_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@CVMAPAQP3_Sony_E,Crash
+GStreamer-H.264-V4L2@CVMAQP2_Sony_G,Crash
+GStreamer-H.264-V4L2@CVMAQP3_Sony_D,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FLD_L30_B,Crash
+GStreamer-H.264-V4L2@CVMP_MOT_FRM_L31_B,Crash
+GStreamer-H.264-V4L2@CVNLFI1_Sony_C,Crash
+GStreamer-H.264-V4L2@CVNLFI2_Sony_H,Crash
+GStreamer-H.264-V4L2@CVPA1_TOSHIBA_B,Crash
+GStreamer-H.264-V4L2@FI1_Sony_E,Crash
+GStreamer-H.264-V4L2@MR6_BT_B,Crash
+GStreamer-H.264-V4L2@MR7_BT_B,Crash
+GStreamer-H.264-V4L2@MR8_BT_B,Crash
+GStreamer-H.264-V4L2@MR9_BT_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_1_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_2_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_Field_3_B,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_1r2,Crash
+GStreamer-H.264-V4L2@Sharp_MP_PAFF_2r,Crash
+GStreamer-H.264-V4L2@cabac_mot_fld0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_mbaff0_full,Crash
+GStreamer-H.264-V4L2@cabac_mot_picaff0_full,Crash
+GStreamer-H.264-V4L2@cama1_vtc_c,Crash
+GStreamer-H.264-V4L2@cama2_vtc_b,Crash
+GStreamer-H.264-V4L2@cama3_vtc_b,Crash
+GStreamer-H.264-V4L2@cavlc_mot_fld0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_mbaff0_full_B,Crash
+GStreamer-H.264-V4L2@cavlc_mot_picaff0_full_B,Crash
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt
new file mode 100644
index 000000000000..00ba654eed4d
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt
@@ -0,0 +1,77 @@
+# Known-flaky tests on iris / vpu20-p4-sm8350. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only add a vector here after trying a lower --jobs and a higher timeout; a
+# genuine flake rerun that then passes is reported as Flake rather than Fail.
+
+# ffmpeg: alternates between Fail and Timeout from run to run.
+^FFmpeg-H.265-v4l2m2m@RAP_B_Bossen_2$
+
+# ffmpeg: alternates between Error and Fail.
+^FFmpeg-H.264-v4l2m2m@FM1_FT_E$
+
+# GStreamer intermittently hangs on these (pass in ~5 s, otherwise time out).
+^GStreamer-H.265-V4L2@SAODBLK_[AB]_MainConcept_4$
+
+# GStreamer: failed once, passed on retry, no firmware crash.
+^GStreamer-H.264-V4L2@MR5_TANDBERG_C$
+
+# GStreamer: the output depends on the previous decode. It passed every time
+# after VPSID_A_VIDYO_2 but mostly gave the same wrong frames right after
+# itself, on both CI kernels. No firmware crash.
+^GStreamer-H.265-V4L2@VPSSPSPPS_A_MainConcept_1$
+
+# Results change from run to run in CI; not investigated yet.
+^FFmpeg-H\.264-v4l2m2m@CAMACI3_Sony_C$
+^FFmpeg-H\.264-v4l2m2m@CAMASL3_Sony_B$
+^FFmpeg-H\.264-v4l2m2m@CVMAQP3_Sony_D$
+^FFmpeg-H\.264-v4l2m2m@MR6_BT_B$
+^FFmpeg-H\.264-v4l2m2m@MR7_BT_B$
+^FFmpeg-H\.264-v4l2m2m@MR9_BT_B$
+^FFmpeg-H\.264-v4l2m2m@SP1_BT_A$
+^FFmpeg-VP9-v4l2m2m@vp90-2-05-resize\.ivf$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-1-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-10frames-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-2-4-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-1-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8-4-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-16-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-2-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-4-8\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-16\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-1\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-2\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-14-resize-fp-tiles-8-4\.webm$
+^FFmpeg-VP9-v4l2m2m@vp90-2-18-resize\.ivf$
+^GStreamer-H\.265-V4L2@AMP_D_Hisilicon_3$
+^GStreamer-H\.265-V4L2@AMP_E_Hisilicon_3$
+^GStreamer-H\.265-V4L2@AMP_F_Hisilicon_3$
+^GStreamer-H\.265-V4L2@MVDL1ZERO_A_docomo_4$
+^GStreamer-H\.265-V4L2@TILES_A_Cisco_2$
+^GStreamer-H\.265-V4L2@TILES_B_Cisco_1$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-2\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4-2-1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-10frames-fp-tiles-8-4\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-16-8\.webm$
+^GStreamer-VP9-V4L2@vp90-2-14-resize-fp-tiles-8-16\.webm$
diff --git a/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt
new file mode 100644
index 000000000000..55f42a8833ec
--- /dev/null
+++ b/drivers/media/ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt
@@ -0,0 +1,21 @@
+# Tests skipped on iris / vpu20-p4-sm8350. One POSIX-extended regex per line,
+# matched against the full "<decoder>@<vector>" test name. '#' starts a comment.
+#
+# Only for vectors that break other tests (firmware crash, IOMMU fault, ...).
+# A vector that just fails on its own belongs in -fails.txt instead.
+
+# Under ffmpeg these crash the VPU firmware ("qcom-iris: sys error ...
+# data2:deadbead") and the decode hangs until fluster times out.
+^FFmpeg-H.264-v4l2m2m@CABA2_Sony_E$
+^FFmpeg-H.264-v4l2m2m@CACQP3_Sony_D$
+^FFmpeg-H.264-v4l2m2m@CVMAQP2_Sony_G$
+^FFmpeg-H.264-v4l2m2m@CVSE3_Sony_H$
+^FFmpeg-H.264-v4l2m2m@MR8_BT_B$
+^FFmpeg-H.264-v4l2m2m@SVA_BA1_B$
+^FFmpeg-H.265-v4l2m2m@VPSSPSPPS_A_MainConcept_1$
+^FFmpeg-H.265-v4l2m2m@WPP_E_ericsson_MAIN_2$
+
+# Same firmware crash under GStreamer VP9.
+^GStreamer-VP9-V4L2@vp90-2-02-size-lf-1920x1080\.webm$
+^GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_1\.webm$
+^GStreamer-VP9-V4L2@vp90-2-22-svc_1280x720_3\.ivf$

-- 
2.47.3

