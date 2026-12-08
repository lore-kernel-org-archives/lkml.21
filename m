Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727867;
	b=Jf5crVndeb8uPwPQsr6cPWJxAdyIxA3BZfL1Zumzv/mUtaKre3aAmiZwxvIMSsXzcWl/
	 ATsUIwLxsVUibiZoNEIi3Jz5prNh/FeMdBCyeHeZ77ed9JgRXdHubpocxJ1/tvzPcl98c
	 /1Wnzc0N2Zohzu4HDCbJOH1k1IuAw4e3mJgkXymEeILtJZ9EX/i4Z7OKWiBGz67YfF23M
	 nT3Z6LV5iU1kYBtMBHw6zjSyWflD5ink/rnm+VZPHWuyGNsSgp2yIA66fkTSLZhhFlSXM
	 7U99V37U1zkKUED/zJcYzan+tEvc71pQdEkMM74Gf/qVAjiRLJ2/LmnOHJk6cljrvmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
	b=XGOir9TsMZ3UxucGfBM7zWa5lJVqlNU/BrtC7X/LajVcz0kcPRfQdhrBaGBKgU+lTsB8
	 8k3YZ7VRb/W27aMz5KLMWqUMBMtOjNsbAWdwV69I5Tg5zYZw3/n0i/okwHeHbLfsQ/kQe
	 V7EY4FuPgnD9K6BvaDJA2O0mJfshisHNmTnjef25ITDwYH2ZCJNQX2wKzhrHBeUJvu9bT
	 A53EZgFupjNf/l+X9HRihFJU0koBTkbW3/fRXx7o9eVT2ASevCrJ25O0TczN2e4z2VOia
	 Ycn1O+FjvY2GBU4DLnFE2Y7CWOJVY8j42nxmNh13kh0Sn9Yz3punDFXzWF4dyb1hhEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Xm3/TwHV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqrPtHKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACBE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm3/TwHV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqrPtHKT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gcp4135846
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ij2Un8zbar2eCykPXjaqm3ue
	UOLbGZ1AdSGZbWW6awE=; b=Xm3/TwHVtYdDER99Ge6X6Y51WwVmCanY3T+6UMdY
	I9UWJy44HKMKbkN0LyEMMzndM2mvLbEKKvI67CL46PIMlR9E0z0gw3Qm3zuUr+QX
	Eggo5B0BKvzYy3Z0s7C2/a4jZkA8DJvB4xArqxYmxDpmaUi3Zxuj8jpZ5cKKguOr
	BYBaGvhW/5BQI4JyLCJ51qZkawsukKXONVOZsXUCcfjYmmB7J9Cy3/IJ5YBbAw0W
	5kVS/6Dy4gzPZG2ZCrgX5tLO39bmzSTZ9oAXVQ/HO0ciRJ8pUGeo5eDFItJT2/aF
	C3aAch2ZRScpKKnlVb0N4Ld1Xr9waUVx2Z4TYfJEqsa7OQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890jry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:04:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso144099285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727865; x=1797332665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
        b=iqrPtHKTjt6URlmMg7nU+DSUWjCwE0VGSQg2N9ecuMCf5TPEj+sEqkwZ++Ags3qb/Q
         l8n7nA3D0jWjFtpIPazumqsqP7GgsRdUakDQg8BvZtOOcd8w5DHba8NO6b34Dr0pKBOx
         YNIorPU0DgGp1bOidyXdZ6jSerXpGby/5SpVVamlLqghg4lpYxGP8QxHs3OfBFUqKaot
         mIprKVd8KMiNPT7hdk+I4oWlpQT1ARzACTEewHGwZ2AQ0UFE8RnHpUyyzNh2fQ4IezhB
         UglT8i+VEWp4vstLPwsw1yEC3/gDteexB4YOokJCPhXbiZiuHj5Hl1f5NIq/nFU37yRm
         L9RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727865; x=1797332665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ij2Un8zbar2eCykPXjaqm3ueUOLbGZ1AdSGZbWW6awE=;
        b=aDS5u7O9HECXRB4tCtNbV5LMjgv4+M9/8p31pVnh5JIvRorkU0jHpVyIC+evt9MzEE
         TLxTCtjJr0vjYg8VL3mNeIa0ej8C6NQjdUm9TMRtFcfc+mftLUcwkZXfYvguWckt6VUl
         d+NbNXlwn5llb0Ug13k/+9xTRYTYyAHDuolbSHXeGaZaasEzrubYJfHyFUnhlRDa8p+C
         gIXc0rb4e1Yl0Q/kKASZtMs6PeDuJy8KJbSTFfYrhOlMDCwQKFaXvg84tq0V9qj2oDTt
         Auu5xaR3zYvMSrE0Lkf4JMI1QgxQGk9V7rCOdbcaZnXrL6GTeRpI396jmmBYSLzUuBpZ
         naiw==
X-Forwarded-Encrypted: i=1; AL+hErF5/SIM4dDe5lZOv/8djq1bmcq9qkOFSalZevORjZT8VcofBOajiKkWiuV3uo51iT9Dtwz5foRzXjHeKnI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bqcGQWLHIXUd2y+Fn2g5XFbzZDDbDjL19xdK2w33N7IaVqxDA
	FOBUb1zcnAxqze1qZSsrjOJUzd/Qv2ln6/txI1EA3ziCnepZoy8AWHV3sQ32Qo7DMur9HmHzX7Q
	K9ai6reqRW6+nEvlgAdLmGMQ66RAKyRTPFs84ZFo+r5p4l8EbHGr32AX0gP8oFoQ1MI79azP/6Z
	s=
X-Gm-Gg: AZFdTZdB8sgODjiXZVRW+hwaHzpYSBA+esJHoT22oko7BJUXoLl5BxDv7DhpE9FRQPX
	maO3QUqc8hNtAOuzbHIe3jzxzVyfQQ+HQbhugihpjyXnmWqHE1PQicwnW6WyCvVAXpyAfxNlKew
	lJAI2w/mD3Ktg+DDz4k5wEpJq0hMvBhjX7FuHUca5annH+X2jPrCNkVsjB5DRU5FXvwXZVLbOYV
	aHSFlqiPe2vIO4srKQZdGkkAlmjFDwcCsZ5zLYgiGi3FDp+ZmCWG1AeQjeEL5RWP5WJMlZgUkVN
	6XQ7cC9Mydjlu4RgH4tRu/XF+zwI0Rnq2bdOE2UnI61GlH4RQziYwY/MHfJTd2rQnI8evOdtY8p
	WDLZE1DjjgVZ02lDlgqZU+fPYyEUXdjXoQU6e1XJBercjnsc7vL6Q8xgEw8RpGg==
X-Received: by 2002:a05:620a:448c:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94ab45d88a8mr356219585a.20.1796727864717;
        Tue, 08 Dec 2026 03:04:24 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:93f:4a02:ed99 with SMTP id af79cd13be357-94ab45d88a8mr356216285a.20.1796727864095;
        Tue, 08 Dec 2026 03:04:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bc9b05sm71764995e9.7.2026.12.08.03.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:04:23 -0800 (PST)
Date: Tue, 8 Dec 2026 13:04:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes for
 APSS debug block
Message-ID: <sznxqzsnugeqmj4u677mwg7lh7qbl6uxqaijwuihcmu6eaoixe@z7kkhmomayjb>
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
 <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-2-0037736dfbc1@qti.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-2-0037736dfbc1@qti.qualcomm.com>
X-Proofpoint-GUID: 55ivnb9Vzv6vGogNQ6cgxqg0tot7sxPS
X-Proofpoint-ORIG-GUID: 55ivnb9Vzv6vGogNQ6cgxqg0tot7sxPS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXxV4HO0noFfhB
 YFV1u6qJUOe6qZCARlUGecq9HqOgSx4kVCso+cIlnZ4m0fFADgYlvZAE5q4J7DRZ1YBwckYSEg5
 yNmwxiNMW2T1M7bcvQDM4ooUyQQ9NMS0i57Ak8rC+Urg1AO4l0maKgN/cRBG/POhz44k6ntcpqr
 lqRTnG5JEYl6ZWqf3OuZuXU1VW946JX1dIfSvfENedyvzwqVPEP8o97TsPUoeS/9ff6647rXFJl
 +gWihLAJVcof0+x0faO0HwnX88kh7EOs1kJWOvzO1lnVqDk9it9CYEsiNqELJUgb+aPlzQf6tEC
 hb8O8fteZFqIWOwppmvtRAvwxkkMHg2sGOZj6/B3Kx98hHr/D9IL+kjmucFYg1qvwZbXQgNmaFw
 VXWfg2L3jK15MrejTO94u8MNpBPv/IJhqUtZt4XqfQ6Fmy/nFi5C4b4Z8McEo2gXz23CzuSDhJe
 blG581gy5J0XPL2B0Dw==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e439 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=gMjD2BWY9IqokjSQDS8A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXwiM5IEixvgu2
 +EXCJSyKJsgo1uWnD20EI5J/T2wJyZ+3uvBvNqPQ2d3xFhNr95RdEKZR7RnPEyHxD+1rV02wvkj
 Xxx1BYJgaC87HKwOdiBlKcc0rwMZpZE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080036

On 26-11-27 12:37:35, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster0_pd/cluster1_pd domain to each of these nodes, so their power
> state is tied to the CPU cluster domain and the runtime PM core can
> power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
