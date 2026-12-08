Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751807;
	b=CbLJCOkZFGyltz6jmuQAwUgbIGL0QktgT67yrfcbSQspF2kQraRMvkPbha9isWpSMH6r
	 D3xf/voD71aGYY+bYbdIX8D7MYQEbXUNRTqumVOONDcQvWF6QfO3MHNIR6qmaS4Nrf3TS
	 MVX5q0SNVmFvP2xH8DTjKaizC27QH1+SXueo0eYCAFeuDIrYsEgpbpmFvQRtx3rDDuEwl
	 8ajtjyRt6SAHXSC57vj+6KZiJCHVnqjwRRIKrTjkbP7DvscMM24I1oTGSzzDNxobFaqEh
	 F5AkMuzM76NUy1rZSRAbmgQtMnGq+Ofm9xm2dILcpkz8oApLtlaMr67Vwo/rAAEDZeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
	b=sO3oF+dI1o7iLISQ2c4pN1gO5YF+zl+bWRgHEwfR5K2+G7hlsw6agVJBWEpQG/O9K2/Z
	 LdLXR1jJARNw+RqWSn6dTnvGIYtIWkxIbtE31OP8kjIg8qnVBLQQ+Fbw5lcsMgb08YYWF
	 id2MCLQVB6kO6OI50iXufKpHPZ8PK6KNZ/ItMxHkEsJYo2ePpBxJjw3D5srcdLsMwXb0P
	 2I0MaKli27SB6tfz/QnLV+mLs6om6i2GpmZjaYKZiqWer2E7Xh2P+HLjweVnP1IZmfUGL
	 h0nAR4U3OYKtPJ4+2NV+b+aBaYU+1CcR3RahgLngC+uKJojk5L5u7VRjY00YyvC4bkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOVrRxPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C9C606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C9C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOVrRxPI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLOFR3394467
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 17:43:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=; b=JIwJJOTqh8F6Zz/V
	kGpiGoW28vyIoYRKEZmd7iAvXOo5esVvWn3nRb12xNTMyqBX30QVmzeqI4skpGoJ
	JmT4SmF9/bg7TS+UghzJtwXd3C5OR1g8EWim0mA0k5tgN5pxq7+3D20tUSdaw3lL
	21vQUFCbswXm6JFLE3xedXibTL6PrqqDBELwEPQ8bi+9qum9T37BG/MLZCbM5NND
	IB3DcBqkrZqhWegrYiHRnxZL3b9Oz1F28uROX0uP/6+J6g5BrfW03q5LZwbdsfAf
	ti2B3XV4PVf8aUsri4CYCzvGZjnnvOz1T4f5Frf8nITtVwq9hQAD/S/8TkAfwSeW
	Md+0tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcveb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:43:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so84043a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:43:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751804; cv=none;
        d=google.com; s=arc-20260327;
        b=DcprOpKKFm692v2O7tfmQzCU1+E1qpvW9BNAoW1cYwh4PV67f9cxCOjCkAIDWe167I
         z5YmscM2SMWaQcQgqDbdgIvmlopMas3/71wEKbD3XD2HFCgOxg+bqR6s29UepOmJJt1Q
         v7ufc0tMzkbTC36SqVPHCtX2R68vD+ETE48QV3PnaGEV3V9KY2cfW70xMsreYUpWN9SQ
         wCbLET9l18gd+hlh6Mo/2Ige6BJ3a3r76rCXcWRQgRDSlrFrflHfKGW8id57HiVHmg6O
         k8pw0wpeHCuHCqs1t296z8VuraUu8tpvudY6Jo8C9ULUifaFcfTOIAI7lpHm6MyMGwg9
         xljg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        fh=JDM+hRUqdDAWgEuWpgBnznDCm6Oq+lO1Tlx5N2WxdgY=;
        b=jFZ3d/rdAhXwQDjwRh9nCLZRIL8TqH7ikT1v1pnWpkeQIrQcZDOdxkbDjVMpoh8x74
         KPIaOnB1jZ2V//nB9Sctmkq+kkmh7Y7ttXsHpm+in4maQNSziRtJJEZUmxOrsWyYJf/A
         Oq9rHl7DadyTNRiq6fzyZh0wFAzKEPFI0ty2zx/09hqpj623Dtpmpyzk5w/2wyXc50q4
         5ORXy7C+KEQBjtzb/Dk7Ga+QOXT0CvbN1b2fAseE+mjU0AiP237yyWe0jIEbzeFnxFyD
         QUZ/hbtM83zSCpE29KVEjXt1YDRo95VOUELhtqN7EIiqfIcEUtR4x3aWP0wffw8HhPwc
         rshw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751804; x=1797356604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=hOVrRxPISkLjtNAR7bGHXBmV9MklZIRYNZcsu82YPkuND4V+4E2bMJe6OdyWoU5KiD
         6Kfn9qFtMWO59fhHAcz0liKuMEtXqUF+hvBNKRgo+jadyABMPduWyciwNV8x+gFYRxyx
         1O6MPhPgb2HwAPSvXjAFdzmxn7AVeCVohJgkNnMHIyQuco/s/Uxun9moUC+BBFyqZBz3
         oM/FZyOTF7Y4gbkynPE4w/6idNYu3T+KGDQv0lf3XwAne+G1q06DeQ7rjyvoDrWOjIco
         yPHzDQ88lkeFAcQV6KYySFgMHVBZQaLusdrsS74QrGt8piELeEPhlENHwg34ts92Rye2
         J0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751804; x=1797356604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=fsEw0HXetwYh8onMOR63W/ZNS1femqGoNI6DP7Cym5/GfSTDLHwzeVlIdifS/CMFQ/
         qhgcrTt+VRrEb+Z1QwNN6cgVLPjZjsHus6j+oLLSr8CcgyX4YfTQ+EAGn3nFDuoE2Dms
         DSYXbS2RYhwaJTbSliAhNOvKtcP2RnpdmWv/R++mmpOTYgxcFmU46Nrj4a63Yltau8Jp
         eijqSbjE6LUH3bVXApxy8K5al4Vx+9X4x/oEGILj4QtFtESRbYzTwMFXCzqkwdBS2OJ0
         UeZKDg8JBjLaLw1/WQPD2HaumrWn/yblKdq0aDWRntNRdduyPjXQSqrR/GZx26J5Giu8
         7I+A==
X-Forwarded-Encrypted: i=1; AL+hErHTfyCls/mFTMBjwcPm1bWId+pA+Cz/sP5WI/0izcfMxJLZuzp/VvfchEcknPvLQyN28BzGRrpCUyushtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjRtdjnq5cjuZOfgBo/SLkhY2xRzbtsCKrehHLiM3phqIZQnxA
	5azpzUAARGEkRatl40R9RriVh/LOOOBdcmTKCFZ+GsJGis37cS5NE3mkyoUFyi76J7A8MUuWxtV
	2+U8b8SSOXSv9KKCntj+wT3ROPUnYWfXpLuKR5Cp4tKs4E51hfhaKlaj6/VVRteZf7panYKdX5b
	1Ck6CmjMLPn8c5oJYNHiw9Qa0xLIFC7Ml/YoA3sDTNeA==
X-Gm-Gg: AZFdTZdr/54CvBjOAy/hlonL9XS0fDf9hr0i9fJQUvThe8O4bezpez2p5pj1UI97p67
	Pf0c+IfHq7E0GGi2GjslpJVUehpuKjfr3Hl0vpaeZvMdzwqLSVaWDGcEubqrDIATbVrlebyKEPY
	3omjWdsfDLMJaAWVX6Caq5wRD3yZBOT1Vf0k/1qCp3JeTOumGyxAlnDCymmQ==
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b86f527300mr299729a91.65.1796751804112;
        Tue, 08 Dec 2026 09:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b86f527300mr299695a91.65.1796751803529; Tue, 08 Dec 2026
 09:43:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com> <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
In-Reply-To: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:43:12 +0100
X-Gm-Features: Aa3M54oJ0wMzpA-B0hYC5WgDTxtnTmaHx_-ZNgCr4r6u-TLGS7a7W5dW15LN4eE
Message-ID: <CAPx+jO_ktCEunQsBNjMxEm17Up+upt983Fi-rgn+xQDL4afkag@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Saravana Kannan <saravanak@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1841bd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=fU2uJDA1RCCsL1ONBLcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: kVKM-50RaT7qlEQwauUUjO59BIRqfTcr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX6KZa+Zl22F3l
 cLdQsKPgf65HrDn4dAchQSNKKSdfr/1xZjEx5GzN6yizdhcC03DlU3J7fBEH7xuyrSDdyeN0iF8
 totKFFf9y02A+0col4iQGt74XmdSKMsdv2UZxl+l9YI007c5FOaD+4P2+zPwR/4UiSFhEKaWnbJ
 GRcFmh2jksYDUl0VDtij+34XucogTVk1xQSI4cMx6s1RvXI/MYB3q+awqkjZYUPNZBu/IiX5ghK
 HcrvXK9g5yfbvowjaOhWZ9EKK8dNeYN3nRhQM59Q7jl4GsN2kNNYU7qcdToE5dAv9UL9R84pcNO
 KeDHlQ+PLk+Ly9ipR+Kb/iGO8OTBsNbgqUov5+Za6ncKWkRAkAkooNMdh/tp1EyatFHCk9N7t14
 NBECvGRmEMrWbPBozdnbsEONnEaBj6z8yG/wbQYh5YAb6jUvvO5jNbN0Q5I++10DxqAFTrQeeRi
 v3vqwYM4foW0Ac8/lKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX81K1+rg5UPSb
 nxYNnl2ouLk9kmZVt525ND32FzUCRYEu0i35AfIH3e1PfAce8tit2eVoG2tPkVNrc28iUQPLA5P
 PVxE2cx02WuQbsV5v2W1XETERs1HUi8=
X-Proofpoint-GUID: kVKM-50RaT7qlEQwauUUjO59BIRqfTcr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063

On Fri, Dec 4, 2026 at 8:46=E2=80=AFAM Saravana Kannan <saravanak@kernel.or=
g> wrote:
>
> On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
> >
> > In case sync_state has been temporarily paused, a supplier device may b=
e put
> > on the deferred_sync list to be handled when sync_state is resumed. The
> > device could be removed before that happens, which would lead to a
> > use-after-free.
> >
> > Fix this by holding a reference to the device while it's on deferred_sy=
nc
> > list. Let's drop the reference when it's removed from the list in
> > device_links_supplier_sync_state_resume() or from
> > device_links_driver_cleanup().
> >
> > Now as dev->links.defer_sync is shared between deferred_sync and the
> > transient lists used to call sync_state, the two cases can't easily be
> > distinguished when deciding who owns the reference for the device. Let'=
s
> > therefore add a separate list node, links.sync_list, for the transient
> > lists, so each node and its reference have a single owner.
> >
> > Note that, the put_device() calls are done outside device_links_lock to
> > prevent a potential deadlock, in case it triggers the release path to r=
un
> > for the device.
> >
> > Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >         - Move the calls to put_device() outside of device_links_lock. =
Sashiko.
>
> Can't we just delete the device from the deferred_sync list in
> device_del()? Wouldn't that be a much simpler change?
>
> -Saravana

Thanks for the suggestion, let me have another closer look in this
regard to see if I can simplify things.

I think there are some related problems with the transient sync_list
as well, but in those cases I am more concerned about leaking device
references instead of use-after-free.

Kind regards
Uffe

>
> >
> > ---
> >  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
> >  include/linux/device.h |  2 ++
> >  2 files changed, 31 insertions(+), 15 deletions(-)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..1c394714d6b1 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(str=
uct device *dev,
> >          */
> >         dev_set_state_synced(dev);
> >
> > -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> > +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
> >                 return;
> >
> >         get_device(dev);
> > -       list_add_tail(&dev->links.defer_sync, list);
> > +       list_add_tail(&dev->links.sync_list, list);
> >  }
> >
> >  /**
> > @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct l=
ist_head *list,
> >  {
> >         struct device *dev, *tmp;
> >
> > -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> > -               list_del_init(&dev->links.defer_sync);
> > +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> > +               list_del_init(&dev->links.sync_list);
> >
> >                 if (dev !=3D dont_lock_dev)
> >                         device_lock(dev);
> > @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
> >
> >  void device_links_supplier_sync_state_resume(void)
> >  {
> > -       struct device *dev, *tmp;
> > +       struct device *dev;
> >         LIST_HEAD(sync_list);
> >
> >         device_links_write_lock();
> > @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(vo=
id)
> >                 goto out;
> >         }
> >         defer_sync_state_count--;
> > -       if (defer_sync_state_count)
> > -               goto out;
> >
> > -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_=
sync) {
> > -               /*
> > -                * Delete from deferred_sync list before queuing it to
> > -                * sync_list because defer_sync is used for both lists.
> > -                */
> > +        /* Stop if sync_state got paused while unlocked. */
> > +       while (!defer_sync_state_count) {
> > +               dev =3D list_first_entry_or_null(&deferred_sync, struct=
 device,
> > +                                              links.defer_sync);
> > +               if (!dev)
> > +                       break;
> > +
> >                 list_del_init(&dev->links.defer_sync);
> >                 __device_links_queue_sync_state(dev, &sync_list);
> > +
> > +               device_links_write_unlock();
> > +               put_device(dev);
> > +               device_links_write_lock();
> >         }
> >  out:
> >         device_links_write_unlock();
> > @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
> >
> >  static void __device_links_supplier_defer_sync(struct device *sup)
> >  {
> > -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p))
> > +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p)) {
> > +               get_device(sup);
> >                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> > +       }
> >  }
> >
> >  static void device_link_drop_managed(struct device_link *link)
> > @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
> >  void device_links_driver_cleanup(struct device *dev)
> >  {
> >         struct device_link *link, *ln;
> > +       bool put =3D false;
> >
> >         device_links_write_lock();
> >
> > @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device =
*dev)
> >                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
> >         }
> >
> > -       list_del_init(&dev->links.defer_sync);
> > +       if (!list_empty(&dev->links.defer_sync)) {
> > +               list_del_init(&dev->links.defer_sync);
> > +               put =3D true;
> > +       }
> >         __device_links_no_driver(dev);
> >
> >         device_links_write_unlock();
> > +
> > +       if (put)
> > +               put_device(dev);
> >  }
> >
> >  /**
> > @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct devic=
e *dev, void *data)
> >         dev_warn(sup, "Timed out. Forcing sync_state()\n");
> >         dev_set_state_synced(sup);
> >         get_device(sup);
> > -       list_add_tail(&sup->links.defer_sync, data);
> > +       list_add_tail(&sup->links.sync_list, data);
> >
> >         return 0;
> >  }
> > @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
> >         INIT_LIST_HEAD(&dev->links.consumers);
> >         INIT_LIST_HEAD(&dev->links.suppliers);
> >         INIT_LIST_HEAD(&dev->links.defer_sync);
> > +       INIT_LIST_HEAD(&dev->links.sync_list);
> >         dev->links.status =3D DL_DEV_NO_DRIVER;
> >         dev_assign_dma_coherent(dev, dma_default_coherent);
> >         swiotlb_dev_init(dev);
> > diff --git a/include/linux/device.h b/include/linux/device.h
> > index 6b082c638d45..ba6879502b60 100644
> > --- a/include/linux/device.h
> > +++ b/include/linux/device.h
> > @@ -485,12 +485,14 @@ enum device_removable {
> >   * @suppliers: List of links to supplier devices.
> >   * @consumers: List of links to consumer devices.
> >   * @defer_sync: Hook to global list of devices that have deferred sync=
_state.
> > + * @sync_list: Hook to a transient list of devices queued for sync_sta=
te.
> >   * @status: Driver status information.
> >   */
> >  struct dev_links_info {
> >         struct list_head suppliers;
> >         struct list_head consumers;
> >         struct list_head defer_sync;
> > +       struct list_head sync_list;
> >         enum dl_dev_state status;
> >  };
> >
> > --
> > 2.43.0
> >
