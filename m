Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116574;
	b=TMqrP4FPJGIWIQuq6QVg87/2AQ/7xRyQf99IWgMTrF3QeXrypuRIdyNr4acwLylDVb5y
	 Iemv2Lpbn64Zebiy8gp35ZkU7OLaXiyvIweAGxqoQm2oS1jcOP2Z29OWdNYDNZWt5vrwu
	 3Cssnqzgstop2pGZUFjKHxlgpUIs4sR2zYudD6/zXaWAtJllSz3knMWccPpDBDZYPA1Ia
	 z7h7iOmv1yPQ2fb4SUOeH7IHo+zJSn9980MTpoYH0At3CQlV/IBfqAs1FOSa0iR01q0Hf
	 mkokdcx7TfRVUyZFnEoGgWVbyWUTgT0AfPgHIRUkgE1FEUzCkrBdTS4nPrBfEneF+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
	b=44cHC4XfJroNx7VvTxJkoxYITL+dTlPzaNhkaVNnmIBaZRHZYzJeumMBvla97/9b4hZ0
	 UPSTJhhaMZ8iv2Gy5+KYoctEPCW618RX5/ENHicFJqxuLQMFzzIDZjPt4HVKCcp2cNLTk
	 sM/FxV/ztUYZo3Vkj+47WAsFcdTzdkxscmNpn0JzH8qJHAwh5lwMfWjnAoizfEY9s9LZM
	 +e4bDn3uDqQv4ZC0mmI67AmjcFznBh7V+pDkN49Vx+Dm6XANjNqgZdmfKNKU0KLVQkwis
	 j0owwpSUzZe88qye6p1pJn7utuTVZ83DgZq5SguVAyrLEFhaNaavjtinATGbaMrLHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXu97G33;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq91AJe7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCA4606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXu97G33;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq91AJe7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93UDY007729
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rPeVEumH75H
	cMDBLUcgBPqgYj19H67C3depokDh5z2U=; b=TXu97G338fhY6/aUNdTDT0HiuQa
	mSGzZu0yfvXPg1Pzn4sicN7/ip06wC+bHeE25Uqjbcaou0djGezwQK6bNki8ylYQ
	X1ZisM6dGqPATh3itkW/sl9cZhnduPt5JZ5bZdAAge5gOKHHRbMedkKgeTbqiacS
	Co+2+TrD+Bp33K6DbABRxuRpg1KSj18LYGOKFhkBCgaVryFmwogaeyOEG8Lw3Hv4
	XZaqU8lck6b5V2P+q3Gt3mrg9INsDq4uiB901buZqlMXn92x4vlawDaWhP56IHLV
	QkRmpgCeuD4aI9hkLBosFvuJ5/T/gYu6L0ZobVSADRsaeEJvUFY5/RmvawQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcutcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:49:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbd7945d1dso451214a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798116567; x=1798721367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
        b=Aq91AJe7As7HRC+5Xyt39Og2sBH9Y7B5a3kTMNYD4d22c1Sm3TyR7HHwVCLuyvqwsv
         V9xKezVptrygqpGGqRVSTpfuOxMFClrd7AsDRxMeLj0zHaz1D8NaDSN1l6BR44ROt9+U
         4xThhVHqGy3bmx7dcztGUk2Yvmfa4a4b8Da4MX9f8X1aac4ikyZj7uCBdcTr1L3i74Qo
         +A54kKvQ01Uu3tjjzKoqJsKKumMb9HNj7RiDfmcVE77FK46Q3oESXIJHOd2akIR+0GxQ
         FfwnPgRdpJQfrzVB0sge4lpsc+mwaxHwrBOgDqMGklId/nK8Aw76Ft0IeJsJIRu3FI3w
         wEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116567; x=1798721367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
        b=HWeJSEIqdnJjClknL959ECD8Wzwoz4PkgwblSPBU0ruZ5cVaN76lu1VRmE/I70YS4+
         dzYXIKGRVHC5TAxdNCwq9ef0ALhzca3AEg/BzoYcjRb8RWDVqjW1GwcPHnU2ak06HMI+
         r++xRZ4LxdUFomoMTwlRpROM52OwqH3UJOjmS2Vn0xoc5B9mAoIMJABZiP44sY5N+wc0
         zrOiA1jc9jEr1ze7qC+HQk+L9UZIZexBd9hEauOwA4B4IYgycmijEP5md6mCdPnh6Z4U
         TmPNWi60YGBmhVJ/9FgQaWcZwS3nVVUYiB5cHoD1N2OGcL1BjtTRirc6HuoYisJxOrlh
         RJZg==
X-Forwarded-Encrypted: i=1; AL+hErG/yZiY/OlNzwFX89o9SV9ver/FVQCx3IctQFZ+V0ocFbM4g1fYfl5338TL6PCspacIFamcOG9V4zfkPHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFsvEC+QVoXYPbk8Z+ffaUTquWaKK9Xky8gU5CDs/EaVBGZI1Q
	P7JY4UP6SuBrkGwOxr7SYTmCaktpV0wmaNgCsOGkmgo6ndphNwyCLqIfPYHzWPlGOOypzdkcjnr
	V23HrqgdBT1f9O6woBEPpPMSYUR2Cp5USsNb5F5zUoCYJnf+FsaKXAVRJXHZCwrAeC9I=
X-Gm-Gg: AZFdTZdrh0iFSQ0jRsyaVMmwTrhigHYYqx0/ylzRspOLfPHneVR8orqSbE1+FkWT8pz
	dJsK6STkn1b2g2Q2RQWpcdOKQlLDElOCpjLvc5Q0Gk9Kcwf6SrtGx7DoCtn3g2QUZXiFifewyvz
	ehPeYjF6AYfQSz1kprPtjSaiElN330KpKq3Xe9CY3YvgskU/a+DfHo/tJuxEFdt0MvXK06MDfbw
	SHQYzZETc1lwvQ9JF4zSYa5gf5Y0almm2gs7lYCmHQYkgi4J6OXj04eBGyB3BhVHEtkCXGp1aUT
	s9lirr+bXOEJ/qZN5R6MZobwuFJA4E5A8xsTkKCf9HWUSw9qszOG1XM7Ug5ZicYDOPpAlV/wx7c
	MfxKeopcszZiT45tS7um/1oa+fyykvecOkG3X7YHb8QpmsvsnQazXgPvSrC8j+Xwyc5mjNJuc/0
	BIANq6M342kUhk
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr12848050a91.4.1798116566819;
        Thu, 24 Dec 2026 04:49:26 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr12848007a91.4.1798116566304;
        Thu, 24 Dec 2026 04:49:26 -0800 (PST)
Received: from sdciot-sh07-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23309194a91.1.2026.12.24.04.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:49:25 -0800 (PST)
From: Linghui Wu <linghui.wu@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, kernel@oss.qualcomm.com,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and Bluetooth overlay
Date: Thu, 24 Dec 2026 20:49:12 +0800
Message-ID: <20261224124912.3504186-1-linghui.wu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6>
References: <3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfXx9ZEhTQjpScL
 fxbsOkA7oAefTdKMmwhQ2FIUnYYVnvp+5mwanzHh8T+vjcyx1IME+QMBSBWjdnJzhmVsfApQAp/
 j+D2ok+6bVGDrbh2u4oRaND5Vpci/rQ=
X-Proofpoint-ORIG-GUID: BBwybcSt6mVwUigyjLfZ2E4qrjnE9fs3
X-Proofpoint-GUID: BBwybcSt6mVwUigyjLfZ2E4qrjnE9fs3
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d14d7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=lEJJOZsyHmvDH_i9SH0A:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfXxfnTxLi5+NfL
 oQnqHSBiMVn9aq15bfBP7m0L716ct6otFCYYbNbXAndCprjSexfqIieoAYnVORDOyp8GWjW/40x
 L/rb50Q7SIx4EkimvjaokKwV7kRuRzBH82tcRVv48pnJJAVHG7ZxR/V5y1lzY1TsUIhJ3ZdH8Gp
 24o/rX4ZLtzQnswINf2VhATpCsahBLvCeMdW2vy7GtpNfLHZbs57z4AVpEn2mYs3mVAyefEUAop
 ssU6DvChbIaC9SIPt7f4CkMvbbMl0w5t37M8qQpjm+IzEBeACJ+Qx16SjlptUoIXsk5MmIjwXe5
 wht7uzRi7U6VVG0LumOUzv+h5a5S37oSTFqKcL/SzzWdT1Kso379MuNuLblX1l0wAN2EWjie2i9
 /eZcIJbl/+dCWJRRPctFgFgk/zmZSwive4DjhpN2DmVV+5lVF1E5HP5sE+8XCwvXOnbcyZZMkbs
 S3wobESlVHzAbBSYMfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240050

Hi Dmitry,

Sorry, I answered these on the GitHub PR but not on the list.

On 10/22/2026 7:20 AM, Dmitry Baryshkov wrote:
> On Tue, Oct 20, 2026 at 10:09:25AM +0800, Linghui Wu wrote:
>> The M.2 variant uses the external module connected through the Key-E
>> connector instead of the onboard WCN3988 devices. Disable the onboard
>> Wi-Fi and Bluetooth nodes when the overlay is selected so the device tree
>> matches the hardware variant and does not probe the unavailable onboard
>> connectivity path.
>
> You already got a question on GitHub and ignored it there. Why are you
> disaling onboard WiFi/BT? What makes it unavailable?

The onboard WCN3988 and the M.2 Key-E module are mutually exclusive
hardware configurations of the Shikra IQS EVK. Enabling the M.2 slot
requires a board rework that removes the onboard WCN3988 module,
reroutes the BT UART to the M.2 connector and reroutes PCIe0 from the
QPS615 switch to the M.2 slot. After the rework the WCN3988 is no
longer on the board, so the overlay disables the nodes describing it.

>> The Wi-Fi PCIe path was tested on a Shikra IQS EVK with a QCC2072
>> module. The overlay was applied, the link trained at Gen2 x1 and the
>> endpoint enumerated. Bluetooth UART and HCI runtime validation is
>> pending.
>
> Please don't send unvalidated patches.

Understood. Bluetooth UART and HCI have since been validated with the
QCC2072 module, and the commit message was updated from v4.

>> +dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk-m2-wifi-bt.dtbo
>
> How does the Makefile handle eother dtbos?

Since v4 the overlay is built as a composite DTB together with
shikra-iqs-evk.dtb, following the existing pattern, so the build
checks that it applies to the base DT.

>> +&{/wcn3988-pmu} {
>
> Add a label to the PMU and update it by label rather than by the path.

Done in v4.

>> +&uart8 {
>> +	bluetooth {
>> +		status = "disabled";
>> +	};
>
> How does the UART switch from the onboard WiFi/BT card to the M.2 slot?
> Is ther an automatic switch?

No, there is no automatic switch. The BT UART is routed through 0-ohm
resistor options, and the M.2 rework changes them so the UART goes to
the M.2 connector instead of the onboard module.

Regarding the TC9563 reg override that was also asked about on GitHub
(present in v1, v2 and v4): the inherited TC9563 node kept its PCI reg
and its "pci1179,0623" compatible. status = "disabled" prevents the
pwrctrl device from probing, but the PCI core still associated that
stale OF node with the QCC2072 endpoint enumerated at the same address,
so ath12k failed to bind with -ENODEV. Moving the disabled node to an
unused address avoided this. From v5 the series is based on linux-next,
which has no TC9563 node, so the override has been dropped.

Thanks,
Linghui
