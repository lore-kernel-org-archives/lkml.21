Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950926;
	b=GXIAuaJHha96dujs8DBJGl31AtyH0u+8r0v8U9Sfc95X4z0ty07+X5i9uc5OfdP/TnBm
	 Awe7hVXh9nRsT2N3l+71MDxqsACHB0sdrbTOIMS7bmNCJcZvP+FshwmgGj7wx2nLJJwCK
	 XkAaM5KurrVHslf1kQVrr1OuSLeh+PkzfkaBLm3uDiZw6R4uJfUkgMYmCR5gln61G+Lmi
	 zB4nk9KjsSPJjeNfSmOspPtFDnLWYvbiD/OpXukJg9o/gnSid3Ht0lhv8oeqBlbPc9CE1
	 s8u6+CdPFqNC1MbN830WFLpmfXKzwyJY6voGcrxtWhwnn7mxczxAEW/A8Ba8EhCs+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
	b=UO5DiYNTe1h8SUHTIn+TJgDehxxIT2ZDrlB7nRm/OtWfBSE7v31aUW2hUqSSRtvU3EGJ
	 yjp8EyoN3/f8SdL2m22WoOYTHS5k6cGhW8xe+3jX6CorP06itZFSSNb54k9Cq+R6U2bIj
	 HXJ5pcLS85zEpmDbtSRIg5soXe6FrsC3jo/AlJ7Ollj8OrW3uyMHtebvOrU22j3blKdFW
	 XVAslPw2A3IX6SuLHCTxFUEIUpNjk4RoE6cyin1vrbm8UxMjfOxL65zvF0AeuxSDi+6nN
	 NYpk3s23lkXkHuB4io4no08fjx/ciGadXAlvZV0Stcn+Uk/C9gJCSg7TIU61aHf6DUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG3apc5+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjGDKUPW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C894F606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C894F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG3apc5+;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjGDKUPW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKaPxm1930669
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=84gYdTXYr7c/TQKXfchxiWwo
	KZn2m7o2NDDVivjmnZA=; b=BG3apc5+rgU2VWaeKuG0/ZwQ8mm9w3gF6UqY6zoU
	h1aDytgqPd/Cu9BE6sVIWe2K/XZUhT8/Xr2TpX16qIjvb3lwRFq3H4TyFgnn3xy7
	aMacs5xK3eNAi4gQya4kUz9seLjffjOgqvhz2m2HOvSmrvP8F8ZUFCf+Fg9ZS02b
	5a6idtJ6ZMYlWQ5XrI/MfErM1QEou2AFyyHtch+ljXnrF3XOABPPLK5GTNRJf/rk
	Vyq9DweC677Pz4pwykLLtkCkvu9NMpKf1GAQAmYf+MIfPfHHbbakVJnhUQwohgtV
	1fffI1RVonzpp7cE7dMEytOVyNjQBnMmVjSmrbRsbOr2VQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa3anft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:02:04 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso656941c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796950924; x=1797555724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
        b=cjGDKUPWJQv3Kta6P6DpJd1CiMo9e+5h8i34YyXmyA4mDPeYKFcTJWXqdvBP3NQ2Mr
         CmZ7I5dHKvphqTlyiAErOZP2A2F3y6djxqEHSawX8Ba0+extkEmARIMjYvFvWh3Pn+Yc
         RUC/IIsrO1NqOpkPs1Xe0dghzkiC1oFoA1qGt+luabtNK+t8qZv37TnU0DBe8ra0ss0S
         ot4OkH9gxZIUFaU8B3KS7Dul48zjM2ZBp9xQ1DFu25OFonO7RrnUtZVzy23a3m/PwRVD
         vpdwtm+SoakynHjF8amlY2eg2VRtoomdMUSqHNBkMSyUDGVjPYPfzyO++a1gTGTPM/jo
         xeuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950924; x=1797555724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84gYdTXYr7c/TQKXfchxiWwoKZn2m7o2NDDVivjmnZA=;
        b=2gmJmCp4dsuFnGKMHjtgSmv+aTbmv5eE1OzFj79oK8i/PDKEUkCT54bIUOVY+VF8ks
         sivm6gycDodBslEuUN7Fd8/k7gbdzcsiDw/ZxGhNyb7jl85/KYBCGKsPgOiDnQbzvySP
         fhij9IvTMFlQsrQ6hgaSkQNqlF4lj6w2wrD7syKtcAZSbMbZ9BcGg+JfN/j2PCcaP/OQ
         b9iihflrB/Cqy2QkqVv09RvR7DQ5jQedpLbs+vvRCq9qYoz3rFk8JRrQq9VwKX5cHC5K
         gsxJ9Fpzf/6mtDekWQbGE9GIsMVHnUl5QVnW3OlkrW28Fi/8dfyZFHhlxD4AGg1waUZE
         n0iQ==
X-Forwarded-Encrypted: i=1; AL+hErGmZoVqSd6aZauEFzC+ZCnQFBWtr9A5o7ZP4HRMVieUvIk68Ui6y/ZyOjeWsgLwpUXW3lf0OAu9sjz1C20=@vger.kernel.org
X-Gm-Message-State: APuU4Z80UEHHA0xVdyKAFldbH0RlrIAJiDd55W7PQDb0llFuoyRBNY59
	gxvzg0DpL87BySkKlwxps+6hM9FsfinNuaCjhH+9YHSR/2QTUyZCt6fbxUoErcptNBtRLI+6alu
	qvpYzVo/OU+OrLsflRRJz1NrQUWZiCiLCZn3xtQWxRlThthYOVp3jM9HqfQXFbQcHmHU=
X-Gm-Gg: AZFdTZfFQg4sSYfoYz1iKU1vKat54/fyS8+jUwuqyDYFMeeKNIi6kg4WbAG4v0soH4c
	MF5yA4gwV8jGgWjrixJ/cSWCk3AUuuVmXwdhEYlNzbZpo/f5OFw6Egog+IXfyIqfDBxd0C/AVeK
	jHCfDoYq0kkVQa+4JYbZzv+aubzK2UxuHLm+IkEbO4WqKju7SV9Ps5Q0oV8eoL8CQUGKdRyULFr
	n/XTHhQ8e8Acnf0IanUUzIdu//AfvrzdVQQgl0v2yNUTV2ZwGXSb0qyZ1MJbudJ5Ef9BFdIMFdD
	8aButt7+ZPApjXAVHManNC64PlFvWZwiftKt7HxNOGC9ibUtX8JVlQT0MDg8r1peqIIKnF/NFjT
	0WFUF/7Oq09e5tm5sw7VPjnxSWb/KiIKAbmphsN9lrQf6i6NvT2Wb58Q5FH1apnguh+WivqVIO4
	KU8RqrE/D84J/RVFebEWEZrjU=
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1053471c88.41.1796950923980;
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
X-Received: by 2002:a05:7022:7f13:b0:1b5:2988:eba7 with SMTP id a92af1059eb24-1b614f3474cmr1053438c88.41.1796950923463;
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941210sm203454c88.2.2026.12.10.17.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:02:03 -0800 (PST)
Date: Thu, 10 Dec 2026 17:02:00 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Johan Hovold <johan@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Udipto Goswami <udipto.goswami@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        "cros-qcom-dts-watchers@chromium.org" <cros-qcom-dts-watchers@chromium.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/1] usb: dwc3: qcom: Keep wakeup option default off
Message-ID: <axtLiLLXTp3zLQNp@hu-petche-lv.qualcomm.com>
References: <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
 <axiumpTbLkCCiywh@vbox>
 <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
 <axsuvhLSHacp7sva@vbox>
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
In-Reply-To: <axsuvhLSHacp7sva@vbox>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMyBTYWx0ZWRfX9a5DtLIlpCfU
 Zn+akyaTUoNCiK0epNPPg77RztTDLTCOQyDJZtJqkllrBmJBTPrY66QD7L0KUzOp7+o/v0GVpJH
 +vv/BWJKD5HR9VqQJWZhljvnNKNLuE6LgbTCvhelx9oefEodPeYKb5CwuM2nsWvdQEhxpgRCINS
 AupROimFnUAk61sK2G1cCqNu/mC99GsvSD2hVGLuUQNyHh/et8kXw/RlYXBMY3c68JOWaSfLZRt
 JuwNZLdTmOC8IijL6WXFfv7eUio74kEb9kAUkExksIbfgpKJX9yIHjUyce+aN3GOnuNBOT+URug
 Rjex3RWR/jOh5vKy1G10/kY7y4brVJJey3JDMcPNBt+0l8gFFfX3xP11YHPAd8HOA0nIbpjhwR0
 LQ22V/NWpHG5A89jTBrAfP2TDVmKIV3Ovcwi1f17eewb3nhoLM+Y7pJJ35cS6v9Y1WRcjFY+3io
 GGnDOwAKpUjx+VDe0Wg==
X-Proofpoint-ORIG-GUID: sF672L9WXDSjiROtlzzW_2lw5iRq1Cso
X-Proofpoint-GUID: sF672L9WXDSjiROtlzzW_2lw5iRq1Cso
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMyBTYWx0ZWRfX2iJ/fIyPydpD
 XsA6GW+ywIpLPhj2esYrLOudPIwFKeVj9TALflB1w5/4TFw8UJB9LxdZ+T9mfM01pGXQ5F0ssW8
 p2UfJKUdVHrbSr6JjSQLEIdneSSGxwc=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1b4b8c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=-QgIsUAkWJVZ1cFUSf8A:9 a=CjuIK1q_8ugA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110003

On 26-12-10 23:29:32, Thinh Nguyen wrote:
> On Thu, Dec 10, 2026, Peter Chen wrote:
> > On 26-12-09 02:25:49, Thinh Nguyen wrote:
> > >  
> > > @@ -2881,6 +2884,22 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
> > >  {
> > >  	struct device *dev = dwc->dev;
> > >  
> > > +	/*
> > > +	 * Prevent unwanted system wakeup from connection detection when no
> > > +	 * gadget driver is bound.
> > > +	 */
> > > +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> > > +	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> > > +		device_wakeup_disable(dwc->sysdev);
> > > +		dwc->wakeup_masked = true;
> > > +		return 0;
> > > +	}
> > 
> > Return 0 directly here may break below path, but it is tradeoff:
> > - Return 0 here let glue layer has chance to change wakeup setting, but
> > may increase system suspend/resume time if dwc3 has already auto suspended.
> > - Do not return here means glue layer may have no chance to change wakeup
> > setting at glue layer.
> > 
> > 	/*
> > 	 * Indicate to the PM core that it may safely leave the device in
> > 	 * runtime suspend if runtime-suspended already in device mode.
> > 	 */
> > 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> > 	    pm_runtime_suspended(dev) &&
> > 	    !dev_pinctrl(dev)) {
> > 		dev_dbg(dwc->dev, "at %s, dwc3 auto suspended\n", __func__);
> > 		return 1;
> > 	}
> > 
> > Except for above concerns, I agree with other changes, and I tested the changes,
> > it works as expectation.
> > 
> 
> Thanks for testing.
> 
> The return 0 is only needed when the sysdev is the parent (e.g. dwc3-pci
> on Steam Deck). Otherwise, we can still let dwc3 stay runtime suspended.
> How about something like this:
> 
> 	/*
> 	 * Prevent unwanted system wakeup from connection detection when no
> 	 * gadget driver is bound.
> 	 */
> 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> 	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> 		device_wakeup_disable(dwc->sysdev);
> 		dwc->wakeup_masked = true;
> 
> 		/*
> 		 * Don't let parent sysdev (e.g. PCI) stay runtime
> 		 * suspended so it can see the masked wakeup at suspend.
> 		 */
> 		if (dwc->sysdev != dev)
> 			return 0;
> 	}
> 
> If that looks fine to you, I can send out the patch.
> 

It looks fine to me.

-- 

Thanks,
Peter Chen
