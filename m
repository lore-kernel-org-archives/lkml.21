Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359955;
	b=glGv2G9bULtIv2t6KIrtsytewszbMmezZxZcczSfqGBfRWWn7kNDyHGjrUJZPKwVJgB2
	 lIVNKp1JjsrRiX/IJ9ZOH355xcVMPEb5mmE0+IlqYPkDIwlFnLJTCbZa087Gc5xJmQWGL
	 uyVNNzVVqK97O4hfXedHb6KqAajcXTu9gyZl3mKJfg7IIEBEv1xh7C6DUiL/EAS6nkGvM
	 f723O1UTp/5sGZKTivbhhWhWLfifSieGpg/3sxegQPzLSKKmtQs345V3NwCuNX7xmtLWq
	 9Yf5MqKKk9Agy2sfb4/Cb4A7xFEnvfPCP97lwMOqOhWSNi64mbpODFfgJO04H0wvHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
	b=oohp+SEDDKGlm7oadWmPz/wEJvkYcwkLX6dV25qxF3yiEKsH4tnuzdNnnS114lvy4WQT
	 u/oPdz6JowyVXN6//J+Yavi9l4NT9y3uhBPCjUL1r3hwl/0LeKrGBx1QtBtVrr3oZBTQw
	 HAWLnD14Uku4nr7KfTBM5uvUc4QAkX1eXkAW8xrZVMEfgbrX0P5j9zE5f6Byz2t6C6Syz
	 GWK5iK7017RIAhnFaYHaI+eRmfgJEIb1U+cHlEULMz5qcUePhV9Z+ss3Vzg+/kWNfuXJp
	 l7y9ZLeVN+8gvrHVGEm4/uasH1sz1lu+PUy+Xbv6IqXx63MV9zxCU80SdWrEngKIX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U5WdyZg2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF28606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U5WdyZg2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwhaP2589929
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:39:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=anFSG4edEgGjRlgVuXYWYbCh
	KeeOpfnH/ZSOZibO12s=; b=UQtkmr5S4/fZ2RzoK5KJWz887FpC5E86h1LonzgL
	JGMq4TT9rtJhAd8sQcG78XS/hlrrZKFBxjC8wy7/khHyWycCQ15YBo/W+4Q8WoYo
	Istx5GSrEGKo+bXoHR8Q//N4LIMwopq8275eECzezMwqk1/0KyfFD3+/+ABm1J4L
	T/FOrsh/e9KB2H3wmn3S/QLtR93L4IdgsXTToXe8Cjo9rjISNcJ0GE/ww4YoxKh1
	z9IET5iXvQX8lbOEsvq8sfe6sYfSyeTBJHqZhB+x3Mso7RN/X6hF+7M3J9KjXkRL
	VU7fDKq1UYfpGUGjGd0HXq85mK9dBGl9ItXun0MGPNM+CA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy954a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:39:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso20118461cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359953; x=1797964753; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=U5WdyZg2y4I/d4OH1Txg8XvAp6B3issHGjD1bzQ1zGXSkW4RP7jGYMHklYHBJE6a8I
         DuNdq0p8DuKqfitGd1I6eU+v4kkeHeVUrmKzOo8BShuMEeMy+bnsNn0Xdjl/bzI4xeHX
         gPpZf5n5TBTDfXErxL2Sfr1/sShuImKofk6iDjFptyiZfjVsqD+TvBNlTjWCuKUcXrcO
         rGnRbHL7220RX9VW92JBuKSTkKyUNbYYuvHvTWJerBJtTBPWSrX72NT2/P6nejMBHDsP
         tQ5XhnpMsteMqZLZVN13CNHQiqylBuX0EYRJO5CoMFwqp0cvdP8roLJRKt419410htAM
         2/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359953; x=1797964753;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=pgkFNRAgZrAkrA80Km4bJYZrvuhkxZPJ0iIgvxBcabjZSZVnbgfxNGCTm/Rilvaz+o
         DrNT57tkrnvWw0ASoz0BpDwVl22x/Pg1CNcpBorEvfEg3Vz3VOtuNER6+i7Jau8/Mqt0
         aA4DPVo2EPMg7WgPpZ27bmn4FZOeIbMWmuV1jcd2P5vQpd4G8wh6vHX28EC161WDYFPw
         oilUvZWnniECVJzzR8TekO1LLmTWbXWz/8I/WtLOZ/qKh9whOl5n/Kl0w8A3Lg7BubXD
         Alt//IWBFVqbnrMWYVU9wCrMHMRhEDxn+IqIxWMpEjmiXkvRuTO7i6dJvIjntqnYewuP
         IJ1w==
X-Forwarded-Encrypted: i=1; AL+hErEBqvLlmrq5AA7lWvtzSnqcIdoGLx9hZdPCaARWT5yzIB0h1c6wVjbxpvc5L4cYHcEUhmM0x61GTf1mLGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSo2yLVKHoQI0rn8y+cFSA58Z/nQzbSj9Jq41TONc+UR6fOm1m
	QG8KsqMrNiAL1+RhkzVobzhfG+CJ9gY6rDeqohUZxdAGwvY540teuEgSLbffyFl1Td6UPm0w7XS
	BHQ8JqlcaMPrMzzdksDTcRZwNSQMoLxt19DPVlnfWqh8KFxgqOBGCs2pa2BD2jvID0/8=
X-Gm-Gg: AZFdTZdXqef2z0WTpY3MbXuke0wdKUMLNEo0LoStzTZdreZX3zC1qRtF14oIEkkkaOF
	abwQcnovH8A1x5IMcAuvlXK+haARQ3fMSjifuX7MmjBcE84YC9fYW6BAln/En+GAclP1a5s7/zP
	s778kA1LGgB//8mEI2MvRUXT5Psr5FWePHdG/mI0ZYLsdPa19AOyi/NtRMfj36il4ByQ37BbThN
	B3O8Q8CKy4zzRk3Kp9kGSBX5RDKxCcjsXcQEtnG4ndDR7Im7z5jx4OrvrH5nnVZZPddnKRycrdE
	dTIZb0i0UxjwCrikky3aAYhMMdA6ABrcr7brf9zpsIdHRXf4Ru5Y27ui1QopDIE3d2FUZQV5w7B
	5GpNsH4fJ02VRLiu5k2xlbI5On7adu1SKqwqrmtqlY0GaoE+JrrE2IvSTCuj2FQO26y8/YZIoP/
	k+slRknwr3HoSL5AX6FzXR7xH+eymegJVf4oTw0kZ1XFaUHehU9DqKL9JaRVcIJfzVv63t8/cx
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4624851cf.75.1797359952674;
        Tue, 15 Dec 2026 10:39:12 -0800 (PST)
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620351cf.75.1797359946459;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043563csm661144e87.68.2026.12.15.10.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 07/10] usb: chipidea: msm: do not force the TX FIFO idle
 on HSIC instances
Message-ID: <srrfg64njsblgoypnicf4pfnwghn43jtaklq3memmkf6z3neus@3ffe4r5nxerv>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-7-e5f93ea76ffa@oss.qualcomm.com>
 <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b218951 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=htviPIt9NxjZSnaBflIA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: GD39ILRf-lfdVcfO86OyA8CdjmhiRZp4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXwudnJgYP0wdS
 YHrNO28E6lljXoyZY3ACzvPYKs6HjVYUVnNkH5E6bZIVuFgMs6YF2AkkXnbUpA8WUbbEnZrjktj
 VfC8Zzwrw5ZnUgWHFlc6vTdfaLx0MgM59FXhk4YflPqtFV+aOG5mew1kM2/wct0vguggm3SZ3CH
 9gRKXif5BfSZRDEquCs/BhCsUGfiQCMHdtp7jTVF3HUnuaEPl+Nm3zbSey1/j9/KSMhkF4TzJkk
 4niq1fFoi5HNlIsOrp/+mhb7kGgB22ETunZc7y4i9EuqBLs3enVxXUJR0wtKYV9vRPqn72Ib9t+
 SorpvqJLLnoTuMDSG8GfTqxTaF4NHfww7mi6H0zSwdeK5TJVpjmajX9QHXk50p9rp8aXS7/jR2c
 Tt5OPW9FtCDEG/dwP5SL04BXzlPj6h4WsqDDe/xQTV4yfziYZO7rFwrndLNhfL11h0qBH7+TA5S
 GbAdpyNbGQNwXw2Eq6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxvZ0KGOJ53J5
 YBcl1QcpEoGlcsmoDVSZYJqUQd0AIsmHqALCDCHo5J5z58avK4hX3p4Ow6ov4hwIr7OWbTJluAs
 hSFOjdjwLabC9uQwdTSaDviSfr6niU8=
X-Proofpoint-GUID: GD39ILRf-lfdVcfO86OyA8CdjmhiRZp4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:48:22PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:11, Dmitry Baryshkov wrote:
> > The controller reset handler unconditionally clears
> > GENCONFIG[TXFIFO_IDLE_FORCE_DIS] as a workaround for an RX buffer
> > collision issue. The vendor HSIC host driver never applies this
> 
> Why you said "vendor", it is just CI MSM glue driver.

I meant msm-3.4 kernel tree.

> 
> > workaround on the HSIC instances and leaves the bit at its power-on
> > default (set), so clearing it makes the HSIC instance diverge from the
> > known-working configuration.
> > 
> > Skip the workaround for HSIC instances, like the neighbouring
> > GENCONFIG_2 write already does.
> > 
> > Fixes: 47654a162081 ("usb: chipidea: msm: Restore wrapper settings after reset")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 9a9410a814e5..69be194f8e27 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -108,8 +108,9 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
> >  		hw_write_id_reg(ci, HS_PHY_AHB_MODE, 0xffffffff, 0x8);
> >  
> >  		/* workaround for rx buffer collision issue */
> > -		hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > -				HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> > +		if (!msm_ci->hsic)
> > +			hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > +					HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> 
> So, it should be a standalone bug fix?

I'm dropping this for v2.


-- 
With best wishes
Dmitry
