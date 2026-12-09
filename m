Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828954;
	b=3J8e+GyXrJL1OUL0enrvUnw8TwaaRwP7CJt2jua14HQptZ2lBcAdWEfz3x/3vBnUVkRt
	 7Wfi+1MYaods+CKA67ZXbeTy4rb4GMQvuk/7CBqc+S9LLOGPepk3VGzGKl365pfcuGclb
	 +nYjNIbmL+fmUE1DTMBMUI6irnMEV+1/yXx9R1dlAwhL92mwHLv6nBJH0zjVriroNDNOO
	 GZtGyjAl5O3NTfiQRjLIs3KT1ziAn00F2PxHdHCF530igKlsURVrxnObA92exIFpxEEC3
	 hBKnGE7awl/PNGpFXEK0lg+Mz/Jz7kb5svbVvpDyuNGISwmm0hASjEL/lrGqJEE9jXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
	b=go7WilLPnwGvu0kMbebKEGOEqnMsmy4ivIluj3wxNIWCZ8D2RCBe5U12xN6Tj/OiDLX3
	 uEiid3ACQ4mmRyxvVXNKbalSL/SAhLwzO0lqPap+WA8AUZ07DFRerQeQG1u/2D0k1NtSD
	 v2ILmVzcVhXyX7r6ktR6WwLFz/cIESiWDkbsfhTk4HtP8rr5AaeygoGM3GxeOToM/UEgb
	 PnQH0Nxlk4xxT3JMynvNlUIWN87s6yhpAplEEIGxNCPX/ER818RolaneD3uDZ+ASC70y2
	 Voc/BrqvjBZPCmXZ80iqs7yIkJd5UUq1Q0gcNtn6BpGgsSgjOMl3D098h12G8f1Vx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuwU11cM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdPGazW5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AD3606A6A4
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AD3606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JuwU11cM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdPGazW5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASm7d2234452
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=; b=JuwU11cMXzzZD6R1
	pwfLBk+YWUJBYSImMqeFmyjKsZ2GDXKGYLq4gw0hXR1NpCM7SLYGyfHV8+k+LXWW
	Vxp3ARXENHcjYOCk2xi4/CD/ikxY7U29fy6N9iCNC+0Xen0nrT6n1rQ/PWYz4EKy
	Bqq38+GuDgc6T+qUlDT0eJq1jPwZy5TvMbc4v7SDrt8fxUJoH/sDCPIbPzOjYtyV
	zb/+jg37aeTqHdvU1Kz9KqbzjkcGTez4CYevL3CYs2249FjRHTAN78b/JksmNyTN
	N4JRNFeFEfse5e9HUJlrCTKg7ZlA7wDRhk6L1BokQJnas5XM785H5KXOmIyOldwd
	hOv5rg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:09:13 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso16231197b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828953; x=1797433753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
        b=UdPGazW5+5Cz0tQIE/rQFpkNXgSjsEUtf6kCNkttIMim5K8B8nc2SRRHQob4jSJ/xZ
         bjn1FIulc6qM7J3byBTHS0+zGTvaxPQ0M/OoBnd9cep8kDeT5SFmBKM1LGqz+PZpcDFQ
         4q9/ADRDxSvm2mlXVPl3Pf6+Utc9QR4+/GoH5YIp8ZPtkM951AYqjLMbfmHxEfb7rDzj
         E+ao8Mp/Jakgnos54z9K0H09ySDHzkGJeLwnCGzumPpQQvLN9bAJG2/yRw2AnKDPBiKY
         ZkuPstAO+X+lW27DXp+iHGrJp/FCDc9Lc6CLGxrnb23mp8oWaS6Mk8Ub3Hggko1r+zmN
         sKeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828953; x=1797433753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WUEElN+Bdgb0cxNoRhsvpPXezmzHn4795JIa4XIafA=;
        b=IY8CPVc3iDmWyx6cfNene5EuomMEK8+e5CQpJs8P96ZRTBuo7aa97/AsTL++yzHYMR
         Tvgzwg6QCCF8PcSfWnwuVBUqU7FDhwt8OmaXbTbDyaIp7DpxYtfoxZWHmXt84WWLvf0f
         RPwPTgpWKYItSref6TvEglKPbAtsSvM/5J6Ro0yECPbQ+o1C65v2ZOmFlGCmBK3H3Ud7
         qhM7rg7j1ZLuequ2sUcleisEH1eEFmu9FXDrQQ2QJpgXhuaQ5bzKDTuvhkzKzfz6zvLf
         MWD4YB7ticxsdnT+STzCGu1eOvMN3r2cOWh/A95Us3q8s9FuFA8jGfXAJ8v6iBZn92hy
         eynA==
X-Forwarded-Encrypted: i=1; AL+hErFgLsrdsNiOg961F+8xXJLGQ5dA1nH0ZXO6aaY6rEkrgRBYTt+6otKVJaSpQ4L9hcmZSRN6hYoX44hRzIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5IZkGW803coJ+To9Xyp3+GZ9GTkRTTzCVKd+z8OtGGRdsfMzm
	0PZk/E49jrRL78bahl/f6LUfvp2/l9peMVXsW+pe+FWy6rEXeS7n2Qo1KwOdpROI8G7CWIlDz+X
	9SAJ+C/iy7O0R06+55q4XWrC5cjCWiL/85e0qgJjuBaycvOHoGgYokCe+CpQPh2ieVkA=
X-Gm-Gg: AZFdTZchtaQk45cZGlsXUQbc+hgRDopF2GEtF2IIn+OAYOSG8QphgYvUUDT2JZ9cP/N
	K6kWA5qnKeRspB88xhhT4stc0ZNsA7X3+tjFlClGJ3jV1KoFJwo+4Y0zVG6oRDErGLBhitvk7EW
	OAeoINWLnl/UKFsPGokewld76iYHmrhDWW8G88+Ts+rsk8i6pGdHCrkQIC3cu7f0OkmvGJptwu6
	ITuJkvslxHruJXxf7CUs+dyzPahuRe5Fj0wyWhnk375UT6tqgGUw07BBkb9VPleAeiL//1WA0cB
	xjbHeuWk2ImLtBZReNEkoncJQf1gdPTfBFg0AjrTzHje43+lzkz0fNwyy/1WKg00s703QnpMjxB
	2yotYFjwvLo6x8mju4C/DnwaH+P2IQq3y4/Wlk7Qb2xdz035NvEID4cu8d4YbI9wr5z946btP1i
	Kiv2KBbnmBQ66fRWPDkYDtGC8XRSR70vXBt3IMAzMoryKrcqHXarEDxAF/WdE+TkE=
X-Received: by 2002:a05:690c:e3c3:b0:8b3:5969:f25c with SMTP id 00721157ae682-8b735a97405mr9125147b3.31.1796828952938;
        Wed, 09 Dec 2026 07:09:12 -0800 (PST)
X-Received: by 2002:a05:690c:e3c3:b0:8b3:5969:f25c with SMTP id 00721157ae682-8b735a97405mr9124987b3.31.1796828952421;
        Wed, 09 Dec 2026 07:09:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:41 +0100
Subject: [PATCH v25 09/11] crypto: qce - Store the physical address of the
 crypto registers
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-9-06fa78ed43f7@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1984;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=FCbapWxIJ8qgctByTLT4StQam6A2627gQ2yc4eMxKvQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79LC5LgAGcnCtNmNI/l3fKLT8a0wErI9u1X
 oGq/JvnsDSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 wyLKEACi+g20KBHsAcDlz3kcpWElAwsU1pQt5ykX3CUTUPgQwPsY6zKj7PAYcDhZltCixWfxNBy
 kNDA6eNqGYJWl9GZTAj/FrIdLVQ5er+8nHjZplw9l57QJH9vkRCGAE/BhX+CLHIhKSJtSrL5SDj
 1ajXZo5ZRuAXzHDEMrOJEy+fmIO/gTbhWSryMyHhbmEu1uuNq70N6rg0Xop+wEYlH8Bm89OpV39
 4yoob7LOSSq6A+S/CMS9ocm3H8Nw3G7mcTl+xYYb6zpumTVPfo/A88/+A5sVQj6hUwH+H3LBMjW
 M9ULTRWK2+E2HXN45+bv2rvNgdCWbegTEDqj72k7lPHBuZB0n0gz0t/+Pn3mFmAHyM/gaLakUGq
 ZTY48zssOGFtH4GuMhvL/ZgqGGCO4uNWmh12cPzX8OufvEOvwtSMaOOu0QtG2bAx7IAS+FIY8zw
 Yj6iiFKxFjwqtwMj6g/p8pUk719TdhvK3FybJioy5KzbaSla8ExZNhsgKqSklVgAzqsptLLZURG
 LmOwal3KK1aEYlxAdmlRVilrS3CC0trgT7xKk/nZVvZ4KpROSxwR5Z8b6txpPol4yfgNG6s1gkp
 9P/NE3hwpqFa3ayLcKVWFmqrRMOh1FmFgquEYPWfgL5yyL8ocq63uwvzHcO+c30g9+Axlhsrjyb
 Ba2y5Y1KJxi/pow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: NY_I8wglvw8TtNYQpSgfhPqmC-e1ZU62
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+HemNk94KZvc
 R6rlikA7YvwHpT/dMcueIxLnsva9dgRRPZpPYUaZ8TJ8F3Y++5QE0XPAriQ0FcwaaZazFMcyyxl
 EmYIh639SPEzzNwhYUQw3g77oNgpGtI=
X-Proofpoint-GUID: NY_I8wglvw8TtNYQpSgfhPqmC-e1ZU62
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f19 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IL7sIRrJYBl3fnX2S7AA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8iX9SAFwGL5t
 +6dzCvrwqb0VyFbrciP7PvOIAxYg0wdX18B1MOghKbD1xjTTmHSH3W0Tt5SSquV0xMmTKtuYjQx
 T220jBJCLU4ipp18PQE4t2MKWmdmq6YhUkJ+5BaS5sKdjqhejA8AcB9TmKGW0PbzvEkGvD1Kf9t
 kzs2T1ZiCuCyHqeoB3RyfrBQsgkHRqbLal7Qq/135SNJjxNNb1Tl6sAj7+HBhiNA8m1BcKOX8dG
 Bvad+8AqwQn4YURFLmga3U9YPGCbCnv3RIkEBtQNHMmU4a2HrQHi04bIskCGcetjEon2IhiWeyP
 mnER3ucWdOklXJO1EmluGGu80YrSxpm9EF5m62L+Rv9KjaFrKBbmEXgxs3AsjL1ySHxJcT+boHn
 mpkkjmDrgDRZaP2VxoGrqs/OC+W0BBqaf0DuzCpVxn3wE30wRo3/PSVgd0JpnrbjOOu2y4zK1Ny
 Fb/NN0D7uYygE1o4PJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

As the first step in converting the driver to using DMA for register
I/O, store the physical address of the crypto register range. BAM
command descriptors address the registers directly and don't go through
the IOMMU so there's no need to map them for DMA.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 ++
 drivers/crypto/qce/core.h | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 29bcf770146cc655c1f608e6cd936cd6e4c0d0dd..198b826a797444aea4523dc209a8f8a5e8dc0301 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -316,6 +316,8 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	qce->async_req_enqueue = qce_async_request_enqueue;
 	qce->async_req_done = qce_async_request_done;
 
+	qce->base_phys = res.start;
+
 	if (do_register_algos) {
 		ret = devm_qce_register_algs(qce);
 		if (ret)
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 53a6aa0fa71b337f28301c0093c1847e30ddd803..fac9ec80d8b16b6c842ed86d72518b1913c176b2 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -30,6 +30,7 @@
  * @dma: pointer to dma data
  * @burst_size: the crypto burst size
  * @pipe_pair_id: which pipe pair id the device using
+ * @base_phys: base physical address
  * @async_req_enqueue: invoked by every algorithm to enqueue a request
  * @async_req_done: invoked by every algorithm to finish its request
  */
@@ -46,6 +47,7 @@ struct qce_device {
 	struct qce_dma_data dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
+	phys_addr_t base_phys;
 	int (*async_req_enqueue)(struct qce_device *qce,
 				 struct crypto_async_request *req);
 	void (*async_req_done)(struct qce_device *qce, int ret);

-- 
2.47.3

