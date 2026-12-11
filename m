Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981131;
	b=ebWJ1GclYwlI2rL1RDRcL2NCtOLnUZTAla9i9JqJz/iE6NNPH3QtX98PSWwkinW2Aebe
	 3a4H6tyXo/ZmeBjCaXIgR68gga5LY4uCyN1rFoMcMBF2jlEnGs919W5y6N3wzxYXb3kKh
	 ctB3UXvDK2W+GC7JH16TSudyPrxM4o+DYDqImAttXQ77q3G3jZ0IlHtb2k9Odo279QomI
	 oTG/ieEMKaulG83vt+GnpatMy1NDHnL22mOidi+CyaEMsWDbG85oTZIWIy9XIc5n/yXSi
	 4vuq6CnC7uo6zv5zbG0W79qONJho73X9ARQyhLXYJJQOJBcqlk4jLtiqwe0bsGyW/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=;
	b=qN8/2siP8FhGqRyHWruO9VXGQNk1LKkPgo0PHr/IuUkR5VIz9JqQqxJ17KnSXGs8afQg
	 d6mi5kYfplNuoX/BdiUNSogIz982XiKCSi2izvjKo4pR/NF9cH1Ey0E0vzxdNmk9qHq4S
	 Rwn28jQePUo3QgrwLja+8v73S4FA69pPokxvYwNzq/5TRtBX2Ry/ogCNkcDcTXgqACLlx
	 Y8ew2F0ta+I42FoRkRq5u33VSxLYHLPFM+rDw8vSSaRnOMRbO/lm7UXKFROHiiO++PS2j
	 0mzWuukSlsqSICpcKN5KyZzWAxuoiDaCEs+/O16/+y6nULtP+fnspahuaXgftchdjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Anj5zBJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3ZuXqqo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1AE606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Anj5zBJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3ZuXqqo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p3KL130684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:25:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=; b=Anj5zBJDW3YSNOXv
	lPIw4j2xNRr/Jj0YWPxqRp0zgXQtrKmYLPhu4FfJaQ/lPPcLo/kiWHY/5zzNFA6U
	bmDorwd2bhp7OC9DOg0BBs54wBJy3a/ZxWk7I5fw88GFGgZus3ZlxH7S56WPzXDE
	LD3R5I9kp5nsdhG+FvPNo9AkwHt3hN3kkRbBJM4l/0FJYB4iF8ttxHC8G6JXY7E1
	QNQsvgTP03JHM8nGXB3yCxJWzZilpyKw8ERfP1lLfLG7iQbWF5fd5dupTnn6sLTu
	hm6XcQJ6gGm1JrEWEOkZ9OYXAE2tI2OWjfjuYCXbW19jHumIRmzq3AGg1dFv9UsV
	fi2b/A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gnf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:25:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso2391561cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981129; x=1797585929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=;
        b=S3ZuXqqohFzhjCUCS4c3Cq3+Wmf47FlzC2NLSIfc/yFeD/up8C9Z6KiPWN30npNYeM
         oqzSbT8zNU6SzA95LmT0rDGbXjptSpViBqwMMlSM78rOCbWRSSMTsOLJcERE3E1V58x6
         LaEElNTDk3+WuI4ndfzJKdAkn1Uy79SRE6bIDYST07c96M7nWSMyFNNxCFQnmecVI3Rz
         BwhEYJFGnaUI/Yb45g4sFsz36qtBHMqiBEFL7QXE/uINlbd+3JLs7WTPvbBamzqj0sRJ
         hLI/n7mJyYIsMTHhtde6uZD24+pPafwuzGVNCePl1ENqQTZpsf2oIJpEgbcZ/j3USUra
         K9aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981129; x=1797585929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSMgL5tp9GrdMNgYOlwyps+zETQVVkggSbMWEJBfM+k=;
        b=rrUTMQ4u3kRNli0/R/si+AgBxrUbiDBU+q7nW1fjiZaJdHNr8+q7N3vY5sqU+aqaTH
         xT9B4bbw8TGp1zU0TkE2MKRKrGj8/57Dj8QeKAtgWSVJ7aModOrBAi/4rBtrkLhar84v
         RESMlNrSgty01S2sg/3jNTX4i/GE2iHYLE9fgbOHWRIrzkFaQdwweZNQ/uLH/Q7QRXh2
         ixdxJKDqgAlb30ARHbFaL0SMu6rPha0fog+aBJKRuj/dbVh2ZeWVUhFbqfgUUSvJK/0i
         vOqyQl3eJE1AN1+zHlOThXXNopH2qVLtSwNPVEErVZDKyFpRf7+LJSgWtS7Ggusa73c4
         1m8A==
X-Forwarded-Encrypted: i=1; AL+hErEmidJm1m5oOM9OGxkXwXz99UMoLXUNezb3wvi95geEMPPTKStnhBom9qcXrY5kHytLxxVHyqmmKcnt4GE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cHHIOmqo0IkGY4wTnzShdWEvo40Ar63vtjSsC6t82yfuo9bhn
	aX+7LxqRaaZLzz0J80A5G/FcmxjmXjluWNWP0j+JR41nXzsIz0dWMnkgigjj8W17o413DbyrNAs
	ay4GQzTeVr9VnVEcsiUtBovvtO5Z8/X45KygqgA4L9ZxEfXlAJwP3E1+M8HPVLTRUaHI=
X-Gm-Gg: AZFdTZdGwQQ3GuaCQEhJMTOlu6w/xsTak6sV58flTdvUg0HlTiiO1L79zpnDNLMAfW+
	ZyhkfTButjVBAwTfjBuMXnN9xEqkpvShhZrR82SNYnqpN6QxXuUTCKeXAzI2vqzu/hJ5nHt+riW
	KJ224qBOqpf70prUAoEYMbplCzZOFrUPeHdFVJpuDVrY6dNX0YKRKx/3KO3giNBOSFJxAH1r5xb
	a7a0uG8xsve3PRUWBw8FV7c0z3WS+QvzYa2qey+eYEGH4mLQL1c4+No550qnj2vSUf/HGh8IDpI
	Nbqk+Km1KoC/NQuUQZ2EePkJd5buizy7VOC+IpZ/YdqbiPJbGzV2mIWVwx1VoCz89EgbC2OnikY
	fnNZTUc6VZZJCJuq95AsvXbHg6mDcEQFVNZekh5e9JDV/Iqwa1oPVHvKh8y4txWPaL3/mu4o=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr34067491cf.4.1796981129382;
        Fri, 11 Dec 2026 01:25:29 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr34067351cf.4.1796981128907;
        Fri, 11 Dec 2026 01:25:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm62025866b.29.2026.12.11.01.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:25:28 -0800 (PST)
Message-ID: <f6a8db8b-3c59-4f42-bf6f-9e81cf71b8be@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:25:26 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX4nMUyYOIoEUw
 mztHXNQSS1kohZCymd3ILo8OSaRRsVComhOs2j6G7C/lqDEyqxbsT4/SCDTuZ+48f3LWJ0nMr2Q
 mlSFWSlb33JIuQSDf4euK98BS03Z41iHU+n1tVm/AS2FcbOIGGaai14aDd7PXP2S3c/6zMMnH8o
 U+MKB0k5Ai6/99RTWgCO1rxhmvzU8VpuGzEd+HqIUZfl+1MtbFpT0ml5W+3xUZR0dFAOSpDlSmK
 g3c923+RxsZAQBmmTTUS00MEvrZPn9cWVcsb9CgMcLmanU7Yw/FprSxDX+r+j8lhGnQe4Saam0X
 XXQ3LTxInp3guDIc4bOefQQBJgkT8zcGDzUKcV8dFp+hCY9RFLZga0yhH9TVEl6cCRFQWi9sR4q
 y0sXdSua6/L7YU+zn996/P1/deOtCafGZtNA9mrOHPsWWi2FUKZV4GBLZvudzdS1goheLCUqNZ8
 hZ8jSWGBCm5rNsYyH+w==
X-Proofpoint-ORIG-GUID: LKl-w2ZODoqTubwdmMWTXWydY5KW4epM
X-Proofpoint-GUID: LKl-w2ZODoqTubwdmMWTXWydY5KW4epM
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bc18a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=qPkezbjOPLS6eTqCB68A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX7NAskLdBoFFr
 FTxW3GVqoKrYDSFrwV/hij77EdEov0hrkuZp6d/xIV3EhkKLzwyzbt/DS3HTRqAgonDnLJWSZXf
 7M5li2Uzomg61ro4nFhEe3vyXnd3lqM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110037

On 11/30/26 6:41 PM, Krishna Kurapati wrote:
> In host mode the actual transfer speed is not known at probe time. The
> DDR interconnect bandwidth has historically been voted at the maximum
> (SuperSpeed) value unconditionally, wasting power when only a
> Full/High-Speed device is attached.

Currently there's only HS/SS/UNKNOWN - should we have a separate
cases for the various sub-flavors of SS/SSP and FS too?

UNKNOWN maps to SS which is.. a good safe default, but can we
perhaps get rid of UNKNOWN altogether?

[...]

> +static int dwc3_qcom_host_notifier(struct notifier_block *nb,
> +				   unsigned long event, void *ptr)
> +{
> +	struct dwc3_qcom *qcom = container_of(nb, struct dwc3_qcom, host_nb);
> +	struct dwc3 *dwc = &qcom->dwc;
> +	struct usb_device *udev = ptr;
> +	struct usb_bus *ubus = ptr;
> +
> +	if (!dwc || !dwc->xhci)
> +		return NOTIFY_DONE;
> +
> +	if (event == USB_DEVICE_ADD || event == USB_DEVICE_REMOVE)
> +		ubus = udev->bus;
> +
> +	if (strcmp(dev_name(ubus->sysdev), dev_name(dwc->sysdev)) != 0)
> +		return NOTIFY_DONE;
> +
> +	if (event != USB_DEVICE_ADD && event != USB_DEVICE_REMOVE)
> +		return NOTIFY_DONE;
> +
> +	/*
> +	 * For direct-attach devices, new udev is direct child of root hub
> +	 * i.e. dwc -> xhci -> root_hub -> udev
> +	 * root_hub's udev->parent==NULL, so traverse struct device hierarchy
> +	 */
> +	if (udev->parent && !udev->parent->parent &&
> +			udev->dev.parent->parent == &dwc->xhci->dev) {

Please align the second line to start under the first udev->parent

> +		if (event == USB_DEVICE_ADD) {
> +			if (!dwc3_qcom_is_ss_rhport_connected(qcom)) {
> +				dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +							USB_SPEED_HIGH);

We can assign a speed in the various branches to make them easier to
read and then at the end of the scope, call
dwc3_qcom_interconnect_set_ddr_bw(qcom, speed)

> +
> +			} else {
> +				dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +							USB_SPEED_SUPER);
> +			}
> +		} else {
> +			dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +						USB_SPEED_UNKNOWN);

Won't this result in (when enabled, anyway.. which is the goal)
upcoming runtime suspend that will quiesce the vote regardless?

Sashiko also has some concerns

Konrad
