Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572039;
	b=tbGqKRJfUm63YYk5BDCo48jXofFpA6dtljYs6RwqrKwfOJfCpq64jNaRv5tXYN/voHuO
	 aQg7pg+cQa4GObBP9MLVlUNNv88pAdMfmIAfq1XLrCdtXTNKwo9wHiEtkxOzgwkpmKFfL
	 O2fjibCwCeFFZ5msfpbJpYCYSwBlGQdEnJL91H3qE/xboF3j9/r/K311CPilQlmXyQUKT
	 Cfe1v/dFfDlIr3HqKJu+4RFmf0rS3YndojSG3SqSn5b20E2C8bUiTPSvuZCiUc5+aLyyd
	 ugKrMvw/5MD9DqIpfMMfVs9yDsYULozC8VBKutoHMNcxseSOm+ChhCyjTrZAv92QSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ucl85L/HX29rzREYZCIQcaGArf5SNUZPcygmFKNOqFU=;
	b=j3loEgYgIkrUlrq/GZjic8vw0KutSJyfyF83FTXve2wm3kNtiB/NZ4e1cTXgB1FFjE0Y
	 CiWmAtoK3/1Kbll9Fu3e6KbsdFlJHj+VIsiVmIpwXLOnzD8AXnhSmamgxrQfzf+iwOCEy
	 LdN7E8OE3lrJ4Vchzd6xgX7Blw1uXe6X+4TAhevUCuZ9JuJxaj70/EwjRI95CJpSUinWn
	 TGCQSiogMhS1Uc7pIozQGggbYq+YPD656BW4MAbBvBFY0ISrKc7LwfJZGk+eo1u0if+hv
	 R3Mn5h0s7HO5KPT/+CrvQxG7770/BTjxe1w6oE2NHhrsplOUSccmjm1SuW1qMAeNA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXSo7TlM;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfKwJVe0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27AC606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXSo7TlM;
	dkim=temperror header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfKwJVe0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b49I391918
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ucl85L/HX29rzREYZCIQcaGA
	rf5SNUZPcygmFKNOqFU=; b=eXSo7TlMR1XOc0wlS96/Gtj/5ozNBereLvshBYjj
	8raL0TtMhEJqRC8XFUEH9xTPpk0T57wfeGavPPITt9u5IxB/inG7Iv9cT1uksVfa
	F0MB5HUrQRDW10MtshDD4g6KDETD4h7msoelm+kAr8NRHHpWtASN7qbAjj9jVNLU
	qUFimUKyXcADIQEnQNXp/+hcHGX1vqx3w8s2ZCCTILyVRAzBGm1l/MDwwVw/lnQ4
	JqLMhkbEIE2TPU6bN1O9QZ63/rGrVYjIJSVsnvugRteio1c9ESSXQKEarxulPQGu
	M2bdG0BTrok/rEGC71V9RT3pxEq7vSJsYZEwkJ1LJ915tw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsy75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:33:52 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2110207a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797572032; x=1798176832; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ucl85L/HX29rzREYZCIQcaGArf5SNUZPcygmFKNOqFU=;
        b=cfKwJVe08tUHGzgN92S8nZW5Np5QQpoiMuL7GXGV8euS4WpjUDAdLZUnfNSqBeBVUj
         KJGJvA+fpzCheL8Uw+4g47MoEGmSiN8qbyrhVTBnXWugHARtnYQs02ssL9IAra4tcnup
         NRXUARRsE1VhFsOi8KtEhj1e/kNIx13JIzZz3R8cmq2b11i7HmsiSzCGZC7cv0FGTjG/
         qGkjXqVBaeDMeG6zqqP0JNHV7GZsbBxUMYrmdJICxbKWmVsJ9PNr67jC7iwcBLaceKFq
         H68FlO0BpRBoaM080721+SuWgn9X7bWmHYar+A3vOnNSe00YP3FqzHJvzPkTp5CK1sya
         9DHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572032; x=1798176832;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ucl85L/HX29rzREYZCIQcaGArf5SNUZPcygmFKNOqFU=;
        b=DLxZUEkZVq5zqiEppn9mVueYuXQxxAneDJLCnyzzmZAF9DsFzAp67c91a4iGmzigWo
         fFlmfN1x7VX4ocARTuBm7Ug901K2qrlVzTIsb3cutw0D8mZN4MZkMFc6BdNZBMDh48PD
         DSTs5sc9+LDvARl8MpjalhYIajlOqRJGYnrC/ISBjSWZsdAhOI354iOVHm7m+nUSCZFQ
         EWO4RP9G4uu21OZ/fMSIRUZepVd31V48PEzDTwvvsBFIq0EfvHOn/+vVi8O0PfjqUTf7
         B0BOGlAVWow1EoF+mk7BMi2mXYj1+ItQ41I3WzAeTcyOt+dIOdH5Ip4AA3kLf3vgRz8M
         XyXQ==
X-Forwarded-Encrypted: i=1; AL+hErEA+dolMQZVnsIf/PwZBUpeZCPo7ECvay1cTgFldSCNzf/dVs8htBIL7yqxBiejExAz18Uf3VnV+5VqFdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG4tTsq+jL1ToGyYKnvLNOisNKYinAUHjMWKuoMwsrzyjvMGrX
	jUEaxBvOIX/MbVXEyoT2hU837xKBYmg/wHM2F7CeukMOuVKhRHOxejx7bCRh6Q3AqLc0WFeVlaV
	zvS83JVy66lqZl0HWGBhqo73dkVUMDnhQfSYOYm7uZiox4iJtb46hXavZZi3tS4eIsLU=
X-Gm-Gg: AZFdTZdDDOdQtu20NaM2gjuSaDkDVm9lkD/Wm8WdnpVjHHSU4l0yWq915aVZAzNUBzd
	tyPfoEcsQxrwsnv2SuUyAHu+k4/eP+0JPwKGOxCRlnn/ErY0JMdSz6o7P6Z6c1zw18j9gAXdnll
	5ATjW/o9ZA9SlDwBRxl497iqW5VtfvXUIdNvID7o3NpgHOvGpMDK7UBNMvZVDooTzZokeks9JWC
	WvfMv39y3lxvSNvLWDkcd0zRTDr0oNwE7zmGNYoMCch50SumuT71ln9XJaC9Qo96SnN/UnwBafd
	h3xmnM8nEW7BpAGy1wuRUgrDN6dJ4rhixSxXpUR67Ewk+80Jmv6H7QwM8zrt/+oDdq25hnSNVfn
	XjkU46dWXwRWqzOf0zQ6nZ48FiHfksxaA9injOakEjhq5Csk8hvDSL1ZxC3TwhrI792jAjts/xa
	YSnFFpxLKMnwlPRku//4vTuZbONw==
X-Received: by 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr975869a91.17.1797572032158;
        Thu, 17 Dec 2026 21:33:52 -0800 (PST)
X-Received: by 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr975842a91.17.1797572031728;
        Thu, 17 Dec 2026 21:33:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm19016888a91.5.2026.12.17.21.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:33:51 -0800 (PST)
Date: Fri, 18 Dec 2026 13:33:45 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayTFucM9KrJfHydr@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
 <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
 <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
 <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>
 <ayP3NfYn3FkaBLPr@zenbook>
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
In-Reply-To: <ayP3NfYn3FkaBLPr@zenbook>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24c5c0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Ra8Ds1THeF0rhu1OL00A:9 a=CjuIK1q_8ugA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: mEmWKPGfCZlpjMpId-noJDBs2KcQDzBl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfX5NqPOYKB6Jt+
 PbCBM2ofkyPnonUjDQC+NspXInSwknAV+K5RJw/LQojWDzwsuKuVbCUSs41GAQKhisHwPVcZXUv
 X0g5ciPkgEascwjh+iNjwbRgqq02wdjf23ra/Klwovjl7MoZFGv6/cDTWGDFOgzXBfJWePsKjQc
 89B+ykOHuh+E62n93ut2L0QZM4LDfbHdfDxEvx04d4V7XbKNIm39qtiCnLr1Mk+gtLPg+5Nvahm
 3gPqJw+hQuVN28kVXMbbInq7bnQxzMzpiIi5020NbKMCNQMDGXuKb7XEa6rNCtr7vYJxjN4MoIZ
 7ztQ+7PKLnnTP9E3B3k7xgohe+3CImsaRVud4e94BIDEhaQs4lU17A8k/g2EkIvm076eTDeas0w
 DqEVob2i8y3UC0whycTwZlP2x7tXndxRxCrRwB+opP+AxfZqc2NRtp7eKnJUtnVRTEKLqvlZBIS
 WbwvhYFSFxVetKRMLgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMSBTYWx0ZWRfXxXuA4maDH6xE
 gvn46hq6qYCrwwq7ok9q36I1U0A55kA4Ppk+wncdNi1w7eKCbJ1TmvLMZN80ArqGzY5vS6PLZ6n
 1OExULhsfBp1W+acJ4Z+lyKj5tvrPtg=
X-Proofpoint-GUID: mEmWKPGfCZlpjMpId-noJDBs2KcQDzBl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180021

Add Dmitry.

On Thu, Dec 17, 2026 at 08:53:36AM -0600, Bjorn Andersson wrote:
> On Wed, Dec 16, 2026 at 08:15:59PM +0800, Shawn Guo wrote:
> > On Wed, Dec 16, 2026 at 11:43:10AM +0100, Krzysztof Kozlowski wrote:
> > > On 16/12/2026 11:11, Shawn Guo wrote:
> > > > On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> > > >> On 11/12/2026 08:43, Shawn Guo wrote:
> > > >>> +/dts-v1/;
> > > >>> +/plugin/;
> > > >>> +
> > > >>> +&remoteproc_adsp {
> > > >>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> > > >>> +};
> > > >>> +
> > > >>> +&remoteproc_cdsp0 {
> > > >>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> > > >>> +};
> > > >>> +
> > > >>> +&remoteproc_cdsp1 {
> > > >>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> > > >>> +};
> > > >>
> > > >> I don't understand what does this overlay represent.
> > > > 
> > > > To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
> > > > to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
> > > > we cannot apply this full version overlay but a reduced one with SMMU
> > > > mapping for remoteprocs present on SKU-AD only.
> > > > 
> > > 
> > > Ah, my bad, I missed the el2 suffix. It's obvious now, but then
> > > follow-up, why can't we apply existing Nord overlay?
> > 
> > Because the existing overlay has fragments that target device nodes
> > which have been deleted by SKU-AD DTSI, e.g. cdsp2/3.
> 
> Is there any particular reason for deleting the nodes, rather than just
> disabling them?

Not a technical one. I deleted them because I agreed with Dmitry that
the DT should describe only the blocks that exist on the SoC. But it
comes with a cost: everything referencing the deleted nodes has to be
deleted as well, and overlays touching them, like nord-el2.dtso, no
longer apply. So I'm open to disabling the nodes instead, which also
lets us drop the separate EL2 overlay.

I also just found that RIDE boards are shipping with the AD part too.
With a per-SKU DTSI disabling the nodes, we will have the following
DTS/DTSI files for Nord:

  nord.dtsi
  nord-sku-ad.dtsi (new)
  nord-el2.dtso
  nord-embedded.dtsi
    nord-ride-embedded.dts
    nord-sku-ad-ride-embedded.dts (new)
    nord-rrd.dts
    nord-sku-ad-rrd.dts (new)
  nord-gearvm.dtsi
    nord-ride.dts
    nord-sku-ad-ride.dts (new)

And these DTBs:

  DTB:                                      Built from:
  nord-ride.dtb                             nord-ride.dts
  nord-ride-embedded.dtb                    nord-ride-embedded.dts
  nord-ride-embedded-el2.dtb                nord-ride-embedded.dtb + nord-el2.dtbo
  nord-rrd.dtb                              nord-rrd.dts
  nord-rrd-el2.dtb                          nord-rrd.dtb + nord-el2.dtbo
  nord-sku-ad-ride.dtb (new)                nord-sku-ad-ride.dts
  nord-sku-ad-ride-embedded.dtb (new)       nord-sku-ad-ride-embedded.dts
  nord-sku-ad-ride-embedded-el2.dtb (new)   nord-sku-ad-ride-embedded.dtb + nord-el2.dtbo
  nord-sku-ad-rrd.dtb (new)                 nord-sku-ad-rrd.dts
  nord-sku-ad-rrd-el2.dtb (new)             nord-sku-ad-rrd.dtb + nord-el2.dtbo

If there are no objections, I will send v2 with this.

Shawn
