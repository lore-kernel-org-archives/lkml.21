Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359827;
	b=cCpBHr6Ke0NzihkgGeIDYeBpRrDlOh/naSDJYlaTS1YjbnKzf90C5Dk6nqXw5ij044gY
	 gIQFZVmAxvXRfpFSXt3tHRb94BAkvx/Ti08A2w7bWBANyKomgiXPf3XYDy+AEk01bnbh2
	 DpDpK2ZqqRQ8LtVVK5ARvqdHdwcFuV1TZTPkjYHuxD2xYOQthMZ1am2zbJYXD6AW5DN3s
	 B0Kk5w7HD7BRoP9b5YM+g2Jee3B8Nqu3fm2U/b9mjJf0tyTFIWbJhIJt4FGc1eAl5NcXO
	 8V6krC8GdaFLe9h4JywWEbahDPkBu5AA+iRRTkWAbg9PPraNM2Tvs7yvt/RGZBIRZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
	b=RxluReKXvzCeBLVprPqO5V7H0P1KWrtuVZEbUUSULu4Yl7ODmIcldIPhZFr8oQpdEqZt
	 vdLkkudMQ9q7FgORpmEntYKMVwqZZCvR1rcxa6PKIKmfVDbN5xL8PEeugmNT0FsbUQDt1
	 Ib/6bHFoQul5S0uizLORtL+lYIWKcADrGLxGvGOlQHYo0Uo10CJC0CduoyA0TFEK1Tp62
	 qlfiM6oIQplmL8rB9xIW1HxLKpCLvT2P52UBezILQMdb0T//Fny6MGPDI0xF2tIm8oNtp
	 1H7VQftMptE4j9awNBn/QKosymMMbY5OI53zmiSNNR2n6tBGx7occpF16LH8UIavygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF1F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxddA3730646
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:37:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNfUYaQ+eoP8LJG4Ffh5j3V/
	xV2UoetoiUpaHcHrBvY=; b=fejUXYuMzg8Hik19lKirOCpaBUzuliig/pvoeJfP
	yo1ybnFGKTe9p4YpSck2g/LF9bxoqqWk4da9F5bpL/c9vUVO/uMFQQw9Oogli8ha
	XIkWZbY6fRfD700aSrX2zz/UYKkMbV3RyOERuSeyouqnjdI9Fw97Ts/yc1TxYe/K
	NLU3VhksjmMGhjA3HKkxxCMXibKWrX4uwWXCrWT8jlJnzJzBDy+6KBnACgp7yY1O
	FV5kL0ZJKg3I1LZcPlDpD9bUvhbR2rZK/TeRC+wsXk9J+sjvLMDfI4Zvo0QMrn9s
	5PgqwWVQ5DXqIjWkohDsgQ6zMhlyuwOBIWqqHXamxWv/rQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2vgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:37:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea074cb4fso13227651cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359825; x=1797964625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=TFmEpaTxFcple1vMIFHF/JvABNwV6J01cLb9eF4vkhzCmjsQAXEuKm9X5vyS5JbGxN
         oZNPpSdZecp+ZZAFgSgs5yMAb9SFM/Q5WItoDTK0NdmMOK1gfODhNMv6ELt/NPFe/Kwk
         70tMW3kBai/evGCFbwUMZmh6oDMHSVFCpPFwl2qW52p0aOmjie0Aqv58s37jxiQqBodO
         X79LSQxByGxylEi14LaPpuOkse4lc6mSbsJnfildTlXSMIubdOzIVj+1P0O8eZQgM/Ei
         zcWnvY+vbvD/dyxH6bZtOjLQDnlXvAv3bNTDmUIRSLK9ajibEJTbF52v7YD9+i2O2dDt
         YBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359825; x=1797964625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=ETTesNgpLB/YsEVA6rAadHkHsu+asirvEUVQtpqM7G9LMmz1WFyyEnn2N7aQk0df1B
         xMpnG+9lBlQ1N8ZtCwbNC8UQRM7QSIxE831jlQbpYnbRbGpWhqPbVVwlGqez3ywSyE4r
         YLdzLOoE9eYcYEFVTp9YSFypRVyJYrf2K0RI4qZOtbpfgW8VBmbnqBgrwn2ao7npgXWI
         GCmAwsnMZiBcYkcUgr5xX0/5DN7IYx4F2xcT5T8V3zbKyZJAySiM1NSJv3OFsEbNEhQY
         0vmrVp9+wz3zd9b4GeZhIkX3jr1pUr9iSTew8EcjwspxKM6Sro4Lxn+dejOG09ag/iB7
         V02w==
X-Forwarded-Encrypted: i=1; AL+hErE9iZkxbW7S6SQuSzjjGt6p2ao5mboKi2mnTSd7B7yLnjDhGmWwKv+92Kt7SOhwRmiFHa/YH1KzLPZYL8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0+qjaaXiKR1hZKNORnnCNvFAx5bi7641nebGgyPtLZ9DU2I0L
	IxkqP/cxdGPF5T4pV0OZUjteM0ZKMG37sRo+MLHwcUuSO9kfYYuMPcxZtz5kHhCF6UcI/wUfVYg
	SGxyN0BMFcutuHaIcIgGmkCfcJcJGVSydJsjJn0ClyO05JJVP6Mzu6HBXSDdXrya+c/Y=
X-Gm-Gg: AZFdTZdECJfex2GXZvFWmh0jfDawjcfschHc966rti93IBqYf1x+ynWXokEC6GnE8/y
	kdl3JoetsmvnWRapS/a1HV2aa0KKSwfVBGuHaFg5nqUQqQK7MG03K/GD3A4X39qrMRsP0RD8ZmZ
	hycNMuEm1YWpsWuiDHgErb3gwTXZuWXJfyF5wchwY+wKDs1fRWqt5Vi9uX2HeEksP180xOiqP39
	a6kNAWB103y9+8wMLkSv0ihMW0RpfM7KGzjPzhoOknFHppbzf5VhejBZ+4tj1SKp1ycdOBVdrc+
	7fr/lSnahXpAYuRjTe6hZBgeYojX/Hhf98YIIjG0AbIFkondfOlrNwWsEWtglQRFEDE5uwymHPY
	GBD74ha7pfzfVP/xXXD9gqxSEtewSTQIJ53UOjvQN1X0R7oHU5x341lp43zAlOahgwsr8GfoVGn
	WnJWhP/e8RRQoScAiyhf9qH/dqDJNBDHFyGCAbHEkbdJ5Dm8cYIZNNodn6Yth2wbO0XiFvi1a3
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4056341cf.39.1797359824669;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4055661cf.39.1797359824157;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da84191asm6753021fa.26.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:02 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:00 +0200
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
Subject: Re: [PATCH 05/10] usb: chipidea: msm: support the HSIC asynchronous
 wakeup interrupt
Message-ID: <owbhv7vtgskl7awsawgseemppfuttyvogcbcpirumf2vyjbb2y@mrvb6qa4bw2y>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-5-e5f93ea76ffa@oss.qualcomm.com>
 <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX/W0mPf41q8LA
 pmJmoJOT38wK2SjDwFKs+7HP5rmJtcGilwY/bl6b+Gld+tVDwlFmi+Mgtmc/3yPJPKqT+SbkyCq
 TdXUFABAKgblLbNO84+u9VhEFagxabU=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2188d1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XR5CHqxU8HvLsaBWe4oA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 83U2_Ho3GXi4v6cDZBGZ9ibWeQmD42Hz
X-Proofpoint-GUID: 83U2_Ho3GXi4v6cDZBGZ9ibWeQmD42Hz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXyAX53EflmLAr
 nfIpAambFxAoLXKLZIgbok+3Qy4VaooJ11fgZX9khRn7i0jy+HiaNlRbul+fE4KeUrweELv3zQ9
 fsOuNiext51xBCRSORbUbc615IvUNNS5XFpuq/mgxT3t/tJqWZXu70WnmiZgHbIwr2sAMS5nAH/
 Ne/fOjpfwlWG2h0Py6O6555gbpDQJ9k3FuwEiDnjtTHdECmwYNrs89BpWJgwttGz3fH2LAaSzNd
 GdWkFyR4YHDxnONUnQl92NPkURmdRcW/W92AdSFTjyezivq6xnVXFCTIhLIKLwXmanosNOAFxqh
 YU/Akw+2wZIp8e2QyifCymtjplfG/YuV99YSMbyMAVpcAJk079C6X/d3uLHHQoh3dqw41DZuFc1
 PLssXglIfLn/NcFSkmRrzOWg6r7NCmnHDYcP4g/Cx3n5wBM8W4fn/Ct9tHInGiaa6Y8KNVG0DxD
 2Leh910+B3GNH+cEc6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:33:07PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:09, Dmitry Baryshkov wrote:
> > The HSIC instances of the chipidea controller runtime-suspend with
> > their clocks gated whenever the bus is empty. HSIC has no VBUS-style
> > connect detection: a device (such as an onboard hub coming out of
> > reset) signals a single connect event, and if the controller is
> > suspended at that moment the connect is never noticed and the device
> > never enumerates.
> > 
> > The hardware provides an asynchronous wakeup interrupt that fires on
> > HSIC bus activity while the controller is in low power mode. Pick it
> > up as an optional second interrupt and attach it as a dedicated wake
> > irq of the core device, so the PM core arms it over runtime suspend
> > and resumes the controller when the bus reports activity.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 3ab3daa78e34..e28ea87f9898 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -4,6 +4,7 @@
> >  #include <linux/module.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> > +#include <linux/pm_wakeirq.h>
> >  #include <linux/usb/chipidea.h>
> >  #include <linux/clk.h>
> >  #include <linux/reset.h>
> > @@ -173,6 +174,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  {
> >  	struct ci_hdrc_msm *ci;
> >  	struct platform_device *plat_ci;
> > +	int wake_irq;
> >  	struct clk *clk;
> >  	struct reset_control *reset;
> >  	int ret;
> > @@ -261,6 +263,19 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  
> >  	ci->ci = plat_ci;
> >  
> > +	/*
> > +	 * The optional second interrupt is the asynchronous wakeup interrupt
> > +	 * of the HSIC instances: without it a bus connect arriving while the
> > +	 * runtime-suspended controller has its clocks gated is never seen.
> > +	 */
> > +	wake_irq = platform_get_irq_optional(pdev, 1);
> 
> You may need to consider error case:
> 
> https://lore.kernel.org/all/20260807065619.30604-1-phucduc.bui@gmail.com/
> 
> > +	if (wake_irq > 0) {
> > +		device_init_wakeup(&plat_ci->dev, true);
> 
> USB wakeup may NOT the same with system wakeup, the user may don't want
> USB event wake system up from suspend. You may consider the solution at:
> see data->wakeup_irq at drivers/usb/chipidea/ci_hdrc_imx.c. 

Sorry for the long delay. I'm dropping this patch from v2. The wakeup
interrupt will come later together with the runtime PM.


-- 
With best wishes
Dmitry
