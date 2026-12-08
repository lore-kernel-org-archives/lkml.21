Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728635;
	b=YFXxAXkHnwfTwktYmMYVNwfOSWdESO4r42CQFa5QKHzRELf1jQORahVroONttSDzq3Jt
	 rUaNrPJXSoz5XjutmjbZozNne5ne77OtflxCyeTwXllXILH+HkL1sQSNDTfoDIeslBwoG
	 2TD0uA0BOBwDPwuU9XxRmUsoWD9v2YgPEgT068gOxL2sv9GMEG5qPJbrDIkGDoZV+An8q
	 Fq6QjIDZH9YxVr9baRFz4NOYohBcqnkqxeC/i6KtNWr+qTFrvfZdnAMvtdmx1bBpxeiEv
	 RqlzwgDL/ImRlVitkBrVToKJ7/iFItKxd0rswngGRaXF/+Ryj7Qc1/YmPbwasPVX4wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
	b=Ngpm2Itw3yMQo1ld+22rmPiGG6pM4kSRW/IhdEVtYN7wlKILzuM0sXUWU70sRnwtXSap
	 s1kXjOi5PYekymvizLB2CVU9zuXvSkQHtuozBqsTxXCwPJhcTWe2l/wFksb+FPbN7Fq7S
	 f7FindWqTHL16H0EPUSdV8Tl2HHtIstasDzrsD2DeYwWW9pWYYTDQr5X+OBqSZaa5Rime
	 JrolaroUTTpadpUIxPF/LL2wYUu5O1VurBwcIn3wbGXrj5MSAGjUffO/rytMH/2o+ctMZ
	 Y1d3C6DOzQKtCiNoa6hvw0XpYR761K4SClhgMDofIpP1p4eHy07XL/WGyaUBOgspoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8faS077;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArKqeAlW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211EF606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8faS077;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArKqeAlW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G0We226106
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:17:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/6i9y0pmaziy3VrGalSd86XP
	Y9OFFrambqbxh20HErY=; b=V8faS077Cl0ZDuUcqZ2ECe5sJQ0P2i1IYqkyZw1p
	IuyQjhKBUAccJqy4gR9Y2ZCqkqeGctvIBqrkG1Bfupaeaf0m+dzHGS7QssDagg10
	2V9A1YyTWNBnpDz22GwtWWUGHVnjDLfPnwck+06b7Mr3BgtCVbooE6spGaMgZG7W
	Au/pn1JituBoQe0AgaHWlk+lUgaOOsAQR2sU7wAqlz+1a8UrN+CWe5a9j2u2bGUx
	CLPwTgOboaAS0/XNpi31Dwf+Wloc2Ox0HrZgIyaGOZetSieh/puZYGaQFHgVKTRk
	zvIpjbL0e1JzmIJ86pn6pP2AA7f6jTJH24IN6qGT4m1qiQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygm12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:17:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94960131b4eso132883485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728633; x=1797333433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
        b=ArKqeAlWNM20iiFnp0/NMMSIT7ruFE2YES7/WNAhRXOB+OYHTzK4BRZF675xmPXBCF
         06oDqfj9BNF/ysup+sLQrhB9SkWUDqjrWDZakv9JPki9NLsFdoVErw2CPiMd3m58RiV5
         olfbL9EyidN7944WtDYUzl6eahCBf21scWXqFWQzCH/SJ20ihRHZimnFFAAzgdqWcDFy
         SMH0OrgSkLQpWpD32+SLEVUAbBqOl+QquyqVZc5+Pc/dwuDuNFA0uyYGmEIdTT5VZBPx
         MWJolVOLHO6LRaamVD2JgSk0PFqrh/BS9c7po7WkjGCwlkOUIeNnAd8WGuSUNYSQc4KT
         74xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728633; x=1797333433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
        b=z3e7ghix/X+zVjeEIrMkBfdiR76Aq0BrS9exSDXvl0ks3n2yGE762/SovRqiWp/YYQ
         xnelqhPfJmBUjElqPXobVQeFwlp52Rt6u7HugK1VLR9E8kEYkak8l0hxTSM1v46NxWjG
         tW4wEfK2YNT1xCJa7BK0fduyj11vsARTEZvFd7FsMQTK9BzPDrQIKR/DBHXOSmePx9KU
         6yNecNZh27Ad6pVPGF535jhTqie9ojqBMrzua3bYugGyVJbiioi8iJrqifz1ARqFhUXK
         MuAHoXtHpdagbJgooQERPa2vqp0he5AAHnsVnZA0Htm82znoLUojM9OWsfpsNHmGOWWp
         Zi+A==
X-Forwarded-Encrypted: i=1; AL+hErHiyTQBT5qvRGjya0s7xyalt63FSX8kW9MfTmP2al5BECE0l8p8gRW36yZg177ebojMj05sxkr1aqh3TJk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XG+lSIu9H7EvqD6qw3El+LPhx81baOi4gkhYePXZzhqwMr6OW
	k9aWw8/kK5jAWTmloi1E96ndHA9VRJIBdqUhXVMYJBZnS2sMhQVEirGPeTEoaZi65TkFhSQNCCb
	nDBh/B24IwzGghhUFCB0NOyxeGTaJZ14osu1ubpxrqOOZ0cwg0Sih3NXFILsRzYcd8vE=
X-Gm-Gg: AZFdTZf0pfFDd32s5uP+IwUIqfM8SkQ96pu8B0+4FTiVrQk8BifeYJq876cso6ig7U+
	92SCm1Z1MlPGUtT0o+dTTBAYOy0n841CjYUzryXv+L/6nPOiVk4p0TXvOZoJ5tUNfP53kl16wzP
	pZ9a26Y74XohZi0HrH9ktZcjqEAeWXt3/G0F+ldlGNKLignXHqgzwafTRs+rNpgSF0kiH9JI63L
	OGsSkUMTuuUmdyVvj9akp9kvf7Pe0bMkw2bFLocQjVv1eF1kqJUXo8x2j+nGGn4q4I8d0HEhTNl
	JEt30cABsbOoL62us8Vo4jRMdVTbMnyhhGuVFvEcUD400ZwySaHa649d4HS+9VLTUCiVr1ukxuG
	l6T0h944vfI6qAt+pkP0N2fFWOadBADfnumOxzP6Ka0pV4CQ1TA3gI7ptEmeL
X-Received: by 2002:a05:620a:4044:b0:93b:db80:e0cf with SMTP id af79cd13be357-94a82de5339mr2079693285a.60.1796728633289;
        Tue, 08 Dec 2026 03:17:13 -0800 (PST)
X-Received: by 2002:a05:620a:4044:b0:93b:db80:e0cf with SMTP id af79cd13be357-94a82de5339mr2079689085a.60.1796728632730;
        Tue, 08 Dec 2026 03:17:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1898sm98846535e9.2.2026.12.08.03.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:12 -0800 (PST)
Date: Tue, 8 Dec 2026 13:17:10 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
Message-ID: <q6pycr6czmw6evk2z5l7dpez2dvy4sub22eicn7pyn62wharje@3iy66t5blblo>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3K4PPFPHfsrP
 8DdTasNvLK5tIMC1OC4JwBgo6+1Ee5L39w6uEbiWF9fIC5JlMCxSljZbSeXC5lpTySSkg6nQP93
 fEzamRZXtsPk2I2z3G/e96iYcS04tNky4Yp8W2hJFHBNJjfuT5XKDWvgI1al7Qmh08yv2zdQher
 Y77hZxv1cE+oeREHnXcOMdLg7w1JzajmRAmUYWy+TXgHHe5csCx6FaYitrIACmmjbICxkqby8Wf
 g4mqimZa1MH4QIs8jH3MeAJvvCaga8b9TwTgERJ4YIn5ILLVgzrtDqhkNONEvuLcq1aQdQ0Ze8h
 rK4EP+Sfmv6yqoywNYk4MSoS8mdynF5NfqbMcFFQQHXcH6ljfXpA+ZYah4M7QV2BmtLmW3Ply94
 uamDYhX4ZRTMNFUzC6Ju4aCB7DXu+7Rl+Lp4xwEpvCcwsgx6Ls5En7kDcuhBXny8kn0gM+es4dG
 gPij1n8rjz5a6BoMw7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXw9sCIurn2SI3
 ci4jYIxhqSUwbqb/5LA6E7OoJs5CaNlGrkib7Il+9nTygdVbsFxjXUL7T0/Ga0xsOVkm8J7v35O
 mIlKU9JbypAOQXp/LK4zEwih3/ZP2ps=
X-Proofpoint-GUID: Qr5tQVjOrjj0YsUEzEn9CRntqHzOpkoZ
X-Proofpoint-ORIG-GUID: Qr5tQVjOrjj0YsUEzEn9CRntqHzOpkoZ
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e73a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 18:23:52, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
