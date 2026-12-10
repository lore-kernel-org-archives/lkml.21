Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897070;
	b=MMD2piF26tMFyJXH8WKNtNQYafYu79PNkRjHBDxVxRFqUJ6NFoefvK+0+M/O7fe0ZqAe
	 ANp36m++cIt8wC1U4LJYE+hHf84FMZ8dRyMTDbWCKDJ7EKKMcYjbcrhHAIptDJaVxAxc8
	 TKHfETB+xof7i1R8epifw2WG6mvRgSBRQGu9MMo6UTIllQFZDvN4+BO19tIiOTGFDunqh
	 rNDgdWHzbzvDGe7AIBknrBUqyUiUyNoDZLIGc980AGQvMgsljWW3EY1/B7yxJ8jyFxh8f
	 Nopl/hR+6doI0/2jLcbSv5GJIrp3ZL5wCak4WAJjdthHB9wRI8fEOSNBuGh63SLWwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
	b=gEWST7VS8MswBXzp1JfhyseJ+y93KDHpvB6ZxTvTAIwJw5NDB+5VbqpGJ+sfe4tng7fM
	 f0bzjgeedaDFVja7+BxrXX8+TioW67/gMunIWbRMvUQz/1qlA341UCQCpU0lXjwdx2lY6
	 Wxl2UO5vLNUNMdeaklV45+K/vXKmbVGeLUFdTZa4Mvb3MBUV6EYPPl3S65scRJcpymS71
	 XRD6Q6ay1BsWX5ar55pAj52Jn6MwGuFoKqaqTrC+vpEB6OzC56wjYE4/UCiBQ4mSWAZ2g
	 m8Vazj6ljNPv6OrIkqSBj52bqUKCWbqYj+t4iyImjMBWpTyzOgaevOyLkaal25x4VSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XvdfKDeE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XA/bq69A";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30611606A697
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30611606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XvdfKDeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA/bq69A
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8weBW008457
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EvvDBXx+lReKG/hAcEFXfT7m
	Anxe7KF5lbPauuzsprE=; b=XvdfKDeELV4lecl96uyJLn1HwBZVsdiY+Pb4aagJ
	Rzkj13Tx0KADCNRn0CjEjwTsMzHKZiOIuKfXdLaroa5277pCL22sgx/NG9/kgu+a
	TOfQUBPwhdvPF78IyucnzFY47neH90iPzr+sdU2hFZWoV8u4tsaj2Qxn54m9UNr9
	sEbQWic3GC4B2c9Il+1G5Hyye1lPQ+WbFufQ/ShZJGNjne7+CB2gdeSeD0dXC7lc
	n/kTOk2mw1tbUUA54WxCpg2X84KI9vN0tDBs+ileVaEKZNmmczG7TXbS55DRTK3Q
	i4Tz1jQdklG9CnU/WfcjYEBT2LtF8IeizNsd3AWvZCcvjw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg031uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:04:26 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so430423eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897066; x=1797501866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
        b=XA/bq69ALti81Jpgvr8gXfF6/PZ9OpQnowkxh6aEVz6nJhThxIiKqjnDIzSglieBX2
         izSrpocN95V7qyOWzd55U/nknMRMDTvSZTh9QY14aYxwV4CYtQIWNFaMvbSs7O+lYTOb
         aCuPkyWrWkx+tE+OT92aEddRcTGmhyt0kGAvs69yyV0KIRIgde/vwkKuL3HomddIGP+/
         N11afXOIPtEmlbq6Zq+z62VwiUJosJBqVGMB3RHE6HAQdloG6gOy/ENTn9GvXUT71x9p
         NhLvX9Jethpm4CjlunTopouDMzkep4Qz4sCbulCVcoh0ITEWFVdwvCC7Ta8+Gs90LgsO
         86BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897066; x=1797501866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
        b=j4kE9suJpttxkWRha89/v1228kPUTWGZuzBoT+dxndti2HoZ6I8dJOAi1mri0e2Cez
         04dfm3b85ds0fFRNVHwtozW4OtJrf9Qcz9Yf4ZrjYNEQiUzTaEdsrqdui9/H5orSgpyD
         pRrCGZfX2opIqcn3MifWoDowz3i8OoCTqLRR3mkLqBrGbsofX6+wAwbCEjNVOqQQsaS8
         8ns+/B+PXk9Dc9J1Ue2ndcgZybSsNec7U0dVT0zrh/broly+bo0UjpeaYDL+LRvDXtV5
         y2UOIx4W5d1Ii+zKxDlS80RwmxQ11aL7dxIJChDazv1xa3csNWfCwoT0vJsZmz6qSyZ8
         jCbg==
X-Forwarded-Encrypted: i=1; AL+hErFv4OfY3oypiu9YjCLThS58mSWB3aCoqhGAOUot5BHdQxZX+i9mivk0+GXPdVWJZc7/jkREgSUVQFb3An8=@vger.kernel.org
X-Gm-Message-State: AB4q+uENMaY6gDRv1hczpYMhon0n+aml5e9myUsfzp6DSdyUvZdlLXTU
	Twmxwv5Gkx9IxD99GnRwjwGccs2yygjmsFqF4VBt1IWhV5r3mRlFY9TBKZ7DhS5t337HveZz/UH
	q2SlcNQKFe5fK48ZPTQX1yADLQtvJi2DQ5Qv0f9/ahONsCukNInI/iEJk/qHCvMFjcJJe6RH8Pb
	LDXQ==
X-Gm-Gg: AZFdTZd/p7HCPpWetKKfb4Zw5JAcbiLZCLWufMKmHlvtUiKltXHCVGJc1MCBAjwNiVZ
	z/W1dMk6EMJNpE5ouNh8fe1z+cLxDKHIv73pgCSYOvs23ABlxdAO0YKktFjvUbnqwZfTMnCy0PB
	zbEKlb4n8ogiDIC0Nh3fhRqhZ7NbE15t+lWMcMtM+F4eVeBJxRlWP031jF/3JmZ7T9r77lj9zop
	E7t/I9Z3ZZYHb+KcP9SxO8q80s3Y8oN4/IddcCkgOv6NoAeIj+PqTZ2MWXE3SU1CQaULuDYeIbm
	kQk/w5mrW+nDlL1yKffj8sVGzpofKEr0IL/eGMtJ71icM5CrB09kgRvaAfwHzSetwJKcBiV6SaV
	V93AabCE5hC76tJ2k4DWS9n5dUYSSBG3+eHPxE5P0B1OeMf3G56menfFrUR/fKDFq9qrFWa2Te7
	LbGET1eZ0yBO4n9HausDyBMQ==
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr6926359eec.37.1796897065707;
        Thu, 10 Dec 2026 02:04:25 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr6926321eec.37.1796897064985;
        Thu, 10 Dec 2026 02:04:24 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm17321990eec.16.2026.12.10.02.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:04:24 -0800 (PST)
Date: Thu, 10 Dec 2026 02:04:22 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: Re: [PATCH v6 3/7] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
Message-ID: <axp5JrP4PP9lbJdy@hu-petche-lv.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
 <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
X-Proofpoint-GUID: uzMO28L_ZvCbftkAGeLqK7Bqgh93Tgwj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX1pVcLRfFwy6D
 dm8Q3ZI3ABRkQKUcbbpMuurZ0HiAlq/t/You+INQdWzbnBkTMYBVoGp+jWtE1VNdZLjYp7hiXv+
 jJMqUpTBzcJ/H8rkc8QTOqhLe2KjouLstiHFXERKXoh5z49RjBlvfKcxpdqqkW+AiHaTWD5a8Rw
 qO4MmhvXPlUt6ytd/ICHTOM56BnI4ByPvLTa/68cQRTg6oq4A8WN15CYcOA3vlR+k8Vde78t1EV
 9goYhtG5iSImtw0IMi//kHGydFjNASJcKXtCCckysKwN5s0mBHRWjAyEA7AYaIkJU1jrxDQOp/E
 r2ZtzIcFEU5b9X3iCIvkMsuGWoeNpxi75a8xhcdexnQS77Iy2ioq7FGaVdt9SFQzSIRsHPGAX8p
 WFUh7e+9eRWUCSECBs7qSbsCCOl0xUd5B0Zjs1WY/XBSIVmLHsQcIWvlNZzBw72LEJFDGR52Xk7
 /24ychVC6ed+FvVHHWQ==
X-Proofpoint-ORIG-GUID: uzMO28L_ZvCbftkAGeLqK7Bqgh93Tgwj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXzYteOBChmDR9
 QJ0QM8/g8B2rP8F84eaxlisPipFgJzf2Q8B1I+F95o1ZSnyZcQGpmTVK3u/jU4Ha4Dq9b2MPctQ
 hc8KFsiXTwje9vjEOSy3IPMUQyNO21I=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a792b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=G5eTq_TkBBLtOxkbJPwA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100039

On 26-12-10 00:59:48, Peter Chen wrote:
> On 26-12-09 19:51:48, Faisal Hassan wrote:
> > On SA8255P, automotive platform requirements call for powering down the
> > controller's GDSC and entering VDDmin on the APPS side during system
> > suspend. The controller therefore loses all of its state across system
> > suspend, regardless of whether wakeup is enabled. Runtime suspend does
> > not remove power.
> > 
> > Add a per-compatible flag, power_lost_in_suspend, and use it to recover:
> > 
> >  - Assert and deassert the controller reset on system resume, so the
> >    controller starts from a known state. Skip this on runtime resume
> >    as the controller keeps its state there.
> >  - Set needs_full_reinit, so dwc3 core powers the core off and
> >    reinitializes it on resume. The xHCI host is then reset as well, as
> >    dwc3 tells xhci-plat that power was lost.
> >  - Return 0 from .prepare, so the PM core does not apply direct_complete
> >    to a runtime-suspended device. The system resume callback must always
> >    run to reset the controller.
> > 
> > This follows dwc3-imx, which also sets needs_full_reinit because the
> > controller loses power across system suspend.
> > 
> > Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> > Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> > Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> 

Oh, sorry, I have not checked sashiko's email again, I checked the email
sends to or cc me, but sashiko's reply only sends to author and mail list.

Faisal, I think both issues sashiko reported are valid, would you please
address them?

Peter

> Peter
> > ---
> >  drivers/usb/dwc3/dwc3-qcom.c | 46 ++++++++++++++++++++++++++++++++++++
> >  1 file changed, 46 insertions(+)
> > 
> > diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> > index 9caf4608bf3c..bc2549923ec5 100644
> > --- a/drivers/usb/dwc3/dwc3-qcom.c
> > +++ b/drivers/usb/dwc3/dwc3-qcom.c
> > @@ -70,6 +70,10 @@ struct dwc3_qcom_port {
> >  	enum usb_device_speed	usb2_speed;
> >  };
> >  
> > +struct dwc3_qcom_priv_data {
> > +	bool power_lost_in_suspend;
> > +};
> > +
> >  struct dwc3_qcom {
> >  	struct device		*dev;
> >  	void __iomem		*qscratch_base;
> > @@ -89,6 +93,12 @@ struct dwc3_qcom {
> >  
> >  	enum usb_role		current_role;
> >  	bool			has_eusb2_phy;
> > +
> > +	bool			power_lost_in_suspend;
> > +};
> > +
> > +static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
> > +	.power_lost_in_suspend	= true,
> >  };
> >  
> >  #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
> > @@ -437,6 +447,23 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
> >  	if (!qcom->is_suspended)
> >  		return 0;
> >  
> > +	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
> > +		/* Runtime suspend keeps power, so there is no state to recover */
> > +		ret = reset_control_assert(qcom->resets);
> > +		if (ret) {
> > +			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
> > +			return ret;
> > +		}
> > +
> > +		usleep_range(10, 1000);
> > +
> > +		ret = reset_control_deassert(qcom->resets);
> > +		if (ret) {
> > +			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
> > +			return ret;
> > +		}
> > +	}
> > +
> >  	/*
> >  	 * If a later step fails, the wakeup interrupts stay disarmed, as a
> >  	 * level-triggered wakeup line could otherwise keep firing while the
> > @@ -710,6 +737,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  	struct dwc3_qcom	*qcom;
> >  	struct resource		res;
> >  	struct resource		*r;
> > +	const struct dwc3_qcom_priv_data *priv_data;
> >  	int			ret;
> >  	bool			ignore_pipe_clk;
> >  	bool			wakeup_source;
> > @@ -721,6 +749,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  
> >  	qcom->dev = &pdev->dev;
> >  
> > +	priv_data = of_device_get_match_data(dev);
> > +	if (priv_data)
> > +		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
> > +
> >  	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
> >  	if (IS_ERR(qcom->resets)) {
> >  		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
> > @@ -814,6 +846,8 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  	probe_data.ignore_clocks_and_resets = true;
> >  	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
> >  	probe_data.properties.skip_phy_init = true;
> > +	/* Controller loses power on system suspend, even with wakeup enabled */
> > +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
> >  	ret = dwc3_core_probe(&probe_data);
> >  	if (ret)  {
> >  		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> > @@ -902,6 +936,14 @@ static void dwc3_qcom_complete(struct device *dev)
> >  static int dwc3_qcom_prepare(struct device *dev)
> >  {
> >  	struct dwc3 *dwc = dev_get_drvdata(dev);
> > +	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
> > +
> > +	/*
> > +	 * Resume must always run to reset the controller, so don't let the
> > +	 * PM core skip it for a runtime-suspended device (direct_complete).
> > +	 */
> > +	if (qcom->power_lost_in_suspend)
> > +		return 0;
> >  
> >  	return dwc3_pm_prepare(dwc);
> >  }
> > @@ -946,6 +988,10 @@ static const struct dev_pm_ops dwc3_qcom_dev_pm_ops = {
> >  };
> >  
> >  static const struct of_device_id dwc3_qcom_of_match[] = {
> > +	{
> > +		.compatible	= "qcom,sa8255p-dwc3",
> > +		.data		= &sa8255p_dwc3_qcom_priv_data,
> > +	},
> >  	{ .compatible = "qcom,snps-dwc3" },
> >  	{ }
> >  };
> > -- 
> > 2.34.1
> > 
> 
> -- 
> 
> Thanks,
> Peter Chen

-- 

Thanks,
Peter Chen
