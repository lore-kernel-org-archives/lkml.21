Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298044;
	b=Z1mDjPaaz9yYw/j5/lnPO5yVjfxa0a/gfK8SLQvSzsmJXxzYI3Sqm81OkrjNp+FogALY
	 telATLKhmXe6Eg0Jl1gpSXlUI3+1feD6RuED4foXHjmdwdWKblShWxMI4qDgV99s/wFvp
	 obVTGNFka9Hw6RVr46JhkTj2HsKAdvfblsUGp/dUPfZ5aFcU1IQu6TjBhmjwzijzrs9k8
	 Tuk6zihoN2gb+Fj2YHvk9FZqrlvdw+F2ecR8E+qxL8n1v1juFExJ7lQaHQFrWTNkVtP0V
	 VeLj4K4QtktK4Y497TsvInnBIH4iIVf9LDG7vG7nD+JMyHA9t/s1oMQ8ujp789AIHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zd4vV92mu/L3oIuoiKX2nzpiuGVYRnF5rMypsmrqyR4=;
	b=gByzsxvkytltEOHvHIlV5gJMTif8+wfLHcnsmNiebf+2peUYxpdCW5lyHtdZ+cXvi4R3
	 pBwqZDzUNnYl3GBG+205pDiFzbZr8FcAn+HPveWUY/SJSugPgmkRzd7Z5YVf37AKR/2Qe
	 jjsLuiXTNVgXtZOvIvmXSVnkCchtg0IWxG7JKcXHLFaQTxNmMprarcRBS63EdwGfu5exE
	 QcwwSP7t51Q8N019f1GmMmZ2cBIa7H71j74pqXADQ+9sS5Le/f6HKOiRqUnUwFCToXOnf
	 LqXyjOxQON3CEO/wuWbFw9pearqoyk4JB0qOeays3ED/mgtuwA8HSNgAuEqUFlrM23w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtByoTT2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4KzJtc4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D73606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NtByoTT2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G4KzJtc4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGe4o3073654
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Zd4vV92mu/L3oIuoiKX2nzpi
	uGVYRnF5rMypsmrqyR4=; b=NtByoTT2zF+ggb20vqPJQaaNj9CHMkdeCN3Y5XOP
	CunWY0V/CwraI8AeL6jZxiE4y9W0DkF8HUHqq6SsNKctkeYe2rYaj8Chuvg/tK5d
	hIbLu+6W02NmJ5xgqqduaPivu8lErV4Aw+WILpH3678nl8WjoirEk0BmKpOd84wi
	S3ADAGVL3Q6Q+FuinTZZtaYudIXCj+6rKFYcIssSwqBdvM6HQ1Z7T3KRWMlUfybi
	Kk4uP7vKcsxWvELE/6x60bWYQ/PbmyQjm6UIeOt28gBx98Q7u2W6CC8YlvCpZw7e
	YrH4io6185Hd4lihQaWZw79I5FkVSeITxbX82VqE3aybyw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g418ke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:40:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so15472089eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298043; x=1796902843; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zd4vV92mu/L3oIuoiKX2nzpiuGVYRnF5rMypsmrqyR4=;
        b=G4KzJtc4P3dDUUHl6zffiyj3vK3/h27nG5IhE53FrfGhTi4ExqRlbDdQGHWGM4L/QT
         UyGy0WRfifRgzLZUrvnd3ZeVuPVok8Tr2EDZq4MPUW21mxnqd1iazVGG0zWmcNPkUb5J
         nVYNPwa8zkc8Gx4+CDq5KlWIrdwEk1nwWk5M1VnzVAw3yKsm3wkjw/Hvksd7B5SIuRBJ
         EO4gMiHyOmroyUHRkIIBAo6nNcqAw92gH1VvLCb4YbAV4WKVMlUe5fGDnFhtedjkBXTQ
         oFuL9+UoFxrZ+JdMVBfV+tM8QBupEz2zCP2G9TVB3wyUpDSW5zbSF0Tkq59o7+AhmoHC
         7AXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298043; x=1796902843;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zd4vV92mu/L3oIuoiKX2nzpiuGVYRnF5rMypsmrqyR4=;
        b=PhfKDeuxm1Xcwb8ZIFChhUCdTwBErmAJiGjDuU2UBYigX8+3JiFPq/c1Z/uWBhePfX
         fWsNCMeIusoi9HPTAGdueNUY1ArztL8zSKctfa99bJlpBSZN56ZbFSimDq24E+b7NXNl
         QM1sIVG7paPqYE7O3aFZXXOg+caYkaF+1hF0WUWrL1XeBrmp4WSd9z9yPt+dfCoTS/um
         D+7/cORmv+/+Gwmnp8G6L8NvTd8ESAW7keiAA9ffHoxnWOUuHCCGllm5SEG8WOWqGtzL
         arUj3Z/Hhuw16NyPF/WkcGQUmpaqShjXy42t1Ui99s7aSXae2AyC/8u4T0xcr3T44afU
         jgaQ==
X-Forwarded-Encrypted: i=1; AL+hErF195Eu6xfrGdNJIXYt/FlMGEJlisWNWV38iyM/31rSXKD8hBPYHNR2x4sHuMo01M4ZGRn5eiVm/v/DHxA=@vger.kernel.org
X-Gm-Message-State: APuU4Z83crx01lKjk7btw5uFmmjArX63GNBRDeOXJATLHdIPpKzcWRDi
	/ae0oOkAVjmnGwbjbh535JayKuiwiMP9GgKgt4uabpSlVTuwo2ClqCJtSeQYbRkr16MZ/TwjIkC
	xgmguC+x9SQltgFmkMCZYFiAqFj3920kCeOBC9bGOFdWP2HkF3NSjCegW+K+1upS3GxM=
X-Gm-Gg: AZFdTZcjmX6R4rBGptKKeFRpY1HMb3qDeEk3QXFpjajhEc+vcLj8gp/1uK9DQvseM2G
	Ed1waei2fq+lRiy9IFU925oY9tCPtEeLIN/6mFTj+COV+ohVBrjgnVpE90lit18hFzd2S3YTYvt
	88KQck5ZCZXjaCeYOOTAQMYkPepI7wmPiuiwyHLHx6RI70ytQt34SkVpQReheldA2Hl9lu2bX26
	ZW2PH0luYB0Qjm4NA+Mn/oZiNpw0g7QBtgQWxkY6THAC+5tEIRQreEQFvZhGD9g2XawJLg1+4sw
	PB+vFza/3qibco8r11MYJCgCcM/Vn02Kwx1K7P5oGqIUHkGp8RUshOK56j4sejxyzMMZ834IbUJ
	iy4png4vNmOcrPJfbjyR18vhsdCHtgkYa1nTikiBbqbv58rovHebsrFf/xmcEp3d9euWOrun2zB
	xKVJNe/dtmLBkYe4SUonvqGw==
X-Received: by 2002:a05:7301:1408:b0:387:490c:a366 with SMTP id 5a478bee46e88-387490cb58amr615042eec.41.1796298042862;
        Thu, 03 Dec 2026 03:40:42 -0800 (PST)
X-Received: by 2002:a05:7301:1408:b0:387:490c:a366 with SMTP id 5a478bee46e88-387490cb58amr615015eec.41.1796298042266;
        Thu, 03 Dec 2026 03:40:42 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm113489084eec.19.2026.12.03.03.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:40:41 -0800 (PST)
Date: Thu, 3 Dec 2026 03:40:39 -0800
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
Message-ID: <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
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
In-Reply-To: <axDSf7Fdaht9Qd9D@vbox>
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11553b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=WU5iSnaOKphyWlRbLPIA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfXxBplBpoKbyMp
 /BoGMxjUuSw0ScbhI5C6jKBr0uJm0AE0VJO6KFdnu+SzYmN9GAhsr+n9Y9zcRl+qk6nUuxuXq4P
 rmomsjjL7U4ZM8edSwXnY4h2CzZUDelDhFi4sPfuvd8fkAXLYX6gzAf3jX3UQB2xm7hA8I0e3fS
 WZ2eXWIx8O/7rwBM96t4bzPGoEXsmxJ4esFCTuXM5b5ndi/RGTyJpx8O9RQ/l4lzs+iUgyqTUfh
 tDwckI3Ow5fh+K9Zt/HV3pG2lguJTY//r3niWDrlfDDkmczr4NZlY4ie1YDNWP4btr1o2aL7OCw
 DU6hl4wkYRKuVAAcx2i86ppVIuy01334kkgikj9unHovFTslGr0aNmUxSgr7zexzguDjMEWddOu
 d2OFM3e0ph+DGthMAC8Bdb5k+iULvnhpCL6UAdEsT6RvWco3/fLBL6wh0VX38fYgjiKXEAH0yc5
 wbxCh5sGHIdz2PFAecA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX4iLx8CjB/0x5
 w/nQzITKGThE9vB3dKKOfuZhlOt/ue72OqiNn+MrraupYFJyHUfUD7RdHvCsZbYHqXp/juDpRd3
 TTp6U/mnpHGNBUIgKpuFX6IrxWuorxc=
X-Proofpoint-GUID: 29tqBekNZH_Eq8158fCndTdY_VY0rYw6
X-Proofpoint-ORIG-GUID: 29tqBekNZH_Eq8158fCndTdY_VY0rYw6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

On 26-12-03 02:41:47, Thinh Nguyen wrote:
> On Tue, Nov 24, 2026, Peter Chen wrote:
> > On 26-11-24 03:11:17, Thinh Nguyen wrote:
> > > On Thu, Nov 12, 2026, Peter Chen wrote:
> > > > When talking about whole system wakeup chain for USB:
> > > > dwc3 -> xhci-plat -> roothub -> downstream device
> > > > it usually depends on user program (per user option), but not bind to
> > > > kernel driver, considering some situations that USB device are disconnected
> > > > and re-connected, its wakeup option may need to re-set, and one typical
> > > > solution is enable wakeup options before system suspend.
> > > 
> > > I see. Looks like dwc->sys_wakeup is already false since
> > > device_init_wakeup() is called after dwc3_core_probe(). Can we fix that
> > > separately so xhci follows power/wakeup at suspend?
> > > 
> > 
> > Sure, but first, we need to align what behaviours we want:
> > 1. Who decides dwc3 core has wakeup capabilities?
> > dwc3 core or glue layer driver?
> 
> Glue driver since it depends on the platform.
> 
> > 2. How to decide dwc3 core has wakeup capabilities?
> > Has wakeup capabilities by default (xhci/cadence/chipidea) or depends on
> > DT/ACPI firmware setting like "wakeup-source" property?
> 
> It should be up to the glue driver.
> 
> > 3. Default on or off for wakeup option (value for power/wakeup)
> 
> It should be up to each platform. For qcom, it's up to you and Bjorn.
> 
> > 4. xhci-plat has wakeup capabilities by default, we only need to
> > set its wakeup option as default on if dwc3 core does the same thing
> > for question 3.
> > 
> 
> The xhci should follow controller's power/wakeup setting at suspend. We
> can do a check before suspend in pm_prepare(), perhaps something like
> this (not tested):
> 
> int dwc3_pm_prepare(struct dwc3 *dwc)
> {
> 	...
> 	if (dwc->xhci)
> 		device_set_wakeup_enable(&dwc->xhci->dev,
> 				device_may_wakeup(dwc->sysdev));
> 	...
> }

Good suggestion, and I tested it works.

If both wakeup capability and wakeup option are decided by glue layer,
there is no reason dwc->sys_wakeup existed for dwc3 core, and there is
no glue layer user for that. But there are behaviour changes, I am not
sure if there is a regression.

- At host mode: anything the user writes to xhci's own power/wakeup is
overwritten at every prepare. Before, it could be set independently of the parent.

- At device mode, current wakeup option depends on whether gadget start/stop
or without binding gadget driver. If delete dwc->sys_wakeup, it
totally depends on glue layer. For commit f9aa41130ac6 ("usb: dwc3: Properly set
system wakeup"), it describes a bug of enabling wakeup when gadget driver
is not bound, it seems some other places enable wakeup option, and read dwc3 wakeup
option, do some settings later. So, I am afraid there may be regression
for platforms which set wakeup option default on and rely on dwc3 gadget driver
disable it.

-- 

Thanks,
Peter Chen
