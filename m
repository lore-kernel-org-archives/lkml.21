Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226883;
	b=Ho+Vzpf4n4TULRoozB2jZI4n3OJrEBTMK9lLdBwVOeuxBq3jKKGoxUdg040VycXmwUmS
	 epK2psYf6Mo1rpF0ifbYP2iLg10eS3beb98qHcqX1MoKP0lV6qihnB/CV2V/VhdVHUUNR
	 mC2S6YBi3+AiAy7lI7cWNbkE5YaqwLt+8Xdb2zIIz+JGHk3ZnlvSY3utN0CR7nO3Z7Cww
	 21qypNAHsfQ/M8IjNepv8roaGPaGtV4oVVkG2kqrkNwGZK/M7J6g8MkNdR2+VuzX2ufEu
	 svrGA3dHG3GG68OhBkt67RQrXxRXocLCkKc6QpkbKjImu4GLW+2jTaz6FF1FOiaxe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
	b=PBt6UBePCIFCJM3uTTLZgzGs3j8/syDqNLTBbdpVJRHfUMNAUJcJQ5V3NQsUpwedMJnZ
	 sUAf2ci8UgnoIhoXyWdxjXzI3oeM0x+QNq3NJS40nZ1nnxFbMfGzrJoiIGXVJRTjdh63p
	 G1fGLmZvcWPAQ0hx6IRPhcsa13CgRQL0wg9QpFFZRAo5/Kg07V27VWJFDoWSrFSNT1mUm
	 6bYWvOxhv5sAFvuCLIa1xWuZ8MUW4YxfBoUVFArUMo7odL+qLIevpXwDSPJ7yN+1SE/bw
	 bgIb4FItfXajTW/n6uBm1i41gA4eg9nk4TMz/mhA/09p7jajV1EIABMJR+mFNiEpdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jkmDMi/1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F480606A33D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F480606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b82BOK2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkmDMi/1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIM0521686
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:54:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=; b=b82BOK2bqh+Hqmon
	G6JwV4BgMZr20adO9qehNL3UXcOgNszSUku9G7uyKY/S16dklR+mkcSwumztVZAe
	UepwWUJZdZ+U/QRKtaw6+SAzRYNuCvm9xTcxuegtnyhcROGfMEL4TNzlBTBL37GI
	opIFwRdByP/1POmMxBhfTCYUX0+vRxDzXZHMHpByjVmyuGuN2wLTbtI8jTM+33eA
	pzG1rZ9mk2rEBp5S0AU2sES2G84VxpAG+0EfnrzmOt5P9RfFS9LF5OPHYnwN2Z2c
	TYIWmvFa5jUf/EWn2CQ0LvunYmmsm7DPU96qlmzFmi46aOGrkfVXD8yiyo6p/DNv
	Ok/rew==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp8ft4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:54:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3960dca5so120387785a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226880; x=1796831680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=jkmDMi/1gRReZ9cbGwW0M2Plqfacu/uglzkF8Cx1pLgnUqnSgd0/qzIygE8yijqXAA
         hk+atSq8mE33pQlphnnc10QfZGpcdcqE7641yChcvxVtIXKXMLJ8FyarGkC/xYcOyTKH
         3Ui/P/RraHs8+qm5/zmIkmZBRMU2q3PtNznb4/R1sS8DcsDV1bc8Kvb8fuN+zbUVxWPc
         4tDPb6bTdZO7XxQo2GnEcg8sxK0VOSZd1kZtixOOLQqKA0xZbJBXYiFzg2zUkCKcTARK
         jL/DXh+LM4HqVMrF3UqbxNVAUHlfA2snGoAcfw77yyO+fCY+KLcADDjJcYj1lGiqZ/RM
         HFzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226880; x=1796831680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zly3EjH6kjqbPOenYhLDUg70RxXwk3Gxo0Mtrt4gLBQ=;
        b=iuaj+vDPuekFcicJ4+HetdiM3rhBbfEVsaRo9eI3hseReFxoveguHN4leDAY5xJCI4
         7vKnUaslU2nt6g53YjoWMzcSwtdUg8L50kyiL+acjhRfGqvmtYKpgxsFWtspuTNashlc
         P3Ibjfr3piqlsBDmh+ybI3/bEdpU6uEEtKDr/GRljI3nrj3khkp1sfoiV/bFXD4fk0FF
         0cPhDdDiWP9Bh1hsKQPht0tLXyDVZWPXFmBwa3JVMnMTrE5ilt1Jv/O3mXdZeK8TBlFC
         zeqGxvySjXid0nqAQJDuDBxVKLWu9/uR464GGXm+VJm4kfNNdQIO9eCmhs5aCF4ImdUw
         U9Gg==
X-Forwarded-Encrypted: i=1; AL+hErEYGkWuBxPBJmCnUePe9S7O8d4M6dkNtT8NKVIwKxhjRzQBK2k+d8HCuAr1uKYxSqErwZ8RXkS4Mk6E6Qo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HnHD6ABaUg34mZ7zPIPfbrH6tpU3Z5EPvrEbhw4vsdcDwfAR+
	fke3TOF+OKXJ6gV3P6ceJFhIkLbGoQSYYIScZjJn21i117v/iDX7R3nAceG5QMDaeRWPnsJ6MvG
	Q/JShxeAXwz68C7R0ao260nR1zy3oxrbGjbOjyJjcKt2Nf7fj3+GbW65nQcoY7/2Wf+0=
X-Gm-Gg: AZFdTZcvX6RXPcvPR0BcoEI43H+xGw7Y5ayZ4EulDhBmhYu2odjvcq1EMbxPv9k05df
	HURlQywk9Zg3kXVR22ZRLLH4h40mc4MTAQbtftNNP3+fJKXcF9JsEbKOPcF1I9SX6iu70KAy0K4
	TEe2OGDS9OeBL0Vw77597UwjwXtAxc2Q1Mxq/2AdiZI+hExMWMAjzwJrFd3B6PKzQj8a4Ghkaf2
	LOjf33i5Gete4U20FHYZmQYrobPZ324i0fxzf+GUdZFWCjfCP+ykIIdBYI7Q0e81mAtdIyNCOqR
	+9c/T4m3UTIgzsTdT9wnW4BarZqO2Ob7meLcIj5G4Mx3qGSF+KzWSOi5J/m9/VtGobck7M0D0eh
	w7vVUi0jO4M90czkTnpGUQzrUw1POWg+nwkhXoRXWy3uC+xnZYoZtZGF67M5t2PWfopiL5Q==
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210892985a.1.1796226880460;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
X-Received: by 2002:a05:620a:7f9:b0:94a:3a7c:f21d with SMTP id af79cd13be357-94a3a7cf24emr2210888085a.1.1796226879973;
        Wed, 02 Dec 2026 07:54:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm16416701a12.18.2026.12.02.07.54.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:54:38 -0800 (PST)
Message-ID: <d0c790ce-defc-4f5a-b443-332c136f4d01@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:54:36 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Use retention for USB power
 domains
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117170854.3257471-1-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXz8zXhU8qCo9B
 hWMD4ziZNgNzElvpwQZ6tCdJqnE/YDyUVHShOk3m+8/JfzC35WPE+6p76Dc+PgEFQWh4LfNVPqu
 AOK2PbdtEDsXrIwNiMDnVmEaYomzll0=
X-Proofpoint-GUID: uyHG2gvAKcHyAieRbL1bvKe9KFEzOmwf
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b103f41 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=EVpmFBKafh4NfMgf9iQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: uyHG2gvAKcHyAieRbL1bvKe9KFEzOmwf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX/BUKpCiivjNV
 rPdJ+2Pm10tJwcs7Cl14mfKWP2xb7F64CfPnFBKtzlSgKZ5mg/Rsc2AKy1WZsPLhVq98X4vC1Zm
 f25B5IYs/UqZ1kuBbv1VlbH+swgWSrwX6o7UaUph7RvgKNyscUDceUzM7JoYvFsX/XSvFkLYLSe
 k2UsnedCrzyJHm0JzRATUtFXwkgBkunC0muLJv/m0th47ont81oEQXiCWIhehx3V/aXKrbnIo72
 3Z9jKn4+7d8Htx+scmK7E0Qdt3Ik7kRfgizbdLv7go8gdWhWOS82GdMKDqpTw5ELuIyhl7/MiVl
 5ndgONAvzWDYdZ5Z875D3nWkz1Kk482/8XoB8u80RuHSOJz3TuG4nClxjocjxLvadHpBYkshZI5
 nc96juZKFrsfe90h/MwtjqCuLOK+YP6XGn7VFbajSGRcaK3X56pSQ84TT6JLJywf04SwxTRORq8
 OBUwUZECY4Cu00pD4KQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/17/26 6:08 PM, Akash Kumar wrote:
> The USB subsystem does not expect to lose its state on suspend:
> 
>   xhci-hcd xhci-hcd.1.auto: xHC error in resume, USBSTS 0x401, Reinit
>   usb usb1: root hub lost power or was reset
> 
> To maintain state during suspend, the relevant GDSCs need to stay in
> retention mode, like they do on other similar SoCs. Change the mode to
> PWRSTS_RET_ON to fix.
> 
> Fixes: 01cf3e27824d ("clk: qcom: Add Global clock controller support on Qualcomm Shikra SoC")
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

As a workaround:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
