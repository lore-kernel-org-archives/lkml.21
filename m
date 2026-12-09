Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828952;
	b=zlx5P4D5ntlFfeTvbLJqsne2b2yL4alfDjdzMMQFFKWJi8TXe9GOwwpoagQomJOXguSQ
	 s7zlWBYARw6C4XXPH162ssunO0i4jOhOvTMIAko4k/TGZWcTyrFF55k2Mu4nkuzUAwnMa
	 Y6sDCNMDDew71100NK5GPnqIqWe+E4Aac21W1FWSBHd+BqJ61NfIPEwVTbouJ2NYiWnI3
	 45Zk+QSJjMvKjkuDDIyhi3l7QXK7btiBQPyEyUmJMiyMhB9k8BqLoCKu7cjVdJDE9k/23
	 KbusZR9G+elX/ZK15s5eASLB6/5KrWuizuLUlstANL9OuEUDgqz1WE5MNPuBBrw0a1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
	b=ZDPY/hkJZtCPtpzmfGaGCKwEojZeiO0KOAEjZI6G/WgE0KpQJrohxVjcNnvf1aOBdMUz
	 WJcn6h8RxkFMCqOUvTiw6mItxialZ8Xue0r4vF5nW2DFDDIFvGXCEmfT8mNUJIKYbBMli
	 aZoNHE61Y8bmEiVBYV/EFe467zi0rRd6ZxsNF79ReJzoDVL6ZDZeS4DqWVaWIQDon7sj2
	 lHErLY4euqxKfrNQ1WpmqBGN4KKVkMvzq5heGfF7JhtBUFYDM+LW6ywPCGbt7H/tRk02B
	 Cu4p+Dpalzy5wyYHIslSvx0cAlTD7vGUEOtGnrCfg287VmNbjnIC5ldxlnnld/wVq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuQcAy2e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bG+5YXNT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777CD606A689
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777CD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuQcAy2e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bG+5YXNT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmNc3088611
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:09:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=; b=PuQcAy2e7eqQ7yro
	kFIYg2+uMmgs9moAHy85HGSW034pwUbbxR0KxHQmcAa3x4T7TyL7BEEmiOUycEg/
	5pxp9GOkoM3jnkCkfJjQQecX5MqlFPtezlfBWE5f4LUpOR0HXH6GfL7YlUKDJZoN
	LWtyqbVSAADIuYA3c6lwyyTO9/ddr/4lKauKhflJ0xOpbfJyfLEX7TbKcPKemR6b
	vA0AIz6fTP+fX+n4aj3lQsr+N172xMYRTKlJdNNG8hR6pcWxuAAMEiQl5nxpnqe0
	blFfTLKD1T7k+WDB7t7M4W2x6Qzqoqg2E64EsfuY+laK7NcGzCWsdrkQOYvp7FY7
	FR9RRQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6n1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:09:11 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0cfe694c3so16655937b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828951; x=1797433751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
        b=bG+5YXNT516cYJ5HYUdaQlRxM9tVVYWPvUYGZL9Y+imkzZHzoQ1QqPtx7CuhvA+fSA
         IhX9LehdsTfyZmiUhqVW85nm4Bk58f3KE7owO2D5PS/f+rSJ1eoJCt4nyVyiBSxJrLll
         wx2qbzHkVyeKzN4qzXI1USfKtSW9y8BHbp5dPIY+T3GMD9VrbSJTYRkGAdPMvTQ//m/C
         i5apnuC+PQl58GG3UlbdyHYSgdSKp9/bVhRr6OsC/Y0RXcpQx3ZiFvww6zVAisjSauvU
         k/1UXhyneLLo0SOlM/1OLWJeTqY6P5qeVBkqJ/z9xsEQen3vtUn/rZ6RZXLmZ5xDLkCp
         XZ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828951; x=1797433751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MS61Fl3xuyd+Yo5kKy/U5SL3N7603l6w+vaCHLJTqIw=;
        b=OvddOlZ77NC7BEYS1F1XXsArxOEbJizBZ/ezyqmsuOo+qEjtCN4ElSFiKHJoRWlQal
         6wyFow0dZAI2V/GcyB4wXKORzhfw4FanIyC7C1ljIuubU4vbmGcJ4jF9EISueVNCRkMZ
         4ZuqT3CCfUmSZ8lxD3Bvy+7LHpazjVMCMaZpuEqISkkpo02AgS7y/JaESbUvV6X/Tw2/
         fERnyjq57HnPbbsIciytFh7Vp1puEzmSsyJ+5dlbYlqCD8fCx3Vsss4MXuvT1ktpfAYk
         gKzRkZdErhQ4Iw49NlNZzKS2SGqJ7IS0pb6jppOr8M9rJG7N4wKNRTZEn3M3o+VMQ4vE
         M7Aw==
X-Forwarded-Encrypted: i=1; AL+hErFHazZzlWig2sXIGOmz0lQyKBrOp0YrTQWxfwszwAR062RzL5P2gqM4MgRect1Eu7FNTTs8WyiiC4z3U6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wNPVfxqmLTCiiExq2qwAomv/46vy8NuRAL3a6UmFiXDDf4oe2
	4N4ujB+DSv5ec/QooJ6VmjKNzRVTsfB/lAKR4cVITqZ9wlo3xGGWvR1utGkpWaCVOFoRSsexPhD
	cSFi8N+yg2SfJ0b2AWiqIj8thxDwuVWNKfrBETmiabErC3m67aQSCjPb2Ne22HI8wlBQ=
X-Gm-Gg: AZFdTZeFCv1M5BVkZUbpUOnB2pPeUZSViq533D6iQfr1gB/o5ibDIsUNHXef4447Bik
	INQ1ivceh4ILuMgla4pyWAl1XkGlEfWZ2ygmt4/+71j6r9mx7goLzRYZUkSBWeto+EQHW9Grdos
	IbmR4lL56rANIxpTPsXUyqDmNzehm/gnYTaSAd8kg/hyJ2/3ffyfYrMI2m2UCvDxmWVki/5stCs
	tKruaLol1qByLEeSTF0RKd1ue6r5Bp+28JfaUIkuCmeNB9TSLcSoONHGhiIb+0ORj6xfCpA4vvg
	vDSCgiim7QvMQUa27f9YFGAx8K9Wq/Ia6xmFUknA8PtsydmWqYCHmNVN1EhqcM74qftuyidzb1U
	xGf2q5L1rlm/t1H1+/fKkNLx9wDuwHYkHxpINeuhOARf9GJKRyw1Nxwp4SOAlq3GO3eXHIexE6R
	S2D0+4ffwOfg/Zyrr3bcPAjOd3h153Tl502FqgpNRpptHV2OPX/EImjXVjjkJCZmU=
X-Received: by 2002:a05:690e:1c1e:b0:67b:e4a0:30b with SMTP id 956f58d0204a3-6802db06e38mr1540203d50.31.1796828950688;
        Wed, 09 Dec 2026 07:09:10 -0800 (PST)
X-Received: by 2002:a05:690e:1c1e:b0:67b:e4a0:30b with SMTP id 956f58d0204a3-6802db06e38mr1540188d50.31.1796828950287;
        Wed, 09 Dec 2026 07:09:10 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:40 +0100
Subject: [PATCH v25 08/11] crypto: qce - Use existing devres APIs in
 devm_qce_dma_request()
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-8-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2353;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eR8ZEiNqz5up/3ZWp0sRYz47U60mEAtP5V5AM3zIE/c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79A1KbtHTwAZ+hYgmVkooDxIBJBGY1A1f1T
 lO1ihpG9GKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 wySrD/4nWpNYLC/3HGo79JRvmHqP1E6Fj8yh9Y5IVdA7IzSaLi50ROMBKj37drMWxrSE7HWUDYW
 1p4yUUIJ6fngAya2lcZvLbNj+sJ4pV89VNFq38cf6mPFVz35m08wE0Yv62c6DkoJqpnMjB8HhH5
 6JTbUvdpynZb+Q0x29rb3MjH8s3S54VdIlnQk+yhRjiZhqQZLzP8n2VoUnCsnGwU5z6n9jCZ4Yh
 JF13M8U3Ox6A/slBV+36RPLkE3MIQAnbsCc4abthy9sKotxnWw5/kOmPlI3ZV6W+DiPAe8DJ21a
 opW5iy6ghDi0h8XImdGtcTE6MJ1MbpLie4hM9L2YG5yIRqkPysptzm+wzo032fFWL4Dj+VSX1z1
 ZiAdk/npQZ8+b4jB7HdfLg5dDzDTFBFQa73vecBa1JZxRoKJrgPGQYhebadalkHLfr1NSWAZvb8
 6Bsygb1NYHfisbyFX+d4IuPsqnGnyDAsb+OeDQPls7Ha7/PtR8fti0oHKC8Hw0b5yN2ARnUL4t/
 16k1WLAnI7kKv/SW9UPmVlM4GovqmUaqRhvjgfabvQkxbVNxqzDRPUjpt1/PAe+Gs7FB0ZgrbF1
 XgEuqzOtaLQ4dfu9axA2Tqa95f4n1i1lbT34BQcpwP5kUq94rx+8NXYwrLuSiSfaNWoSx2lsDG8
 repAsNEU+bAWMlQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: HBiD5qRcF1ZgPJSPAgLPTUh43OO37y06
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f17 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=r78XHnC5kAO70zNBxnsA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyY6ogqdStqtd
 c11GHG6/Oz5gFpVL+59cCpMD1xOQ1KDZo2Pe2cap10+1rQMPWIy7sBUwXkiKcT3SilcdF03L78r
 Wmo5REOhLd9JRJ39L/LKDG2D0e/Zy7k=
X-Proofpoint-ORIG-GUID: HBiD5qRcF1ZgPJSPAgLPTUh43OO37y06
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX1jBMdMh1MWlY
 RRgsBq+L3jvA4pBWolwTznSnQ/2+k+kY9nqpA0m8hekz42ac361dcyQsGml5Y7Gbbfyd+NIjrJQ
 RAKGDnqLh1KEnboBhG4ukT5kE+xicn0JdN4equK89ZF2SFQcM1Zs1AANQIKhD/Z+10FQqzmRdIb
 0Awf+qfRRoFu2xHfVSgIGJHMaoO3gm4EgETjd3/cFMHP3PeGFrU+zMiIIkpDsKFU51nxlJdgtCG
 1QiVnqnb9HSojU9gtVDWLub5Y4SVQWd9cnDIBn6MFf8bbjiWIWSrCX9VRNNUi59fzSv8I0AvRwT
 roN35Z2IrXcGRXK80octa55YstSrAuF7q4HzSaaypv/JnnE5T5H0Y+j7mESYDX75h+eZ2mtqWSx
 nPfVOpv2FfL3Yc0FB4O5YFi833eTngeMWUx9lqlWm6LUxc5qKVv6TnININbZKH2UBvZn+wrC1QL
 KNOhjvqmZyrrpWitMqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

Switch to devm_kmalloc() and devm_dma_alloc_chan() in
devm_qce_dma_request(). This allows us to drop two labels, the release
devres action and shrink the function.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 41 ++++++++++-------------------------------
 1 file changed, 10 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d..e424986f6040fe8ab705d5b15e14d110b349bc06 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -12,47 +12,26 @@
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
 
-static void qce_dma_release(void *data)
-{
-	struct qce_dma_data *dma = data;
-
-	dma_release_channel(dma->txchan);
-	dma_release_channel(dma->rxchan);
-	kfree(dma->result_buf);
-}
-
 int devm_qce_dma_request(struct qce_device *qce)
 {
 	struct qce_dma_data *dma = &qce->dma;
 	struct device *dev = qce->dev;
-	int ret;
 
-	dma->txchan = dma_request_chan(dev, "tx");
+	dma->result_buf = devm_kmalloc(dev, QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ, GFP_KERNEL);
+	if (!dma->result_buf)
+		return -ENOMEM;
+
+	dma->txchan = devm_dma_request_chan(dev, "tx");
 	if (IS_ERR(dma->txchan))
 		return dev_err_probe(dev, PTR_ERR(dma->txchan),
 				     "Failed to get TX DMA channel\n");
 
-	dma->rxchan = dma_request_chan(dev, "rx");
-	if (IS_ERR(dma->rxchan)) {
-		ret = dev_err_probe(dev, PTR_ERR(dma->rxchan),
-				    "Failed to get RX DMA channel\n");
-		goto error_rx;
-	}
-
-	dma->result_buf = kmalloc(QCE_RESULT_BUF_SZ + QCE_IGNORE_BUF_SZ,
-				  GFP_KERNEL);
-	if (!dma->result_buf) {
-		ret = -ENOMEM;
-		goto error_nomem;
-	}
+	dma->rxchan = devm_dma_request_chan(dev, "rx");
+	if (IS_ERR(dma->rxchan))
+		return dev_err_probe(dev, PTR_ERR(dma->rxchan),
+				     "Failed to get RX DMA channel\n");
 
-	return devm_add_action_or_reset(dev, qce_dma_release, dma);
-
-error_nomem:
-	dma_release_channel(dma->rxchan);
-error_rx:
-	dma_release_channel(dma->txchan);
-	return ret;
+	return 0;
 }
 
 struct scatterlist *

-- 
2.47.3

