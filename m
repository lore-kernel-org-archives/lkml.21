Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360065;
	b=SWSa1Gkci+yy0hUDKEXVDNXVW0bL1CnkFe/L9JmOClRexeJJTJqDSrtxWo3x/IOWaz4t
	 U0c9NcMIna0OX/yTm2KF6MgdqxPQyr3HWN+z7MQDl/aZTGh3crlKUbgJuRIdunuhuk4L6
	 95WC1+WW2kgpR+t3tHdlZtbMC5Wd1aq98R+aPO/pyknlAWu+KsjHGQEJTnWKJVCTJOE13
	 9x8WaTnQ+ekgiZwGUCnSeTis1Pabc5/oMbaYIpYqwesh6A5zoK9xE3CDCRRUT0lgPXC30
	 4pv+erSZzvZbRh3NWmL1Bz7o0BN7vjwYeGKc3nLkOOtonwPdDJ3y0slOj6rIVzGRe3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
	b=KjveqHQikf55RPjRFNfR+k5z23AOu7ajmnQFOjUreb5K9wHiUl5T1PDf2xsCmmGeHhyA
	 Neo6+SQzSNbbX7fyryC0j3/jciOWmlM19lxJh5l4IU0PJHmarbMaEv14c/9eMvgqKDeN5
	 g3DDdK5xjYV9qkO2qe5dHaQB1asjPfxprMt3D9Qkz87QHcYreSOofxKwmlKNJW9ybo+DO
	 w2BBhPoWGzj5kZZpaL3HrCCmXh8UXL5ptFGEoj/G5/W0ZZLzqZ/xNYvGK3ada0WrjpTaM
	 zgw19rqJNhLdjAd7xqXlUvVeQ7w7PB5a0SScJs2AXw0L11M5yo+p76b6qWmOpIoOIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE1F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE1F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1Ozfe9g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jf6j38mW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGw8Kb888899
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=y1v5t/Qc0UqSGA/siIaJ6KBf
	aS0NBfEAKtL7001KKPM=; b=e1Ozfe9gVoOe14IZC1AjmIVc5oYnsx3AQ5xb/RY7
	4/X9Jj2XhIxeO0I03FxQxULB7kCkPZo+F+unylcslqRM8xWg0HfJigxI3SPfM1cD
	hMQ8gxYc+VMlanqOwglOWzOWLwpa5Gd+K0Zf8AJdj4oQyGtZaVSNHrZRe24lCHrV
	w3gR2IZIStSNRBXgM4vSiPILxfi10Anvb4uAIM1YPtJUmRQykQquwBYy1xo3ZBDJ
	ZuNJj/rXm2yFV2ih8mRk7tPYjXHWmToCgeYLbHOzhRhGdHke/dMj+LNOwfcbuRf3
	dlK+ZRZZ5BEwBY5sKejKbgVsdjFXAwjvJDRjvapyd9rnlw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48nq1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:41:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so170470241.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360063; x=1797964863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=Jf6j38mWpzQpwfDsacTsNHOWftqX9KFbtygintvjRtTC5sRhRSy1BBHe5EijhMkzG4
         0xKa68RoJy5Re5y60ToUhu06AkW9Jfa5MKjin9aktKs6OAzFY3fTto+Ic7e++GaoYQ/5
         2CxYGD+v2oV/t4F8zwHgyE/z/JffJQJ5l1piJtUWY2+pd7pUplIvTlKy5qx9vAcg/iBz
         swnXiDVCD1Jvl2Dq8bLKsRJLTUbSFjUBitZe2OvGlOKxJky/q/zDFWiZ8dZ8RHTOP/B8
         XjijjLfrkuxbsHwOXWOfTxYVH/RWALkxiLAPo3wUIufOLuWa/+X4U9+33pr7ZmpRPOCF
         eudw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360063; x=1797964863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1v5t/Qc0UqSGA/siIaJ6KBfaS0NBfEAKtL7001KKPM=;
        b=WnZf9twNxtA7mAg3OAabimtZxMTR5KC+TpBJ9TQTbR08DMGahRj+F03VOg+MiC3AB4
         P4Uawn+E2mQ+TXgHpbfzHu8olt0jXyTy/9bxOtlEOa9WolV4L/084+vVWExRx4Bc1M2g
         HoQTUbKqN6D+wM8x85drDydJgvTmIHhyNsYogpKJhQsHF7nIhZN1VED8sTC2QK6/Dfa4
         LMjm1jlbFHGjFyNzJSH7CAYNCbHY3P1XTeNKUNdi6lRqB4i0H9gx30z6BLg0z+fedqBr
         tMtk1j1Q3WELPb6oEz/jfg1AC3O9azGf0ea6i8YTX6T1Hfe+07FgPKsjyuKSyjOoZRqL
         53iA==
X-Forwarded-Encrypted: i=1; AL+hErGzFmFIhgoefEuF5SbF1gO5Z2JV+mTcrbuTlq0cglifw4Ly0m8ENAWoEHiavtqZqnNWlxxciWJ2O0mtdR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGla+HIA9GO/fSjRL8OuWDfE4s+70Q2KBodu4fA2wd8wdbW3S03
	wLtl4snBwN7/GVx4edev7S5x6d+sZ31F6Mtnd7UOQz8ELlxF6mUIrYEyzk7k0od8DUSbOi7bZUX
	Ayslvws4MTzDbV5C5KmDzGKkFnt0nYjishgvglGN49gXOeBss5vuUU8Sd3J0wRJZycb0=
X-Gm-Gg: AZFdTZePVbzToJgByQ6k8VHcRHhoMU7UbmWvMzFCw+dYEoTQ2KpYPM5YfzQEWuPeH+V
	+yzdMNqHX/uSAgit7nNfsDPdxqAEbNERTq9yYstLpo39Z7JiO3LHZeUgqX8izo5KNQUu5es2V1U
	BBCOu7wAoX7nGFmFRF4HqZGUnUAWU9mTl7kleKHVVsdGvjCR3I8LqJ1nBRZeJEaP++XFoRlNR3J
	27wqbzO44xXkCHiJ/mMVjnCNTIBPbaO1Qtr4cFSuISVunVd6eMgJanikSb3XZPbt3B0ZJpYJ9SE
	SpYVp/OYZA0u7QCLEn7sPZ+QqmDSGyY68XY1GZecUjnLcHTSiWpmW57m+8Tz7GntYJ80I6KSM1O
	eRcWYmiDCb/T6CCdn4zbIxkaGW1OvavITPxqZMdQ8faRKc0ex8rIaMDlDgqNzT4UfjNUOPHH9CK
	ug291+Irt5+iNLvYLQ9CU1WTushFfANChtVAfJxEaIKwdNIHeRIrDaRdyG94O11johA8eaCn50
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307892137.3.1797360063293;
        Tue, 15 Dec 2026 10:41:03 -0800 (PST)
X-Received: by 2002:a67:e70d:0:b0:7db:32a8:63bc with SMTP id ada2fe7eead31-7dbcfe53452mr307881137.3.1797360062738;
        Tue, 15 Dec 2026 10:41:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c80bsm646737e87.57.2026.12.15.10.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:01 -0800 (PST)
Date: Tue, 15 Dec 2026 20:40:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 03/10] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
Message-ID: <2ruutrmjmwqnc6rau4wkyaocynro4kp4xfzaf3kwgj2psturz7@46ncjpnfxql3>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-3-e5f93ea76ffa@oss.qualcomm.com>
 <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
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
In-Reply-To: <23470e04-eea2-413d-b055-7451fdfa65e9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXwLd55rUC8XUb
 5lA7khtdzIIMv6jIFMHPAGw9vFZtMLeuctV+V3BSDkfPNRUW9L8nzZdaJnY2vORCRCiC0ivu5oS
 U6njKt98d0pZxLp24+wuKo58k3ChQpk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX2N41ootrBhuD
 XzKD8n1bP3N8iFQ6o6VDbwi73iLXd/3xWt8BqkvOp3cDuJL5+b9W3Y54sFOXtwuJ/sVNLLr4F9o
 S1LxUIaZoKM5y5vtMR6yQJV6aEvsAcRzVgPoB68htFCYuHAhDKqqZ4CkaMuyQQX4oS+NobQT/rB
 DwW2D1VHjReGkLy6ML8ulKL6ObrGp9yjBxJBto0C/FVTW4JQdTe4nmC9CJJLeW+oqGAmd2ufGa7
 8XWQEVj9cRvSvAfRY/W9wkLxvvY5hJAYp9KbRaPH6qm/rSDkPveqPr7n14ewhwLoBgoobpZ5aR5
 1DIcRwu5i3dpGdUQIAlgLzgeT//mCWjubDcoUV96jj0Z+Lyu7n1MrjqNs+EhpNfBQw/QN/UjxVS
 /mQkWWLaYPVdw/WFwJ6ZDbnWaSvLiBFC4vpg/6QJiTjsbZ3zZNoyca6qbAn2J4Gwpr5qy7nsRoR
 6tV8BJbsHVf3Ly2xFUQ==
X-Proofpoint-ORIG-GUID: YjzBraE0f-5rmG1HukLx1GKtUY-yG-Qy
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2189c0 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=6nj3s22b6mMzZfExMwUA:9 a=CjuIK1q_8ugA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: YjzBraE0f-5rmG1HukLx1GKtUY-yG-Qy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:55:06AM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > With the cal_sleep (32 kHz IO calibration sleep) clock running, the
> > HSIC PHY engages its sleep calibration: the strobe/data pad
> > calibration converges to different values than with the active
> > calibration alone, HSIC_CFG reports the sleep calibration state, and
> > the port no longer detects a device connect - an onboard HSIC hub
> > signalling its attach after reset is never seen (observed on the
> > APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
> > register state against the vendor kernel, which never enables this
> > clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
> > registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
> > working vendor configuration).
> > 
> > Stop requesting and enabling the cal_sleep clock.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> it seems to be used by the slightly different xhci-hsic driver for 8084 

Yes, the 8084 xhci-msm-hsic driver enables its phy_sleep_clk, but that's
a different (DWC3/xHCI) controller and PHY, not handled by this driver.
The msm8974 vendor kernels (ehci-msm-hsic in 3.4 and 3.10) never enable
the cal_sleep clock, and the HSIC connect doesn't work with it running.

> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

-- 
With best wishes
Dmitry
