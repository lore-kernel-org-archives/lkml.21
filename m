Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219460;
	b=L1tRaqY8aHXOK2F8F1Pk19KgGRk4VbwgBXXR5stuUqhpFyHsIyLIJfWXpaj6mESpcdLW
	 mcWp4VJ5zRV7pqB0g5yFg31gTkAYUpnzRJ9rJ2xdAZXKJ+QTrthM6cmE8aJnjKPvl7oQh
	 A36I+b5JigU6YeZOiapxTIxddI2hjbmG6HxUaHzWVLlI1zgfGn+AYMEi5znw/qHHEH7Ez
	 goCVBjg+QO0DZ3Sz9zPrJ/FQEIE4qxgtAufxsGGK6UcInL3qtLyi5c6OXuxWoK00iFBdX
	 LKeVl5D85kDf4fJr2rhRqmIH1sAHcU8mbYrxdasLrZDc321q1hkVXTTC9FQsIue9JWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
	b=CexhVyJlo3cuopFfrBbcljgDP4f/UgyDEzn5BDzWC+UuFCirA04mANgLI6WAnPjCRYeu
	 N5PIwYrhY7PrL9ztT0uV1qkjZddUgxE6M0x7zVxyCIZOCHO6hUDXzar9FeFJw/GieK8Pk
	 ihPXzjA+UB9WKYjiA0274e5GFnUBfgbHAgtLY7q6kQmA2VFx3nQx7ZH9Nh5JEAuSGy0mH
	 ozdUs9lSZJ2A1fj3YDQfXJ5basBM1K8kEq79RCM3vENYJfphfcyNX1uq5gmuDqmeWyLQt
	 lz+3Eiu86M4qsNAgmPWniqI5fyWA9ooQkuMPMu+aUu26aZ/E4hfi4IqoHtFhyq0l4+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dksQpIR9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgHkBmB8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F91606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F91606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dksQpIR9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgHkBmB8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Br3891543675
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 13:50:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=; b=dksQpIR9eL+mOrEa
	tWQ3yS99FVVrjz2omdc+OhA648D1AxlmFAjPswPVhyTQ+HFo4Minl7+cpVbXslSb
	M47Pg/sLz7PnEo/vmlCIdDAgOgz2FVUCd5oRw2N5JCs1IT/3WAnWO7Sa8+aVrNAW
	xTF95HEe16EJFMZCYtP/4Kc+IS3ixO/XcDhP74ejs50zvY6qGWdamQ0othdrbech
	/tlrZ96FGlrKpNoK0QfsxOEjjkCo+oCiPkzBGMVcFbWIB6+vyDFxRkoQROQ/Nqij
	VGZXfiDWDoLmCc5qRoHw7ZRCOfgCIPxb5DRb+X68bqhs4XQTX4IUhuweWcgX6azU
	2A9x+A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq0d2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:50:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495af07676so1922648985a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:50:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219458; cv=none;
        d=google.com; s=arc-20260327;
        b=BbpHnVk95S8xH9SG1fvEr75+uahDAW5mmFWbqSRtJ+N6UJBIZyBWPHm+8NRJkTnkPY
         1M6iWi5dg4gGSJNrsTwkftIG3StBOE0/b1KBvH7zIPZoBueg2sNMa0Ht5S/lGGuMCw/W
         3d40lzdnoV87hiR1JjltOJbC24KrROSHteBmDIGhwLvj0llqKpEolGzDSZjArDLFnazm
         yohvdR2bJlvA1Dgm+oiyu9Shyou+UYucaX4msgLh15epq9jlaNe63KaiB8gJ7vWgQzpo
         67Hvk2gtlWvQkiQ9wFaPr8aaXD7yFq30CGCnJ/l4LIdQJVyT108sWYsPlHOtCoXmE4tj
         ZPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        fh=LwzvVV521Nyz6EP50sqRfO+BiX2oR/y8lUvk0Al44Q4=;
        b=D9AD+pxD0/vLfsSzA/hfNXoFG6L2IMJPQ4Ya0o0EyV9xduOMTbXPrVNyvFtyu9RKlF
         zvAs9yM5MuaXIAerKyYZzWkeOaez2HAhABoLZmmW98HjtwuFbdD8eF3rsnOyXw81LMfq
         nQ22XSdav4aSFqhXNkHc9Awf7eEBvveWdhRWb2NoqeENsTLvB0DYY9iQ/K6j2+r5kzcj
         y5yDUofVWKyxyMfi2QAvQBReTNlkCqy/m4VyZ96cKugO3BaUXTot7Pdqdf5pnc5wQCHS
         QzkD3MnsMbSIdXel3NtYtP2uCCiXHrjSXxLJ04dgwyENaXyZmzZYPjXclCAQYg8i4uMc
         /ilw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219458; x=1796824258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        b=AgHkBmB8rkv8g+078nVLMh4vEagNThoUO2WT+uOEaE/K4BcPiDLW/FbgZbjyxVQOoz
         BsCRZJMeVxL+7G2iCYmn4gF8fOa8S8NlMIV3z1NLd+6iCETD1o0FDlWYPOrQuyHL4jq2
         YqT2RBueCdEQqQt+4XwpWB4IE6peZL/XKYrSAEUCOrblCV/dQVVI7jZuasMacCQ+k8qM
         W792c3vU8F4bCORcyaCG3K1Q5JTsC6o30MhWxCvgC7JTgj2Q9qt4xNLF7S/sdvDA2P6l
         WsixdaNS09zR8rsTbQOreyHlF1V9m58NtJIOy4VrJ5PzSisD9TOa5mw2JzYlxWQ1Pbxl
         MAgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219458; x=1796824258;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        b=mXvwYWG1oNDi605KN0CS8dfYEoBDDnmk3y2X7T2DJpLe8mFvx+hehazk3xhF8c0GWr
         K5yZauRwcIhz3T+faRuZD4ZS4w3wNIlhtJavwetCuNlvMsHElpZqO6oXHe47yueR4vGh
         785UUSkCO/fWGTpingao3jNe49VzQyaEBTdrgP1X5ms+abHamBfug2X80Yp6rEomXcnJ
         vXWxwDywEGaMzBRhL7XoOBfczeDDs2VhMsYVruQzFK8wIV2k6rxFjeyQQJJXtIi9NzR9
         rlr9SR5SxpQClI/1nlQS4e5jRiQClVqvHmGKZAhaCI0Snb/4IzVGIhYM3fFtp45fwoP5
         ObQw==
X-Forwarded-Encrypted: i=1; AL+hErEAh0Ea+oHvu6d5P+TUWnshm5TEIZK3vdzAYyECVHbEIIKmmJxb9TTqNxOzYsB9SbrlDobc4LktHnB0W4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cpl7830e5frOdqitnfLzxulkOI2GU3KncrIoxtd0c6iRFAxjk
	lwO4OhB1xtnuA4MXP76ePVcthpD3H5YwpnRASCLOGIPQj80NQAErBUzpcaf/l/P070M8GlmW845
	mTmwPc1uF+ZiCm6SDngrm9TyyRqp9/BGDwS1i/YncGBZL0gyOczU0AqnTdxfzErMkw3ACfIAw+M
	NhlC9gJfkOAri5+wLOpXYeHEMHjiQdHQrXxilMuZBxmA==
X-Gm-Gg: AZFdTZd7NxHwtEjSNGiOT4OfJB+L3YZxJ2CFNh5RSLE5Vyn8QEGHOnCdpdZfu4y2Z/m
	nZbg3VEDko46CM0n/MGcmkt35EyIgKxX3L/jFzVGMVNee5weKxT/0eH5wpIBjgq6QmSKBUqIIGl
	CkElabbCsLQcXWQepk48Sj3D1rYzWfIUVFNwBnO6JHusjNgVT62hR1E9iMpSc4Cp+26nivS+/T6
	P1NJRPM1Slzcy/aPqPqFamXsAu8O9Z0Ef5tfJAyVLURZTtdRfXPz/40r5/E2Bva45BuYMIjoPU=
X-Received: by 2002:a05:620a:4713:b0:949:8bd3:544d with SMTP id af79cd13be357-949ba9e9881mr7497191185a.58.1796219458165;
        Wed, 02 Dec 2026 05:50:58 -0800 (PST)
X-Received: by 2002:a05:620a:4713:b0:949:8bd3:544d with SMTP id
 af79cd13be357-949ba9e9881mr7497186085a.58.1796219457685; Wed, 02 Dec 2026
 05:50:57 -0800 (PST)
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
Date: Wed, 2 Dec 2026 14:50:46 +0100
X-Gm-Features: Aa3M54pWkLiAFlk4eauAayD8FZyHfLCEnRkFxqTonCYEYeu-Oj9d-R_ZZ4CInHc
Message-ID: <CAFEp6-3JK6rpw=shvWNp-OaOuyzG+=XkvnYZu7Ur6mrC7B8uuw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b102243 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfX5qclgRawngfD
 uXbCjzc2Q4JdlxpNNT+lcpXnUOC6tDqp3xqn6EFHK5JadkWFZorAhlpJG4sOH6NHZGkbPt5n/ig
 JNtrCtznTlOFeWFu0xo0ZtXmN39S6mg=
X-Proofpoint-ORIG-GUID: DVqUXMc7ZTUtUgTmDJluLcitzOEYScYY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfX2HmLYISsiU+x
 Auj0o9l333d9UkOv2KSZOJ8b0nyAKFCrY2c1io9nhfPMhXUqg8FmDjx+jTYD8kQhBF06AmQhpwF
 D5uCDuuzPDoqQlE4IkUYgrp5Pl2lqml0pDCDEAlZkPNh/hR+vnHvgijaku3UbDso3EEluCfYFoK
 K1jq+EUfcXCu38S7Rxj7lmDIZne7cSzUJm3F2Ne9CwW/YQRphAilOxqTg5O1cbkQzNbXJCoZoIG
 6L8L3/1Un9GfJQnXDo4prv0f5flcCtxUmUKSKbTtzAF04uDYDRsbEJpSh3rcuCj9KieAnAhyqhq
 06yjk7KwKeOLJw3XGGs44W0xZxYKuJR7S3L2vaXTCo5lbu/e1XimGmuoHDSCm+CY+ouKXUqagK1
 muOFTR4uCnpzaZhJ+ui0lUUs1pxKLV2aql1wIcqaxbGLoD5VbKlP/SFU3J504/hdfrP6B7sCvxF
 js335dIpW2E+4Onexuw==
X-Proofpoint-GUID: DVqUXMc7ZTUtUgTmDJluLcitzOEYScYY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020055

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
>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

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
