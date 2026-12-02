Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206561;
	b=evyAWAZocwn5OWJRx8yWE9vtJdVJmBUZY+WTixHe80PRlu4U8LbydIHJVvv7fbqpYwyG
	 8+U8Fdis2kdMeSiZAfV+P6GGR7UTSwb6fZqciM7IdYnV5j0cP6uglGkuE2ujLaGlpmhOw
	 LjX7Wz/50fsXU7mBaGkm6heQD5mfBspfoH4ICJhSGzeR2IaiqOZdmmqJi+fFfqu2TV5XH
	 MHmRXJg2FVoUsh/78237KGDM+oTvH+SO7VdA9uZp7F8+c6/kFS6i5QBvnCjJXZqDqZcfe
	 KGsuzj0fI9X8HMxsmw7ACUFO33cM/j7TgT6jsIOw9duqr7iP/6XIYEFSmYusO+RmlUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
	b=BTlFj6oHiDkNIQPMUGJnXxNtThfubkPI0piJcywoa1f0x0ynT8T3TJGcbXq0OoiOHOQ1
	 1A988vDN3e7QCF3tLihooBdXF97+F2u3tLhXAX9Y1zDr7mGLoyWkq/OkGb2+sBTiTM+I1
	 jjHyf5sOatXYSsFVF/trsdwmCx8R0aWZ77LL9yui6rVCJxydcKPAow32gN0AcSrJ5/ZLZ
	 idc7qJxuRBSA2SKpNVzE2cAweA28ubflKuK5jNFWCXKS92M1dJf1xRYtXBSfRD21GCzVv
	 Qwt3y6g9IMXQ82i0vPtooFX1iX0Oli7TdbnqdXMc/WlKwtwWL+etCN+mwjD11G1PN3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aTDt9/PE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JldXiQNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765F0606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTDt9/PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JldXiQNq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3413576186
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=; b=aTDt9/PEbA7goA89
	KGyrk6woyhLmPSW3yZvcXtnnd1xCaONSR1MSmh1CcUuwHlWR6c0eccl6EKdmcD+5
	yCUdUTmK2X4JWMcikdvDfFTdlh40qljZWs7Spoxzw19P7PsAhc1sQ3bJ/oEEwNXi
	OJONIDnBgS2NGT4jVqXXKhqZITZLmJuu8VjfxdyL3UQu7geRalDaEuHDPl5rQQf+
	NgNdFWZnRLud9mcATYsVeAPsfO0SMTpHWa07AVj7Kw9z1w5UsvUfR5kA4X0zcY0p
	uuW5LvrrvowmomapVp3r8pWBI/xz2/lnA2oW/O4ZEpd+US5LhZ5bF/lsRIHFrKnz
	RTFcjg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3dmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:16:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so2824300285a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206559; cv=none;
        d=google.com; s=arc-20260327;
        b=f43Cq7xwrgCnW7XFsVVEtP+ofuUTa7z0LEE1nh4S2AkpnAIbcD2YgMG1tJMI15MlaU
         vEY6P6oUIG4e4HveGjJeCBfAOgO5MDmrfjO+u2UP77m/L+O8OyMh6g6+ixwpWXrsmUzP
         VGqbcg7LnY+9ftBecHcoZYlWpCw9N52WkhR3uqE2c+3e6nbHBo0h5WMXO5sjFjR+MA/p
         b29OgRtHtuSUd5GScmOr7W9xJGdnhlSE2ztMSBhaN2AdWSxnXkST+hJiqBlHi3vWnVlX
         hyRcGwcWASeKSiUPQZ95dgViDPJ+FlcJ1JEku3piNWtZx3yJvtNi8vZyO6WtWD0qbb0L
         pm7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        fh=iAKskJix2SwSOswD7GfE/ODFaLIXQcYWjzRmzdeDdZU=;
        b=JDF/WtGvFZN9Zi32D1KBI2sfVg1epxaJiJdKPnEIL8z9jsGTMWdEgu1AHMnk6x0Ykk
         sPTaUQhjyyYDDP5pScURv6Fck3V2mnl4FQEZjveWWMbsQOWRHKQlPf19Ghc6U09Hm3TU
         UoEBdyAOkRrHe/1CaVb/qirhw1PLMoAQMHsqk2LaB7L0xrqq/aKl+oN0V8Jk4F5SgVdu
         ap20hmFFef+QyJnZoK6smCIpPRELLMeGjIMu2DhIHE+k80sR7LJyJ+q3x8lEW1GZsnVa
         FmgNLNpmz/BzruPfhMA95JABlXfg04Li2KfBr9nMcWgmSJBgeWpWMdiBXRf9ZgkK0dkq
         RJmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206559; x=1796811359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=JldXiQNq6xM57EcUH5VWTO0n1YGRHYTwFHtXQTJQUGm1WNinXipfJqMJ3K8xnD7CNe
         WScVBHN5vwwwIXCn7G24ZolXSaA2/d/QBSywePRFfxYiT0VbsSSWY0XW8E15JBgndnDV
         g/Afs4m+YhHzPG2u1PQD+vzNDXpPiHH/rlk/bYK3P19G1s8keLivfmwVvBGbbmvjcHMH
         49h6zdCozJvGEILcyhoL+l+6zke599J4At3x+svd83HUmg4aDb1bPmOQ4oQosznPWjiZ
         CSR1mD13D6Gqwuh77Vu3LgLWfE3v5e04SBHSzDPLlNmlDcZsXHLHNBE3U5zqss92MM8k
         IuMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206559; x=1796811359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=LSnNTxLBW9Cpr62VQBud0EJ3Uogcc1g1QLee2RYdDu1rEq0FqhaznoFWX6re54KOKF
         jL6UjT+vM6hFUJmGiBv98oZnk/An+YoiTiXYfl9J7ZBBk6SfwaARFwuQ2fDJirkY7pgS
         nwKJZ4FQic26xgaoMGeatU8LIWJQqIwgXgM3GXfk+Avi3otZORYyaz5XjR8lC9qUz2vi
         dcy3ChIA5C7oGPiuN21Kn6apqfijQcsAFP6JJtv0yUsqrtvoYTh4I2En4h0Vve7s8TFt
         yApGl0gbnJBEG8UzbV9xEDi+MezcO5MhzurNaBMd2hxKBPY0ZlDSyTjw2/KNqAs0SMUM
         xiCw==
X-Forwarded-Encrypted: i=1; AL+hErH4fdDlmWxkBX8UsFad0KQFKcRS7Vxu0vtZiIiMPG3iYZQHI4S1JGFezmFSDlx81Iad4RiVN03rbhCRj3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jMiJzAT6Qx4r38kZDaTVFCR/Mbz1chAetQhujWqLxgNFfrc9p
	4PfUpfjnRKa3siweEcWaUc0OTCo+s9OsBOkfeWZSi7qHWcjpNu11C2OwvhNdVk1OEuQC/KDcCAH
	SaDie8KOMCkyeO3T5vsaE2aPG0aRzrGZfKz1OIzt3NjFs6LdW9ojCKL3jZAMSg8CXGfTRxMuSu7
	VPBsYx3FTPDqA3Dr/VCilehzs2b5c3tSKmxEkkWaXGpA==
X-Gm-Gg: AZFdTZevFQ37QfOZjmGrbsBAEURP80BeQDzE5jSjowXGcK36FhYoCWWC05b+UkVq7Ak
	i6Li8HrhYqInmD+q4gcsbwUN9pL9jaLYaGKZXjnHhnDhKMtDC/tXAvoLPQntWTNdmfxpTqzI7et
	QuY5TSElG03RB30nV6wzrq7iOLeDBQfSoGvkyX6lNkVzs7KTVxJGTkXqp2gToMLDK9srfcn+ISx
	momb2mJVdwP7sApoOSQDZxAMsFDbqEoBOJgoHVFWG2BuTEyk4qCSa96WQ4FxxQIP+yB78d/9KU=
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr7581146385a.57.1796206558898;
        Wed, 02 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id
 af79cd13be357-949bab0ee9bmr7581143285a.57.1796206558379; Wed, 02 Dec 2026
 02:15:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:15:47 +0100
X-Gm-Features: Aa3M54ow0lTccGXG3wcPxKQrQeKYPmodzDOZ6lDkH8bfuLAaEE95zmgdpXRuxfU
Message-ID: <CAFEp6-1xoB3j1QEXZJHe-1ektFxXdg=cr6=mwGbUuX0XB0dEvw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fefe0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: hNX_lHxoMVeBv9Fx6eDVsPsZBV5uJheE
X-Proofpoint-ORIG-GUID: hNX_lHxoMVeBv9Fx6eDVsPsZBV5uJheE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX1tScSzWkBo8U
 cCm2dA3vyA4xcFv6VwvIONp4KUZ3/LdrSsN5/C1epubeys2BfikePfdmDSwuj2NWNdf73uby4QX
 VBTfnr+l1BIMrDfKEiBEDu1s4GKW2c8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXwNVcg7zly2d/
 TD0OyZ9ns+UD0l8WDHPMKdoFUNPU41QA/EqhgxnS6V2HZSK5xj0RKyfFJ9Rh6RuGgS+wemwTA1a
 QSr0/60aWsRyIx3XBmMzt5B5rjzFvECsEi1sY383GJx43xLaI7IKACRfouyqoX4nJouldWIhiC7
 WEZifux6aHJKCIH3XyfOK/anqoxterC4WLRU/10Ix7i/NEDjLYy2KoG96nz9sz8T0Lh7tBvWHCB
 MM5g31TkwVSfsHr59+sKUTd7yROZmsVsFxP3S7Ouseo8DoiBpThgUxBfo/x/ErwXW+xDIaemlCO
 MPva7CnsHU5hwhQkgdkrGZhm8YDFYqumzOga196bRe+HsT0WYpu3Fzn6MfXErHaFYDu/sGLXBJB
 lubQCWS9Pi3l7tPPduuCr5ogiB9hpoH/vdYqvF2znH9B0v7uittI58X3CxXIa74U4PrwM7iVYr8
 T0uGkjiMRwtRTU8fIPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> Currently, mhi_pm_suspend() returns -EBUSY when suspend is not completed
> due to device asserting WAKE or packets pending to be transferred to the
> device. While this suspend abort works fine for runtime suspend, it is a
> disaster for system suspend, because a single driver aborting suspend
> aborts the entire suspend process.
>
> So to fix this issue, introduce a new API mhi_pm_suspend_force(), which
> forces the MHI stack to trigger suspend instead of bailing out. It does s=
o
> by waiting 100ms for the pending packets to be drained and ignoring devic=
e
> WAKE. Even if the device is wakeup capable, suspend can proceed and the
> device can wakeup the system later.

Why ignoring device wake? can we have more info on this.

>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org
> ---
>  drivers/bus/mhi/host/internal.h |  3 +++
>  drivers/bus/mhi/host/pm.c       | 38 ++++++++++++++++++++++++++++++++---=
---
>  include/linux/mhi.h             | 14 ++++++++++++++
>  3 files changed, 49 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/internal.h b/drivers/bus/mhi/host/inter=
nal.h
> index 7b0ee5e3a12d..a11a00b2eda5 100644
> --- a/drivers/bus/mhi/host/internal.h
> +++ b/drivers/bus/mhi/host/internal.h
> @@ -292,6 +292,9 @@ struct mhi_chan {
>  /* Default MHI timeout */
>  #define MHI_TIMEOUT_MS (1000)
>
> +#define MHI_PKT_DRAIN_POLL_US (1 * USEC_PER_MSEC)
> +#define MHI_PKT_DRAIN_TIMEOUT_US (100 * USEC_PER_MSEC)
> +
>  /* debugfs related functions */
>  #ifdef CONFIG_MHI_BUS_DEBUG
>  void mhi_create_debugfs(struct mhi_controller *mhi_cntrl);
> diff --git a/drivers/bus/mhi/host/pm.c b/drivers/bus/mhi/host/pm.c
> index ced83fbb1a51..847774f19161 100644
> --- a/drivers/bus/mhi/host/pm.c
> +++ b/drivers/bus/mhi/host/pm.c
> @@ -9,6 +9,7 @@
>  #include <linux/dma-direction.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/interrupt.h>
> +#include <linux/iopoll.h>
>  #include <linux/list.h>
>  #include <linux/mhi.h>
>  #include <linux/module.h>
> @@ -856,7 +857,7 @@ void mhi_pm_st_worker(struct work_struct *work)
>         }
>  }
>
> -int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +static int __mhi_pm_suspend(struct mhi_controller *mhi_cntrl, bool force=
)
>  {
>         struct mhi_chan *itr, *tmp;
>         struct device *dev =3D &mhi_cntrl->mhi_dev->dev;
> @@ -869,10 +870,24 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl=
)
>         if (MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state))
>                 return -EIO;
>
> -       /* Return busy if there are any pending resources */
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> -           atomic_read(&mhi_cntrl->pending_pkts))
> -               return -EBUSY;
> +       if (force) {
> +               int pkts;
> +
> +               ret =3D readx_poll_timeout(atomic_read, &mhi_cntrl->pendi=
ng_pkts, pkts,
> +                                        !pkts || MHI_PM_IN_ERROR_STATE(m=
hi_cntrl->pm_state),
> +                                        MHI_PKT_DRAIN_POLL_US, MHI_PKT_D=
RAIN_TIMEOUT_US);
> +
> +               if (ret || MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state)) {
> +                       dev_err(dev, "Could not drain pending packets, PM=
 state: %s\n",
> +                               to_mhi_pm_state_str(mhi_cntrl->pm_state))=
;
> +                       return -EIO;

That would probably deserve a dedicated flush/drain helper, but
otherwise looks good.

> +               }
> +       } else {
> +               /* Return busy if there are any pending resources */
> +               if (atomic_read(&mhi_cntrl->dev_wake) ||
> +                   atomic_read(&mhi_cntrl->pending_pkts))
> +                       return -EBUSY;
> +       }
>
>         /* Take MHI out of M2 state */
>         read_lock_bh(&mhi_cntrl->pm_lock);
> @@ -897,7 +912,7 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         write_lock_irq(&mhi_cntrl->pm_lock);
>
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> +       if ((!force && atomic_read(&mhi_cntrl->dev_wake)) ||
>             atomic_read(&mhi_cntrl->pending_pkts)) {
>                 write_unlock_irq(&mhi_cntrl->pm_lock);
>                 return -EBUSY;
> @@ -959,8 +974,19 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         return 0;
>  }
> +
> +int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, false);
> +}
>  EXPORT_SYMBOL_GPL(mhi_pm_suspend);
>
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, true);
> +}
> +EXPORT_SYMBOL_GPL(mhi_pm_suspend_force);
> +
>  static int __mhi_pm_resume(struct mhi_controller *mhi_cntrl, bool force)
>  {
>         struct mhi_chan *itr, *tmp;
> diff --git a/include/linux/mhi.h b/include/linux/mhi.h
> index 65e8a397cc50..63823214f3fb 100644
> --- a/include/linux/mhi.h
> +++ b/include/linux/mhi.h
> @@ -674,6 +674,20 @@ void mhi_unprepare_after_power_down(struct mhi_contr=
oller *mhi_cntrl);
>   */
>  int mhi_pm_suspend(struct mhi_controller *mhi_cntrl);
>
> +/**
> + * mhi_pm_suspend_force - Force MHI into a suspended state
> + * @mhi_cntrl: MHI controller
> + *
> + * Like mhi_pm_suspend(), but instead of returning busy as soon as the d=
evice
> + * has pending work, it waits a bounded time for the uplink transfers to=
 drain
> + * and ignores the device WAKE vote. A wakeup capable device can still w=
ake the
> + * system up later. This API is intended for system suspend, where one d=
river
> + * refusing to suspend aborts the whole transition.
> + *
> + * Return: 0 if the suspend succeeds, a negative error code otherwise
> + */
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl);
> +
>  /**
>   * mhi_pm_resume - Resume MHI from suspended state
>   * @mhi_cntrl: MHI controller
>
> --
> 2.43.0
>
>
