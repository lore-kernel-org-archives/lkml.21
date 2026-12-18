Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600366;
	b=oJO4JtMeb4OD+3bypxqAl08WxFUSUs2r0fsWPP3e0EgW4aTeMTgFlrKTb4gOOWHH8o0L
	 h+LXJKhQxzCUommGf3zc1+Rq73tEdEDmprrfRDy8LC+uOzS6+5P1G4X9+R7sh9bnH6ZJ7
	 E8o4gbuPIRw2DgDcBmx3b/qqSdh+QCpgB8vFqmM9uTvvI/07rj65B+vTLl8wsyDrxncra
	 KKs5Tx8IhQu/qoFi2Bi4Ua9OAzWUsl2OZ8TWWGpBrcuzWmGdj56a4Qby+5ahb7j9aRVDt
	 V0t0JEWVfTr7dpP/yp7cw/8WhKwpLcdNi1P1S2oMyY/cnQTOBdlw1FYIL2FqYgIEiIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=;
	b=SK7wBiZ1hYMmOqofoTL3dhPn/EM4UpOZJRuPBLmelSXwVrffEaB7wBHYav4+pLotaYUD
	 oOmkxgpygd9/s5tVFPr8OMxLqrDk++sBetB+KSo0UW3OndNftRWJqzo59icq+WvREeOWb
	 fRGBPXrJSmRJhW6queWffoN63VhuFSFuFvcUrGdxK8uTW8eM1X78SFTvZA2pf0XnYKwfO
	 AvNZfeKlRjeIFQCHf8G7jOcgOVGm1G7YSRsbxZuThItzYpgmqF94W/evJNIMoQOix+CXO
	 5Ec6S+0ltczti7YUw9+JvEiBNtP+HKHiH1N0vZlwzG90M+/eDc7G9seNK+J72V8KATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asTmCsVk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i3/cNnZE";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45E7606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45E7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asTmCsVk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i3/cNnZE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBflfl3460753
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=; b=asTmCsVk/fHQp+fN
	IWyRBXhIz4/LCX7suvA3C7E9uhLeUkZeZqmP9OVMGLsoTcKn4v9cbXVppMI9TSDT
	Z6IlfaVwee3PpyyCN0n7eKzdJRe2eT/cas+COrQBY/YfbyMsR1io+aWIz/HIHgh2
	Veg1VaozgDaS4htFBZ3HuOhAiYjmY0PvQPTE45s3OiMHpvPs73+mHfMY35YZRDR9
	lpBdq7Ybj/H6cnxYmmdUhOYYHuQBJr8LUOAo/yoFtzbjbAHC5mX2OUwhQ2+iad6I
	FY9/k2yjMqNoYzPGfYn50Kg0m4Bq2gKbsxen6lX4vdxBmEryek78tUePzXlsTeET
	QNDucg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9p4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:26:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso19570435ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600364; x=1798205164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=;
        b=i3/cNnZEqsUalpATSciTaybor4mB1SC3CR/S3CqpuQqIi1d8z1a/wOxl85+kOgAVK+
         a94VCuh74zpK0i2bBgMITH/WXnhfBgQqPi96EJOHXLg5qjhtEqjXrVDblUBM0YzUbaCV
         5rra2C0q9cR25hwsJcC99pXfRFtNFkHg7cqLdUyL1JnGRqnYv/Mjc+q7vleE2KTDWX0Q
         QlhYqoV4fYlEftU5C0yUZN/8u92J0/N/HfWLJE9pi3p5vnsdwee0y8Tm9x+jzVLvtB8l
         wSbn0HQthU64C+2XO4CpawOVfgPhFeiqPpW70Q3nbIVH77jMotF2gFyss0zthmZ9cLf1
         DwfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600364; x=1798205164;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ye2NWPeTrTpgiEbRAEy2e1HnPKKEzskrhEAeaLhLbek=;
        b=gYwkN5+HiiZKkutoOSSU5XRPk+WJeFtrm+6qbcj+L6tBqfXCFrQGhwafOqB/2IleWl
         KvbHAqbQmjBKaZb93vU2X3qjdk7xNbH+x1Xa9+fL8L8saoPxIMjiiT1inlG1xKMUTo+s
         wbKLD4yS1uK3NBNJSFCDy6FFd39mOjZAJrPdIYhe98H0ptqbiBhAGOQy/LtqEIbJ4kMJ
         r0EROFB5Cekj9vCPquybVYM6DSh8gelnCOmRO7rfiiZVDf/X/mOq5ZShfklOeSDTxVZl
         5UTBRESyShXFlzikXFfo+fttcJkbYHXZycJzseQM0rxbMjsP7fKiUyLFNyUOxp66E+yI
         WPwg==
X-Forwarded-Encrypted: i=1; AL+hErHXElNefZhNnUQHvhl7msnpTyYkAvgnwxu+HtNpAnsWVQa6G/R1WAWOyWmYDqSEhDSfMS0JbnepimGA+Mk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFZOfFO4nG8+hKlul/+qByG6XzSmzTh1LIY6KqytOCKD0Et7P5
	5MwVJl4tJNaW/5Y72hUbuprnpNl7mTp8wSQ2LqLgDyvXu6RS2lmj0fhtem6xf64tVWTGI7stNHe
	tE300ctJsssnXpeXRju/5lF0bWuYX1wxZHGQoaVd3Thw05OmzIhFa8Oysy3PkfI0Njlw=
X-Gm-Gg: AZFdTZcerzfKbmBQ+5r9xfyhKbQ1oJBKnVNic+ekp9lZgzvZmCiXmxEpq6kI3bdRLx6
	LlK+W4/BSNpAAWcEskxB+pMpB/hvcXMRW9Sas06z5AaDTXYr60zpNpKkdytUiqWK+KkTs3PbMSD
	Cx9QzJSCjeY2rbC2Rr+3sCx/JVvISODN9jEobGBUT+MCxur0LMLWCNDUsbkHE1APpJB02FK8j3i
	YuZz1oTid5FGPM8na9KgQfW50UVk2k6Zai5OgY74VQrj4SCXP2ZiDoP+ugdCVgT6ZH0/9UAGFNu
	cjh1aUR746ZodCpcdxL4Ayc0pfzDUXqC2tHEGalNju2TE+xGEihBy+miYVfBVlcvm2e3Acrnwh0
	/zQLxAVftFwaEb6llxkm29kleM3BLbzp2SPvX+fPXsUyPjFTzRgZkWk1F6uOzjVFeX+WtZdWHtt
	c+SnyqLm/ml9+cSw==
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr4177855a91.58.1797600363472;
        Fri, 18 Dec 2026 05:26:03 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b97000dca5mr4177831a91.58.1797600362895;
        Fri, 18 Dec 2026 05:26:02 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm11480874b3a.39.2026.12.18.05.25.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:26:02 -0800 (PST)
Message-ID: <d0fe1037-de27-45d4-a850-2ccfce18c51b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:55:57 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/15] media: iris: support interlaced MPEG2 content
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
 <20261213-iris-vp8-v3-10-5ad9bb1e08a8@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-10-5ad9bb1e08a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 88VbFglqpvGeZz0wm1y0NVuzEXVY-4AH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXxFHjyAVUJQIg
 pFMnCV2C5LinC4gOpIy1bYeuSe6uu06xjuNO7X+9uJVRT+W1WKKOgKXMXo0SDExr6hXyYFWrw1o
 vEkEDdfgBVFlSlJMvd1bVycS9NrXpa8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX8n6rCMC9yQN3
 Vs8TiIZYKPz0w0JM2GOQwgmR3RMZJfBe2m2l3Zw8bT4wCeUfm2DOqKwW4lnwqAgAq1bnNZzQmM3
 6Z8rH/m4mhgx0esMadQvt+ozuIKLYMdiOaWGJ3kLxla0BBAcscxagsr1paZk64KyO1wqMh3kfjD
 azCSUdWHLOoT5+fNP7cQvE+/Oahp9g7zkfVXhft7x6BFRwmLPwK4OLTxopOA4yUs4yx5Ap6OClL
 E5OPWuoHOETD0NpUIDTbulqMnfgwBM1WCbFN/t480L57ZXbGGcPmrXPbgh3/BUGMRDDrcn8GtBy
 AylaAj2ycf347RQTYtzpfclB1C3r1Picv9iAQ3VfXqcd7a9QGfBTD0PN3YqnhTVjWAPhaYpbGxS
 0KW/GbByom2O6dH5sg2/oCGUpHIlO+gVITx1JQuVssecWVU+NFKJIifwZ4r/rpITJjMV5zdGs4G
 /EWNkrurynCDgc4NvXQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25346c cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-617IaBvNDbQfE9ORtQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 88VbFglqpvGeZz0wm1y0NVuzEXVY-4AH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 12/13/2026 7:24 AM, Dmitry Baryshkov wrote:
> The Gen1 firmware reports whether a decoded stream is interlaced through
> the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
> driver treats any interlaced content as unsupported and moves the
> instance to the error state, so interlaced MPEG2, which is common, cannot
> be decoded at all.
> 
> Accept interlaced MPEG2. Track the interlaced state on the instance,
> report V4L2_FIELD_INTERLACED in the capture format and buffers, use a
> single pipeline stage and skip the bin buffer, as the downstream driver
> does. The capture field is the driver's to report, not userspace's to
> choose, so it always follows the stream. On the bitstream queue accept
> only the progressive and interleaved values that userspace such as
> GStreamer sets from the stream, and fall back to V4L2_FIELD_NONE for
> anything else.
> 
> Keep rejecting interlaced H.264: streams mixing frame and field coding
> (MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
> SC7280, even with all internal buffers sized as downstream does.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c            | 2 ++
>  drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
>  drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
>  drivers/media/platform/qcom/iris/iris_vdec.c              | 7 ++++++-
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
>  7 files changed, 26 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index b5588fd8997e..5c0f76cbe828 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -922,6 +922,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
>  	if (V4L2_TYPE_IS_CAPTURE(type)) {
>  		vb2_set_plane_payload(vb2, 0, buf->data_size);
>  		vbuf->sequence = inst->sequence_cap++;
> +		if (inst->domain == DECODER)
> +			vbuf->field = inst->fmt_dst->fmt.pix_mp.field;
>  		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
>  	} else {
>  		vbuf->sequence = inst->sequence_out++;
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index b8d053687906..1608d7e2fb9d 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
>  	u32 work_mode = STAGE_2;
>  
>  	if (inst->domain == DECODER) {
> -		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
> -		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
> +		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
> +		if (inst->is_interlaced ||
> +		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
>  		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
>  		    iris_res_is_less_than(width, height, 1280, 720))
>  			work_mode = STAGE_1;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 3195cf0ffda7..8de6d86e7c66 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  		num_properties_changed--;
>  	} while (num_properties_changed > 0);
>  
> +	/* pic_struct carries progressive_only: 0 means the content is interlaced */
> +	inst->is_interlaced = !event.pic_struct;
> +
>  	pixmp_ip->width = event.width;
>  	pixmp_ip->height = event.height;
>  
>  	pixmp_op->width = ALIGN(event.width, 128);
>  	pixmp_op->height = ALIGN(event.height, 32);
> +	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
>  	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
>  	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
>  
> @@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  
>  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
> -	if (event.bit_depth || !event.pic_struct) {
> +	if (event.bit_depth ||
> +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> index 771269e705d9..fe702ebc4409 100644
> --- a/drivers/media/platform/qcom/iris/iris_instance.h
> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> @@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
>   * @metadata_idx: index for metadata buffer
>   * @codec: codec type
>   * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
> + * @is_interlaced: a flag to indicate that decoded content is interlaced
>   * @last_buf_ns: start time of received input buffer for current one second FPS window
>   * @frame_counter: input buffer counter for current one second FPS window
>   * @frame_rate: frame rate of current instance
> @@ -104,6 +105,7 @@ struct iris_inst {
>  	u32				metadata_idx;
>  	u32				codec;
>  	bool				last_buffer_dequeued;
> +	bool				is_interlaced;
>  	u64				last_buf_ns;
>  	u32				frame_counter;
>  	u32				frame_rate;
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 2d5052782975..6638a899ea31 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
>  	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
>  		if (vbuf->field == V4L2_FIELD_ANY)
>  			vbuf->field = V4L2_FIELD_NONE;
> -		if (vbuf->field != V4L2_FIELD_NONE)
> -			return -EINVAL;
>  	}
>  
>  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 737ccad68314..2adf84aa6d8c 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -204,7 +204,11 @@ int iris_vdec_try_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		return -EINVAL;
>  	}
>  
> -	if (pixmp->field == V4L2_FIELD_ANY)
> +	if (V4L2_TYPE_IS_CAPTURE(f->type))
> +		pixmp->field = inst->fmt_dst->fmt.pix_mp.field;
> +	else if (pixmp->field != V4L2_FIELD_INTERLACED &&
> +		 pixmp->field != V4L2_FIELD_INTERLACED_TB &&
> +		 pixmp->field != V4L2_FIELD_INTERLACED_BT)
>  		pixmp->field = V4L2_FIELD_NONE;
>  
>  	pixmp->num_planes = 1;
> @@ -241,6 +245,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		fmt = inst->fmt_src;
>  		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
>  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
>  		inst->codec = fmt->fmt.pix_mp.pixelformat;
>  		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
>  		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index e4add2bd05e2..e74746d73ea7 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
>  	u32 height = f->fmt.pix_mp.height;
>  	u32 width = f->fmt.pix_mp.width;
>  
> +	/*
> +	 * The bin (scratch) buffer is not used when decoding interlaced
> +	 * content.
> +	 */
> +	if (inst->is_interlaced)
> +		return 0;
> +
>  	if (inst->codec == V4L2_PIX_FMT_H264)
>  		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_HEVC)
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
