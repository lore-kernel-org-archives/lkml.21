Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828951;
	b=yEcIcpxJV6AFPlZ/XB0jv+jZFCZEh3hc/Qz6owPfau/tjpBBLD5dgxWUY/TySCnchZx6
	 a8jDyPPLQrTPBIfvZEGjonW6ZlCSrxhjpWia8i2qCLYYCopw0fz/9Gvq+Ax5PlMzuFptB
	 7DO+GWkaN7UBq56J4LilUBo118kZJExgCLYUgAjWurb3fJTM+i6dovZmV5XxuVNepSU7n
	 heJGcVmP5tsgNcdNipvirGTJ76uTbBRCd6FNV9SP6dXLJSphpc8qIFIB4SO3+2R3YObCY
	 rj8isweDslV8Pq6/QwZfW3cYMfXSR1RIAEu0RSucHH0RqdJfhsTbs3fSGZSnU7/KDtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
	b=XpIK+y18pH+zCepCmxGZFZzuUbeUJthhhbR1VsraBT46eaDpGA32F0P9g5lC1an9pa5v
	 AZFTNhDWlZYJRwMev+C2EcqJaiq7CbmLJQZntDz3V93KiVUmoUIVUtzOcN2Zxf5kKHwnp
	 0rshCuC6lqzMGia9Bj0gmglqi5KWYSkkY2/6VLy/N/26LDfwxYTQdby0zlIzNXu3gju2j
	 yLG+a+KIdYqRjxsae1y1Qr2FdqFjla2gLKoDiuPkrgdUfyry/GK4vum4nNID6Yfo3Djn9
	 r8ziKpLdIs3huEggOvmBDspSbG2YYTVCd5TVADXgQCv9XfUHouqNxmKBIHUJ8Tem4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NOD4/ZfI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6A0606A6A1
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6A0606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KPDfYahT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOD4/ZfI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkm33088312
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=; b=KPDfYahTWIwEu3lS
	ei+89KmF2OiBQw6TvxaOAu+S0kIy1t4WKZY/HktPvoEUrcFhj5RwYWuymRJk985J
	Z6ZzZCJeOwJga5Nv+XUPu/NMRcNMuiZcj9Qes0jJzMQI4qgU2K+1quWgdgWUVlU1
	/cd0rojhyzu00F5qP1sVa25U1ZrFVobzBUdXusKFfH+6EWVpjpL64UUA2S+Z2cWX
	Ivm28Ru23ZrGrE73SE+D2uioKUGwurc1Xtm0jXw+hhbOYiUaLUiBfW2wGccethhJ
	7GofKCQYu88j44Cwfzfn/Lnbn4c4aY+wZWfe6BB8euN2Rain4Pp5yxvyVC6ED8ws
	d7kyjw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t6mj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:09:09 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso1526005d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828949; x=1797433749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=NOD4/ZfIH8dUcPuxHLE2cHezmMIxqPsB15v8Rj6XWZLm87IFPetiR5Bt/0xFDiemVl
         KtVhgwMgl10G7ZKpAB5vkF8yZkEooBszvnxa+sQS3qRSMWy1YkpqwRQRX9WVaDMT70le
         cKOUv/zbPtHL3Fh0LgyroekwaeiVi0C9kdwNTRXdEU9lr3v/2mG3bWr3RsZLGneD+RGq
         5OWXafyER8SkNdq+FS5MR7HEnXtHkyKf66MI71Hwo325NlX/TUD8hQwkn3tVXyLh7ciD
         oe2YQPvJHol6wSwmTbuSYKCQzLakqo2tW6FHREpf8BDDFlOrrw1eWpB2RLtTyvY76uwh
         iutQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828949; x=1797433749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8h4inwEdOV/iultZpSRkAgQ9Ab5QGfube1PhstdXHw=;
        b=ygZpodXW2oFoepebL5U7NUlfIWuKaynL2gPAqTMwYg7HgdsOP2GD4uaQcv3sER+snO
         bqTsT/tmjzz+EpPnDObrUjw9vODzP1DDPutGcNsJLhh90aid5VCWz1O7SQBl0ehmGm9X
         ud7jEEMkDqifykNgh0J/Cl9ZdjCJAwVtcMhtaIIeywj+JPV9KacndOvHVWPYvE6yO2pi
         0+AHeWrxpes9HJB0tJH4NZz0Hfs7OMwDS54zFbax1ZK8GUcSzdEbR2TuWWtHseRYS0pn
         WJxx0ZKmQHC7lGxH2X3bGiS1IZLYnuEKjG75YkyBmpVdDrQpfuNwOvgx3NCksOmj7/A7
         26yw==
X-Forwarded-Encrypted: i=1; AL+hErGF3LkI987ZEPPvDG75LmMsFdZqHwIHomfmoxji7msN5Hg+k8w3ck+XtLj4/J50aruCaJcw/rHYXxLvcG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yfabNlcaXF9nB8asX/oIS0Q+HFHQmv5Zgp++DHevn7nZv4Qp/
	m2RxkSeWocOfT+NXcv1mA4fB+1XOIJNqznj9ycON+OM9zVF4+yVT5tg+Q7b83Nr8lr0YlM3bNN3
	XKm7hhfyh5vUCnhrI8w6kLqKqzuiqgvnDzVBJEd2my8n1tI/qzcESdEIqjhnPMTqZb1o=
X-Gm-Gg: AZFdTZdSf1yIQ+H0xC2i8GZTDalKv0lQcfLLArwcg8jWPS11+5JHyJ//jWzQC0uVNnC
	wwEDf9n3iEkT6XoHpRkmib5qQW0CpW9Nn4f18hATL73rb+bDjwJMuUGszZU5QdHNcFAGIJAJrZc
	u1wml3n0iiyL5apYgi2rSQMOGP+m7dP370eOEMp0p8eXbfqq4LDc8emKni5rvgEFSQR+GCDKiti
	U/f8eNbzULGJAI5nlYoOaTLek8q1+TX6j9VuT7RfDPsgGqnTBx5uA5FTkyeFTbRFjRMpBXB5EBa
	c1NPQsLe0HWu0uXK6Pq6Bo48aFQKOR+UjlsiRbrfvz7iiwf6j1RZOBBetp1Vkvj6gwWDp85A3zT
	2saSsSsRZxRTn8V6BnJfSifByHZ3cqaSX475VhuoipgKiUHtc2cYz0TvAjj/FsVm2RhruWvjDLl
	oe3AfDqCIxEI8gtDJ36oZag1iE3FuG5XjsmGnphy/r9HzB1kfMcheWYqhIDbFnJfU=
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960355d50.100.1796828948630;
        Wed, 09 Dec 2026 07:09:08 -0800 (PST)
X-Received: by 2002:a53:d00a:0:b0:67d:d775:3307 with SMTP id 956f58d0204a3-6802db98d66mr960319d50.100.1796828947823;
        Wed, 09 Dec 2026 07:09:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:39 +0100
Subject: [PATCH v25 07/11] crypto: qce - Simplify arguments of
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-7-06fa78ed43f7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2677;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=aiKsk1GCZ5H375qlt1bC95jb6zC9DR1gvMgt0Qiz9Hg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW79jwqBCZXOoxPFeogOH0nvJY/bBJMC0y3oK
 Gw8Wt4w6qyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/QAKCRAFnS7L/zaE
 w+j0EAC1apQ4tKeTNmoMxwidJg5UOREsOFlZzHXXu/iBxObmMoU2euP4JbkCtfzsg9WL6wF7MVf
 TpxOiNyOToY5YFiOESbygj4AOiztfXb2aVL6w08ceqq+F5frEtLP3gZDVIvCeAzSmS1At2u0gBo
 yz1V8RX1XfeBEKn5TMY+1BN5nDOoLmPyZMH0YC7PRJidZXvQVm8bWyRavD5yfE0wRfOflUCNHh9
 xBy0sdpMDrNQPpcwi4nTDTbT39gw2dS1iQIBM/+yLhd/Nv3VYKSFEN6U+8BfxumthddnbtvfaCs
 RbEl54c59RWGM+aOethrmTpH7oPOQYerGp4GBNHdzz9FhEApeXZgP1izke4t8/ZnblZ7tu90b7x
 HPNdqulgskTaqngEiU+88YF2ZVFMagA8XoI+onpmS0iowYRnfWJo7xb9x3QW44MhWqTKxDgBMNO
 P0GSgHUm2LD1fP/+/cNhDL/UmQp7TsN9k53AsQzgPj1e7+APjLVCXBEtb2j+BdtrNZlngAqZPJm
 Twpu7woOd147WTA8R4UbqxzL/mzts1wQTUK9VN6XjBNdg3eg7oR1/Tki6AY3xhff0E8GFUxr5Yu
 X3c4PEqv/m4XPZHtBErMD4RX5Q51zeL7tDUuzQvAWY7HNv6gUUPVvDc/fM2T4oG6W4Rt+JWADhR
 Y+RD9vvqBuW7udA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: VUgz9HOP8lfF55l6p4qNWI7j-MkY79l_
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196f15 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ZdBjTw1RFW7DKV3ZWpYA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxxG1lUbF8X/a
 N0EjyvB1COe4t1x5hWfTQrBGVbcFdnE2MLwicaWgx6tmImnwZEaOrom/nefpDVXlOZZ+BhXUuEe
 IaqYXD0UPo4arVNF1CHdNRgGh7chH40=
X-Proofpoint-ORIG-GUID: VUgz9HOP8lfF55l6p4qNWI7j-MkY79l_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9D8o0GjNHo8O
 vwc49VxeMyO1jdRjD3LQV79IbVI8xx2J7EjZDO03Vi/n0xBPcE/9j/0jS8dmrs31Q0kbmaDNRp/
 1Ry6UEbwWeHxjkDOdOXXsVcEWB4rq8NOcp8uJaCZOhSeX1jKWjFpqQouHBeH/Gm4LhaKK77yqCG
 qkCK8dnas1EO1+IN96B6xX/TpxY7nGKM/aUTUyzIrhgD0JDQTjssSkrmXaInJaoZZ23mn1a9/Ed
 27zojzs4SJ32X4STKWqngOeyQqmMQCefgRPaJz65CQ5z6CvnJ740qwnC8OodryVN8JvSD1xklzP
 bnSMmQgDJCrKIKeCvXz6b2hZ5Q2034vKsXsTiDa21J0u0Q6gpSRGChl7SCbae5+ZekrxUPuQPWc
 Mclqc9qSFljbXNZBfwVQRoMuAbbTAVxRxlh8MwygyNW4r6isu6iM+GXxYsroIaYjqBJ065g+UJO
 byPMZsDL8l2c/pASjQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

This function can extract all the information it needs from struct
qce_device alone so simplify its arguments. This is done in preparation
for adding support for register I/O over DMA which will require
accessing even more fields from struct qce_device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 2 +-
 drivers/crypto/qce/dma.c  | 5 ++++-
 drivers/crypto/qce/dma.h  | 4 +++-
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 2f6ebcc722772ffbcb4e384097800dd63668c51c..29bcf770146cc655c1f608e6cd936cd6e4c0d0dd 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -290,7 +290,7 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
-	ret = devm_qce_dma_request(qce->dev, &qce->dma);
+	ret = devm_qce_dma_request(qce);
 	if (ret)
 		return ret;
 
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 8869b77484d8ba938f2b55be19cef4d1b70ef2c6..99ce93eac4d6e0327ec0eaa29cec206a3eb33c1d 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -7,6 +7,7 @@
 #include <linux/dmaengine.h>
 #include <crypto/scatterwalk.h>
 
+#include "core.h"
 #include "dma.h"
 
 #define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
@@ -20,8 +21,10 @@ static void qce_dma_release(void *data)
 	kfree(dma->result_buf);
 }
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
+int devm_qce_dma_request(struct qce_device *qce)
 {
+	struct qce_dma_data *dma = &qce->dma;
+	struct device *dev = qce->dev;
 	int ret;
 
 	dma->txchan = dma_request_chan(dev, "tx");
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index fc337c435cd14917bdfb99febcf9119275afdeba..483789d9fa98e79d1283de8297bf2fc2a773f3a7 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -8,6 +8,8 @@
 
 #include <linux/dmaengine.h>
 
+struct qce_device;
+
 /* maximum data transfer block size between BAM and CE */
 #define QCE_BAM_BURST_SIZE		64
 
@@ -32,7 +34,7 @@ struct qce_dma_data {
 	struct qce_result_dump *result_buf;
 };
 
-int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
+int devm_qce_dma_request(struct qce_device *qce);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);

-- 
2.47.3

