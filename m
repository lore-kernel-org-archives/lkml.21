Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641144;
	b=f40CxZgckhA6vbPLKcMrzqb8e4HzZbD7JEfUEsCORHFKOO+v0StI/WngZXYNkxjAhFZi
	 r0DT1sKj4MEVM/vttz2oTHC2eBZLrb2Y6/XjZlkO8o8Mg1+iiPUfKOH/zBB3n4q4gEP/E
	 ivsSAuhoe5yy73GxypWwoxzolVZU+xgM6leFcJtt/LNzDZCfFB+p+ySa2QopjnZDoWndl
	 pyo9g7lrWxBMDHgrxgG2bnXqYNjf7N14HH9YSH1XVOfUATR3QdR9k/xt5ikx03ciJ6sLm
	 5g+CXXNpEQAmf01M1v7hdB9qdjeUAqBittec5A9uARbVz2Hkm3Djs2NEomnGGwUNoqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=;
	b=5jIqS0+7GlGwSEBmq8/oJlRz//+p/awrMi1/X1KjVr9dqBARX8C4crbd1MVSQx+4f+6c
	 4nILekOS1gHLQ6RGa0/oT7LlKjMmozefXHkg+yeNlMu9/Pi45MQdVB2wZ8YXuZDCDrFu9
	 6sg9J9wusWl3gVEazJzBdjwj0uP/44ETQY/5g+U5h2YCFmPHs468hSk56sf1mUnuO/RBW
	 68A5e/qQZwBph+dSSFeScMsE2CaNrofxcI3WXqf4Cv9hgC5wWs0jt1Clmn4ITewayPAew
	 LViTD+q1X5tiGeiiOxyp/AoOUKt+Hl2tm+0r9UAWHwHolf3yisfEWRSC+hTgHSKkHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYQfgUSq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vo9M2ylR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B506B606A689
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B506B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYQfgUSq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vo9M2ylR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ4l42876572
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=; b=VYQfgUSqsmMKV19x
	5qG21bBeaknGeMv6vI+WYRhCn77QzWK95mfvhmIgzwdtalw1z5I5VLCL0HfHLhzw
	b7+tXuW7bUrwa3WV1w73BNcfIb6B96CzDaaAlDYb1DYRDgkgOBrhVwj9ic0VwKHf
	MMBx6dfhrd2e+qNaMPLWiyIlBYDn92b6Se+0Bhk3XABOUvvH6RcPuUMwpmEkcfN8
	+aJdQpFM9rqlgsOQdwXS+v2OpvFTQjcCHjr1BoXLS4SmSbeJMYLzFuTdYmLWpj70
	dlAX40xcC8Phyvv8SeLe3ADXcneflY2uCMEuGzq8D1Ji+QHZMZn3HMvpzOHN33Aa
	CoeY+A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau88yn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:59:02 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso3710673a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641142; x=1797245942; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=;
        b=Vo9M2ylRGmTlXSoLyNCtmtdeLQQVDpMfHjOXUQ25T0IS3wyOwfnpmO/o4662VxfJau
         Nt7b0BjilOEYiPFSwhcVHX487yOBuobs03mlC+4sX0vkVY+r+ybWQe7xlj6By1QyHXts
         5Q6E8NZPtRt6bIu5LtCRJkGj5A21i5iSmqrX1nrHxgnCGh4BqddENeHOF7ISpsjqDXod
         Mwv9waAfWSivWr5MNoam/kZKeU9/sZHZgphgCOzEBsBxxt3ekasblHXiNQkJnHjjyFO+
         WjZ2PkQXYbLNhy+YLNW48chRderZvx7m4jo94zJO07eYv5KGrJmfQjAxcnE2sGcBPCxF
         /iZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641142; x=1797245942;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2t9I97Ei3+9w74MMSUvQvZJQTITCvpO9h8gqwX2ags=;
        b=YHu5bczJbgnyRYuHFt8V4FAnz8te5Gc0DUHuH569EpHfQcRBwk0XeM4bNUySQUHb4E
         cmPlV9nXR5vyls7SwHqcxom02FPCv0NnBTlObMRmdFnP8g7sBW//Jk3y0I3Kk1wfCvzu
         CxFmL2hP0NZC01oNzB2MPRDHLXf1H+FcJlDERW6Xnzhf0orGndV74VG4SzNZn7dcjNbW
         kssNgoPnIYcGcFK4iOE4xmv4qUorhnxuNx4pW+hNTh8cWNrHZXgj8gg1qGXW3tiVUy/f
         vkkF1JMRC9neK+yrcb1LsN/cPN5+jwDJINAg/yygpRLHSxkGTC9fWi0ZZ5Lpjs/guAnO
         SN2A==
X-Forwarded-Encrypted: i=1; AL+hErG24WBy8XGhtlJT62ybz7iJpWUpDl/DfmJyWX3QLhcbXeVk+Q065+w7Qey1+udthnkb1DdCXwxncyTQMLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtY0TXkDbW6UgJThTiPvYEfJgrv2rJFMWSnObYN4Ip1c3goRZV
	l6/5R51u06s6RQHGhD6f+lx3OmnMqE8UvHbKTftRiA0ZRlYuI1js2tdj5yclDSC1rtt/EZ0DH5y
	plIM3hqc7yeDuKImwUI5oZeG13y6OSlCq9q0wuAdyK7kCy4Wx6DkyDVXMbmkGLxcM6k0=
X-Gm-Gg: AZFdTZf0q3R9yabLIDnEMlEBvkYVor48+6yAPYVAbrWhmqo0JFkt7AeNHBZLtzIj67U
	swLTBsV9hok/zrw6Ju94qcnEbKi09G60z+qIsK+ctwNBnqt7LcghW8Cx687ibfO0Fjbhcgb2nRX
	LFapUDahKnnOWM9bQPl0bDAnzuUg7PNlhuk4G6Cw70dFXKSJe4LUJYXXBNgQDZ6oxG5k61wxS9Q
	EmTEkx2T0aXs4UATWhjjWJ1WZsIz6slEo3A6d2hUEfrxWuBPmv3WWcRq0rA0VSmalQyAPYUiRRa
	o8h/gpUxbHll1cF6C2ri6O/ix84sbX2+fOeOuCV40iavhioxxRbpAtV42wf5kEjxTf4GIolRnay
	hM3kQwrh/xHQbRJGRb6JnXF3Sm0vqL6Tjm+n8KUWZQDTy86kJcLZWJ+yrjeCVcJFioqFiPl93U5
	7kCvZJ8ZpCLuOT5zY2hXlJyFh6ALpy/L7Y
X-Received: by 2002:a17:90b:17c2:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b5e0631938mr6393584a91.19.1796641141619;
        Mon, 07 Dec 2026 02:59:01 -0800 (PST)
X-Received: by 2002:a17:90b:17c2:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b5e0631938mr6393573a91.19.1796641141138;
        Mon, 07 Dec 2026 02:59:01 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:59:00 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:41 +0800
Subject: [PATCH v6 4/5] arm64: defconfig: Enable Qualcomm eFuse Ethernet
 MAC layout driver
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-4-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=1163;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=T5B07O+lXacyHUExYMlcGMdaLZyUidu190Dvo2OTMU4=;
 b=Y6vdEGM9xCfFjBLjd0rvUv30gmXRtKfNINu76hS9RTzKGHtfvUKMD+nADeRYLom2G7jjjf4Xd
 lBZMzjdGTbuCJ8nuznrqQBhsnDdvI/6FXLAlHBeYLqE9+UWYi4I1OZX
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX8fca3uTOY/B4
 yGDZBTBTZy1LfY4S1YhYi1tPohH/tD/TxGU+YmO19UjoEfN5GlbhKAoFuVFg5ViVks5A4ThiaN4
 j4IkbdQSeG1k/82/P45d0K+xv4lyKzM=
X-Proofpoint-ORIG-GUID: 4mMoP10vluHNmVvvFg-RSYRxk5CvH8Qh
X-Proofpoint-GUID: 4mMoP10vluHNmVvvFg-RSYRxk5CvH8Qh
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b169176 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tNUjHwjOoQRk4wCrrYAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX3x2p1xlKSKy/
 bvUXRXStDj4ORkHcEjAQl7fGe03zB3LZ/T71zzom6xyL6NUwXeO8W130iLFab85+eyju6ngov8p
 CVgWpxcPnwnvhs5jW7pnDFu05OmuMQwDtb37/jlU7I9wrnK8WoMi17fCQ6cGpOCOzSGF81+Op2v
 oUYAROrddCJQBsPeVMe0uvUCaQfg3mOeFfFDstH8hguHKV0qzScGlw3RfGP0GWO0tprujTyTBl8
 TmDuYvwQswJW+cBY/ivUAB82p7tpP7eoUkfUPcjfc6yxkC85FE+52d3fAG/5v940lkEzmnUpR66
 D4OKNdUY2kqtv5cgCBfZfY7oVg8SsBBX+i94x8YppP7I13ThZZMrKMsJStKXxB0Rgxk1pcJcdpa
 GE21qrGk2hls78iHjsZb0uerX3d908ztPW1QxMZCqJ9TSV5oIokXjdY7CfZXdBQCtgvobtnb6cG
 LEyzjxUPrkwCc2x26/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Nord SoC stores Ethernet MAC addresses in eFuse registers with a
non-contiguous byte layout (e.g. bytes 0-4 and byte 6). The eFuse
registers can be mapped as a QFPROM device and exposed as an NVMEM
device. Enable the NVMEM_LAYOUT_QCOM_ETH_MAC driver, which reads
the mapped eFuse regions and handles the non-contiguous byte layout,
where only selected bytes from the physical span are compacted into
the 6-byte MAC address. Without this driver, the Ethernet driver
cannot retrieve valid MAC addresses on Nord-based boards.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..cd11f9f29b27 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1722,6 +1722,7 @@ CONFIG_ARM_CORESIGHT_PMU_ARCH_SYSTEM_PMU=m
 CONFIG_NVIDIA_CORESIGHT_PMU_ARCH_SYSTEM_PMU=m
 CONFIG_MESON_DDR_PMU=m
 CONFIG_NVMEM_LAYOUT_SL28_VPD=m
+CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=m
 CONFIG_NVMEM_APPLE_EFUSES=m
 CONFIG_NVMEM_APPLE_SPMI=m
 CONFIG_NVMEM_IMX_OCOTP=y

-- 
2.34.1

