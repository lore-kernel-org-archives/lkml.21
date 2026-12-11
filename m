Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027170;
	b=zxvn2VWFNNzCHQLuW6ttvFMp5jWMrtd6Rc+CxgzWHart/MlzOO/aqTacSRFjKP8YsdTS
	 okm6tmd0+3jb76XcvHzQ6lFFtxASFRQErtDhklDJX8SiDUX7LfHUYdzi2jBhJdqxKJAsV
	 I+EQ6MxjNRKyel93JFqnH2Z942i3OjCeGe6T82BA6kvadYYfWjqbe7+El6nS4zxffNrUN
	 fqVbXB0D73KyQ2iLKFSAkKGAND+XuOfkg306rWoAecS+UAdODxhfS8nGDSpGwDnU+krTB
	 zVNkfCGVQAWPrMe4tr5LSJEVcIqJv+qjK4oDovkPIhs9AQDAC0fwBJkTgA4TKSCdwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
	b=yS2emOkBWI5hhXwQc3prR9RLVSsXTjheoFpwaeY3yKGEa0sqr/OSHKyepYL23ASGa8Zt
	 z0/gfkrGlAvWUd+ULXKrQabPp1LHHxpEwchYXeGsikeOMZjgxqjAmiqlvC49emAAPM8Mc
	 Dy1rYoIQN/LnGn4sMkZK5aZz1UDSDOUNurMVVN7e+A1nbNsICoIeRB2kts8WsTg1IHTtn
	 XxXKF+oNMRCqiXYUKlC3D7Pq44+EaILhAvJfJnpNRmpurrTQEVOTZAYEITIjX0G2mN4Db
	 JRs3YOGFVLuS0LN4f1o62XxX2IeRF71LOZIpukNsaV7TbBIftj2irOSfYqwLNmprg8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YyWI/Y2m";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzXaTV9v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E67606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E67606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyWI/Y2m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzXaTV9v
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBKuoQu3095122
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=; b=YyWI/Y2m1DUdUcEi
	t1IbumSepi2tRu0sij9aZSdLaByOUMhpciBJpkknCyTXAzB0Yg/9mEz2F6ABR0v3
	mBzbq/AVaI55b9UTXxIcY4imJLd0B7JL1omXDyN6ptjs9vUg6gz4R6tpWIuKml28
	wWUDHX1lCGNi3UdUDWULEmWO5Bx9NzBKg3ncDrIYeK/pS9SPRP1zxLceEso+XSuE
	HjxWXjGZNO1yOztzAht0pco5/lfDsxJPqAuPQEOOyeKcnCPe0zIaAAvi3BCQl/cA
	QDPIxMyOEpAM4/VtJC8TRNCIMWHmAGl6X0dtIMXeey+i9bmdISW6oarrk/xoZmb9
	bVlqog==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrngravx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:12:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e498d47efso25196871cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797027168; x=1797631968; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
        b=CzXaTV9vtKHJ+leVzTFLgJzyumQFYGhSaEB/+dl5kd5rfXQoDf6Q70gvE6IjTlLkj9
         Uart4lf7x4Akc4mxULxWlqRYpeM0zQfgevwR8O5GBzydlshBp2SrmgooM8uNfd21xQ+/
         /mOXOiefoLBVkGSb8hNbGmHAuYUfQ3ImL0vKv3Bus5wACXlDMZhMsl5bV2u5SkrtrhWX
         0D4ViM1GY8dRFncGTOCKnDuJFkYVHc6rGIvrdRMG2nC4jM/dtkV5P9tYRuC01ugv/PmA
         v8WyZfTpRfytXGLhWza8PvB4+P+1FK8njrLKkF8xASpl8Nkd3lsKVCLQKvhBAjfXHn7Z
         xc/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027168; x=1797631968;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b4VN+tc+cbaa2cdcBmhh35MpvRijWbwQdgV+I1S62mo=;
        b=YtBo9CV6juO7p8Ml7S0Vj1reHa03jv1ibMv7y7OjHyWBY6weu5apaUGw+69T63tNro
         BojuyZcBR2A0YXaWfE4ngHal4n8GPkW/4TusB2kFbQ+C681XDpD3ySSZZ31mG3Lnv96o
         OQkZwsfT31ZpkVt0niWx5iY1tduylO6/RHLeUMWa0WUOp2ntIcvXtK5W7m3xSsNcNN3T
         6NQS7fyvDvSEPxir1rE6WSe061jxYTM9NTvSuQeghLX2z94LofA9VG0XqN8RBETjQCMI
         9ggdtuvWxeIxxIiSATgnt3kEtjGoVqenvDpmk0+kFEec6WdWe9kBg5FfJwzyrWP1E0oO
         jb4A==
X-Forwarded-Encrypted: i=1; AL+hErH6FCUKQCi8VKZLbSuqAD5guLPW+DMDn05EvIZLV5qHWtyTmuTLwNJAOxDqtifsPwM93Yu/JR7/qkp664k=@vger.kernel.org
X-Gm-Message-State: APuU4Z98mlYHx+en2fSKcLXad7aBwnvkcLe085KY9ZPX0sNkA1eGhdkb
	gwfNovmgX4vRBTKk6PUfSplKXnd4mT6j7dZw2BCg0Yhu/m+n2SjdtSX8tBUYpIdNT1Q/+Aie4Bu
	D1YLqqxUaWSAs/kgnDDJldoBfANMXvtvHJaqjb7Nh4+kvRtKE8vLEQRobykIr7bZwyg4=
X-Gm-Gg: AZFdTZcnE9x/pJzYTm2UoppfYgC4St0tASKaYBbcsy9nKlYZwJfc73ok8OtC+Am8hZN
	qKv180DWnhKTFSrmp7gMSFMFarmqXTU0gH1I9j1zk0yBmCSXZmVPfHxlhip5Kns6vuyv8LumuYH
	KrdfjV5Slx6pt8tCaKKrOoVSyGxw+L55xTCV59uqTA3F+9aRgdzaPfHe1+T4N4PQ4pdyakRgCAz
	du7ZPJ0fZ8r8qXGgPqbWHCsRLLxdqZUBJLC0igw9QMXiMUwKpL2WfbAYgY5aiT8m8BXZXqVT4/l
	QqWGSEh43MTDqdW1YLC+Pp+Icp1VjnTZCiD9P/6dpPld6bJTqMQ+nzMvMdT1b1IB7C1dq5EZcoi
	m6zXTqzI5p9bZb+Na/KSymDwCFKe1sOAZQ/7cFL/CNEFodm0EBqOF/nxv9tq4rG41tB2aTGTApH
	WpCYkw+TkB5XDs1HOGR39nrN2ifappPadTs4i2Pms+SxqvID7c2pJ+2KuV6q1uK/osoD3HIVCFS
	bbjCJU=
X-Received: by 2002:a05:622a:589:b0:530:de54:ff67 with SMTP id d75a77b69052e-55e990de20cmr70587861cf.50.1797027168108;
        Fri, 11 Dec 2026 14:12:48 -0800 (PST)
X-Received: by 2002:a05:622a:589:b0:530:de54:ff67 with SMTP id d75a77b69052e-55e990de20cmr70587591cf.50.1797027167701;
        Fri, 11 Dec 2026 14:12:47 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ad69fesm53184755e9.2.2026.12.11.14.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:12:46 -0800 (PST)
Date: Fri, 11 Dec 2026 23:12:45 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] ASoC: codecs: lpass-va-macro: manage clocks in
 runtime PM
Message-ID: <axx1XWtgAsYoC38Q@tern>
References: <20260928-xo-sd-runtimepm-v1-final-v1-0-e3ebade3aeb7@oss.qualcomm.com>
 <20260928-xo-sd-runtimepm-v1-final-v1-3-e3ebade3aeb7@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20260928-xo-sd-runtimepm-v1-final-v1-3-e3ebade3aeb7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX0sw3V5odLEZG
 q/pkzVeuhRpQmkcRXi0PaxLqTXx+UCoEqeWiollylbH5MPsvwdPzADbHBZI5SuS2RRqbgF5R7sE
 Ir2voTaUn/5bwhyVmfv/qvcAQVPnuLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX8a/Lj2ivubMa
 XAUEKJXuWvBxMNepMSPctUrotAJKjhHQOnNE3vWJ0HXBQ76PMeIeBW8qu/8Faltt7EO104BWzuj
 VY5j8Gxxaohk/NAos8J+usGjz9AgV2rkIubcsK2VTyaeUQTEh1GnsR1sinqSrVGzZBIN4zy7dCW
 wiAdX03c9MCs5UA+4XtglbVLINNCKeomVcLG3yZmIe5Ovk8RFvldOXPPtDP5eTgvItnp+SK9edH
 t2HqgkKM1qEkhndlQRwo+AhONKZpLEbnRxKNlsZXJIyTai9xK4dri5xVnDqnYA3e46tz8opK6LO
 n0c39Rx9x3V8noh1ymRJC9BlwXWCX9mH1LlPmfmcdUlgo+Nta4PhcwOtYm0HpBOezCD4gdzbmpS
 nw+rfP/9zd3K26kf/ZitlwcgROB2hIv33ouHueqeSUxOMvIstZDsqvRuFLqzOBe1NJkKnpKle2V
 Kx1GM5t8rsItHK1EmsA==
X-Authority-Analysis: v=2.4 cv=BeFNQbt2 c=1 sm=1 tr=0 ts=6b1c7561 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mGo0GQXuc9ojm4a-PlEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: vB4M18Fm2VAAmbmSbFQXu86JYhrYYfJl
X-Proofpoint-GUID: vB4M18Fm2VAAmbmSbFQXu86JYhrYYfJl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110088

Hi Ajay,

On Mon, Sep 28, 2026 at 04:02:21PM +0530, Ajay Kumar Nandam wrote:
> Replace PM clock framework usage with explicit clock prepare/enable and
> disable/unprepare operations from runtime PM callbacks. This keeps the VA
> macro clock prepare state tied to the runtime PM active state, so idle
> suspend can release parent clock votes.

On the Glymur CRD, this patch also fixes a full SoC reset: on v7.4-rc4
and v7.4-rc6, ADSP crash recovery with the LPASS audio stack loaded
resets the board (PSHOLD) while audio is being torn down, even with no
fastrpc client attached. Blocking the LPASS audio modules avoids it.

I bisected the qcom-next audio branch, where this series is carried, to
this patch as the first good commit. Then on mainline, each boot doing
ADSP crash recoveries (remoteproc debugfs "crash"):

  fastrpc daemons stopped, 3 recoveries per boot:
    v7.4-rc4:                0/3 boots without a reset
    v7.4-rc4 + this patch:   3/3

  fastrpc daemons running, 10 recoveries per boot:
    v7.4-rc6:                0/3
    v7.4-rc6 + this patch:   3/5 (the remaining resets are a fastrpc
                             issue, fixed separately)

It applies cleanly to v7.4-rc4 on its own, without the rest of the
series.

As it's queued in Mark's for-7.5 branch (7b982a5e39b1), v7.4 will
ship with the reset. Would you consider asking for it to be handled
as a fix, or requesting a backport to 7.4.y once it reaches mainline?
You'd know better than me whether it's safe without the rest of the
series; in my testing it was.

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD

Thanks,
- Loïc
