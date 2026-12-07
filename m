Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620703;
	b=LWrkuenwzJebDj0RkiXEtcAsiBgnyhP5Q9UT4G3bqeWodAF2fdP8DHlOn4IZAJ8QWPXi
	 gS0QfaJ6k9YK8ZIGTCwlYtJbhfdC55d/ljC2vz/p/diBxZ6rmVcK+Wpp87uFpHcQ6R+Y1
	 jdiewLiCMXY+tkTVpfho2AI8ili3nWtzvMn9tg3SqlIBCFFx/ixogXc2ViFJg129lSOND
	 E47CSAfu7v+FcZ/G2EdO+q3xYqxBJ+NteeWUMyk+poIeGY7T1l7JW8AAJl3hHzdCUpm9k
	 n/SAm6Ha1T0a1DQOkc3LHDYKhRZyCnvif5zbNbc8Uyc/xQNuoDhXbjnNo7EiDuLvlgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=;
	b=fNp6I41rUdZDgiltljsdseWWZUO5+Gv9FzcRlJewXK/rPunxpWRXd+vl3odKHQxLwD+L
	 rhYKtSEnXl7SNJGtLQZwkfb8WPuazPeO3i1sqoStqjpxyIMGkuNAM5m4DSF9SRlKp0vF2
	 RvQJXLEbVQrBEpYugI+i9kvEMfgCFKan1MZC/LiXugpbpJNJMrdhKtkn8n8Hh4AYG/QFz
	 n7p8JQnt/4qjU7kd0CZOthaQmtxAQH0g+mK813BSLfdqHD1GOPR93eKsAZCTyMrV3BdMJ
	 HPtOuqkcU8gnh7de1XFL0bG9wnIRK6O5/gELrqIPRL0gedEmMokhcmRnWUEThghuGgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c23ko0Ev;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb84842O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C452D606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C452D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c23ko0Ev;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb84842O
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746EI1546183
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=; b=c23ko0Ev6+77g7vu
	Xn4y2U6RjqIPlbdBldN+aJtlsu32V1xVNeIjEjAC8f6a5+Zi12h7QmRQKyH0MmFC
	P3FD6tqpd5cNMtLsxAQIYT+tLepvrauHdsvC8/W/LRaxbmLiE3YxCKu1urCA5R5f
	uYBGNNjpiYXEYsAXqBrypXSSJVaMZRQ6lPKL223mpN07PqiI3oOCLaposjLMw6Dc
	/7T/OFDxd526fj0s+w/AH9FsfbFZEAieyzGquMavFd5yX5LsuoYciZHBcwPIf3pr
	Zpj2TE46yfaZA/ptSl4ilO+M/vSLEp+65rM9L6yw6oRIrtPZtj4Bi+GpfwsvKGwW
	/I5Bnw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwn9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:18:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2041059a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796620701; x=1797225501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=;
        b=eb84842Ooks61nn7ASniLefM3qlmtzocap3Du2KfjhD3afUsb2Y5KIRTf6MQtlFFCE
         y4m1m1zgOlty/ldPxXM05osqxiyJKTurkqeDIdKS84Ui8Ebkz/+0Jb98W9iaygH5kU39
         8taf1Z+dPkDr7MfuQbuP2fqFBWZoHRAmci/nu1XfVq7DDxwF5uosM25aM2c+At++Wqeq
         QEzCbsE68rtyAtiVLCpJaSiY6UdXOAFiy6qAj2GEVXf5tR58Ir9abankujW0sjuo5pvn
         HokReicsnHNnZYaEcinCjADjE9XriOeWiwHtCDUajG9vZ7qQkmGPnHZ/OBaH06ZkGZ3a
         d79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620701; x=1797225501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=;
        b=WWdwA7MC7ezSQTzRIjbg08VIDWDbMfyQV8LtvP7KeJ6CSftgHcIFEVRIgpHPll1pYw
         bcJu0LKzJY2eDtyKwWg58pRPPUMBo0LsYUhwpPLeqwpFeKDmJZlYRUtdTDT/hMCC5mRs
         JJHtbZJ0VqjE67cVwvrKalocRsOGVMSSbHYJpqQQ2iVENGhMTMnAVKMV6mSKPbPKXRXP
         NRZ/7RXRol1pZ9bPzf4mSmHoLYbgLDy2qVAi6Cp5REcu1G/jjYSTFlubptUTg0Ub9/p4
         ZVt2Xr6SbCb4gZF9vE6gM1qO831v6gPKu6NdOJ6+7eEyCt+6pwAA3lQL8ywzmJEsGBFF
         COVQ==
X-Forwarded-Encrypted: i=1; AL+hErEgwR5O8bwMHK8I3g11CHHGHgHp7t9OmN/Js5TZ4w6/NpssJoV7daNep+0BJRIxQyYMLnnVonfQqNi0ugM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyDNnqpC8y1a4Y0tobzdoq4NCKoBdMsd4b+7lBVqeJP66Ffpvh
	KJ+U38if+tejJGd7ikzdSNCQmhhCv4cTnkFWfieIkFJ4LoJ1T8zooZSWA0jTfx4cXvO0gbQIOkk
	4eYAD2p4PAH2DkxBSJvUJvu9kUSk+8eyZiWZUuU3VJ4c/xAhu14u3CzQQu0twRYsAH04=
X-Gm-Gg: AZFdTZdh+Vs/c8VM8su/ZBXn+DmmIp+kkpu9rui+Br613FOUXl4lkzxFvRc2duASqkU
	ucTnHj6Qq1nj7NlsIpyhFjQuQuzQRprOuSDocdJW7eZfs2H7RWbEKSWqKGjQvxG0OZ6v3Uk9pOz
	MFCV5FFuk/EeJ0oS17zg64fRvkwbGmCUDAMHEJ0X0dfZwzO5W+evioJYDFRh5DxcSOcr9W5zGd6
	jMLnjyfvKK8HmlYBSS3DumCM5Mpr8j9/RWgk5wQPXnQhMacJ9xoFNS7jfPEK+GW7ml3vK7EzDXh
	lBb1y7rvATxH06QqKf5YNGFTkfFzoC3cZ4yLwOpYdlZmkmZ+CMpaARHsYSPdEv5/E0vHEaKBk5d
	UjEwgBy0HZryOACVsuBo9ZhjTb9LygapBMiwfTobPZiOu2UK76N4D7+msP2Iexm/TM49jUFs1b+
	1D3h/2
X-Received: by 2002:a17:90b:39b0:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b5e06004bbmr8452597a91.11.1796620700594;
        Sun, 06 Dec 2026 21:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:39b0:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b5e06004bbmr8452576a91.11.1796620700138;
        Sun, 06 Dec 2026 21:18:20 -0800 (PST)
Received: from [10.206.101.98] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm6688004a91.1.2026.12.06.21.18.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:18:19 -0800 (PST)
Message-ID: <0b0f0c01-4436-44c1-b0cb-bb6a93ce76c9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:48:14 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux
 for DP alt mode
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261112-eliza-wcd-mux-fix-v2-1-ce7eedf47bb3@oss.qualcomm.com>
 <8105d2d6-df33-4e93-b882-2b6ce210d678@kernel.org>
Content-Language: en-US
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
In-Reply-To: <8105d2d6-df33-4e93-b882-2b6ce210d678@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: I1-qcq-BivmPnfFvjYkImGPl04SgU5t0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX0+u+PGp19O4U
 CipRwPonxABdKXMLtlbXR3eZkYCIUhAUAmOpPEUY11qTzabjwzGElWpVLNaA951eKNrqk0nxbO0
 ULalC9fp3dDsFw1t9TjT20hpB3IKpnVFDVCXLLJFzeV5tT0H8FIHs9mPkeEKhLSKbROVNyYT3cj
 SUDpryxZL87CCtiHZbCvHWKnayzrDxvlw4qoVm/FBb9hqVGMLK1cLvV8N3bB8NDVn8b4vEJi52p
 NfIutnGBkMXaVohNH2G4F0p7jvQRtz3YAQw16iW6UWrIIOQrD9cSja3a2MnWg8J/FJsdJpMfRuF
 eLfVq5q5WW2OCEDozV0Hm37A0USQKRUj/zZBipEuHHUl6dL/WIJ6/YBrBWVtnbTXzm+goaD5581
 DeRQ2Kfgt9kurFufLcegNBjhubfm04Pc1DmnXGr4f6BmCJXmK4nXDIArEjYlkdT7FnQtZMljNoi
 XVPOQ76CA+wpRyFVvpQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16419d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=tXzYU7Qj_R8c76flJmIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: I1-qcq-BivmPnfFvjYkImGPl04SgU5t0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXwkoimhPV5P7Q
 yXSnvTz75WtvpP2TQQCHw7IHRKwwQlUY7zS8/hfxaJS8nEN8PUxphpgYTbtD2CVUjati6aTAtH7
 /Y/POj5XXlbK7LYdtN1kRvmkDyrHdVw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011


On 05-12-2026 08:36 pm, Krzysztof Kozlowski wrote:
> On 12/11/2026 11:18, Balaji Kalkonda wrote:
>> The WCD9390 USB-SS mux routes the AUX/SBU lines between the USB-C
>> connector and the DP PHY, but eliza-mtp lacks the devicetree node for
>> it. Without a physical path for AUX, every DPCD probe times out and
>> the display never comes up:
>>
>>   msm_dpu ae01000.display-controller: [drm:drm_dp_dpcd_probe [drm_display_helper]] dpu_dp_aux: 0x00102 AUX -> (ret=-110)
>>   msm_dpu ae01000.display-controller: [drm:msm_dp_bridge_hpd_notify [msm]] type=10 link hpd_link_status=0x0, status=2
>>   [drm:msm_dp_bridge_detect [msm]] failed to read caps
>>   [drm:msm_dp_bridge_detect [msm]] aux not connected
>>
>> Add the wcd_usbss typec-mux node on i2c3, along with its supply and
>> reset line, and wire its SBU endpoint to a new port on the pmic-glink
>> connector. This gives the AUX/SBU signals a physical path from the
>> USB-C connector through the mux to the DP PHY.
>>
>> Fixes: 193fd5f1aadf ("arm64: dts: qcom: eliza-mtp: Enable DisplayPort on USB")
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> v1 which was reviewed DID NOT have a Fixes tag. Why did you add it after
> review?

Hi Krzysztof,
While reviewing eliza-mtp, I noticed that the DisplayPort node was already enabled, so I initially assumed DP support had been fully enabled. However, DP was not functional on hardware, and I observed repeated AUX timeout and "aux not connected" errors.

Further investigation showed that the WCD9390 USB-SS mux node was missing from the DTS. After adding the mux and the required connections, DisplayPort came up successfully. Based on that finding, I submitted this fix upstream.

The Fixes tag was intended to reference the commit that enabled DP over USB-C, but I inadvertently omitted it from v1 and added it in v2.

Hi @jorn,
If you would prefer not to have the Fixes tag, I can send a v3 with it removed.

Thanks,
Balaji

>
> Best regards,
> Krzysztof
