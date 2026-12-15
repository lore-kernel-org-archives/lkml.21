Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330317;
	b=CPU++0pie10vXom/ezommehTj26pY6tScgyrdevS/dzWpJ2P3cKD54JYXoU/wiDcSgad
	 8lxiLBLtoh4NAy0iGcIGlJ7mwumbgGj0OFlbeMEvDojE0LONMBmabvp3TVW+S0rtoCE2I
	 ++7DZfn4yg95h10P1n1egXUfyV8MPKlVJl7ckkKuSOq2bf/6EwKL60OwHI6Hi3jK7tqQE
	 RUONB5pTo485nCBQWcVV5ejbDcawRIZNYus46YfStzziDM+ddC2BbxGkoRve02XjFlU8V
	 WZTbJUduNvQTMZIhNoWKEsgiaytUl8NuKFX49RHJ82jOOq6jeqYxrsvl9/28lyaqqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=;
	b=BPusf7MvAJ7nYzoGI2V8Lia+yBb2mF8GjnguRtTIcBfE2crlHEwwfHFHSMCou7pPAJgL
	 GrceSuJ70rAauwSake12gF4b1qOwxGHNFO+zkYJolLmRV1xxI2XVV3dy1VEdMEfcgojz3
	 FvY+ujGOIBhbh0DExmhoB4C07R3RQI03y4g/l9DqkaMPiPNro73xYmOknosQr6DyfKJDF
	 XnIJFxegH49IQ4xJ6XqegXgPyvjf2GtxeAIDNplRTQvToX9Y6oqyuVO+rHhNu95UwC4vW
	 yYwQozwQz7+QVQ+HGUNyTuPZQqgh4nJL0jpvsBmg3O5NXNSvEhJs6IGsySAgzLXB7TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkguzN+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QzaEhGlp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56DE606A6B4
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56DE606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkguzN+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QzaEhGlp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U8jC2434314
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=; b=ZkguzN+qZZnBlXax
	qN99H7SLqKlDNU6jTsjJeP3B+Fwtcm9HgniB9aHYmvQ7bWcve6DKMuFn1bCL3R9U
	/5muDspTyvPPdb/lBxzCyHRRITtB8YOvfcUoVopaHHygzM2NkatT5BSq7BJ4P3F/
	Gay1FNm0yGZzPD9wG1VEarhuy/8a3kvN0SBaqPDkgo+td5NPBxkr0/c68fZH46xc
	3oyyi1/XYwH5aoheZPUCkQQ8eltGqJ33E3nrQtMCXl90vw/BNQz3IGoR0vHHsSDx
	UYgRp0xBn6UuduTAdKLQyAUtuJ9m+I+E1GR/7iHa5p1R/gXittMtR0VK+29+r4to
	0lbdHw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0ss7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-537548d4bc0so11685161cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330315; x=1797935115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=;
        b=QzaEhGlpz0Zys5hw09rXQuhfgX7EHOt7r+EJel2pcQTak7DQHMRsD0iAy323/EyBEW
         qJnN2pfENwCr9NlnGTuvHY7avpkGNytPgLXTLfMouob18WGKhQQ72jV/MVY9UvCf92tX
         R/kW3cDyz683JRb1vBk6wrLVd5deZjVAEN0VemgRP94fTZkW1K+6m6q3wat1aarJJzqS
         WMXbbvpG2ieqO5j89Z6pZ88Ve6Rsu4HZ0xFpU9JkPF5y0YmpVzaP4sQzNrzKqM3k9or8
         XGIiZ4GhrLKDwiupx+/oxRrNbX3qj5S8AKdVruD8tR2yFdrFFS+P2tmDWPTVipo9OkNq
         kPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330315; x=1797935115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=;
        b=Puwk0nN1KPnRvfYwZzOlBW8hsjuhbsMLjiDQ1J+fHbuZhvLwXfPjxUIe6Nw5imsPxs
         Pvg831ebK5KH40RURyqZZ754SyI+SN+M3TkYQuZ3lyzAt8nT/eO6k4rAIqeXwDWzc+wI
         jgIr/2BbPRIkgxMNLKsld620L2Wb0Tni14T6IA9UmjKEO6OBG+4x0pbndvtdfzXLTOll
         n529O4lOofNcjKk7Ljh1qOSoNY/0lYeA+lIsAJGBhKd6RH05aSyzv/Gn35Ao97/BUlWl
         k91kHpYVVjA3TfqqU2G2bpha/XK8Pq6k1KNSqHv1bzREyzbDXlpYT7q/Dfj1xI7cWNfO
         Ytjg==
X-Forwarded-Encrypted: i=1; AL+hErGZA8XHm+7Prtxn44HWLyv9tP1GQfemrbOvkjX8/gjerWyWKjY5XOqWHeNQRa18B4az4PoXWL6+J5FUHYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UE4qk+Tsh7z+gWZOa8M5o3OQFmXdURgOpDqrFTrA19jsOZdhj
	g76IAIhJ1EgENSfeT0YDclO2w0VOIogG0UPXrAbFxAAJeZxoY9/T7HbB1Drt8tdE0BBYIH/qJ5A
	RWZ89PlDpEj54Estcu5J89xaOyZ9YdAHfVyNkCMM8ZaKARJaH2dV3JVKKMfUI/ofxOrCRNUPoho
	4Mug==
X-Gm-Gg: AZFdTZdl+XCRUDAbfA4IEoQJL5q8FbG5F2QWtknfFAEg/I9r2aJqF6MbLUmWJd7Z5av
	BJqN6Ee0cfEgwORCteeiZnptBSxbK2bTVe6Mnn/G/9itU/VA515HUzze0fY8/4v3EJe+GRVrnAZ
	w3aQhnfE8Cevhvjopm98QUbPTHs2xJqs3pL5FuZ9lNmBGfiHdCUqk7qzruBgBf2Im+JYHFR72uq
	H+cznmwtHAK8OQwWtTC89uDiqGqvWC9pjVOXOOrsszPEcCLqrWmiu3Cpg12cKPIqDw8csiddiOv
	TEWgCLu34ulVwcGqfxWAlK8/XjJ0GnL2ACRJZ8n8LfNl9B0z4PxZGCKzq5GSj6GFmxdnCCLGS8G
	Mpz9/cV2kQM4bxsZBio1pc3Yi54EcPf3yJ8uvhkyWF5PEge9id3uFgodvnNzsGHB6sLbxHn3fCw
	UV72AxAxHl+WpmbjLXoZhBOSsbA1Lh1rslzyLWzniTPHcnJ67uohlG6aDKUnUn7nnKqEkD/8iFR
	YJP7iPid2vmUojPusEoXQqW45wBviQZdtVTNEs=
X-Received: by 2002:a05:622a:e4c9:10b0:55e:dd6e:5e6b with SMTP id d75a77b69052e-55edd6e5fb7mr101402491cf.55.1797330314805;
        Tue, 15 Dec 2026 02:25:14 -0800 (PST)
X-Received: by 2002:a05:622a:e4c9:10b0:55e:dd6e:5e6b with SMTP id d75a77b69052e-55edd6e5fb7mr101402181cf.55.1797330314167;
        Tue, 15 Dec 2026 02:25:14 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:12 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:00 +0100
Subject: [PATCH v5 09/15] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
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
Message-Id: <20261215-camss-hw-ts-v5-9-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX88FkEGyO7n+w
 gDGQaNwbKdaF5Uf73WGWo4iGjU5ZUddWQOsGnxUB562zJNpw5S48wcELkgwMWEayCBO6d5In8Km
 jCuPUM4dfQMobGSoW00qFR8S0Z7KhrY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21158b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=q_A1cxkaZBfKfFhyi8QA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: PRTJ5paDf-JlJcp-AHzN7EG795oqKzc7
X-Proofpoint-GUID: PRTJ5paDf-JlJcp-AHzN7EG795oqKzc7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX//FT1Wysf6pJ
 yU3hKYr2pVGiNycBlmaWaKx03b3GG/+XxcnyvptNkmpjqoytyACKs+aBTXjP1UF2D7VTYaXyFvW
 /s5uBw2wksiIWimq5NhWS3tBQI4/w932LuhytOoo2+HEpSPeqoMNXisiv3lcuPO2GnGxpiEN9Dp
 clg5VzR39fT/756LSf0k0qu/BvRHis+k+rB8KHwIojYhUH6aeHZTZ8jmCm6f1cAfxd28H/Jn1rf
 gc4jMcxEZNmwzE/XU+oDgYhJa/e6n8PGLXI+YtZy9O8FqH91GBu0JkaU/76F4y9FKofCUad00l+
 z14uYJvHb/7Ap7b7Ts8JPPmdx/1eDARN0toqkwzmtegJZBUlYlDLOYYt97TayNe0YbS2DYsFV0I
 deyaYpk1lPR516NH8AkVGjMis3L0ieudTAMhrDFqejTDuvvWTqYRVzSFvczyozxp56od3kwjMo/
 ku2d1oibHVAGscq1DoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

On the SoCs whose CSID can track the start of frame, the buffer
timestamp is taken when the reception of the frame begins, not once it
has been written out to memory. Show this to userspace with the
V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
offer, it is defined as the start of the exposure, which on a rolling
shutter sensor precedes the start of the readout by the exposure time
of the first row.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 2 ++
 drivers/media/platform/qcom/camss/camss.c       | 6 ++++++
 drivers/media/platform/qcom/camss/camss.h       | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8daecdec4636f91ae3153d5c9ab70d32..1c07af98c9b5f19ef07b52bec0f15b50ee69a4c9 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -717,6 +717,8 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
 	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	if (camss_has_frame_sync(video->camss))
+		q->timestamp_flags |= V4L2_BUF_FLAG_TSTAMP_SRC_SOE;
 	q->buf_struct_size = sizeof(struct camss_buffer);
 	q->dev = video->camss->dev;
 	q->lock = &video->q_lock;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a0c0ae49ce2b39b10268369e1c824..3d294465e973a62d57816b176bb7e141cd740cd4 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5157,6 +5157,12 @@ int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock)
 	return 0;
 }
 
+bool camss_has_frame_sync(struct camss *camss)
+{
+	/* All the CSIDs of a given SoC have the same capability */
+	return camss->res->csid_res[0].csid.frame_sync_en;
+}
+
 int camss_pm_domain_on(struct camss *camss, int id)
 {
 	int ret = 0;
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..5a9feb54d6cf4c8f06fa3c5338ee1668f290e4f0 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -178,6 +178,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity);
 s64 camss_get_link_freq(struct media_entity *entity, unsigned int bpp,
 			unsigned int lanes);
 int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock);
+bool camss_has_frame_sync(struct camss *camss);
 int camss_pm_domain_on(struct camss *camss, int id);
 void camss_pm_domain_off(struct camss *camss, int id);
 int camss_vfe_get(struct camss *camss, int id);

-- 
2.34.1

