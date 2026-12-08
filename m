Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734714;
	b=X2tb54Jwnhaj75SAUO4dT3QwmCPlsw/o+3DuoPBGkysPpIySIdpkadkxdHFTb+nXsZuG
	 vJwAOQNe5fPqFt3yg7lkNj3wfGBRi5Tvr08sh5sSkWPV+RTE4sVMJ5ZxEBc5Gdu/k7W4e
	 OpMDbYn105sqxeqFyLiFP+cWyzxdlialKvLtrAGF2a0MLgJl8R8lHFNA452lyug+UCRrH
	 RUdZ6t9KKDXK/zJck26PZj3zuZQeKtqCyY8ixkJhviTRLoYIuJszpeQzXrZSgdKg8VRf+
	 4GczhTY3z0EqxWNPU8Z4nKHU9vtA8Kb8xK1xiSwlwA44Qr2FcCEwx0/qK+ljfWg4NOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
	b=MAw5YwAFbX6TXVTvFAdLV4P5cND2dgs8QoWXNpqv1xDFBQU1MbsRgf4hE7uQfnCvYyWO
	 pxVWNwu6iEjsLSofdYlErQH4QC1S0VmAU4rqiFfjSWE58Uhwyb5GT0kj0IuKKcRj/3q7n
	 kvS+VczXFp5dNfqwww2k1/QKfPmaLqoSjCyyKXwbS2Ru2dPgY3WWrXrs7US1pSEkHRaLU
	 sqHCQLR7xZSZLRVCI88y+dQeBePV4kSELpLKUQbge9wlHZiMaGm/UqmK0zuinFNnke7wr
	 lL+A5acNs2RpJlGZdOQt9/iGHlsmB2EKWiO7hu3Bqbh+MU+gyoy6ZfegPTa0u/UlNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8D6606A680
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8D6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQJeC2119896
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 12:58:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zJGGBVrzb97jQcMzJIciQ1JE
	qJL5hRpix7UPnViIeps=; b=b5QcqRjTmIhmMWdyRfeYwtHDlKnsME/jsZ9CU39Q
	IBSwmCEawuDzAPgMQfVCK540g6iz22F40kUNCvVRLMa9oTJIIDa925Q0meHPj4fW
	rRw35jnTMipzwyZ+pCdylDYwew+7zIkU/Ez+lpSPVG9cKuA/mHBy8YrDfZWDg4uk
	eEy3PqO4yYM//1jRSpHmUZusE0XIrLtQzCXAjqzryyiOanpdSk1l5p2QxCBFkSWf
	xpZO5fqiliXtVBIOZH3jWiLAcIf5R+JzgVqG1e3SWZC8NcYqI1ToJyueYMI0sNEZ
	OXF3G77SS77cBuAX5Hw4ekpn3Ojas24DdRxhikB0z3uvBg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp951h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:58:32 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d8f1605f88so684417137.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=CmbMhIn5lnXM2sOdW9MoPsqmhrigzIkPAkCbCm9eHI4doWdOTrS8mT0BxeUFM3FF50
         bv0ih+iNRrZHb/r1euQy1vhPqV0CENQjZQlRzph/xLrk5znUxOz/hyZfZZLqGNANvktU
         0w31MAdODuzv8Y9QTIftuis8/l97nuz3quDPPPKMQlfCwOzeoQW0M0LomqJ3zY6lW40N
         BCmFvXMJE5cHNI1CYGi3OmWWzdmDtmVLiQcObKek7nxqCaRMQPiNXnD6mwwMqrzDetSf
         lqMvzDZaiWGLbUvymiFLWk++y4b/dHRQFVlLuyyECM9/RQuiGpFpjtqH+y17mCmyYa6g
         aIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=FQl0HEsseErQ8UT8hd9iM7kKw7U3q3JFJGb3Vxg5maPHBXo3AEXK82s4Lt8TcJzQ/M
         DHDsq/EgW6QVSB5X4MLdTw3RY5A79AVt65icRFBzeWVPTnWc1CcHpcLFyb531eZRW0km
         MM0wvvPFLVJ8GUR2tn0be5HYcOea8hqsvjihnvQvZe0meEfLbFk5GU7u2dFTNv3+JgM0
         TJDsPwsHTMjza7K6Vgun7kPl6CKw3r0SyliDxXP8PXEABWEqAmpejHc3Js4gCtT587j6
         2Z+RA7jSUCcariMSB0Ob9EsUKnypee4p0dotdp0car+w3Yo3UWtSplUQsIuuY5GdBULD
         lQRw==
X-Forwarded-Encrypted: i=1; AL+hErG3OkhTScUuUYixe2ytTthQP5BmFZcIPJ08lnTF2/wmABB97Ocaa0vSVzJXknKR+NI805Hl9XXCDve/RTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQy5/yMaOxe+ZSXIfi9Zu9hJKmWL9gNQR4YQCEeWfZ7am5XIHl
	K2JIoHGmC4HjmwnRu1TOF8detfXaa3r4ISr5bWMALTheLKoILyp1UigeS+XagdIjUhDPINTWuHr
	gFgNltwKx6Bc7nMhzk6XM2pqcxbOLWg/TtMpDZGwBDYDpXOIazLpNUNTjSFvG0wO7yI4=
X-Gm-Gg: AZFdTZekaZqgJFf89Zw+R7a5x+2iSaErwXc8sWusPqAkAds3KPpYZxV+ARAG7x4WpRf
	80MnCOHnK2QQK1ZE7fI+In9BL1mFRoOBdXWi/jFLaop+HONu9o5p/buyo0VsQk51ep6BbnQ4RBU
	TuFLyviFX7y6LcgoZ6XMlWz5Zix6q9pBhvI3awjckQoflcG3oxGsQ9+zyFu03pYOY8pGpvu3uJc
	NuyNH4uJilXPldFHhtGXtydJNbIpEWVJ6ld6D4Gu61mM6GJDttLXrBuEw27GhN84s0qMG+9tuzg
	lAlZpbAEWrvFBPxA6zdUv4Qt/KseRETWj/a5iyMTmuL7aDyWOk43SZ/MvXbfEgsOr+cdljNYaeH
	1Ku/ajnrM27s5/DM9OIm2+W/DGwlJcQSR5xCol/WtrhTIQ96bGL7FJThWjZZB
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998702137.30.1796734711281;
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998689137.30.1796734710614;
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm39787731f8f.9.2026.12.08.04.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
Date: Tue, 8 Dec 2026 14:58:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal
 inputs
Message-ID: <ll4whotyxsawsq5fcypcjg5m7sbpg33grl6uglexeiqyqhvg4t@oduphhhtefj5>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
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
In-Reply-To: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX46usrGs7K9eh
 zipOgknzGb42azx10nXROU/DlvMp94KqyjsRYp1lzSxKRRlG9ZRHsa0jO+cufMq0QFL3+q89e3w
 52xB+DjVwgtYP3MkAEtagwCs2aflr6I=
X-Proofpoint-GUID: _dvJ0hwdcpIBUkqgWc325vq3MoaBmFaz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX8m5aFcqyRz3e
 S0aOq7UiEa+bvg3PDmGNlhFBlkCasMFTAnuMH3Alkykq6RMUp1ATxDcG2rOau3Cr7yBw8GjWfx0
 Mc9YqLhZ3TwCccn9qflL2v/xMEcdqEDEcjDtchcHfTQnU3hP8KSV3UhQSXZcpG5ikELVWqYvyLk
 yz1+53GhGBiym2/7iyZ31kDK1pCX/XZp3aeHImD9AOVPbfHL4Vr9T7AIjMKq1serIhygrV5X42A
 uJlpcdQF9renQNzkoApeb9GobbEhvueTZznhjrR4yobMRfCBRHIUIM2w0QVWOflWXviDrXKpOzE
 QAqc1bDVBnPlMa84zNt0xBMxn+oS4Czlk6fSXHIVHCO+dRMiy5INuOCSLYNkvGR9uSY17mCYNDn
 uw/y67DjEOO8c2HR4OQs8Ohz5niOWV12mViXHYmbTKwGp4xVaMCCIIXDfSiNaPMf7nYGzxwOSVb
 R5N/cN2N6TWgrxSaB8g==
X-Proofpoint-ORIG-GUID: _dvJ0hwdcpIBUkqgWc325vq3MoaBmFaz
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17fef8 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=TtJGJgRM3qr-9yLlEbAA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-11-25 11:17:44, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on Glymur benefit from periodic recalibration to
> compensate for temperature-related drift and maintain stable link
> operation. The controller driver triggers the recalibration with a link
> speed switch once the temperature change on a polled sensor exceeds the
> defined threshold, but for that it needs to know which sensors track the
> PHY temperature and the drift temperature.
> 
> So add a property to identify the relevant temperature sensors,
> 'qcom,pcie-recalibration-thermal-zones', to PCIe domain 5 pointing at the
> aoss-6 zone and to PCIe domain 7 pointing at the nsphmx-0 zone, as those
> are the zones whose sensors track the respective PHY temperature. Both
> zones are allowed a drift temperature of 25 degC.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 65a398c0a992..6fb254abf81a 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -3127,6 +3127,8 @@ pcie5: pcie@1b40000 {
>  
>  			operating-points-v2 = <&pcie5_opp_table>;
>  
> +			qcom,pcie-recalibration-thermal-zones = <&thermal_aoss_6 25000>;

Mahua dtsi removes the thermal_aoss_6. Do we need to use a different
zone on Mahua then?

The rest looks good to me, so:
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
