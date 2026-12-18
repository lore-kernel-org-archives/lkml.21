Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602725;
	b=hdmqyhYTgeZyncJ1z31RdKXwblGkLSmV+QKuBWb7rKdVFnZwmZ5U9BCVfdtLz4FtgQHo
	 tv0OS6Sh+ufLcKNT1PRxUkBgVg5wITVs3oxbBjUuLDqLLk9eq+zpDiYQhWwHGg/3zhWUZ
	 wIE0cY83fPLpzANw0fMIza4GU5k/9Ltv2PL0LDrODHmb0UtbuxWx0/KmL7OBY9FI9vzBy
	 eK/ttYEXs0Rs/rjBCFsXrAKzz5iHYmo0x5WAaMrNQIqkiGThKxq9uWHSBpU4oVvnPXLlz
	 cYdqcElkfOLjIA88OoIiglGYIKm2ZZEsfb3CmFGD1Y0Vl7CKiYxHapXnzVyYcmhfSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
	b=Km5rNKe1dBfEYecTP9/HCa9A4dHmOR5KaX4iUN6jdeDaVv7MQq0jJ++eJIYfWoStSEtx
	 rtSw/8/XoLTse9Y4u9WdaunmP66vITUkDK+LpxMWWNO9VQ8mq3tqp4lZgA80QmM6tMj1U
	 fH+uE0FttKa9ay6GixJWkS21tCj/Tg8tZ/GkfOyE6iu6uY7LEto6ssBlTvdHyfP56/ZHy
	 2hyqZ1n6amwRGx56ztQ8x/9taXZs0so/1JsU2D1sYQ0Z4sx+eI9l0PCD9HlJRQXNoDQDs
	 XEco/Z+p8sbzsvoDUWcE7W3VECxQkAdVlee9u2LmOqVeh5FRAVErkhjVs4i6UaXin0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfOnCpxv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DY2jYZUv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F629606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F629606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfOnCpxv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DY2jYZUv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3B32620342
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=; b=lfOnCpxveATakqeJ
	h+zJkWSnbz8BB8jwHeZsZxDReHLPJ1gRer/Z/kAvp9Pw2OYBHX8KHISwCI19vPOg
	E17BMv63ez/oeEf/bllaYEBs2+g6qsI7W6ulphjD7D+0ZS0TVOSyTH3+KDOMwlV5
	RSc7iOihWm/axpmiPjJKqPB5aSNGztVYrmqjIjDoi6WAk+bc6FWqbV1qYy2nruKl
	g1OyjXhGOi9YrxUKh68XsGvT0QiSGBoO4BvAnjiZr+0/Hvv408S7fgqshhRtadz5
	bLmxiU961k6AtrtsDM/axGrPAbJ5JUg+JNJXRVe71jeE9BEgYeUgrtW1g+hDSrz9
	ky4pdA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ac1b7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:05:24 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1531000137.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602723; x=1798207523; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
        b=DY2jYZUv2j9/VleAp00Lf64FAOaK4bU3T7Ok/haqbsT3TJxLdbVxNtsSmAZvl1tniS
         Wq8Uakaug9Ru39kuNgTx7NlfjRfK4CMy5ZOV7bqD9Z9SLT9n1XHHMQPfsjbXli/+q2/z
         aQ4PEXX9mxmFn0B5EILFKlEVghj2g64zD+LTD8ePrJ45Q++RQNTm7ctAX7TnC2W3NpBk
         SHpyFsWrc3TXr/l+9Qk0vUL0SKSEdUabxFva1SjFp+lLZ6izH1Nu8gLnBKLBjK9GTEdO
         g1M2JwjY4ZHvDmjMeWhqSYnqxOFv/iXZQ075YCBO3y3gt+nDyye0byv9nZy5U0MtXajH
         sErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602723; x=1798207523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
        b=TcIGMKUTthUD2tUvNxtQQAxPzpjKkhuanG139Z5Dl6cGAkwEJ2lncWXguiLi1x9LfN
         Mf3HRS/06GqWwuBGaGQVlvo3/XUQoxhQaUXPSkYqR2TU2HOAawq4onq2cnb0WR3aYtBW
         +Zk9IT+ABPIdm8reHpM3h4HsEii6ji9Lte7Ci4f1a/T+zj7q/SfO/XMbCt56WRsPoAmc
         OHX3i59CtNF4fKbxd4e5rr8JSTMJ+VH68xYk77ZePBaEo3dYTTN0AwkgduEfwmdYdlIX
         Mwfc60XD8219Ad5Wc8/fqa/e7i21nOBkJVtxGX8cnNBgairBSF3e6WQLGkZh9qdG3dol
         +5tg==
X-Forwarded-Encrypted: i=1; AL+hErGJjjVHl5TX9BCTXLxo64+5tymJUb2DP4IgOwUGAJ2ticciDo6rBGDU3FPZwFtZfHNtzPWTJuNWdpY+jMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuGlanjSVmMKd3hyAR1Sil/PoPmNSJh2t4Cq9zm2QcNanxZr3M
	EY+/kth7JJ2k9xHi4SdUjbduEpi8cXPmFlA14FwZZxYrUg4o5kHekTHKzqfwwDORug74tMXljGk
	rSmsVZEQqhRGihxb7kGQK5b0JR0hbiN/e3uFF48pBbT/zRe+n4wuj4xie99LugGumyM8=
X-Gm-Gg: AZFdTZdY+FytA+qAgvlqEmlZdflMN/8vfMhlVOtXnFDrQJpZagIf3fNfdq5wBH/8SkU
	eFTabhqcWgbJXPCiOfY+FiZRxceXesvlp1IKkCQALiHT3+ASobv2aVQhbM8V3bhV4S0ylu7h5Fa
	GlI93xddfgP2P6fbNVA6ZubervufoMz6GdncECzC8uWk6DtWNQnmItCwBfEeY5daTLYJwXZCQBk
	3HepvZOWeVX1DLgMK4W7NYJVRZ367mXbHgw9zC9W/3YlWbP7GT+29xa/+6MEZ3xeD4IwqSzr2xE
	dSLIHazkZoE+FgDqzDnvAi4SgVWZE0mjD0DWfyk05xXu0lwKKwYTUkTh4CM867g7FoBpKf6brBR
	0qf1OZCdMrVNjE2TJG5P/c6CnLXMFc8Z7FTtFfDgAFD66kSJrYCunsJNzkuznfJXIk8CiWhx/Gg
	gE2iinI9nxvOv3DeMd5UPb+QPH8mNNHLnG1ZTxlGBHN7cECT+yV02Xw1FeqIDG3PVBZyDmiamn
X-Received: by 2002:a05:6102:f9a:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dd7d21b522mr745856137.30.1797602723016;
        Fri, 18 Dec 2026 06:05:23 -0800 (PST)
X-Received: by 2002:a05:6102:f9a:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dd7d21b522mr745769137.30.1797602722395;
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:49 +0200
Subject: [PATCH 2/8] Documentation: media: document the V4L2 decoder CI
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
Message-Id: <20261218-media-ci-base-v1-2-61d2f4bc3964@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6687;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ixhk/6Bj/YCJ4c2iI0jGpn7tnA85Q2CiTVB1T3tk4VM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2VngK7/xPU2yLp2w1Fhqm+C8WieVQ1VXHrW
 r6WccUCV4iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lQAKCRCLPIo+Aiko
 1YPDB/4zaBRRgpZ3CKip2xAhjWDGwotG0gaP1pB0hSuVkqXLI1tt0EVF1uv5txT440ITXpRJxcS
 PFlh461z2LPekgQD8gHoNFIEgnn46pzbcVhohB9dAVPvqP8kmio9G03O+XJwI5ZkqSfRPsdFHFv
 s8jjgFLZixaMWN7sN5dnDIsm/R5KKCYoY5wTTyB1gFSuA2TkpSzLa0wLN1hbXF4xn/Cx858q0gQ
 jkWI/+vck9dZb9ZlZGzDP08+fcDf8v7Q6KQI2eR2axHC/CggOusDEtUR9ksgll7/dqgwouoBtYN
 9Gc1YtG5gPpCQUnkXbgOSJEYXmPtRi/Ko7HqktoloLDS5lQo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b253da4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=xq3W2uTSAAAA:8
 a=TcuGbvVUjcgKqz927sIA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=P5L7wpMTXyg1GfFA3Gwx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX/WO4DcthpaNN
 3ZvZ379vHzj/oYIae7/DEDt325ydU2mHdJrLRdknWSmgmwTJu9w1/Usk3Pqb1od0mfKj6tGk7dN
 i8J02xDijkSO0StCZ2SZ9pGZC88w9b4=
X-Proofpoint-GUID: nEpAV21lY_3jGxmVlAzcwhGmAO7v40Tr
X-Proofpoint-ORIG-GUID: nEpAV21lY_3jGxmVlAzcwhGmAO7v40Tr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX7XH1CmZXoymh
 prDtfkhHYbBIysxVBpiFzE/NjEvgDalmiIetmuED86kpqG3vKrOdVcwsnXd6kD1YSici3+Q0a53
 3rjIagru+A0InlEfjE9kGmTVCPb19CxDUWrPRhz+FM4bxP4gRZrVNgw8uA9IDYi26vpNcoEwAYb
 sPg439wBSURbeQPY5YB+ZU3qvwGPjuVxyCYr3BkN67oemx8kaFeVxTLBm9r1Kv+ICmXBuDM3FA1
 FsonpCWOG+w7IZWVDo8z4LIpGG3Z95UgmP64h1g+rhWnffb9HbzIxEqAADDfua87eVHP7QPoCPT
 n0eAVrTjhxSztih1x+9l6Dm6BcMS1y3T2IJqjz/6p/GYzd9azsGlLDbIR7HwMuwLEXrtxBREa0K
 ca6L8iPbxOIYMOZNT6MC/XorkaxTkFkiy7uoO864mTnbhC1rFbn7prxaiqVqbTwenUhmbXJS1xA
 VBLbqhRyoSm960Ktslg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

Describe how drivers/media/ci is laid out, what the expectation files
mean and when a vector may be skipped, why FFmpeg is the MPEG-2 and
MPEG-4 reference decoder, and how to enable the CI on a tree, update the
expectations and add a board.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../driver-api/media/automated-testing.rst         | 122 +++++++++++++++++++++
 Documentation/driver-api/media/index.rst           |   1 +
 MAINTAINERS                                        |   1 +
 3 files changed, 124 insertions(+)

diff --git a/Documentation/driver-api/media/automated-testing.rst b/Documentation/driver-api/media/automated-testing.rst
new file mode 100644
index 000000000000..ce777f8e538a
--- /dev/null
+++ b/Documentation/driver-api/media/automated-testing.rst
@@ -0,0 +1,122 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+==========================================
+Automated testing of V4L2 M2M video codecs
+==========================================
+
+Introduction
+============
+
+``drivers/media/ci/`` tests the kernel's V4L2 memory-to-memory video decoders
+on real boards, using the shared CI infrastructure of gitlab.freedesktop.org
+that Mesa and DRM CI also use (see Documentation/gpu/automated_testing.rst).
+
+Each pipeline builds the kernel under test, boots it on the boards and decodes
+conformance bitstreams with fluster_ through GStreamer and FFmpeg. deqp-runner_
+compares the results with the expectations kept in the tree.
+
+Relevant files
+==============
+
+``gitlab-ci.yml``, ``image-tags.yml``
+    The pipeline, the Mesa CI version it uses and the container, firmware and
+    fluster versions.
+
+``arm64.config``, ``arm.config``, ``build.sh``
+    The kernel configurations and device trees. One kernel per architecture
+    serves all of its boards.
+
+``suites/fluster-<soc>.toml``
+    The decoders run on a SoC.
+
+``hooks/<driver>.sh``
+    Optional driver specifics: firmware preparation and the driver's crash
+    messages.
+
+``test.yml``
+    The board jobs. Stateful decoders are tested through GStreamer and
+    FFmpeg in separate jobs. An FFmpeg job whose results change too much
+    from run to run sets ``allow_failure``, so it does not fail the pipeline.
+    Stateless decoders are tested through GStreamer only.
+
+``xfails/<driver>-<core>-<soc>-{fails,flakes,skips}.txt``
+    The expectations for a board, see below.
+
+Expectations
+============
+
+Tests are named ``<decoder>@<vector>``, e.g.
+``GStreamer-H.264-V4L2@BA1_Sony_D``, so each backend has its own results.
+
+``*-fails.txt``
+    Known failures, kept sorted.
+
+``*-flakes.txt``
+    Tests with unreliable results. Each entry should say what goes wrong and
+    link to the bug report.
+
+``*-skips.txt``
+    Tests that are not run. Only for vectors that break the tests after them,
+    by crashing the firmware, causing an IOMMU fault or leaving the driver
+    unusable; a vector that just fails belongs in the fails file. The vector
+    that times out after a crash is often not the one that caused it, so
+    confirm a culprit by running it alone followed by a known-good vector.
+
+A job also fails if the kernel log shows a firmware crash or an IOMMU fault,
+and ends with a warning after a lockdep splat. Each vector is marked in the
+kernel log, so on the console a crash appears next to the vector that caused
+it.
+
+Reference decoders
+==================
+
+The MPEG-2 and MPEG-4 Part 2 suites carry no checksums. Fluster decodes each
+vector a second time with the codec's reference decoder and compares the
+frames, allowing a difference of 2 per sample.
+
+We use FFmpeg's software decoders as that reference, not the ISO reference
+decoders fluster defaults to. The ISO reference software is published under
+ISO's licence agreement and cannot be shipped with the CI. FFmpeg is a weaker
+reference: on 10 of the 43 MPEG-2 main profile vectors it differs from the
+ISO decoder by more than the tolerance. A conformant decoder can therefore
+fail vectors that it decodes correctly. Such results are a regression
+baseline rather than proof of conformance, which is still better than not
+testing these codecs at all.
+
+How to enable automated testing on your tree
+============================================
+
+1. Fork the kernel on gitlab.freedesktop.org.
+
+2. In the CI/CD settings, set the configuration file to
+   ``drivers/media/ci/gitlab-ci.yml``.
+
+3. Push a branch and start the board jobs from the pipeline page. Scheduled
+   pipelines run them automatically.
+
+How to update test expectations
+===============================
+
+If a change fixes tests, remove them from the fails file of each affected
+board, and from the flakes or skips file if they are now reliable.
+
+How to add a board
+==================
+
+Add what the board needs to the kernel configuration and its device tree to
+``build.sh``, a suite file, a hook file if the driver needs one, and the
+jobs. Then run the jobs without expectations, skip the vectors that break
+later ones, and commit the failures of several runs as the fails file, moving
+tests that both failed and passed to the flakes file.
+
+Jobs are named ``<driver>:<core>-<soc>``, e.g. ``iris:vpu20-p4-sm8350``.
+``<core>`` names the codec core and its firmware. For venus it is the
+firmware version, e.g. ``v4.2`` for ``qcom/venus-4.2``, not the version
+of the core.
+
+The suite lists the decoders by hand. A job fails if the driver offers a
+codec which fluster can test with the job's backend but the suite does not
+list, so add the codec to the suite when a driver gains support for it.
+
+.. _fluster: https://github.com/fluendo/fluster
+.. _deqp-runner: https://gitlab.freedesktop.org/mesa/deqp-runner
diff --git a/Documentation/driver-api/media/index.rst b/Documentation/driver-api/media/index.rst
index 08fc2cfc07a3..aa4067ff528c 100644
--- a/Documentation/driver-api/media/index.rst
+++ b/Documentation/driver-api/media/index.rst
@@ -27,6 +27,7 @@ Documentation/userspace-api/media/index.rst
 
     maintainer-entry-profile
     media-committers
+    automated-testing
 
     v4l2-core
     dtv-core
diff --git a/MAINTAINERS b/MAINTAINERS
index edeaf76858f4..206cd22743e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16720,6 +16720,7 @@ M:	Dmitry Baryshkov <lumag@kernel.org>
 L:	linux-media@vger.kernel.org
 S:	Maintained
 T:	git git://linuxtv.org/media.git
+F:	Documentation/driver-api/media/automated-testing.rst
 F:	drivers/media/ci/
 
 MEDIA CONTROLLER FRAMEWORK

-- 
2.47.3

