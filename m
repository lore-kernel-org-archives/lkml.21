Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490905;
	b=TOAUu7ZlNq8KRWxehrQPjV1NGAYpVYOMol4p6vnXINnkXFbCtRC6SkZUS9I9sijldaEa
	 q91er0rXdv13vljlTpllOYd86VtxRzkjah+K7RPbuzvd3PnnpJKU8TTO8aphP6Isuw8s6
	 rAnE2kFFUWVfmtJPFnFmcSdcoK/R4deN5yIUrUY2Ge68ao0JRT4zSr2DWgOypTDU7Qs+g
	 79egbLHzpjfucurHPmH8KXWHpVV7EeIWhyYGRG/jGofNHtnfx+HQ4nitFA7BmTIRMex0I
	 D3cqZaMkOcbYp5VfMq3wQpH19XxMVmzYJz1299IBEkUj3UYcmkB4eBAn6XrMXyOdt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
	b=byDrR2XPoecNE0ErDL3kFu41IH3ng72yTb6gpEeN6EcgtJjQxDgvy+Gg9Et58kasq7zu
	 I8DgSrxy4j+zjnjyFgd4LeXwxQE+1CWsmisMVT/IBKV/r8wO4Gg4xabuHWvEdAKGPVQ8c
	 WZt9vp7zoPBByiBFM8hMg27pQPQ8NNAnfz/vSIbOCA0JlfxPj3dhKV4NvmwlrKxc00d2q
	 kw0Sttm7uMht3n5aoFhXQqljJP5CU2w19ER6FJ7xVlNo6YwqYyDMjLQgDPs/9eX195hAH
	 /JhoMoTq1GUocXfqYX/ZVuux4IuoLLPYxT44Pm5fRILZkjK+ThxjmmAFoLhymReU7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3TrBLRR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE194606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE194606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3TrBLRR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH5VgZq1133222
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:01:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t4zCtGjwci8cZnqqc1X4sUEj
	3J3T0leaqxeuNfb8ovY=; b=gM6OaUdcx9C57XQCcSSP2yBy2syqcFfBxctybCi6
	4laZuU5Z7wYG3C1kYBJETYxKTnOn/bLBKtT+aX7pITF3ovmXlmfIPEGsv5iedbDo
	zRU3exo4m6r/2Qohl1wvnOvyIIjNmNnm2VbvjN6XxeFBw4UdrfvCfvfJLyJB6MD/
	2FmkqY+3W6zpQxgjbOt2xbj9JJngP2mBeBNqCMKE3wYesLsCQvYOcJz2geR2/OXc
	m8tZow8i8qoNb47nPmI0Stx65MNGD4gCIwpF6GT3j8mabVdvK/embKn3A/GDMC2O
	pbtCc0My5if5NQY0xCyLJ/Koq6zD0sqCflvgYvYaBjZQrQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxrav8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:01:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so640769eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490880; x=1798095680; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=A3TrBLRRutHU/L9frFsudlNrXndo04oEBhMmSwLkCuCBvynFJUVyQhuMYnJX7oHyOp
         bXMPWufH55LditD7rqK4JodYVqcbwy30CWedWv/DgJ5FiqPTaVccOdv+Z6awyrdz9pWK
         xvx3KlDWwESywDyGSBPjRdC4WLxc643/vSNRit87L6n7xyXzmIOLrULZIH7SsN3KcjaM
         yfp9QWIQXL1RaqiE+Y5VReKyslg1AsKnVX5xNeRwji3ClvpIyq/48VhhJCO1hTeL0sV3
         NoRDipvVz9vdV3RNqf8cjDb7Y+JBgFbwACbQXToa6dG6TX+44eiXzeV40VrfRYDkC1lB
         NnGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490880; x=1798095680;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=P9iP73KYzZ59MUfxh6593A2kLtGFRFQaUiC+GBoUlKpU1WCrB5WIrLN+f70G3eUcg3
         L1W4RTdKUmMPShvbRymT6wLLCgavOMYkhAIzEIgQDdTgC1JqPWsWwhCjhSilkNrfDEbf
         1jPerkG0ijs0PjA6mglK05FHqAoGs5QsRG8lRXdoDimA45IneZG9RYnNt5TQQMdE0L00
         6fMKeMfJJSKyaUquDLcU/duXRzo/8LBPJI/ogOctlj9jZVSk3bCxImkMHs9Z1Id7E07r
         WQWSBxwP+cVI+/3j3ZRhYMRZT8IVgI1fx42Bvd8myF6PPkEq4F4gh+TYOmv7NO3+HY6A
         dR+w==
X-Forwarded-Encrypted: i=1; AL+hErGGUsiwHNFePyj6Se1ozWmDqQaGjsePRsVMlBoTUnP4IuRbeX5x3aQu3SusqMTEtQQbcKw6VWp/HsIYmgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKfW0hGyMQCafHVmJiPBMEDXoNRGz+OUbaNgfdzx/EIcN9y6f6
	CQY+g7kM/kyfTdHOrWCvBd3aBt6ssYBsn1ri5lMVVvjF8EktB2AuyTIWjPfq0kQdNqbJFfq04X9
	XMrpwZ5XZCRsD6HDOkGEGXc1Q8HJvG2xd0Qg7qe2yRH9ktX81yeryYjHbY9ZWFWARLNM=
X-Gm-Gg: AZFdTZemTjgnaD+ju+W/dlyRhe2Q6PU8jsSTmX54UcBpZqaqF4h5gRXQ+j9sQHSqPbG
	TUVe8ZU2O4xxgcaC22IJSarAmfJrGw3tRKU5mhV93eKIkZ004hjR7oDWlBpWskDX5jhiO9OaL5R
	ysvlx/PcmQZN4tw+no0J3tNVvnZMmoj/imeinZ0i7o6Ik5F4wFV7NJwjYU2nB7eI4M8/8lMCp13
	SpEkOErDYEdWBeg4dTpxAnWX58kqx85BQQbrKPrngHdupiTM1itnb673G/s2L9dRgUykX+ksNuF
	pLnZrRztjiEBQYswxwow+FIH9064pr+CATd+XwQ6Na/az41D/G6gOV0Ggf054FMbCjBEFopyJGK
	rtNIFaie9xwYrtdhGTwI2n5tPxyoioAMqqlCcpxE9UFaPq/oh5H4bIMJCeqUHwss0bJoa/v+kei
	aqQ6vI6EtH3nD8L8EXi4sh6yeleFFQ8dzp
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081177eec.10.1797490880255;
        Wed, 16 Dec 2026 23:01:20 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081128eec.10.1797490879540;
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm7923862eec.16.2026.12.16.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Date: Wed, 16 Dec 2026 23:01:16 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>, Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-usb@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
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
In-Reply-To: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b2388c1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=8AirrxEcAAAA:8 a=A-rJ7tJta96Rih2zpXgA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: jDYEMYJKEGTF16AiTI9BPpTBlmA4H3cx
X-Proofpoint-GUID: jDYEMYJKEGTF16AiTI9BPpTBlmA4H3cx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX1gTr1V2yA0Gz
 XEcTp/TaJtT08Uw+cUsHYuZtnO2hbcDKpV43+E/3w9kNWc+KH9wGlaY/8EM81bmp5AkVGaoZObC
 /UdAlTXl2Vs6WAV/oiOJL1aml6xDi1Wr0DkKYTktqa5pyA13P1BqDydpTZliMSe6yl849vPq5Af
 KfPTuQoCcjmsc/JtKkB414r+P+tb9h7hl9wI6U1cZcfi/OvAgTBfgwwfSYfsgIX0pZWIWGEB7mM
 tVLFLUh1LQAKn+n5LvY4jR++gCYjDrJ0rf3rzLrAyhIRIuMeLDP0Kupi2pn6//oQMpFh27HSUWM
 kqQgZPy8ToHf241UOankQMEBeZLvSWv7rS56WbhucBZS/Lk2nc4Q9w/rDEXypCVYNYQvjbIUykf
 hKxVw/kY1jNio33mi0RomBZT6GT7Z3/st5aLsfs0tzo/TaRr7UjpInk6Wu0ahFzmUSwLefTFqwG
 0tLJeuMRBDjJhDstQ8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX1JLSrMhTSc1i
 oG8uY6qXkOh/0UzNF5272BC2S0CTchYXboYjKpCE7KKZ1MFx5t+X921AURfOOuj2Yr1qQNySW4v
 QviddPO5ReZRdL4Ga/qTq5mgJ43cJkQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170027

On 26-12-16 17:57:03, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
> 
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
> 
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling.

It may depends on controller's status. I think the state machine is at
Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
the port.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.
> 
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
> 
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
> 
> Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> This allows the port to leave RxDetect so that a Warm Reset can be
> issued, avoiding an unnecessary device disconnect during system
> resume.
> 
> @@ -80,6 +80,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
>  {
>  	struct dwc3 *dwc = dev_get_drvdata(hcd->self.controller->parent);
>  
> +	if (dwc->xhci_power_lost) {
> +		/*
> +		 * The port needs some time to leave RxDetect after host mode
> +		 * is restored. Delay the xHCI reset until the port can enter
> +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> +		 * The following value is tested with i.MX8/9 Soc.
> +		 */
> +		fsleep(2000);
> +	}

It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
will do full reset later, the reason for waiting port status to leave from
RxDetect may not convince me. Thinh, what's your opinion?

-- 

Thanks,
Peter Chen
