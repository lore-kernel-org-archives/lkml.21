Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568649;
	b=H33dm58LF1ONcrap3bWLemwe6ZhKVs4qhFEgaV6G3lpVHScWNvy14SIAGz8OHJyn8nkY
	 1WSCIlZqgCtYiy4BK8GYBsqIGH4/owjaGxRbtj35ryIMIZa2thOMLM1zjvSUrMT+UjMWa
	 /ScR3tI8MfhHMJJ3gKfK3xxZwAe+ZdgDkd3wp0undeU0Tpw1aH3KnwqvUFqTYIz8bwSF6
	 v/5xU4b1pL2UiZrTQuTZT4fD9tVX4tX11oz8D4K8cLD+o1QUbdJx+8dZ8YuRK/uoXeb6g
	 /GLbge833s5wlu5Q83/TPHjl5yM3fAAkQrnUz6swAAfE7mEGzV4j8kYt6c4laqB5jHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
	b=q0KX7NZvLbkvJKTUbrgWkLjMUzGfbwXs9axGvuYC8BaaFVQiByRuoQ5ayEDRqzgo0XeG
	 9uk53jUZqn43Y5jH6H/ceVulBA16XNTUpieOtddNpeoHSQr9Ax8Jwdw8muPNAUx7LFwME
	 ORwndLzkC5enpzq7bdcb9ZWr8DUvBG01i+oZt8oFopCjzoXDeW9S30YHClp5b6llue+qm
	 hby8yxxx2JSIflnJTKBhsWjTXRKLQC3OCWKQLK9J8exSPOV3AMe6WeCI6hGp2ojxcyQs1
	 TXeakZnBPAFOhVH0VdV4LJJ3NE/Gi2oO942L5zDuAJf9fUtfDEVZOKubAw2iwBrVTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPv66cFC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA12D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA12D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPv66cFC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3axT3938054
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I1Ii3NOSM8+h09Xf9yO4WRPi
	UwYMEghKNP+Q5ec1B+s=; b=j5lMs8VD4WZ6RvWupoGu4WWMZlNSRjxQfULAZ/ab
	1auf73efclXUNIqHIQKBSD9a5rgKWw/Uzpx1uUm6IhmEL//61GqaU3MPs/GuWt8s
	T/8eN32E0/n+8z+qh0QFXleiaHbAi3eGvUqfGLS7BhMBz9pw5hTwkvGZcWl+w8Dl
	eNa2fX6fdOpBxUBip8aEhKQU+JYxefQIIM9nn69ECF0CbuHwpGT6QdF9S4J/j0YF
	2dQujNfma2Wcnxr9KFA+TTbKa9gH0fvHdoikEjsDk9MwargbwSpuRTWYYejwk1TF
	rG/Fqg+zuAcaQaIkCiBo0c9ERInbxwU7/8aNxkVAhzijAg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58ehm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:37:27 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3638646c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568647; x=1798173447; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=iPv66cFCoh5sR0mPxVD5sgR318s2ihuihHB5VtKUkudZlGbqewzntDTIzaFtgKR/oo
         xl0R+pUhqWhEayBGMyCy3eADi7LzY6C+K3lBWnuT8mDzDpc7VVagYGO1/uaX2YZLXiPP
         8OFK7lFVmAoiZz9v3AXEnfSPbw1Agd5JMgiYj8ynNvJAA4SOrEJvTEtwrZbjymR+Io3k
         CKxrG48VZ8ihkk2XCd6iY8i61GEZl71TcsHliThgf1IWRwHkzvRSM8A3pFfZZtbRDKPO
         7THmCe20oyGuY8hFmK+kTBJDfXiZfAfnahZ7KL0UYrhvYl0JuoAzCwGrSS6tCQBlXJYL
         iClg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568647; x=1798173447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=tyy/x+ptbigAtzsK4KWkqtkzanYd5X538EJkOkl2WQd+iM7kFUoJJxMeCQDAQanlar
         /8tPiMUYAM12gSI4yNJ5rGVoC3Z2m93Pj6avDlHdtbZ9PtKuYy8Gma0O4osIm3K/Vrol
         +ZmJmWJpgTp1zKEBoOL2YsJY9JSxTrjbCspj2m8U+oZChQIi77kdzVE1kznCUUGGqxDz
         UN9cNrpvzHYMv7KhGsSm8a6LiShIECOho8EPxIKwrm2oDqtN6Q/xIF7vW8DqyOh7BeM+
         MYQfvPUzKUEWRudH5NFmQ8f0pxhJ2IN5T3U4A8P5218SxHWMqEwzyTGpHjhSYLtr/+kM
         huiw==
X-Forwarded-Encrypted: i=1; AL+hErGULqISs+EYrjvovoBhFxlDkzmsVM+eowYK4/Z3dnpujhDoVMrmQVgu8HqounrgD36LiXgvifmo2Vs7ELc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZpMnKV+Vy8f1ihzg9WehHtNaFN56YWJ5KEK81CfjKMrtMUtz/
	hdEJaaabbeH99DmRl73v/AipE+qieFyD3ZFgu7Fh/1uuVd+lSfWUbQ7U8eX4wXCt1hxq1p1Ece0
	gHvRcEUevfktYNHHEAavACwhH//b7aPuQ0fzovvrhWmTJs05fg7HkZnObuaHUFwX9Ctk=
X-Gm-Gg: AZFdTZdaeeDI/VlCEGRq7SWFpE1ELxli5JUO0Nen0fNvR0mpVzbwXK61TE4HuzgAatX
	V1lTm56wf55zxWY0WxfsjnUHr/lM6EuS4tooN4/RIFjsMJfjfZIhfmO6bCpVRpQIauGZX/YZH9C
	hmGGfmLUuMrC80BltFiR2tnUtOrhpFJYvq2SVdFVwwxewOvE52pAO2o1Ea0zj5ka6aQSTqPDjTM
	Gk2lECnlJozGKV0c7O5xGmv+C3m8DEWT5xN1e95f4BiwI5fBef17eRDPZR6M1nrom4ErufH151C
	rroX340Esth7BppYZ/8fT0ptrd3RICcmiG96lYZI/lM3rUjMz4RiLOKjJccVleenmFnBpyYxHZP
	YyDB3+nrng8blvuaEpK0D3FbKheVCz6dx8uJ8p0tDd8W+xUWDVqBsDyicu9nceYRliLJRC28TP2
	mL+kg4/7ZfzMW/M0PFfbjJ6CltlgTRrEGmlA==
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052114c88.18.1797568647131;
        Thu, 17 Dec 2026 20:37:27 -0800 (PST)
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052081c88.18.1797568646440;
        Thu, 17 Dec 2026 20:37:26 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm22728817c88.8.2026.12.17.20.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:37:25 -0800 (PST)
Date: Thu, 17 Dec 2026 20:37:24 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Xu Yang <xu.yang_2@oss.nxp.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
        "s.hauer@pengutronix.de" <s.hauer@pengutronix.de>,
        "kernel@pengutronix.de" <kernel@pengutronix.de>,
        "festevam@gmail.com" <festevam@gmail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "jun.li@nxp.com" <jun.li@nxp.com>,
        "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
 <aySaHgoSU8lkr-cz@vbox>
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
In-Reply-To: <aySaHgoSU8lkr-cz@vbox>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfXwm2flZZ4nwcx
 Gtu5Cf+flE3J65sm12to2M8K4bwM0AAOwlsGCBZKCW3Z36FYR8I/l2R6tiKHxa0DjCRM0LGm86H
 lO5/l6pUot7hQxwAu3+WbOS7H01kdYcyk1DrBhTyjLwvEWLI3UfZeOTlXulMGIcWoPNikpluBoP
 ioHMGwpuM/fmlcSGM3oQ6uJPPemFfRPyKM9IXhubNAI45ymP7vnv1YsM0A3pkOR7HCodsI6mwpz
 VxFrL6RezaPTUQU/vvUKXYNA2wOXDZSqhukkxRgHl7g7HivOIeQYISmTSC/FSLj6UTZeve4N1ql
 NaahWf1rmkUXgozw+MZd89sKZBopkVMeVYxqcsrbIi6698DepdvX6ucoCdqidCA6UHAI/AdFOU3
 4pCwHndi+4R5O33Xc/GdzrpKESr4+QR0Yf8HjMMnAA/zrYmRCDQxZSjj8/rF9L4DHFGPmG/11oW
 JgPRhWKvYgDDFS9MkEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfXw6FIab5nLFmn
 suZLPqT7dQQTcqrt79owft01fQAsk0gFuTK4SOa0riC0GceKuTUn9L+X5qDZqOLVd1NK36f3nuA
 vtJY6nWGDJAUdQTHQt1hIRqqXAe6uUE=
X-Proofpoint-ORIG-GUID: ylTjnOLee8HxJEwpP5fiZx2aqx6Q0TCe
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24b887 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=DGreIBxERxXxc4WBkqMA:9 a=CjuIK1q_8ugA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: ylTjnOLee8HxJEwpP5fiZx2aqx6Q0TCe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018

On 26-12-18 02:37:57, Thinh Nguyen wrote:
> > > 
> > > After restoring PRTCAPDIR to host mode, I observed that the port remained
> > > in the Disconnected (RxDetect) state instead of transitioning to Polling
> > > within 2 ms, even though HCRST and RUN_STOP had been set to 1.
> > 
> > It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
> > software intervention, especially it is from power loss. I dumped the
> > related registers at qcom platform for power loss situation:
> > 
> > [before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0
> 
> The xhci_resume() sets them. The problem is that it does so while the
> port is still in RxDetect.

Yang, after you add 2ms delay, when you see the PLS changes to polling?
Just after 2ms delay before xhci_resume() or after set RUN_STOP=1 at xhci_resume()?
I had thought before xhci_resume is called, so was I wrong?

> > > If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> > > will not exit the suspended state because it expects either a GoToU0 or
> > > a Warm Reset.
> > 
> > I suspect imx8/imx9's controller and phy's power are not really lost,
> > otherwise the link should be at disconnection state during system suspend.
> 
> The device stays powered by vbus and remains in U3 either way. If HCRST
> lands while the host port is still in RxDetect, no Warm Reset is issued,
> so the device stays stuck.
> 

If both of controller and phy are powered off, who powers rx/tx, how could link
is at U3?

> > > Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> > > due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> > > on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> > > 
> > > Based on my discussion with Synopsys support, it seems that the same behavior applies
> > > to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> > > needed.
> > > 
> 
> I don't think the window is platform specific. After a reset, the
> controller only starts Rx detection once the phy clock is stable. That
> time depends on the phy, so other platforms may just not hit it.
> 

Do we need such delay at initialization?

> > 
> > Like above, I still suspect it is i.mx USB specific power state requires
> > this timing, besides, if there is no device on the port, you may not need
> > this delay.
> 
> We can't know whether a device is attached until Rx detection has run.
> 
> I'm fine with keeping this generic. But we should move the delay to
> dwc3_resume_common() right after PRTCAPDIR is restored to host, since
> that's where the window starts. Also skip it if there's no usb3 port.

If the delay is for waiting PHY stable, we may need it after PHY is active,
after below code at dwc3_resume_common().

		/* Restore GUSB2PHYCFG bits that were modified in suspend */
		for (i = 0; i < dwc->num_usb2_ports; i++) {
			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
			if (dwc->dis_u2_susphy_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;

			if (dwc->dis_enblslpm_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;

			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
		}

		for (i = 0; i < dwc->num_usb2_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
		for (i = 0; i < dwc->num_usb3_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
		break;

-- 

Thanks,
Peter Chen
