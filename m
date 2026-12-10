Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891690;
	b=g5S1PmbHs/VFJaqCQIG4U5JNBnAQGGuTeVc0KtkHgD0LuLiWhc3/o1Ov/PxNGoyqPYWx
	 92FksuVgItp5aE71pr/GXqTFyaLVY5U/WZYKvR3Dt8gUhnbyE8y2Jc09ssn7xQ0H4Dwyj
	 1bLkGkeSeDcPoUgCa0GThbUBCypPa1DPRGcaxFWUBXOnCN0MCRfc2+rsF+b+3FY9UVgJH
	 f2uJXfwJwfkVMs/08erM5Rr0MfeF2j8exNQnUq7bKbwlMtHqS8gINwRAXYRXMi1Jr4QjD
	 5lkUK4a1tjL6f7zORgJCk37BR0PnuzA5gqhvXNd3Nh3ikYHRTur2E1WCTl0LuzU0E1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mfKJaqnnx0ZJN5HOp0vkvDsz1i6YHJxiYreAQKS8494=;
	b=op3kLs9ZM7nT48lIEUUG3YteAVoj5Ri+Pjz9KBodKZXLzMz6OL0uzB/i1ppC6aY9wNNU
	 fDrISEdeXU3ma/J9nHKuiZDELA/JiXKGz7SC22/FE10t5HPCGlIpqOAfx3ywyQvqW9wAR
	 qZAUsx7159yXJrp3kpOZkBe6cav8PhkLfhTnO0t6g7w1EKWaGonKkkZ3i9B554psoWr4m
	 7nrvVuc99DpHXQBlsx7i/5unZqSX0E7yOOKnz/oqk6AlDzMRukZStavm7K+x7mUOrGDsz
	 juXbTRhgNAmNex1VZ75s4jeqkf6+mDa98oTYNqnsq7F72RVBiGBLroYSLytKwa5xJ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="edv5le/z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCQdP1aF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E504E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E504E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edv5le/z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCQdP1aF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J6bO3177979
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mfKJaqnnx0ZJN5HOp0vkvDsz
	1i6YHJxiYreAQKS8494=; b=edv5le/zRG4uraP7KVDc2Z7QuYa1Dmlgm0rGizx5
	AWRTx6S0vIX0SDGxDY6AOz25pgImM9SN5/v3ZTSSr37cjNQIziYTJDT1NTK6D/JI
	/qGLOcHm/ZPeWJZU5F1wl32OP2mVEO5j6xfaPqAyRJgMGz4N1C1V/HBV7ML9FQsC
	/4w0SE/CR7mu7wOz2T9a9ask+lUTOwOLOTWXYSHBobH5QypD4P0ty4Ar781KzCEe
	L2Us0lGa5HaBUXMyszwpfZeDwHna7oZ4ZyDQvSjemBqCNb0NRWwlBwsRXGJdD56Y
	jkVK7fP6L4y6qZEQMxNgrbi3SJsMuj99q22xAp6BkL3G9A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8g8pw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:34:49 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso3300855eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891688; x=1797496488; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfKJaqnnx0ZJN5HOp0vkvDsz1i6YHJxiYreAQKS8494=;
        b=NCQdP1aFsNRSVYlJnqJDx0iqDZneOb8HTGXQcsqJeBIZlhWp8b9yzYaEMomK3DtNcK
         xVQUAJYKkmYPk135PHGcmZYQLwTY1cf+pHOVu4E/xO8wnonCS8ThMB/Y2cwgJX5cqJtw
         htSVwztbvAW0Rs4QaBsk8x/R1X6WGjyDBjZR0Xd1MoUqJlUfzeekBNyFdU4GSHn2ENOk
         DVhvGf/dk4f+0z5O9VBB7iplFuG3wHY6ui7TuIFz6eQXQCCAXE5nw3jnUeDI5tQL7mNs
         fKYdARyxaIi8eLVSey9RhnLPyWUaDfR0CGrKapT8CqLneQFUtP2p+cWqmeZl8FplGZcK
         YNAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891688; x=1797496488;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfKJaqnnx0ZJN5HOp0vkvDsz1i6YHJxiYreAQKS8494=;
        b=fxGSWSS0gQI3jkeuGQj4/zBiwp+LAEYDCrFxPdG5ZJAGjFrOc7Csqy7foIT+JWHRRI
         TAgyTZ3kiuSqWTpR6+seQ0veivbmGAFzWhSVMWZGyaamIMqTrpawbAcHk/K38RsOklus
         79k3Jka12rtsU9n9SBPuxRZymVlyNKFi5u4mf8fF3kszkINK9TXkSejCaI6hb+crLD/O
         EgRAlEwJIJUpj+RdAFzQhApCPEMNDEBOMYGY+Hldhi9V2d8C5X9N4F3eT0COCTyGq6t4
         y4p7B9E0IIKKG4LeW/Hll4XKFAesXLnw9d7PDylfQ54FgsTxk9Ljw/+rHAw8Li7QoVkz
         XdOA==
X-Forwarded-Encrypted: i=1; AL+hErGLQkRLaBZIk/cDU3r6aiDQcUj03KDzb7iYb7+Qm4+QwD+hf46Mpt2/OyX340QsO3LrH941keib7BPP0VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxZ823L3oR6blvsrhcUw6XsixoVYUn+gwY/eJdg0drsiSYZx3r
	DyFPi7sYK1y5Ocy2cbrkQOExQaDAj5bcYioa+O6NZtk/WtYvyP5KqlMiS0ptnHG/+p16IPQvoJq
	TAlMzf66w+v44ynJVydOF8/BPtW99qyWKi3pimKCGOKpbJiqMO2JSPxZdkJweJtY6Hp4=
X-Gm-Gg: AZFdTZcciieM/2f0+eGVRC23rnYekXukv9BMqdy36tUSH7bULyDfmKZWYs36RRtYYPq
	lyLUN/6Qk+uhymQ4OjNFo1h4QC/TS91KMxV960slhsQJjXjKUnx+bsGHyzEK0mSqv8gveNV+wTG
	jgYvuW2BlpOeuj5EYoJYxl2wMh5SY2BnZkOH8L6SCx98Mrcr+dtDeHmfVK3jsZG0p12iEy3h2NQ
	WodsqcTAD1wTWVlYSClvDnib7PF1CgJrZmAjpbXJ8CSdkdiIP11AaTZbTcxKCvtJNiWEOE8XUHW
	41fHPOpc+vRbYFLAd696N2Y6ao0iYni0yzy2g0lhjHoeWl/pO1CX9qMIckjv6EaYdKiVE8QFJW1
	yStPBW4Njss5U5ivmLN6/eUwaov/hR1tQpsO6EiimbyN8Je6JWzrbvLQ/3jrnZmNqRimjKcYpgi
	w4p87oChhv9VWINWgq6YVSAI4=
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr4359483eec.18.1796891688127;
        Thu, 10 Dec 2026 00:34:48 -0800 (PST)
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr4359464eec.18.1796891687543;
        Thu, 10 Dec 2026 00:34:47 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm17966346eec.12.2026.12.10.00.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:34:47 -0800 (PST)
Date: Thu, 10 Dec 2026 00:34:45 -0800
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
Message-ID: <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
References: <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
 <axiumpTbLkCCiywh@vbox>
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
In-Reply-To: <axiumpTbLkCCiywh@vbox>
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a6429 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=QPki_ryM-J5duqJwKRkA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: uH-xL4DcpjIa0tB0KgpN6E0onEzRgI4L
X-Proofpoint-ORIG-GUID: uH-xL4DcpjIa0tB0KgpN6E0onEzRgI4L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX3N7ijgP9rJ2L
 oBBHvT4qQPSq2bp/vBhBLazCwYHRhC/kMBKsADvMeQS1cBigAPUuRTVe7VX6KLn9Soq6HTYRkgc
 GCDTfuXFh/TuR6reXOmHJjH55Vs20EikAlg5q0bn0r+C0Q2hVzvFgaYKJw7okqt380K7PLcha2D
 qzPDFT6pm/tlR1ac4YzHMaeGUg61r2g2gbweRkhJaTJPL30h/+TBjrpYGvdqZMHUu6V5Wuvt+Zm
 b6Gdajeix234bLPnkCFlzXFQUSmVYwDOeIWzfRmziyES+MwVJfps7XnKa7t5OFDaJurItwUOpgJ
 dRhVO9owbGGaMVaI57B0qbgb7GeYyaht/DMyVBemJPXI+6mA8JSN1lR7QVPjwugGVOWHavZEOid
 LSIZZQwt/g8kG+QyYwdVTRrtBHpPr7FkUWeavHFNMGp13Cg830Lg7UEMp1ujLV7eEMwUDpyroAB
 Eel8wLld13hz0NqQHGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXy3KsG9V9TdLm
 CyOlFiPIcMPmKREwyEP5YNIQo4KOxXNN/AIgOczR6k/yiVoFEbjOwggmU/9vQ0IHxKsd1JtB46j
 tNveMi7rc0mvW4AS9Jr8zvHdghG2abc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033

On 26-12-09 02:25:49, Thinh Nguyen wrote:
> > > Yes for host mode. The wakeup restore in dwc3_host_init() can be moved
> > > to dwc3_gadget_exit(). 
> > 
> > We can't do such move if you want host's default wakeup option depends on
> > sys_wakeup value. When the gadget driver is bound, switch device to host
> > calls dwc3_gadget_exit() first, and dwc3_gadget_stop() later which disables
> > wakeup.
> 
> dwc3_gadget_stop() is called from usb_del_gadget() within
> dwc3_gadget_exit(), before the restore. So the order is fine.

Yes, you are right.

> 
> The dwc3 core is what knows whether a gadget driver is bound, so this
> shouldn't be deferred to the glue drivers (see commit f9aa41130ac6
> ("usb: dwc3: Properly set system wakeup")).
> 
> But fair point, we can avoid overwriting the user setting. How about
> dropping sys_wakeup, and only masking the wakeup in pm_prepare() when in
> device mode with no gadget driver bound, then restoring it in
> pm_complete()? The power/wakeup will then always reflect the user's
> setting in both modes.
> 
> Combining the changes from this discussion, something like this (not
> tested):
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index c061f31d4c55..8f694162a296 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -1800,8 +1800,6 @@ static void dwc3_get_properties(struct dwc3 *dwc)
>  	else
>  		dwc->sysdev = dwc->dev;
>  
> -	dwc->sys_wakeup = device_may_wakeup(dwc->sysdev);
> -
>  	dwc->has_lpm_erratum = device_property_read_bool(dev,
>  				"snps,has-lpm-erratum");
>  	device_property_read_u8(dev, "snps,lpm-nyet-threshold",
> @@ -2874,6 +2872,11 @@ void dwc3_pm_complete(struct dwc3 *dwc)
>  		reg |= DWC3_GUCTL3_SPLITDISABLE;
>  		dwc3_writel(dwc, DWC3_GUCTL3, reg);
>  	}
> +
> +	if (dwc->wakeup_masked) {
> +		device_wakeup_enable(dwc->sysdev);
> +		dwc->wakeup_masked = false;
> +	}
>  }
>  EXPORT_SYMBOL_GPL(dwc3_pm_complete);
>  
> @@ -2881,6 +2884,22 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
>  {
>  	struct device *dev = dwc->dev;
>  
> +	/*
> +	 * Prevent unwanted system wakeup from connection detection when no
> +	 * gadget driver is bound.
> +	 */
> +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> +	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> +		device_wakeup_disable(dwc->sysdev);
> +		dwc->wakeup_masked = true;
> +		return 0;
> +	}

Return 0 directly here may break below path, but it is tradeoff:
- Return 0 here let glue layer has chance to change wakeup setting, but
may increase system suspend/resume time if dwc3 has already auto suspended.
- Do not return here means glue layer may have no chance to change wakeup
setting at glue layer.

	/*
	 * Indicate to the PM core that it may safely leave the device in
	 * runtime suspend if runtime-suspended already in device mode.
	 */
	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
	    pm_runtime_suspended(dev) &&
	    !dev_pinctrl(dev)) {
		dev_dbg(dwc->dev, "at %s, dwc3 auto suspended\n", __func__);
		return 1;
	}

Except for above concerns, I agree with other changes, and I tested the changes,
it works as expectation.

Peter
> +
> +	/* Let xhci follow the controller's wakeup setting */
> +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST && dwc->xhci)
> +		device_set_wakeup_enable(&dwc->xhci->dev,
> +					 device_may_wakeup(dwc->sysdev));
> +
>  	/*
>  	 * Indicate to the PM core that it may safely leave the device in
>  	 * runtime suspend if runtime-suspended already in device mode.
> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index 294d2736cd28..7501c51403bb 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h
> @@ -1185,7 +1185,7 @@ struct dwc3_glue_ops {
>   * @dis_split_quirk: set to disable split boundary.
>   * @enable_usb2_transceiver_delay: Set to insert a delay before the
>   *			assertion of the TxValid signal during a HS Chirp.
> - * @sys_wakeup: set if the device may do system wakeup.
> + * @wakeup_masked: set if system wakeup is masked during suspend.
>   * @wakeup_configured: set if the device is configured for remote wakeup.
>   * @suspended: set to track suspend event due to U3/L2.
>   * @susphy_state: state of DWC3_GUSB2PHYCFG_SUSPHY + DWC3_GUSB3PIPECTL_SUSPHY
> @@ -1445,7 +1445,7 @@ struct dwc3 {
>  	unsigned		dis_split_quirk:1;
>  	unsigned		enable_usb2_transceiver_delay:1;
>  	unsigned		async_callbacks:1;
> -	unsigned		sys_wakeup:1;
> +	unsigned		wakeup_masked:1;
>  	unsigned		wakeup_configured:1;
>  	unsigned		suspended:1;
>  	unsigned		susphy_state:1;
> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a8..9164698fffd8 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -3101,9 +3101,6 @@ static int dwc3_gadget_start(struct usb_gadget *g,
>  	dwc->gadget_driver	= driver;
>  	spin_unlock_irqrestore(&dwc->lock, flags);
>  
> -	if (dwc->sys_wakeup)
> -		device_wakeup_enable(dwc->sysdev);
> -
>  	return 0;
>  }
>  
> @@ -3119,9 +3116,6 @@ static int dwc3_gadget_stop(struct usb_gadget *g)
>  	struct dwc3		*dwc = gadget_to_dwc(g);
>  	unsigned long		flags;
>  
> -	if (dwc->sys_wakeup)
> -		device_wakeup_disable(dwc->sysdev);
> -
>  	spin_lock_irqsave(&dwc->lock, flags);
>  	dwc->gadget_driver	= NULL;
>  	dwc->max_cfg_eps = 0;
> @@ -4992,10 +4986,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
>  	else
>  		dwc3_gadget_set_speed(dwc->gadget, dwc->maximum_speed);
>  
> -	/* No system wakeup if no gadget driver bound */
> -	if (dwc->sys_wakeup)
> -		device_wakeup_disable(dwc->sysdev);
> -
>  	return 0;
>  
>  err5:
> diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> index 2c6a7eee4072..eb7bb4a262b3 100644
> --- a/drivers/usb/dwc3/host.c
> +++ b/drivers/usb/dwc3/host.c
> @@ -220,14 +220,6 @@ int dwc3_host_init(struct dwc3 *dwc)
>  		goto err;
>  	}
>  
> -	if (dwc->sys_wakeup) {
> -		/* Restore wakeup setting if switched from device */
> -		device_wakeup_enable(dwc->sysdev);
> -
> -		/* Pass on wakeup setting to the new xhci platform device */
> -		device_init_wakeup(&xhci->dev, true);
> -	}
> -
>  	return 0;
>  err:
>  	platform_device_put(xhci);
> @@ -241,9 +233,6 @@ void dwc3_host_exit(struct dwc3 *dwc)
>  	if (!dwc->xhci)
>  		return;
>  
> -	if (dwc->sys_wakeup)
> -		device_init_wakeup(&dwc->xhci->dev, false);
> -
>  	dwc3_enable_susphy(dwc, true);
>  	platform_device_unregister(dwc->xhci);
>  	dwc->xhci = NULL;
> 
> 
> Thanks,
> Thinh

-- 

Thanks,
Peter Chen
