Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057733;
	b=ha7RBfaZ9lvpABwMMparx9hMqtPli/nrXQCM9WTkR0B05v2jrhH5cGk9uYH4G4OumT7B
	 r7jaBR2pPkpy3jcctxdZtwsN/JcBr3wEEXxpbsD+PHw1ibg2eMuLVOrumy1IdbRit1VKZ
	 RFAvwD9LWkpUKFX5qP9YiwN5JbzQz/bliIkr/RRm6BjX7lOQnH7Pws/2N1p0Zl4odqyBL
	 8xzyX7IcMx2vQM4ED5VGTEZC++bOJRWsiNr7zskQ+fYiGwLjvRpI02wakBQb8AUJbPaex
	 4xntRfv1IpAziWysKwkJRDhW1eCMvhMsqo18oe4FXz0ZoVLkmUT3xBfS4MEtdRrp3Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
	b=Jm9vQpAlpmoR171w6ewXcq1ru1v+SlCsPJZoqid3p7LdczJvt0jO34evuXHCimsq8SBQ
	 J1Pydg816G24KF1jkDfcAXhY9mEAfnmKUqw3Lbud+4zVut/j1Vjt+CYL6iKt5uarXmlHQ
	 /Uh0rDW60CzgjSl+vCQIm278UCiwRTYPeBGD9eTLGS8o0OJYr/VDsy19USEcUyrdCuiaM
	 eibWGa3lC/MCUIyB3pEpFIl4KfEhV/9ploGTGOUfXG1aPA0zTwQyt3J3Y1faR2cOv6TQC
	 /mxP4w8cDpR9McMQheVlDAMTPS4FO+1IWxMUJ4ehQSrrKMfRbOPZsRmW84DW9FfbwCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Nl/P6u8c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLGb+rT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1E7606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nl/P6u8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLGb+rT2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuRK2696829
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=; b=Nl/P6u8cStyOFfcX
	w91j2ca0R2NBtBAKxZM+WULBeALKCETAaYCt6AmNXtJiutLwSWUESI4d9xSF+H4k
	pae8Wwk/1yqoHL12PQFV2w+q3bKC3UgUY1fuUByvnLaXJXCg33rU5ETyp7JDVX/A
	zG5CW+1b678l/mEoQzvqbU2NSmVQZhE0j6VapeZ2hHSBNqNzvXb4Y6sJn33wk+V2
	Zw+E6dcOVOjtYKxwX/02xAkgBnxxDyS2nOo697Kz6lMG107ztFsBWDum9VIZ+57M
	J7biNO6TFSuUAJ1phtWVE754Xmxk3D3DeEJ6e/8BUClnKLvha4J+NK/bCxGDKxYy
	t1c1tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hm32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:55:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso929544a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:55:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057731; cv=none;
        d=google.com; s=arc-20260327;
        b=lo5hBGGpRYRQwsaKJSjsLnhqtx99G/jRpot0I3dYgselq42yXhaRPoHaJUeNfAQLrV
         sCY3hHQwaNpC+YXnZkKxTuYLv6j8NNZuaGNk3dJikMTCqmWgONP3uBmpzaJVjXy2Jnmq
         1Kd2RZtQ9945usVQ5F8zs6uYn1eYGQb15kG143bUXX6k5n+a7u4XHZDLFO6D9Psn3k0x
         1VNNPNwcc21hhxoruxkntKmFT4R6VIL9ytryVC/8NJTu4bY+u/BHRsn4ECmrADWZKVcI
         FUsqvCAm7h69CJNUnCYQwllbpFA4XHiPsk1cwELyGD71Xn5Z7uc1yVERfLFbW/P+x02r
         hUtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        fh=DEecJiWLtJLiWMSEpGoNi8udBIn9RFZuDeCGV/K3b98=;
        b=WzmmeiN9Ah+rTBB6MBk+4/8hrCSZBxTPo13SAwQHE55/z+Ao0flg8k4vICrirfPhQw
         ScoJP9WTwSj9xIkfRWWmDWtbw4U8WUMYqY5C15V33Pmh3d1AEPYOps9uhCFSX8oLnQWm
         XmxLhzjpNVdn9EH1LbtCSOLdvHr5UxsGOCS2yY0dHKb70AR8uu6Xu3CpAIVJ980EW58B
         iO0a1mBAvbPY+0P6/Zr+voZ7NPFK58S/j9BTRgpLn+12GgnDDesOmnEb1QUL2FhcVMug
         RgyM6WimEBd+h8u3qhZfL4mftK1kS1HhqnSud0kJu9dSrX1FOpR+UfX3mzRSC3sDsfAQ
         hnUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796057731; x=1796662531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        b=aLGb+rT2RWAiODEQF2Y+d8oFw+G3GMWZdtZgkNfh5V84xaRUJ2AyMh47U1vbteOmL6
         lxZN0MbkekXRnGnU/pbfXRj6ZIwe2gbZjGHaSLKOADA0ajldEGfI5YLZ6ZebIm5LaGLd
         n2bH0eWog4v5EXCHinB6wWeIc5jGb7K5uqdEZqP9+WqUWb9cSU0Ms5xe/ZrEZTP1Cbde
         7OUIQKObNMGKAlBoIfNLSRznVkTHY89Q3r9kGaWqWYrlY8MpWKs6IipxYlhdXamgszWm
         UypR8B0DQ+MM06cJrqrGmDBlxQWqEe9Bqyp9MOjH8zwxa65JpgC5udG7kAW/2BCEpzHL
         Wj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057731; x=1796662531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/I1mEzX77iZQQVbKIhQOOzknL8LKWZm0pSxFkfi/xU=;
        b=1N7rD1jDeUm6IMX51EdGIDwziuHuM7wiSwNjXbO2+RQdsQg9zX/l/sL/NiORdL75AK
         Cplz7CIH2uNiZ9ByPk0qoorIOMIxybSnItm+MXTinGWpYZa5mKoLwq3JhNa/TimUBlmB
         3RyzGqie7gF0d9uUtR8njg395fvaYUo5nuSnmmuStRHAu2hWWo7UiBDMzzujHZ5P8PSB
         GT3AKQ5GrT9tio1X8xq6X/I9If9B97ueGMHXGh/HmKijfHjJwJv0pbfWTrgboOKorhMY
         Cqjxc82MZIXhv+8N9CDQH0oYftcCkcZwnxBnxCzAlO/xS+6OyzU5q8TevYEHIboOT7+2
         f2DQ==
X-Forwarded-Encrypted: i=1; AL+hErFcoTjGDbO042AyFzS4AXK9Ef3YslQVfpiC0NVgI75xytvpx4+h6O8ORymJGL7TjKdINJfcoN4dEfvWokk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/jp820CQMmON2ORh8q5HjqtYyea8wJ9QG6H7IQ76wdqSiT+kE
	/+OWoAzcRDlwHTdJZFLondlsWihwX47IBugFsvKDoKtXCJSQCkeKmN7BaXIIKq8bDUWvIznFYie
	zxoNzNrwE6uIKsM4w4en0+R3/nyYt2WEIxuggT05Qgq7vOqlu/w2vk6nEyjv0tpA6fCKM1Ntv4g
	eRt0xZZpXhH4dhudR0tt7Xj5wBQKd9beY/lg0LjlLse8N/LOLmnOi+
X-Gm-Gg: AZFdTZeZdeMBCnD1Xv3j2tUUOfnUufaET83VII0XSmBE/8v2KJfCkBFLOwXigOumQCe
	+ORewIsX2wd0MjZZa+e9TW/fyeZeJzsb/mDGMxjptIBKo/5+MHyFfbUKYXkQbzMM96rBEdXKWZc
	GgAzYlff/mo7wkCR0hs0tbikWMs5RPHuHPxHv4/zHAq/gJrEec7KQTVZFHkQ==
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b41c8fcd3fmr31511605a91.10.1796057730734;
        Mon, 30 Nov 2026 08:55:30 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3b0:a3eb:759d with SMTP id
 98e67ed59e1d1-3b41c8fcd3fmr31511561a91.10.1796057730181; Mon, 30 Nov 2026
 08:55:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123084218.673382-1-b-padhi@ti.com> <20261123084218.673382-3-b-padhi@ti.com>
 <CAPx+jO9LhihGLHYSFR4Wd8GhOu_AC7tE49OJxrVEVAJyEDHhiw@mail.gmail.com> <DN59Q36YML41.3A4ZDCDQ69O9C@kernel.org>
In-Reply-To: <DN59Q36YML41.3A4ZDCDQ69O9C@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:55:18 +0100
X-Gm-Features: Aa3M54pNwoGBH81H0cJJQ089kg6WdRtnhCDMbb71uxIebi5VwZfIEbNXbfCuTRY
Message-ID: <CAPx+jO-tpVdC+tQwgGsBOsEjCuco_d0G7re7fGbB99au+s2jmw@mail.gmail.com>
Subject: Re: [PATCH 2/2] driver core: platform: Allow drivers to skip PM
 domain power-on at probe
To: Danilo Krummrich <dakr@kernel.org>, Beleswar Padhi <b-padhi@ti.com>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
        pavel@kernel.org, lenb@kernel.org, ulfh@kernel.org,
        sid9.karanam@gmail.com, afd@ti.com, nm@ti.com, vigneshr@ti.com,
        u-kumar1@ti.com, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX9RY5fYr77yLN
 p43nfqbH2qcTMPULRfmN3cwbYoIS29btQrE+gmziW5yGQKmuvzmIIcHnC00QAVDtkpRyzS3J3co
 fL9XAJDHbiY3cIutWfQx4Qw4X4sSJYA=
X-Proofpoint-ORIG-GUID: Ycg9X6aDCMeSopribHz3xF6C0JxPUbWe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX1XqXa9qE34je
 Ne0JWJyPm+y6fm/2B2OXDLyxghor4vYdRJWhCaUrCtnpIIzvtJzRlz+GB2Xu1c0OX2iZmyf7JpB
 k/k3YQ41b5SB5dixVgZrJOmsejuh3WFtkBq2sbjXwuoJ9VZnr/vc4o7ord0cfNDL/afgxbk8l0T
 Bjn+teqTKrqNo0axkALpqaau0bPSqAthyp4Ltg2epttc8F+fV9z0suhtoQv4Iyq8Hf+PylCfUEt
 ak82IkNDNK2MOfGtu6sYpDQC6NnVv9Pp26EAVzCenIXo2kJura1t6jPYIswTEhIgSAM8cSa3Ezv
 nLEyOUlQ3C2thjirg5CsMDeweuR+kUrbNz+0A3/xlvS6CZwpjN4IoQIWejbHxBPEk1dfavzou40
 oICKVZsY52mdtuOr/FUQO0NZDOmZSXb5clksAgHcnu0WLDS2C+zLfwun5pX9TWgurmNS4UQkxve
 RuzTLvkPQTzBWRVwn0A==
X-Proofpoint-GUID: Ycg9X6aDCMeSopribHz3xF6C0JxPUbWe
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0daa83 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=S1ujOLA__y-L8TvkWQMA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067

On Thu, Nov 26, 2026 at 5:03=E2=80=AFPM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> On Wed Nov 25, 2026 at 4:28 PM CET, Ulf Hansson wrote:
> > On Mon, Nov 23, 2026 at 9:43=E2=80=AFAM Beleswar Padhi <b-padhi@ti.com>=
 wrote:
> >> diff --git a/include/linux/platform_device.h b/include/linux/platform_=
device.h
> >> index 3bd0f1f0d8704..4d1679c4ea78e 100644
> >> --- a/include/linux/platform_device.h
> >> +++ b/include/linux/platform_device.h
> >> @@ -292,6 +292,14 @@ struct platform_driver {
> >>          * to setup and manage their own I/O address space.
> >>          */
> >>         bool driver_managed_dma;
> >> +       /*
> >> +        * By default the PM domain of a platform device is powered on=
 before
> >> +        * the driver's probe is invoked. Drivers that need to configu=
re the
> >> +        * device (e.g. hold it in reset) before its PM domain can be =
powered
> >> +        * on must set this flag, and are then responsible for powerin=
g on the
> >> +        * PM domain themselves.
> >> +        */
> >
> > I would appreciate it if we could be more to the point. We should not
> > need an entire book to explain what one variable is for. :-)
>
> Hm...to me the comment seems reasonable. What do you suggest instead?

The comment is reasonable - and I have no strong opinion if you insist
on having it like this.

Although to me the below would be sufficient.
"Tell dev_pm_domain_attach() to skip turning on the PM domain."

>
> >> +       bool pm_domain_no_power_on;
> >>  };

That said, I made some more thinking of the $subject series - and
there is an alternative solution that I believe could be a better
option.

Rather than controlling the parameters with the flag above for what
the platform bus should use when it calls dev_pm_domain_attach() - we
could instead tell it not to do the attach at all.

In this way, the corresponding platform driver can manage the
attaching itself, which allows it to control the behavior in a more
flexible way. We already do this for devices that have multiple PM
domains, so it would be kind of consistent with this. Instead of
calling the legacy dev_pm_domain_attach() API, the driver can use any
of the below APIs to manage the attach without enforcing the PM domain
to be turned on.

dev_pm_domain_attach_by_id|name() and dev|devm_pm_domain_attach_list()
doesn't turn on the PM domain.

What do you think?

Kind regards
Uffe
