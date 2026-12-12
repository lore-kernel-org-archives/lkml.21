Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117479;
	b=xhkYU48wiUVQxJhzseoovxY2SIiE3c+MxLr/pcUWwRLp+KAOJ5nCzesa22SmGBWxksC7
	 zIsNfWpugrTQ+NAwaAxUSwUoIKMU2zssruShy8drGMb5JXboRwIyPegmPYzcVDcftpqdd
	 M78dZRT5jpgO/0IKJuReTVAMJprWZ7TYEYhDyPOC03bOOH7syBpV3BLR2ZnPHCH6qOOkS
	 54lNHPRlnqsacxdiKxoSFm0JXnLK97f2HPrykC8Y/1i9l1zQ/7nH/mzWkbcbsA0q/Sw+s
	 wK4QUruAqeQomGHByTPGMiAqF4M6zSpV2Uq04b5Oco4lXrW5pQrFhTpOgaahU9wXFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
	b=C7AGXO52GX4DbjhB/lKDab2etu/PcNmsUOIE2DYh9Jwnpo11OnEOeq6ipoYDRkuFxRPi
	 2SX4lEcqdm/wYW8mjlsKhJE4jhF9rqUSww+SMjYl4h44Fq6RrL3XhzuTw2cs2HkTOWX+i
	 I62jNDckif3ric1vgNxJjS9Q0et8Id+2LU/EMe6tHjaHAozzY/ZSuwa4MQ1EjgmrEf8n1
	 a0kK1v40il76yGw5uwwG8amCQqvu3gNNOOtLXy65VFeXEcpWkk69TjFfUj5W+bdTWEt8d
	 9PGYIpLXd7/rFSH0YmW9/BJGtp0xm0gtYVV1GA2EAp3Uu31oSocmo7wkb1rngnQ6XAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpkrWd+w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF03606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF03606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EpkrWd+w
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaThS2188432
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=; b=ar3n5Pm3E8FxTmqr
	OsrguKneedwq58WjSE0mKENurOWiU6zU3Jal7obomW0jvLpVH44YI6AB+Q5gT6EP
	rYJXEakgYgaEi+CgdjbN1Gy+1cPMG/V9XW5cABwJALT3VVIAa/yPG7gjy9CPEY0F
	5QYHhQkFKVoQSm7HvNcQhxGrtHQ0NjusQ6q1fZgX74DL1fyNj+wn6KFxhS0P4uQf
	9L79SqOTeJay22IixSKveZcuwpk8ZzhR+JPIFIqqf+2LtMTEH/KzmbTQeNmcAG7+
	qUFM5vBHI6FIiNHCd2Pe98CKSLKsat1nNZF5ZaCKHCQYqQc6g9HTG7qtMkemaXPu
	lA5WrQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1mb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54af6c38092so27573311cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117477; x=1797722277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
        b=EpkrWd+wvA1Bi20x1uESfdI04neKt1V20O/esRUg/GCGPGcwRPNWOIGz/jYZLIyovU
         TBbq/g5bFgNYOzdp9w0FhKc7FqXrNMc5OzmPPEiGEk6DbsVk+B/+zST6jCicBzPkuCZ3
         Fzu+mtt+46uB8pulHkVcyuZyt4TIKsiTxeMB/W7JCajmtyK2/cdrIDPCodDp4GTVaevS
         vt/FSLNron2TYY9FVcLP+DlyOyDz86tdh+I2wNBKBKxSsTe4I9zvfCvSjZNHt1j5V/bs
         FNR4YworSWaxyEKFdwbatAHW0j3jiWw5Nj5K3s/r4g/bZErS8fVumF3PpQtD91aayL0k
         zBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117477; x=1797722277;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
        b=yXa4HSM2E9vL1oKnc9qlm4qcJo3oqkC+OmmLBbLTZ97r33kDlNGaNW4o094CYIgS2a
         xuWdOoUqPNLTHUX2p+w5KlBuZiy0WQHaQXrEtF+3rYCZCfIbBoSW2pZl+Ke7lpEbR7h3
         1HPnbkPMXoy6Z7qqoP1PrIxtmuu31ZvKHh7VJqmlcSdPTKDpFyy1pgfKbw+SSLwQ9bGB
         LN2J0+YjFCs8iB8ScBobSVunf4fLDzVdEoyMK8xXNgGGqO6ZshyrJM67r5Z3bK8n7vB4
         ImGc0FDirmD8gbqPgSvhvGxGIcTfJj1JH+goRwMyxqAjnCTeN/ZEs4RUOHWn1ilYeLa/
         MczA==
X-Forwarded-Encrypted: i=1; AL+hErHq0LVUZDvOsxAZ4U0exnbGzZahOvb1Qu8y/gi3ex98O9p91dCDzfnxuWczWUHiGEvcWSsgyr1lVOxUwb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gZTOXAC2sPDUcQXiYzjzFqCtUvPcefhUgJ/ygQGuPajK1qLA+
	iZiMQ1278blcG5hLC1xNMr+8kxhlJKXVYBN2GGQoUot7YYmX6r44XYTPWuPj4OsRtB/PkAWjowi
	kAFdxcMQUeRWo8F0mtmO5KNYELCVRXqTeUpUqy19LmFoB1mIFtv7d7Lx26o3WA7DAt9c=
X-Gm-Gg: AZFdTZeiwPShK8zF6j2eBxco3iSVaJBKJGTdxn2a98vcWmr8ICvJbN0QzO7qcypRNgg
	1/e+BRiRgZd+SaxRFiJTVTMYy31nYsH/s/jofY0il57amdXADV1Fmm+sVBaAJnWFLyFnyOaDHEW
	+z0GIRrfaE4Q0tek/CSkGOfamf9iOWJqysg5igTh6F5R2Iby+LYQ5awC48iOuMl8qwaZp0cgXi6
	T1ri7qnL+Ez4ki/0WlX6N6UC4QU+j03jsNDKGSuFpRaFFYtLsrFG0DjGC539lHrazxGnmWv0D9O
	xyx5lifuCgpmoRsXInmXidKOy7WwoVm44dxrRsbFZ7DU3Me7oBr6vDItexK9yR8m7ZYtBUZ08ha
	qDq6/x3yr62ClsbseJDcNJtqA3jRwkcDxsmfm4NSdy8lLa6HG8iAg5OVC5gbC1YEjyu/ZQckKdi
	F+eJIuwPDvTiQeXl3YT1tC60iIIZYOuDE+ES7GjH7kkaMwsvQ5txeZ7RWIy2wjXw==
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id d75a77b69052e-55eab59835dmr38532271cf.36.1797117477438;
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id d75a77b69052e-55eab59835dmr38532071cf.36.1797117477000;
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Jesse Casco <jesse.casco@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Date: Sun, 13 Dec 2026 01:17:33 +0200
Message-ID: <179711279307.3092400.517920434993027117.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3aJgMP3pJOpQ
 f4OCFPyjzh6SFXiNYCsN7SByiMvXSbsD7eBW4HOQljUmzeqRHA5u/xYaqXzhqb7ED3hSHoxA5sD
 WR2bSS5hkBp7dwTLF0Nv1UEyP5d+CWvYQ1KiZPO9cyaJcqNSRh/35x7Zc6CY1VSq0iISjkhRmJW
 R/gmJVUkI0+K4XxvIpyzdW9qOumOfGxOwTF5Dz7YO0GDFjvR+dqFQWNAFNriH6kgnfOVbJtBkZx
 CkXI+pEc9TFovipUwJ9FTN7rQd2KqAXc307PQddvI8V1amMBwnKIMi4qriwpBKYKjARm2XcaB7Y
 RdSIu3EwWRvhCuPcrNpqPuIE2LiO4TFC0EI7CAMtuomDv0bjF7SXwCek28VNjzwo4UDirk+fcmV
 yYQtYtZWR4DhPFMGYGnOJEjdVpL9cnFsXKN2kkLZC8WbO3pd89fS8kOI41cWWMVPO1VTEVBIoff
 scK6u5G2TeN9CNAR+yQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+m9FrYSd46+T
 F5spp8V3FJCxv4t1h5NBOMHxkYIMRW3cU1d6PZQIdsokdeDCW3JDXa0bP1MSOf7/m160O5b7mxB
 NAack+Lb3wWeKRLQMGEc3JsXrGTJ6ck=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dd626 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=CdNp1lbvjaq8dpN0bTsA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: es1FaKeqK1_yCFdD5ZhA3fhAmlBETiai
X-Proofpoint-GUID: es1FaKeqK1_yCFdD5ZhA3fhAmlBETiai
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Fri, 27 Nov 2026 16:08:57 -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8c2f7b2381c

Best regards,
-- 
With best wishes
Dmitry


