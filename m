Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842162;
	b=hcPa2O4B9L+gtd60ETGqYaFA4qqsc28oUl4aVpB7yRllyLI13iQKwaLUg/Yp/PhPnl98
	 VPiOT56dP+7I3ps2zIIX6c+cUBVCyIc3CPLluB7IiZgc9Akmyc+QccrDx65L0utUC9wBN
	 DLxepwxudQygfnqFUeYFjJudI9DCMSFTKFFv0mjb16NPi0t5uoeemyUr8Z4cpKt2vdGTq
	 HuHbMIOJ+Sb6blwYG0Qhx6gLUL9Zm5zuQKncraIa/PdknaCzRWkO7643ot5WPahPojf7Q
	 omy6jllHZagQXN9OP8UfFa+exxJNMPZJ8VkAFG/C6HIvx9zqco3CDnzRvvtkqO5Zz0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
	b=fXalhF1QoEF/KXxX8Kq2cZOpSDg4D0h2alk6UEOnS2c/zv0CrgeXCLGUkCKbcwSWaNGg
	 kqqXoAUc9LOxuhyGlOUlrL3u0oNuZdrCisOOMdCmNIH9QwGJkibh/HCGrgWJexJjvYmFv
	 npL4TG3oRYi19YYxzo40DyXzC/LUNBhAKnlAoGlKJb2Umif34JDbuMRL2Xd9GhO0ncWk1
	 Ut1QBeLfKt8Iv04DefNuSXgeifpmsceXUnpCarfrVDqHJrYDep8OZxtneMtCG+eRW7CjZ
	 ga3rArwRLJUrHlEhi678hZRL79TknV4cPMrSNsVexzD2f/94SLN0TBNBoCrZUGOoohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MecbG3T3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsfC9RUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3B4606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3B4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MecbG3T3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsfC9RUF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pIdZ783940
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J6U52V7A+kFKWtxg1yqaN4Dm
	ZPFCSgk5ZcWR2cp3b/k=; b=MecbG3T3p9hLVw7/jOelhSI0Hs6kx04whgJROyET
	jvZh3LavrKRD1r7KRHwr22U8YRpaRuGUAK2pPsoXQtDe13zniMtckP13zsMy1vUm
	tGyoos/VhopB3H2tTPDfXZGp4mzvu+PeKsvMKBwZ4beb+oXM8vwGY6sziggQL59b
	rRXl7XESw16htSzE7rDsAg+SvLGb6pDG+vbQsTfsnMRqHGfJrqdLxC/vlKwcKeZW
	wMkqGE+6qsF/NmRw2i4tWqrIlsM+vC0UeOoVOj5xf6PeQikAqFygBe+tn7H1RvUH
	5kvakZDYPdbVR5DoTHyx96pTIIp8DFKI6B4Yh3kM6mc9jA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79w6sn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:36:00 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3291543a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842160; x=1798446960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
        b=JsfC9RUF/UkSMwzEg5a4qfcv7hkNZqTrbAhYRnrk4S5f6QLDQEJI0iJh0z76FWl77X
         oa5d/4jSX8oCB4mwpd5gaEHpzjmS/5zLMTdcznPGZEcpQyMzgmJKdAg60jnvV7qbVfA2
         nPKPcx0WfhIqlIv9XK+mJOEFJs85L+uyDVhlxGqSoUHq1ID0AT03hqwxQzKCiTwMvbnl
         ZV+6qvQLVAXVKtPjw995tkCV4IFm2xeFqw5I/I97eW21KZNbsRFjQlW8UZGSiVNWURJ1
         eXviHPHxWIy+U92nQ3QYeL8xlmqqPvNNT+qofJLMKA/x5OENQofjsu2FUg8xf1vGQpTB
         7uVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842160; x=1798446960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
        b=qV6oGC3kbwLxJyh7F7kuXFiXDGhPjGnYVaB7fW+nlb//EJ9e4/ZpaaTVfLzO41bcXq
         P+uiFSAy3bNhxLA2LhX9UY5wYuqVFZOPcMM4iwFvULXjxbX5fAnMQzMcxVLe+AT46M5m
         mq6+iAevdTlarIM+WtEEV/yWqXB1Yav1VnIvZuw7t5Bh4m4BNzgXADzco49zGL9EfBLB
         9fKPEVZbBfSeFZQen5aNbD8oP1vBe1kg340U4PmFut7x1WjJHYlLFNmO5rP9CR5/n43O
         rnMLTzdUbY6Y1liH+TcXI6844Ui/QoChxXlXeno7N601uUAxZvZBZ361aR3HTaLoed7f
         7wyQ==
X-Forwarded-Encrypted: i=1; AL+hErFDOYO6hHgrwnXMP75Ot5GV5nu/Rorugl6OGP4xYFUIGQC3+QBxd8LLnMEMKr7ycZv1dLrEQQdw2+liq5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaDSTnjL+n+Mphdsw7ebCDCe4kn71LDz3xbXtDnIKJyPRnJ+6y
	eUexI8owLSwtAyXpwapcU7hBYNvhgkqbzf098HePcSb6VTaAwiDAvxGXDnsEoNS7afS/OEXrKZe
	Ff8hkE/deTP+OIxQdizn1CzRVbADmFTB/qiciQq8MF4lPopKBfOW56DCL9dkAZ1QyeiMJZ4PPNm
	I=
X-Gm-Gg: AZFdTZdE/yGvKeNLgWCysywFvQPOA1caQ9OWRkyJbld9RCMrmzOrB22nFXQ9KgosNOv
	cOMz+hD75xvsXO5eJApaBhwXvHeL0Wupf2ZgolMYgGmeJeKq650HoJg01RmJQqlV/XWZV/LD5I/
	UDreknym76t16rIS6x1O8kLaShsRG+o6TALexzBUn+HrdGxn24p2hSwhoV6+fOIJqt9RLIgS2Wh
	z0T1jFj1AyvDtoe8PpCHCiUyunT/91oJlYTNm9d2s8ZR7a+rffnFCQz62L5C5RU4Frqpm03G3r4
	xLeue81lBeNhMa0gJ7OuXmSl4vzaWkyVgFusP0KTJf708flfrcTVAcdfgX3mSUZEg5i7PZM0n2E
	VyYDza0xfTb/r7b06+JYf+oWqwYh5YfFHbbdFJ8RlVfdahvjpiYcw9YSrq7FBzGgGuiPZHGtG5r
	mm2/ZG2HT0DiMBYIeiFQ2dcDg9IQ==
X-Received: by 2002:a17:90b:3e81:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3b9b7781974mr4341429a91.51.1797842159977;
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3b9b7781974mr4341409a91.51.1797842159520;
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910d581sm9772324a91.0.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
Date: Mon, 21 Dec 2026 16:35:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: Add device tree for Lemans
 GearVM variant
Message-ID: <ayjk6Pfu4cbMIxXI@QCOM-aGQu4IUr3Y>
References: <20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com>
 <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
 <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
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
In-Reply-To: <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX1JZW93cB2KJC
 WWyKKb5adv/GVSEtLzSgdqg8mjoKWgOEdPXTM4sTBv1otF4tqSA4NyGnFx1FglcPMcMIwlzLOjq
 i7qZiyjqiAyj64dPZkjWHUYiqh/ZAzU=
X-Proofpoint-GUID: VBNL20GthTqExfCh1D6ssCSS5Oo1Wd6P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX/DVeDSy+WkvA
 5rCKAqmxOLx6+B3dIvYJ8yfash2c4svvp2SHZgK2kNNo2G7U94e1YnfvFTdUJeDgUIL93mRNzqh
 Ho62Z5A/H/xZoTmE++XdZl2oZRJkb/mZB+O4ItvNCh9iQcjDWSNUgFIbectXq68HG/H1qs0J1bA
 AnZH9aE0lm0OjGy1U0RPYYViJ/9QlcjLDVPu+AMPuFTMuYlMARJN63ZdUudlO44GLf3qlTI/dD+
 mpM/fzX8Wwe3mAjpJoM42ulFVC6CYeaueFmYv8Gl/LogLjdOe6IoUINaRhj77BQNNiNsHVpQXpu
 kyo8X5WQhFVZlGaklSFBZdv2t5zmnVTeotEy9br32Pa5qhCYTFYcJf0YqS4XvMyLYWnhxaIcfAY
 duCebHk9xVl2O1g6QRMaweNBx+edicSg/Fvf4xilWd1URzlqTcoT/N0PAFZxxUrJyCewhlAq9G8
 LVjINDlQGEdtUF6+P7w==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28e4f0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UGcRCnuf99ber1CEACMA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: VBNL20GthTqExfCh1D6ssCSS5Oo1Wd6P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On Tue, Dec 01, 2026 at 11:28:34AM +0100, Konrad Dybcio wrote:
> On 10/31/26 2:10 PM, Shawn Guo wrote:
> > Add lemans-gearvm.dtsi for Lemans GearVM variant (SA8255P) that utilizes
> > firmware to configure platform resources such as clocks, interconnects
> > and TLMM.  The exception is the TLMM GPIOs that are directly controlled
> > by the kernel, e.g. PCIe EP PERST# and WAKE#.
> 
> Sashiko has some valid comments 

Sorry for the late response!

It's indeed a valid comment, which I overlooked. Thanks for flagging it.
A fix [1] is sent out.

Shawn

[1] https://lore.kernel.org/all/20261221082918.620548-1-shengchao.guo@oss.qualcomm.com/
