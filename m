Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797438;
	b=GIpMDqPFGANp/km9QBkgICZTLrqeDbRNd8F71+t95Sk/YWfghAZf9Mo7Jhkh5sqh9MIW
	 HxAnshvmUYJ6uiJZK/rrqIJG9IIc48qtTb/42s7nlNiZsMplm130j4WwB7Y/+Ob82y6wy
	 1NqxtlW+8LXDnXS4esdb9x4zJIF5AGPCd8fhMT3uvJV4i5MDKhElLAsRnM715BpbLjWPO
	 MxRUIqok63GPtQbetTCr0Eo8T2LcmA5+SCJFIYZJQCQ55Zh9Ele4lXcogpv3gVHofGoK4
	 qlmj94CwUhcd3Ym/wc8czHMuRrJ5fZ6h/9JyBRP324kVWaPFeu3ZQH02YbYxMlGCBvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
	b=hu2Am+ZNFq1SZs0i7v7/CJsW1fDMgel6SfBJt4gYt8NGCq7ACzgYyBZe94+6ggDJmmLw
	 7SEhw0rgy8ZjYPhGWbnEtO8ng9/OJfPtHyXhlp4n8ULQolYUfBqFwgcb2iXj2jUwOb8J0
	 rbQJwI7bANoG96kSJhKbgsMbgDpEwoL62HbyNieCpjF418+wj+BxNQcCc/84PxNSY13vS
	 gDBmoR/oMKDsvtlqLghXDEmAVsBh+x6OeNRr30Ax/u0lRYIa0TgB4J/srRuDXg912+519
	 zraJBesUDbPlIYmKOgLXosTGAGP2QHfmDWzrBLCVHgIOVN6Un7w7vt0QHo4vZOHG4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K/sce8gj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaJLOuz1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948CB606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/sce8gj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaJLOuz1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Tgl61909445
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 06:23:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0lZdKtQFMbpz2+NnKJ/VQgO3
	Ww7kJosIjdeM9NacrTk=; b=K/sce8gjDI815vTRLTmfFKMlNqYw7chZSdEw8rUf
	az2x/gT6OiG7CwmxJ1uV7gQpkvrNz1t4B3eVK1wkqluF9Y4q/K6THQxVjK16AOQO
	uHxbgydvtTWgRWnpj6lwEsNdthgnKATfD3qWF96OGvSXhPr3m/SmuZonYSQjJ/vP
	9M4ML3PrsKUt9hI0YNHBvbWlqw7GieA8v/4dLeptSv7FvOtnTnH5linfUBR+ioFZ
	JXztJJKavk6njxiAv2FAedn/AHI6Nd5GuKFhU8i0em5LpyTNHQiemSKC0PhcE1bE
	pSYbQxgok6HnXkHQBuhvWNKe5hefy/4gWp3r+l2Tqc4Miw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf21ybb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:23:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so411440a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796797436; x=1797402236; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
        b=NaJLOuz17sTYJYjaayz9XaCh/5lSktyWTf0AV+paJ7G1bGUqNt+cdmq0gq6RusEjaU
         1/TEXRZoGqQdFtDXBmmIfNwGF5zw1cXVBlThiFTqaOmh9gNQ72GS9hoFYYslFr+yUNwf
         o/vbHHyxsodjx9mXuqCPTZJrtguatBQbWSjidpEmaRzns//ADLbY27nQr2weQZASXvTP
         ESASDrq1v5feAJTvuXljTuYqRMhwwFXafcNTPpxduOLdvXij25FPQlzWUV9G05GYeuFT
         9Te33easipnxzdKwflTLDV7cPgpTN7PbL8dnVtmnT9uLsLBw7KTli8sQ16tpJvaMh3yv
         9v2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797436; x=1797402236;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0lZdKtQFMbpz2+NnKJ/VQgO3Ww7kJosIjdeM9NacrTk=;
        b=a5aoUEkUUb4tkcLRunNufdsTM0y8HhX+KnLAnRCkNFPtl/OO/BmJBYSMnRxFiCc6Wq
         FCBvmhZFDbj7hGP0p5aV5hBqR7EgW9jJB2PSHBdP0aLJT0aD1ycew/E4x3Spm0xlm+6V
         yUiB6I+jDqK6StsQ/JT0fTJdfLHUXtrk1OrRG0ikjLq0FOLfpejDOfa6tngDXDrlAE+j
         rMal6u8YNa9LdE07+IboGOemgydwvuBKck/JnlVYxXhZEWlAqie87ZQW+5BoQPk5mDwm
         tDsLtVRE96WlUBjmJbQF0srkw60Bu/WBZed7siUzZEFP9Lj7IN99Pc/XJ4HeBHj/+9XX
         ZIfg==
X-Forwarded-Encrypted: i=1; AL+hErFdliHc4VxCauE0AeF0FAU5DaG2c9dZfo9f337wHkparv9Znhcgwpyeh5xAPgz2mZz09WGFYPmhFhrxMc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uExQEtKM8OhIBZAiuBNBpb6fwa6Zu8ww8cyWwG7cGSLXqTvHrmS
	jRqun0ssnt1uoapX+CJcarYw2qJmCdBGGrYzKs4bz1lLIpJx3kgab0vorePDwioVJwMPRUf/8MU
	4v5b8WfRYKsuXGHNfylXUBPCQTwG+lhFDDw2pyicjBL4KPir5P7EsW6oOvpS56SrnukE=
X-Gm-Gg: AZFdTZcAqAWHPcF/fHFXFADySeG1IQd7sRY1/hC65t8G5sTzZGfoBxfXqgqznOTlrXM
	VtFYlxQxbS24AVTlJN3bGWAWw2E2or4AIr8ZW8cP62LNJyNB35NwFGS1Wbv0eHX27MrN+99C8cm
	8TIuMzzWpOY64M47i9JCoDnu0KetOqcot+z1ZnIzZq0fQ0HfTfTiN56+APptD0C04/XiCekLyF6
	qUgKmO8MMrn5CQE30WWaAnZeEFrVCVW03e78KaiT8TFedC+A3aU+VBNA7rJOVa9xfmeudn/uhgT
	sY8DNPETi/rCTWajhbb6mnlytbR2gxowplPkYZ0ONTs5yH73gUW8JYZEo+b3HE2tMHnFciNXrSC
	EfrpIFsadura4WOID1zlJm/4Xna1VnII7SJxAuASTfmjWoSCRImsdM2+P8V3rRv+d3qe10UhdnO
	809h4Qp2u4hj5BEQ==
X-Received: by 2002:a17:90b:520e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b86f855ce8mr2115447a91.63.1796797436075;
        Tue, 08 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a17:90b:520e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b86f855ce8mr2115430a91.63.1796797435598;
        Tue, 08 Dec 2026 22:23:55 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm591086a91.5.2026.12.08.22.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:23:55 -0800 (PST)
Date: Wed, 9 Dec 2026 14:23:49 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3 0/5] arm64: dts: qcom: Add audio support for
 Nord platform
Message-ID: <axjz9SBBLP5K-dM1@QCOM-aGQu4IUr3Y>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <179642032024.1328189.5485563339807586111.b4-ty@b4>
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
In-Reply-To: <179642032024.1328189.5485563339807586111.b4-ty@b4>
X-Proofpoint-GUID: C6bAkkATvUlsFIFHbeQzWO8r4KUpXnwe
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18f3fc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_W1voHBk4ivFROduugwA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: C6bAkkATvUlsFIFHbeQzWO8r4KUpXnwe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfXyMmiLIA8fiPU
 /AZee9nEy5MELCIerW5JOq0TOtOZXrOHmSMGKi6bcBgePk8N1+XMLYCDBfYtBFh6llFUEwkBfck
 Aw0rBBPRevqFqU+iY6rt1bml9KPKCAasOzWR4zVtYuDX6ljq3UVilnt50fuoMM0FGwRiedoyxIF
 MC2beB9yG3O6k9HgIfyiy6yhvoM0TdkrumlIAVMHOqAfj3MURKU0Gxt51DfE8/IyieX23iKuPLG
 u7TB6Cyefu7PcEogLRBHYooMVFOYBYCCf5AZynF5GRxq5D8xEvjwV3F+Phjc7eHhWyshol3DQVa
 DeQHE6IU8bmK8hHs/8XIF7cYV58lBx4dV5zjTTOEcHdCOaTgLRTBxaprbGw6xKBnzVoji6/Ao8U
 ZTvd3TljOmRZt3d1QDRmmJZtearjWNwM7JMcdYGKSYJP/ZHkFDf9VSGrGP3PPRxTSwwR2RHAnNc
 Jt6vVy/tVS3AOYiDIkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMiBTYWx0ZWRfX84pxPwyNhkBT
 jNOfeSaJ6w7Cw6fvH3JlVcSbmaVX/QbsO8HxRYTG+Hai5rECvi9AQDSyfxJurMrRdqaM9nnkAS4
 ChUhNEkUxSMMQQ5RZay1j2qRJ/beDsY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090022

On Fri, Dec 04, 2026 at 03:39:53PM -0600, Bjorn Andersson wrote:
> 
> On Wed, 11 Nov 2026 15:31:16 +0800, Shawn Guo wrote:
> > This series enables audio playback and capture on the Nord RRD and
> > Nord Ride (nord-ride-embedded) boards.
> > 
> > Changes in v3:
> > - Rebase on next-20261110
> > - Drop RFC tag as dependencies are cleared
> > - pd-mapper: Add adsp2 root PD (instance 124)
> > - pd-mapper: Add missing NULL terminator to nord_domains[]
> > - pd-mapper: Explain ADSP root PD and shared CDSP root PD in commit
> >   message (Konrad, Bjorn)
> > - gpr: s/nord/Nord/ in commit message (Abel)
> > - ride-embedded: Add missing space in vcc-supply (Konrad)
> > - Link to v2: https://lore.kernel.org/all/20261021073633.2163128-1-shengchao.guo@oss.qualcomm.com/
> > 
> > [...]
> 
> Applied, thanks!
> 
> [2/5] arm64: dts: qcom: nord: Add gpr node
>       commit: b8a7c8c8d80b4ced0b5bfb908125f8dd4f3cc749
> [3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad drive strength
>       commit: 16769b10934b091529c15c8157f30c79e88f0017
> [4/5] arm64: dts: qcom: nord-ride-embedded: Add sound support
>       commit: df7d97ce02430e3bafe2b6a2bf5c214de22e5859
> [5/5] arm64: dts: qcom: nord-rrd: Add sound support
>       (no commit info)

Hi Bjorn,

It seems that patch 5/5 didn't get applied. Could you have a check?

Shawn
