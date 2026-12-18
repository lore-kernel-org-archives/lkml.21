Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602938;
	b=aFkXuJo8C1tKV+gC3/eeFiR3dVZW/1+H1NJ7ksFxTtEfzwukGSSlYgB24OnWw+25+QzC
	 ltMAqG4DMWrROGsnph4Jb/+h8xlLcOVLBHtLYmVxZDVfhMNvnl1II2hC0kqr4NwLg95GG
	 I/WVqxZgGgfYarEmDn8z0lBBPYKheHTIlGzJd+k2oJ22f4UTUZvKoh/FyQP196ks7mXEB
	 nSlZJMNViwwVi7Zn41g+VjQz99w1BtWZ+btcmCcrOPRl0eXYRVaFquHprrPdShXCQ5xLZ
	 RA5OKJQY0o0rQPuyyT7BjN5TgVDf/rFCcq7PvC2IukRvzp2+pk4CLgY4tK1B9aNLX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
	b=hNsv9d5mOxp3Mc1WsrrsJWNRhn/MQ5LQEtDlvvczmIDUsIMniG8uwZoxZGMlUZqlaoAh
	 SmdVpfG7GcUKhPVVdCV9bf4q5JTK1aVTiyjtJNdn8YtrFwGM1LCyED4TygEKrt9zxeexP
	 A+1XccKNKl60oZcvnjA3d5O5k5TXFdOCbh4JBimdLH0oVYkX+SjjNF7jd4Tk1xBCfJIWL
	 2f/dt5BhCIh4ahv0keUGw0vhiWr+Pfyne75TMK5c3/9S3iFSOWTJfUc3pOr4zS4ftV3Cz
	 DEh9z5CIcvdyseKPvNCuVDlqdDlc644xxzgrqZPiOUdSa9ogFvDxashD79+KjHWWVVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPIR+cY0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FC8606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SwPuMxGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPIR+cY0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfk4v3727355
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=; b=SwPuMxGPRkB5OXZX
	NDul2gQM7nCDcZIjXY2kYo3hupGFzn12283Bw1NVfL1UxRsuX8hBRLG55WDEUNiK
	VYpnSZSrdAkXrbZ6RQUH2YjALBVL28YIpV8ZefuSsARXdDgm0l+6RV6uPUIkGmMb
	SFAvoiaWAls29ger5ovN6sXY/R5gwkVKmF/0xn91UuSR0EooAk4FfhQQavJMjw7d
	ok9KztDQfcynR0N3LGBpQB7Bo1LFhLefNcoG+xrOn4etlUjawVXOX4FvYsLqpFym
	RBY9OoRpwUK56vcbpZREXu047VNvWl1pBAkcu6tkj7GX+xcaFaUVUMemU0BkY/5E
	dnW4bw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9t3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0383c90f9so22105e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602937; x=1798207737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=MPIR+cY0K2eS/lUsIVMmik8DwAAB5G9RsSqD+HaAXK0fgwVICZKxv/Qg+S431Gj+eB
         0qYGdrNdnK8M8bYm/SUSsgt/LoyleQKYovdmSefz7vvXQLNqg0uHvk4s3U4wRTRed9z/
         1jJyeDUZ2Ht/bW6Dxr+JhD7ixaIlun6L5pJcNqGDw/Xp/WGY0uyZgKGGDjqPyaR5RUWx
         Zu/3Rihr18zmbPrlGiR8l4y0lDRjRff8jscrS5QOrvULw6g3+PtPaIDHvBIPePzTNpee
         8zYkbQTJtj4hsGvvawQ8PQQD3GAztjwkvjm6ygoV5TqrRM6bTyjre1SDxur/PLQpm6NQ
         7OOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602937; x=1798207737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKxy9OkyYlCXNZmRY4gC2thUpSHHZ+AIItbT4nsOJzQ=;
        b=PZ4C4vERuKKDNx//I995TJaDxGnaDjJuWjOW50emIJkirbKgescRLu8U4/rDppuO95
         PjmGsCos9cMyMIYgXmqmlN2frBt6w4ZGLNT/3RD01xy738LecB3YY5peiRKxNqtNfJsj
         eEZU1f2cW/eSSy1z7nYe7bUAbsyxVBDdVtGEHJDAZ2W5g8USQNIBFNwIa/QYEjZpMysE
         4r+C6oykH4Q9L0Dvh9uTPz62SiBdDtvXu2igcb8bKzmUjhxyu2COt0FvudwOjy8hKRHZ
         GnqP4XTjZb+2DTLHoFSNOgXaNF/k86WTprlzTCkwN1vIHuWwDVGfCyGE+fVR1icLhFZp
         ogRA==
X-Forwarded-Encrypted: i=1; AL+hErEGUjY5MUqrr9yiGjoneENarPJMTnatooBC63qrJ186ns1YEj/onJbVf54w+UFb5yAPJhBegEeGzd5XAvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVztmwRYLDEgGMwf2dUlZOyuxqOpyNjutNzEFnP2LaaxXiKo2r
	o2JbUchmiaRwHvrb0v+7ZbWOhfHBTWI+WDNzxCEph6sTqqZ+4i9goekPVnGkGb2MayrQrM0LjcS
	3PvtNpqnGVnQpj+yI5h90TAPLeuNMSSAQHHxpBkzkmo0Hamnk0MQhcF1hkQId0wHzdoM=
X-Gm-Gg: AZFdTZfvxP2FQ669ZLVqrppNf0sv2KyI/t7RT8oROI5IxB345vuSfFDjYKp6MfGWPI0
	pqj67UdjJWIa69rE+jJF4YkirfYBoBDyCCy1ezA00MSA0xgFEXUQutwUkka4qV1PoT8rgYhyKY3
	137ZQgaI5t/D3rOv5Dfmu4/Srh/DRnv3041ICq8Qw2xm4bdJJ+sHMYJC8p0xB3QA+7+AvntaYdb
	6kmhbHRs2s9FAUBCGk2HLX/I/t3b06yJe9Ph0pcKUcQ0Nxzz8htlm0Ghe1SXlNcZUKmL4ynRqIj
	YKtbRN+X1p/zd5gxg2qAxMTJnPJWFhb6uevSDS3fNlbNQ/WB2Oyvl7SPLbrRLF8YAR6XkzQmtLu
	Dghuy0IrF3iGLKSEInf+uzlHIXdQ1PhvQZ7gB8jjU3qVE1VhjTpnyriIzhvvd3/EDxfcVptUMAN
	CE26fM/A==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936512e0c.0.1797602936559;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2936432e0c.0.1797602936006;
        Fri, 18 Dec 2026 06:08:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm18159766b.37.2026.12.18.06.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:55 -0800 (PST)
Message-ID: <4dff9af9-9066-4c49-8303-fbb9a7e5584b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:52 +0100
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
Subject: Re: [PATCH 0/8] media: add CI for V4L2 M2M decoders
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1B4cJV1LDh/D
 TSefj1owKJF+PWzofjH450ZiM+B+KWSyuS1xGnCri8HBbJSy1w7FF2YbnyRESv/LSzm1mRY8/FK
 sRlPmJisf4b0WfxK1eATnrrKymX14srLiZdQdgpLoqsHTZopGZ8Et8L8HJa6ErjHKSn0ngLGQpZ
 /bK6kRTYCGCCfsDAeD6tOZy8mBr3BHgl5XjMngMXThAq9glnxjSdFIDLmjpr/sRb/8szt2ezJqa
 dLKwu29T7f80lGBm90rfIfp2Gq63PnOHvnwIpmdAqXzF5aKBUkf1aaJt2FBx+RmmyJw4+U0J8WB
 dFWGN1Ays5Md+/+kUz9sU3tuxVsmzZiH49KICCLXd3wfF/Zp5mWDGOkbVvb1a4AnIBBeRHQTx+w
 4lLQZl2uMBG+IkySLsNmkPF9v+fUQjbTXUtaW1ld4kFJh20UGaL58BHY+R/cKShKLMytZQ9xMR1
 DudTO+06u2px8orqizA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253e79 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=e5mUnYsNAAAA:8 a=e54U24X_J-Gu5ZCBGYAA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: 8GUzXsQ_-rCcxKDfs7wvNM3W7yF1_byv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX0UyDRkli9vnP
 rUQHLdr7T8gRHP3N6aN//jJ+YKSr0fHj+jnvQcPEBfvt3BbPRAfbe9Wp9m0V658Jq7XzPhJHzNX
 0114rXkQPn8n3TXevNdFbdOKHmz1rrU=
X-Proofpoint-GUID: 8GUzXsQ_-rCcxKDfs7wvNM3W7yF1_byv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

On 12/18/26 3:04 PM, Dmitry Baryshkov wrote:
> V4L2 M2M decoder drivers have no automated testing on real hardware, so
> their regressions are found by hand, if at all. DRM has been running IGT
> on boards in the freedesktop.org farms for a while through
> drivers/gpu/drm/ci. This series does the same for the media decoders: it
> adds drivers/media/ci, which builds the kernel, boots it on boards in the
> Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
> suites through GStreamer and FFmpeg, with deqp-runner comparing the
> results against expectations kept in the tree.
> 
> Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
> Both fail the pipeline on an unexpected result, a firmware crash or an
> IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
> firmware crashes at random or too many results still change from run to
> run. Stateless decoders only run through GStreamer.

This is amazing, thanks for pursuing it!

Konrad
