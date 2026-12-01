Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146562;
	b=e0cVL8ZB9oOibjuN/iRBQazmOxuvm8TV593liRV2QeuE1egr20xLAWK1bo0MB1iT74Lw
	 SOKk5e3Nm0xcb9/sNLmM9Fm1YbFKCoDsacpc65VYfN4jiJT5YbimHy4gY5iMF5yd+pF/1
	 CimNiC1un3hsKXBQORmB55uILOHU04jQS1/gCbPdVPlF2w8Ha0GAnvNGp7l0hnxfvuaR2
	 mXrW9BXhiGZiZYDbYS2pN+0/LuHj4pL8WRnLuMHZeaeupKs6DoNPEmScVAa5G1VuFzIvj
	 9HL4IrUIJQ6yRU/dZvOwjCoMs7JBRtgwlIQi9+ujOHzz3S9tzJtguHgaL8t/49hzuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
	b=m/8TaT/7b3hgomA23P/NonVrR+A9+F4um3x45pAZ/hBqonC3pddEWtAieoy0Y7ydz0O1
	 c4ZyAJFLFu/y+F+1HWDgMSp36akq7bMnL+vgbxCRfp1JgxtgelnRHla/xY6FwMHHkQTdZ
	 NF5c5g34izeDkE5s5M4+dEE3/qp26FZ3cbOYKYcKiBnZkmZJKc9H+XR3bTFCk5IDzoQZl
	 ms7if2lPM0Cmr4M4DNtLplnEbYiblZv/Fn9D+hiaRUlUpzkJA5j3qQDW8pE5Pk4p3TiSs
	 rt7Ty/TL68QQtPnWIGBuZbCdGtFlqo9SrOfmThXU2tRe9qFxL403r34NGQo1P2FcHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HVKu/yMA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oil5NRrx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B28606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B28606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVKu/yMA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oil5NRrx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1H2qho2263368
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 17:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HBV2qIIvNDm
	pDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=; b=HVKu/yMA2pGPuNJQjuRYPcTJ1o0
	hvKiHLAU8IJwc/+xzAR9okGEZWeeTzcaBy4IrnK4XmxZFLCXm4MuOdPMivMJr2NL
	EpWCfC1+vaHo58EAXv6zaxs8fTNXaqY9EKVi7FFYiBonmpwHEO5l51oi6x2t206V
	wrwAFO2LMZ12HfPjUu6MVnUcqQHSobf5p4kjKkABA456QG+WqllrPhGnv/kIvRmC
	BLg02oWJ5Bijy7xU9h5s8+Hzjd8zKyfq5v8W1+Klx0E8VKEX6lL6mBGgmzNgVRvs
	OanEJKEkkxm81sPfRd4UHC2ofg0rpqvSDD9++albI0x9xkI564teXLKG/eA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vg5ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:36:01 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2d7d7608dso7161082137.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146560; x=1796751360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
        b=Oil5NRrxhuWYwlySuPHbYkiDj6Ma6tlogJI7xQ11XxlE9jFU+WdMUbx8F5Cc4zjcpF
         oxGV0FlsgoZTuVVGxz9x0RCAh4KshvTq5FTQ4wah9dp5Cs6HNtZ1YmSr9YbB448BDb8J
         2XBNiy8tdP72I5npPfXxrEtWeXkEEiAasBiN7ekISgAmFsjQDyrjr1ddaiib5zv7jylP
         lA/7toxXh+m1BPxeqMB7jGk8C8fRcLKUgoC7wNfIacuMtgtDlsW3bE5o5GKCegXsY9r6
         iCi6ETjwUfBDWdbeMDi72gQzP0Ah+i4eugO8XYvg1BWYVrmgt13epIg+Pkj88x+CLkNN
         Nr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146560; x=1796751360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
        b=Ow9x9dXsSnDbif2UCHWHuzHea3GSEaCnyr0El4svAgyD7pqbHA1iW7iXLMNi26uLXO
         ZHu2d60hx8Phygny+FpPDBk1r854YrbBwEDuleW1vlMas8S8IiVdtw6xIzQ9RLOiANlV
         VF0CbAVFzcpzh9cS/VszRdhJ9Oe9sFQGjg9QWTWoI4YBB3A+NPYuFj6KMvT+xuQqzbS5
         feMi9auJIjqcB/u1M7nWSHfAcbDsVHmu3d496e6gW2ie7Y2CLto3Jf+VSOfoHf/hQBXC
         jmdbTYIffV+3yRG4vdztEctvCOmoZnja5BudTRZ2Za9STDA4joUyPJT6wg57LQBo8FsN
         pP5Q==
X-Forwarded-Encrypted: i=1; AL+hErE0CqyUq6h3ZL9bQhQ07y8o1MxLpJKPWnuq48Yt4jUvQ98u7s1umAYr+ze1LUOBuzTMOHb8CHFPw/okt8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U3EchdCGaV9W45L7ZOaBLi42OHjApBeRBX9Wy1iDyhmShFUd7
	LlO5wna3HNJ6gKI1MR0lhwBgoeSIfNH+M+BelSP9WVmCcfCmri0kdHrhom/E6hjajLgnFBD01xV
	uamAckjfHVXZJHgX93V1OeCid6FqZ+fKiG3aF+SAgUzN+EHP7IAPbya2yjFZl1IwDhwc=
X-Gm-Gg: AZFdTZdm5Dllk526qg9p8PB8N5KNd20LVf5jDBxDz+Ri/bnzv7x5baM8UZAsJVmSveO
	EC0ZNF4En0AZoS8jQNeDWiQ1ZE3RQzkIMhsmfLX3I06veSV4RYi+dTn4yrDfjuZ6fRRIRPW5GpB
	Q+sMjqxInZcuENPtZcVgvPQD7A0wpfo9L9stxe2+slgOdyilBi7da8FNcjF7XWxsAWOlBAg6TXb
	7MNf5FJyFhWYKatbMgb1wGFNOZYwrdnVetWkQ5m1ts0g7kCrVacBAtwMdg16ukE+q7XRHV+Viw3
	T1LDc5VvXLgEGSkfNQMYlIhC8WEmwPopclZK8oF05i6WiXVfG4oVIu6tw7jRq2iKty3I0BRD559
	Y+TTSo/36e+2cid6SHGT58kFxbqkuD3LCCJaPtx+P7aYcjvseRkT5nCJHPumzWRlTUyjuU5icy0
	1rBRQJ
X-Received: by 2002:a05:6102:4189:b0:7c3:ac79:9b09 with SMTP id ada2fe7eead31-7d7395b0aeamr24256674137.30.1796146560215;
        Tue, 01 Dec 2026 09:36:00 -0800 (PST)
X-Received: by 2002:a05:6102:4189:b0:7c3:ac79:9b09 with SMTP id ada2fe7eead31-7d7395b0aeamr24256640137.30.1796146559771;
        Tue, 01 Dec 2026 09:35:59 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:35:59 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 1/7] uapi: virtio_ids: reserve ID for virtio USB device
Date: Tue,  1 Dec 2026 18:35:30 +0100
Message-ID: <2f8bbf4790fbcbcafb646362290365c87f77b28e.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com> <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX4ozyfOUMbJAr
 DmPmwK4VO1oTCRKEE8CEVUKKXhT2otqqBFjxyWR2uV/sIX4i22wB28l7Am6YXjdaGidZxq2tFE9
 8SDQV0/OogFsf7xt7xsudTNG6WPh87srq3MiOaVfl4z021QjYyc8x/WkHnMTJH5jSEjH+4XlDCZ
 ZzPcJ2jJDy/ukKhIIHhkIAeta34n66hVcpNNWxKEUuYxohwwc9T5NszahB03uJGA9B7aaL/VbAf
 YzCOzfF7w+Hh0nQ1muKPM7+u5ozOSBTY7lm3HtqzJIkdoukkLSAj5e+nfjWQiwhQD3rFL6JwID+
 PRo+e8nDoHyIce2HKu2LG7A/GemC57+QLCzBhQmcymPlu5ihtNK3uri7I4cbzw3aryMfMegl2TI
 VQOXQP3CM4U/yYz4GBLEUAfangSHZqQyVbGgXgkI3wwS/EzvMKqEAAyMBIZI4m15lIsYtHrTWej
 UmyxEpdNvueaVDBlcFQ==
X-Proofpoint-ORIG-GUID: KuwrWGKfVqmq7DEJedf-BTZWJhgXb8p1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX+9HMH5PBaNBS
 thSgDwT7wDJvWu8wNHpy4Y08kYmlECfov5Ny/ytE2yQ5TXu+zkn4kiBoEnI0H5VHd8dt00XWpW7
 4xn9vY/YalCLbPm/oTxIIOJ/Gfn91og=
X-Proofpoint-GUID: KuwrWGKfVqmq7DEJedf-BTZWJhgXb8p1
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f0581 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Pl0MSoM7mtt0T987DMgA:9
 a=-aSRE8QhW-JAV6biHavz:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Device ID 49 was reserved for the virtio USB controller device in
the virtio specification [1][2].

Sync this one addition into Linux, matching prior precedent
(commit d5a8680dfab0 ("uapi: virtio_ids: Sync ids with
specification")).

[1] https://github.com/oasis-tcs/virtio-spec/issues/211
[2] https://lore.kernel.org/r/20241129111325.952-1-quic_acyriac@quicinc.com

Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..a3bc54602679 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_USB			49 /* virtio USB controller */
 
 /*
  * Virtio Transitional IDs
-- 
2.49.0

