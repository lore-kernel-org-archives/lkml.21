Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809740;
	b=IysznWNP/iXbstfUgWwY83/kHqcWosc+Ia3r9/3kAC/kkSnOvYrm8ykIpZTbVFtCcPch
	 qMx6zsub1rx+DTAzSpnvv5MTi41wCzjEicbmyFjnxBI+cC3mc/IzMDnlrsUNCZpdjUcWm
	 lKIOHiao54ZltFEg0aj8iXGdmrWQ+XgRxzTO1Wvs+ASlElYO8LQhw7dGZJ3zZsi5RrsdO
	 EXSBvrbsKrehySBa5CLHDn1k+xYj8gH/r/rgKelOoxCYZ0Pmeek1vr6Kd3GI/Ft5a0sTX
	 iVnEwqizONRqKehFP72tFMD6Hmgr32sYO1RF6dQkL4kVceI005Khe+loJTx+TF4nW6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
	b=gI43vS+FK9QToeRUK6xHLI+wDvPDE3IdbnLo8tPz2pf6LEC1iLOPhAHTSCmJ+FZeJCfn
	 ZY5zjk4qBYi5YsjT2x55diYvj+In2Eo8KGaexgflxV/LSswT6Wmm7scU1AIMmA30eXVz/
	 CqPWnHJClgA5I5X4MCkkP/MbZfdCxYQAQ5tdlLAdzvMjTOxITMsupvsf4AmkBec65scKj
	 dftK7mxMuTVkWxLoVt6dxSaDWS3Je1HkanXkDkHrcDueRQuRJvDrWHXz7ycBS4QZa7RjA
	 91m+OxB3NMynX/gAVAIXtwfaYd6HDac6092abbGliMaW2qKkBqivTpp0mQMebK0GbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QFpw0xfB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5E2606A685
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5E2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MK0p2zZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QFpw0xfB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSKi1111156
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=; b=MK0p2zZqMh5kYnwM
	yEyAAdJQXrMNFOxNlPoWLvomivjMVXoO5dwoumG/TwzH97/EJyez9Im3T8I1Cw2z
	Nj1/YlE3VtjIomFz2VuKilJK8wDdTN5Euq/mWp79LcuqHZohVrn7E17YVZvoGu6/
	lpJ4dFswZgfdShIU0LnBohNbKeOtWDABErF63Jj3JGQDpsOLsQ+9nhq2QZEyVb9v
	l+sx7c4SPVvuzsAIQUPwf2G42xzAUqUMhAOyAuU28mHbPImfwW7gFT3wDLlETxfJ
	dulweTPeQIl2L/IHkM7bpl6oMNeSi4kYzsqiSCfldg6HA56cvdj+p3FxorGKXXJJ
	xFXF0Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1axt4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:48:58 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so542892137.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809738; x=1797414538; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=QFpw0xfBxHuS/XFJDbxtkVsHT3oaFnST+AA0Ygr8KFgvzwxy6sTAXMa9oix3vyPcil
         /+Nj7A33ikEasoO7DVpgG+b60bVFJeWT7b4jYo4MfI3c32hBdcfCj+XtUdeEIVQTQZmo
         3ceyXy6ZfumWpmN13bRpDfHgunmpzbJCQ3r7KWyfYaMyCuDYJH5MnHaw/76x3Aj4L5m6
         kgb7r8moq4nOHWKjnpYNAx0PUcHI7aGexhVRsBI9U51BLWqdwBVyxP/RX8gpL3B3C0+b
         NnLc201jyc5EilxoaZNHMzim093PZlmBXhGrNNCcvQCnTq00fm0NTp4Kl9yNKWy2CFh5
         K1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809738; x=1797414538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWnqrXiUPvQZ3XkzfSK92GVYAfBrsMcirTVU5SNj9P8=;
        b=2CRJj+qJugj6tvSZAkFfbVs2EHRsgaWg8xuGl6stVbIlAx77dokoseVVNrNF7hYqWk
         03NXLwlf//rLEawucqRSjjhaqt433MzJoN1lFwzsSjCRvmbV7ImhDugRiA1Ywyd3tnMr
         WZd6oH+7TvLm0BHK3hWgw/RoNGZfey84lkc1Yz+0JeIEFKm2cGJMs7TZw0FY3ije8Tfs
         QQOaNf9t4jAXWHfY/n8/Mf6iYdcFX6CP/ziD87nJT6fcs3FBUPVKhD0sBcOGbmDOpSL0
         N/Z7wN4Oeu1Dvaa918wCQiVm3pEq3kz9rTiu/31/4BryxwkH54nxElJWZK9kr3/f+9+v
         3zSg==
X-Forwarded-Encrypted: i=1; AL+hErGRF1B/dRL4/pivlaQ/LsOf2RN0IUPPqfQghhiUMg2P1JBs87H+h+1V2slohF1IIeeJEWGGcWEhSXF5rLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8PRRCMBce6atlm5dDoBhgkrOoNnVzrv1SEZxlVQTl03jsGXZu
	uX9QSe7x9/n4ddPsaXGF+vAgQvcJIoW+qA8dtZ0NfSjvU6UBtrH+KdnQ64wDed/IWRPXBV39LMW
	3vyXDYZ/Rim6UCKfqKfRMYC6WVbF9tcpge7O4yAu1J4mxshC+se07fpqBln9w/xSpSrU=
X-Gm-Gg: AZFdTZe6WM+m/RbaLq6mdHyLgC4rCr/gwcBii2GMlPG+bQ+qwJCWef9k4J2MrKPi4YX
	bfmqQdI2ht+jr6mUFwS7UCnVdQj6uAA7oPy54MIbEZsNrGJIlIlF2kjg6GNODA0y5A/fc2w1q/r
	LFxXUSAa4wxgBIUtN1gZvhUBIE/rtHPXFojksttByxKhf+jDtCzzisQh81TpnzwV0XXmxguf7Jz
	gFuERBsr4pGGYV5W/8uQ1PJuk59cVkdYrpmpPDmcAX+xv0jJRyLpLK6kfmvcQ+1fBeqmfoPKFLw
	UntJmYVg6ZvdBBpx8DuW34uwmhfjDKoQ1bL/ww78RZXdcW2zKi/ScHxinmuZtXrd9eRVmcve5vu
	h8g6iu91BZE/sXaEvAIe2WaKrsCYohtAD1vKwJ/7832BOhU1dH+RDDVxvmCTk7Gi6BKQVQWD5vk
	0pPgDBaKXxYt5BkFaxvpR8O86LpuvQWJpTkti4Ncrx8HcvfaHs5YZDDv+8wwxS93w=
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609063137.12.1796809738135;
        Wed, 09 Dec 2026 01:48:58 -0800 (PST)
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr609059137.12.1796809737755;
        Wed, 09 Dec 2026 01:48:57 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm4888695f8f.56.2026.12.09.01.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 10:48:43 +0100
Subject: [PATCH v17 1/2] crypto: qce - keep the device resumed until the
 request completes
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
Message-Id: <20261209-qce-fix-self-tests-v17-1-7845dd46b078@oss.qualcomm.com>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2329;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=30DV3TatmaJGzEBckzy+MzOTswpOTB/KBoBu5D3va4g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGSQFqrv6/Gnf/h8X44wbIQVYABFRqQYYiY9+b
 3VmMm2jGKOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxkkBQAKCRAFnS7L/zaE
 w8TWD/49A8bdCirAaTVnmmSPD3IqXtLueWwz/daOn3qVDvVZDP6k6HZg6IIUtMjgUwy4/oZluPb
 YM4EPizT6o3VDMb2OyRU5XM7mSlpz4XZwdRfWmV038yP+i+GdvFvSkU4sDIIfZAz41/4Wr0H3gs
 /BjU1IaQ31ZFnR98I9iLotnbgzBo5zp6j3ytVi67osgPeFTkz5sktvZ/JsBRLBqPLQx1t5sw6uP
 Qpy46fTALmFFtb+8lRXBZHfxnQNlSeD0AjlPSjaUJ1r8PrmCiTKPcXFeLJgSDGof3j6eSNSSfVS
 4qnRPQpIai0yd19gTGX9hr5rcVU1wdOCG1PJEjf4jVadtcgt8VIkmm6mguVCdYTdexsIN+CBulG
 29VMfEDCVTjKBhmtpD0qYjNRtjMT0J9S/EK8uuED6C1neOv/XxzSeQowOIgzCmEGP9xGOmKEySh
 CRDsvxyl3RB8+Deh9JKdg0QahG7OCsEEOxgnV2HQm06j9LjxdjR1IdJc8PEjOqfgt+ngL/sw2wN
 /nnTng3Xn/jOJGSwHtp//AGDvaYmBVHz//nYGs3P6VkaxIuGlFPgeskIPCgv0QddKxJ2Lwdo6mW
 60FPrrs7ba84o+iG6HfwC+cIfeOkuloQ/08RiU+dhfkAIpfwtv461fDOThqWQBrJAiHZ3u2UYJ/
 GdKf/wrGLrjtAVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: wCYZQecqhAckzUEQKZl7-iH9DhTjnUEO
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b19240a cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TP9iFuVVejLwt_J5TtEA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXxW0qJCXeSL++
 02XL9lh1+4paB0AzhiaCa1yXFy53w0e+OzjitMouaOiClNSwmjMsUmmWUo611xgbvBkRV5xS/uv
 WzyLY0oXedWf9QWueYSLc//ejYerf0l32t/TJE5lKoMZyqHKZMN7Tj4zwsAQErv88KrZIQnMD5c
 G75X7149eVu5e84MKdS5P1AYzxH5NXIZFRXtSoqjLjrWjEE2H4Nn/w6J5cep3woCY4LAC0NxZNm
 nlzutisbjfePuzpgwGWIB3HIIkYUq+OnhBq9wxATPozxPXkxrE0v2rh09mhM2+yd54QvnnNokBU
 c9HBQMdUEQPxNnYvuxUKATudMsHfLv+D4Q1WqggCUFxRPG/s5AUOtSF/Fw+o8zWHkBemwoBuFaj
 A43WikB2YrjjM37ejLhSAMyCDxvcc9h18le9chiKQlhvnoj4jlN/d83J2Lyc56WE1XNZ55LSMhM
 YK/96HHwljYTFyuIuXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXyD15zslidxBH
 WEIJxn89fkyPIVPqzlMaLvCMhm9fxnh927TDOKJyowiLcrnNmfSJRpln12ndvE+CtE/0wBTiUZw
 84J5lgH0HF2p7arPruFgr1VnRrf/u7o=
X-Proofpoint-GUID: wCYZQecqhAckzUEQKZl7-iH9DhTjnUEO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090035

qce_handle_queue() only holds a runtime PM reference until it returns but
the request completes later from the DMA callback. Autosuspend can then
turn off the clocks and drop the interconnect vote while the transfer is
still in flight.

Take the reference before dispatching the request and release it in
qce_async_request_done() or on dispatch failure.

Cc: stable@vger.kernel.org
Fixes: 6f5569203bb6 ("crypto: qce - Add runtime PM and interconnect bandwidth scaling support")
Tested-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index ddb4df3d227f801e566422491b488c5fcb777717..204e330f530946988b831201c2165b8420f73ee1 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -92,12 +92,7 @@ static int qce_handle_queue(struct qce_device *qce,
 			    struct crypto_async_request *req)
 {
 	struct crypto_async_request *async_req, *backlog;
-	int ret, err;
-
-	PM_RUNTIME_ACQUIRE_AUTOSUSPEND(qce->dev, pm);
-	ret = PM_RUNTIME_ACQUIRE_ERR(&pm);
-	if (ret)
-		return ret;
+	int ret = 0, err;
 
 	scoped_guard(mutex, &qce->lock) {
 		if (req)
@@ -121,8 +116,21 @@ static int qce_handle_queue(struct qce_device *qce,
 			crypto_request_complete(backlog, -EINPROGRESS);
 	}
 
+	/*
+	 * The request completes asynchronously in qce_async_request_done().
+	 * Keep the device resumed until then, or autosuspend could gate the
+	 * engine clocks while the DMA is still in flight.
+	 */
+	err = pm_runtime_resume_and_get(qce->dev);
+	if (err) {
+		qce->result = err;
+		schedule_work(&qce->done_work);
+		return ret;
+	}
+
 	err = qce_handle_request(async_req);
 	if (err) {
+		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
 		schedule_work(&qce->done_work);
 	}
@@ -155,6 +163,7 @@ static int qce_async_request_enqueue(struct qce_device *qce,
 
 static void qce_async_request_done(struct qce_device *qce, int ret)
 {
+	pm_runtime_put_autosuspend(qce->dev);
 	qce->result = ret;
 	schedule_work(&qce->done_work);
 }

-- 
2.47.3

