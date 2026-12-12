Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118666;
	b=nQGbXyHwjCY3BLQA8yUGSyUI0RtLu5qQQ438iDanffiscA/f4xpfuAsB8+LxPa1PLz79
	 wggMN7m/YfNhmG3nIi+ry88hUb2W7Otswvli46DVAwNmjsJKUXzCQW95+YzhXXha/G9lD
	 DrtqdmTf8LOgZ9EuV/NO/LbYzJWiWmg4qVTm9YU3l0xGT2fI85jLEX6nKmecmUBuXcUsn
	 KOhr1fRZCsE5hMg7qDpE8BATSKSclq/qux1pwuxsWuUnq/41ozFAImE7KmDB2QwZ5Vd8+
	 kpLnQUm5HeBC2BiWJlOU6RFhB9vdWHAeQT5dxkVCCxp/XIleKHYb7PUEuW+CypyMwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118666;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rj3QrQbfy/xtMZWVZ6ngU0Wc3f9lPzk/UCNKEYOVJWs=;
	b=5qes++Q9i/rZHA2Nx50XayiVmudTYO2Nq7RM88XeOdfJ9npZZt81vyZVXvS1jtaBKcid
	 maTbZOU3CZ1GersQMvsX25JFpDI/u7SgfavroD/zYgxxFzVAIrMV8n9PGiXYcLbi4/tlA
	 0+V3se0qJWOzp0KrCX1p52kBCXWgUQ6R5P2pgktTum/818BZ9qg9cQgURoOwvZJyyGgnO
	 6RJ2lQP/Ez0aCqq036lO/M6cvL2JpRSu7YZyrGJkELwqdOnBYUpfjx46TD/zd0cjP8GNt
	 bsZ2aM/SE6ld5dmurEWI9BpCwWDk/Y9rugO2mq+gZw+S43SbmmJ03SkQtrLmsy/zCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIpAK0k+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF+ENmTn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3999B606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3999B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jIpAK0k+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF+ENmTn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaIFX3693219
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:37:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rj3QrQbfy/xtMZWVZ6ngU0Wc
	3f9lPzk/UCNKEYOVJWs=; b=jIpAK0k+bK2hT5Pm/KQAv7k6OorBa6Ic3k7rSa3n
	GVrsXLDjngN/AxUrreIjkATzySMio4MebBUo7ZiYzuOTARLRhPEzh+YwHbDwXJFy
	g8iou1bzQLZQx/Pp/ZyvlswKozvqUr9WmtN1CMI0vmRNTyvEPfjhSJpObuElpxN2
	Tv97x7KXkeyKpvKlua4MAvfq204KKIul/Xq1cPh5Ba9VMEPDXWq7g3RN2eWbQLGo
	uzvGVNspYKk48G5sITBY88pgYZIYY0cz2i0RWD6xhnAT89+WYwnBIS3pWgupQTh6
	QyM0gixyTlH8R+bt8o+iDFnFq0jHJU4nNP9Tn/aw7VShEg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9phu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:37:44 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so27649261cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797118663; x=1797723463; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rj3QrQbfy/xtMZWVZ6ngU0Wc3f9lPzk/UCNKEYOVJWs=;
        b=TF+ENmTnfxggA/ed0q1lq05OEBbLu1VfNRjA7/1s9K0+h7dQHZjp2LAByGrJVhjUbL
         H9c4XddN2JQVvkebtMdJc5Kk4BK7wD8dokXTAN9MSd/QTx7E7qo93QjMJJxy7PTo4LBu
         JvUlissh4GbyWV7zCbN1S8Nb6sX3nvmNBFbfM6LERSPBUTnl47OhVQYq/Qco69TVo+zB
         X30tANdmRsqxbyFup63MXg/Ge/Y6fJ027StepzzF+dLkvkuAE1I9lx/HL7vfFE/TRIms
         AYPlC/yzAzoXqP6gJixMJ0OyeGSrkOIxJzZ7nO0aBwdh8ByeGsI3CL1eNU60c+NGbaG8
         kLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118663; x=1797723463;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rj3QrQbfy/xtMZWVZ6ngU0Wc3f9lPzk/UCNKEYOVJWs=;
        b=2gXRSqCoNA4IR7RRfIEe9gZlsCDq7zDcCROPjMcxgCioCXUiB8o7rpg3Y4zgJzg6FA
         piivGK8FIY++UcFiFjeuzgZDobzrw9lmn3PmbWK45upVQNaqLdiZIPVS+XkDEsbCD23r
         FL0AGUm5A7Yx1ESWARmw/Mi/NBcC4T9ARBALIwAIuha5XZSvOpRoMRR7i+y1o00FxYNf
         AqgqOrnwyvmwR8oB71AlvkOgMOfPD4Q8fkmkcX1nH5w/0+yEOAiEnBR/gqsz5KAipsy7
         ++c+kYA/uF11N9LFer0xO22eBWIsV82pXCBmv/LrKwMvwn6tr554rfbBad9w8+glHGhd
         sPnQ==
X-Forwarded-Encrypted: i=1; AL+hErHHGe0a/4bOcIrq77/iMWXnO+aeIZ9rURM4TyKHCS6TwtMYvGU8jYqSj2EuqmH8afVbobyZ03GGEen1Rzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iqWFdOtkWayrql676MSgxd1wFgbPspuIpGryB43DPNBuoFlSl
	GLslhEUaQE/s+A2T7iCFCaj5DaUO1v6N6M7XOZj/MilA9Fr3Vk0Qpq+oQS8YRucB5tWvvRELlgx
	vFEp43JWBFVFAZ5Map4dmK8EYBCkY29r4RH4ES8dkMpGO3OuFz2cmKNQKeT3N/SePukI=
X-Gm-Gg: AZFdTZc3r0cGToJ5SSRhorTZ7OXCIQERVxeEBVtlEbSn+k/BjhJu95UV+iG4IMMn28r
	dyacA9XHfLqCZW4S4BmWROVoKuwU4IWd0x0Wkn54QsTIeFRyHiQiGLj4a8OP09h02UYgVu/cOMG
	DHZgoF1IKJf+QnBk4+d1WSO4ylee1U0GO7z1NiTJ26WVJzvY99BDw/UzPtOzT8H9RK2nMTp/rBQ
	5CU2PsAEucvz8hK3m7jndeOp4do8xH8/+P1ooiQNPYm859c8AvIsGHm+uOC8qR4Em5G9l0MBJen
	oxzTkXe7kQcxyXAWaJ+iFAQeND7CT3wXbltMZyGRQqUmYWg7uyJgOaKm6qIPigoCc2CZK3PSZrU
	3YT8wuokHIsNMl3wgEwaTC1zyQ7PTI7tAVNH/a/Rr8NyY9+TUsPzXeSMururBWlCWRdFIjsU9Y+
	LDOCcYtVxsFllMdg5Hr4TZ+7zmXNn3iPVtdJwjWyc7SYStjOe8bLu1l1k49s02LA==
X-Received: by 2002:ac8:5d06:0:b0:55e:5bb1:284 with SMTP id d75a77b69052e-55eab59be0emr38910781cf.41.1797118663263;
        Sat, 12 Dec 2026 15:37:43 -0800 (PST)
X-Received: by 2002:ac8:5d06:0:b0:55e:5bb1:284 with SMTP id d75a77b69052e-55eab59be0emr38910571cf.41.1797118662792;
        Sat, 12 Dec 2026 15:37:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a5be4sm375951fa.27.2026.12.12.15.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:40 -0800 (PST)
Date: Sun, 13 Dec 2026 01:37:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 08/13] media: iris: add VP8 decode support on Gen1
 firmware
Message-ID: <hr2gjufa35u6qgmr7p6e47attloiqrz4hvilncckgu4wyx36j4@hb2ofl23j2dt>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-8-462f9b48d246@oss.qualcomm.com>
 <921a917f-e59f-4689-84c5-01e13965c07f@oss.qualcomm.com>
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
In-Reply-To: <921a917f-e59f-4689-84c5-01e13965c07f@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1ddac8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=FCEgSaLH-Fb6dMT2AqcA:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5NCBTYWx0ZWRfX6IWRejYm0uXe
 eD0cUNuespgIvANCn194HC2O5lF26RYOBx9TOM76ROlaZjwFP/rJYCqQjR+vNRvww59JcVyXidj
 5/MhnOVrc1kvf6U9z+NdJW/ZrWNGJpzQ2dfwKOVEXCw6nBob/TuuZz6j6r7aefdQA81vzamH0zm
 cLU1JsoTvpn0HCTI9olSuJNsQbvMt/6vJZ8Oh/HMn8c3E5igwvFwnckuQViKYYo5Pr0h221MZ3W
 skyg2nHIif1SS+GdpLrrmLg5vJzjIqi3e75zQ0u+SX666nyI5IoTDcuqSIbAd6QhpedvET4pN9V
 wJfbgZHziWIjAmbKu1Mqb5aDpq8q5YsTWBS9ReJqu4AJcasvgCHgYe0VJcgyMNFu+LeLIUr72xt
 AdGbuAbL/lfQ3lTy0wfN53yio1cTOm2FuIS51jExGo8WXz2GBlI2P/8mr+GDqdx6VMmUfs/SUVt
 G9ktmmmkac4vOxhzWtg==
X-Proofpoint-ORIG-GUID: 2q-ecSOdv1hGjIzJUPtm0FkGwqx9Owg7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5NCBTYWx0ZWRfX0gMj3n8oTZH2
 v4spMwt7DpwX5lv2nnK8oznfJKDGOsybi0o8IXCqYmUiwxo+82albfsjORX6z7+Iyt0u4LyLIgP
 WRmUBObVgV+fNtqLRsRHdUrck/a0uL4=
X-Proofpoint-GUID: 2q-ecSOdv1hGjIzJUPtm0FkGwqx9Owg7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120094

On Mon, Dec 07, 2026 at 01:27:27PM +0530, Gourav Kumar wrote:
> On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> > The Gen1 firmware supports decoding VP8, but the iris driver never
> > advertised or wired up the codec.
> > 
> > Add the VP8 HFI codec code, map V4L2_PIX_FMT_VP8 to it in the Gen1
> > session open path, and compute the VP8 internal buffer sizes (bin,
> > collocated motion vector, line and probability-table persist buffers,
> > which reuse the shared VPX helpers). Advertise the codec through the
> > Gen1 decode format list.
> > 
> > Register the VP8 profile menu control read-only and fill it in from the
> > profile the firmware reports with the sequence change.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/iris/iris_ctrls.c      |  7 +++
> >  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 ++++++-
> >  .../platform/qcom/iris/iris_hfi_gen1_command.c     |  3 +
> >  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  6 ++
> >  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 36 ++++++++++++
> >  .../platform/qcom/iris/iris_platform_common.h      |  1 +
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 67 ++++++++++++++++++++++
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 +
> >  8 files changed, 143 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > index a1167ce524ff..88d625589eab 100644
> > --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > @@ -12,6 +12,41 @@
> >  #include "iris_vdec.h"
> >  #include "iris_vpu_buffer.h"
> >  
> > +static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
> > +					       u32 hfi_profile, u32 hfi_level)
> > +{
> > +	struct v4l2_ctrl *ctrl;
> > +	u32 profile_id = 0;
> > +	int profile = -1;
> > +
> > +	switch (inst->codec) {
> > +	case V4L2_PIX_FMT_VP8:
> > +		/* the firmware reports the VP8 version as the level */
> 
> Here decoder reads VP8 version from level field, but in patch 13 encoder
> sends it in the profile field (HFI_VPX_PROFILE_VERSION_x) with
> level 0.
> Which field does the firmware expect for the VP8 version? Do decode and
> encode really use different fields, or should they be the same?

Changed so that the VP8 version comes in the level field, while the
profile has HFI_VPX_PROFILE_MAIN. This matches the old vidc driver on
SM8250.


-- 
With best wishes
Dmitry
