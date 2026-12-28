Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479645;
	b=gx7aLJK9MJT+8tRUV74NRokJlagvKwWKvQjAmA2EaK67wMnojV9ttw67Kn3R8rMkK3Ee
	 pIkPY//uaSK0rlYzt0h51fdyNqd5r83xHHLhsxtKlmlKKuXLxIEumyB3mX8oojE3ApbRF
	 2K4FjSUUXWU2fC3aLTVrjSxT1PeBMOS1MbFkkcDd81sP81n0zxeHx3aL+fU/kMQsB1RBH
	 HRvuafnc2TcOzsK5UIVDspsbpZZNUK8dowaOLL41vIhrlPIyeMQGyjLmCZQ3+sLIJtD8Q
	 yI+Hqiu4DE2gz0bgDyTvcUcSabGmjYFCFoWLFTdYr0NijjLrJuPa+eRe8AxQSIWmb3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
	b=4agExN8txOXVigcc5RDsz3RUCKd/Y8nIr7P5sQ+VmdenfryVbEF7YNt4pG7ovTpItmev
	 8V108gcb/qQeVD/8KMinZYnbYMwj446x+0jt7I3xA7hsjCmj6JwNDwwMKRM9toefxgVLn
	 vl/0ex9Sz9vTF6AUMqX9j8KnijfTl2pFivf1Zhe4DuKVlKfwEXPtiHx4GhFkPHB/teQgt
	 u8wMnbAx4BMGynLWWLEm6tx1LYz0QXJ+hTtVGsuGQXbZvp9r4S9OEa2vkMd4R6hOZ6KWG
	 aSE54n8dtrgiTxN0nZU+EwE9J2h1WucBCsoHemn7nWQ1Iq89SfbqzYEqsewB0YRDuqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZiGSpD3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dejO5cGb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81B5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZiGSpD3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dejO5cGb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkSnE2580025
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:40:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=geFbj6+/tMqfOuyOpabecQaE
	+UaFkNEZvi3F/fVbdKI=; b=KZiGSpD39Q+sSFjz6SKTSIPSmGV28qNDkgNALF2W
	/SPM7NLGCEBStKrnoDCRvTSoHCiWtW04jvf613yJDQkv8XfXooSMcPFE2E1b4jpe
	hy57PSga5ovsBY7ZjTb4rS3VdOJ453fbfRnpOn1YfxKMQdbiH9XQTT/ecGN9jPEm
	t4veFSQ9zwthashyvpqNxUE9/WV+Xy1eppbqXcgqQg7jNsjckvi3h5keh2hNDtwA
	d/IdQd6FbieJzmjfWpTRk+yZjbcx1z4sR7MNa3t2dbAq8aaIqF+iason51ahs7Gz
	ztWHURyP/xWRr3UHkA54nCEgUL7uSQsWg0i45bZ9FI+iiQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9wwsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:40:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531089004bso1093116085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798479642; x=1799084442; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
        b=dejO5cGbpVgUTyeYPTGEohS/G9ao9tOT1enn/VBzHQ9XLgr3o/ls4cdXYdjIH+tYbm
         xrutpD6HMqxQtbrz4WEJZH5hwoMQe9wPSdxyo9ZZ3jd5+MXnbJHMkDRNEzUtNeAzPAJH
         rccYX+kUV90VxPU77r1KQRGMH+opqT044V25i/4cVaKyyBWe0oic6/AkHq9mG29oJ5fh
         8l9Zo7HLXkgfxyK3AHLxddLOhXzaKbOWpPE5jYoFJyVTa87k1pRbJCNw7rDqMax+y3dg
         98O5vqpf6V8nXbv0wd4/r5R6smaIAUi3XU8eIS6zXbl4JLZuFj0AgT10uvJzXtt9X2Uv
         TaZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479643; x=1799084443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=geFbj6+/tMqfOuyOpabecQaE+UaFkNEZvi3F/fVbdKI=;
        b=o/nhZ11LNThC24T4Zz0j22c4GXt8F3YQcY5US+3XwH/03cvvElb6q02XVkqWXCHva6
         6lyg/SVDNpHFAe2bJ7vT6v1SHnd+Pw9BYQ+LFC3f90KD9Vk3fnEaSGmn98q+tO3kPPCi
         kXAt8jT8I4TkBR/ZJOWk9ssH8gdKN82N4Th2u6+kcP2onxP6zyNvMIsaFxRKucSNOgxa
         QFOYocqmZN0sGmp5PXZUJj19QyNPJbzyjgH096uPpb9V5kO+iaChqx1WQhykTREG5Tt5
         99satKj2XqObej3HTy95Cs7X8dvNeLskwfEne45KNzcoyCD0SO2BRK+d/xGQ1LsgyBss
         /pUQ==
X-Forwarded-Encrypted: i=1; AL+hErH15h9Z9x4IXPnliSWWMplyvOHxXqF9iBDrQpGC3v5k2uuBw4E5WIwTVfm+yCuDaxCx0eJnUQt9sJQ0wMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaK8DHcgoaci1OORs6lqZ7X+FcucsTNI2IW+gF24sWVOw5i87c
	Q2M5FFDExFUvLcpu1F9h3xV+rpSGHt4g/DAYcb3FkdRWktYhOPUUKtwoIiTa0U8wsBGGsKgIDSw
	hxKNn31VvC8KT391wVyr57f+w5EEPf+/GbnlKGJXYVwx3P9D5nXgEF6XWr394n7tonf0=
X-Gm-Gg: AZFdTZdKGE79bgZBd9/PeHVv6qdzl3W88GDKq9AsKGzoxxRvQs+cYWEAwRYVnFwDJwP
	HUNKZbemP//3Affj6uHrVaAtxWpHp3iY3LdCOJRO0pRCXSgOI26LpLBWuFGxRDiyb1DOYLQruLL
	MUf/v5OvIkU1mN/ZAmGmtJJVmrhh9E+GJQH4rrXI7ahRAiTaRhjYIVUm0giWzQ73zAlC0HoXCpq
	CjNtsLDQL0W1y7wkWsiyna0LHWZXWaYDaL+kSR2cUpucQ00IcQZ8RzWLmIwPQvYb7GsquC0+KQh
	uFocb24mM5asXft8RehVceKFVoZ4pIob1YzduriTxlj1kZcmM15FlwrVYP7JpfStrd/1O54BAkG
	Bbtu76jJ8UJ1/78rU/+CALngdE/ozgEbRMZ6YB4rxBGn5xWsR61hij5XPsT9sW4jTSQlJhkN1ZX
	KBIg7+03MJyUSNNRK5MlZAZVLPVlwhtK77jt/QThKcTSDApTAmZB4Cteh/ztMZUCn4oL3ozZnR
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3707669585a.9.1798479642559;
        Mon, 28 Dec 2026 09:40:42 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3707666685a.9.1798479642083;
        Mon, 28 Dec 2026 09:40:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c748e1f8adsm313598e87.37.2026.12.28.09.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:40:40 -0800 (PST)
Date: Mon, 28 Dec 2026 19:40:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        sarthak.garg@oss.qualcomm.com, pradeep.pragallapati@oss.qualcomm.com,
        nitin.rawat@oss.qualcomm.com, shiraz.hashim@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH V6 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support
 for eMMC via overlay
Message-ID: <ttdqaxazoxyiih5xuoi5lfqve27y3lhs7xu3uonusokijj6ry2@jxo533t7n2uc>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-4-monish.chunara@oss.qualcomm.com>
 <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
 <ee680ae7-ea65-441e-8a10-051ef312dbdb@oss.qualcomm.com>
 <a666b830-dd34-49f7-93ab-febbdb0143bb@kernel.org>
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
In-Reply-To: <a666b830-dd34-49f7-93ab-febbdb0143bb@kernel.org>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b329f1b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=JVChw4tTALy3NKj5S0MA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 74mnhW60IKCiQlt2O7Ip93KL7eYxxCjC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX6j/trc7tGO7p
 DL5jGdVrUuWmV2LDhv/UBiXdmUPcmq9+KdCVkucTsiYcXqyrdxvHECMN6qykUVF6iVVofJFoVOZ
 YetVNT/+B/luWJxjmwaKxhfhGLwFV3K5GAzaWTBwRJ3uzpp5Z0uRcF5LTxTn/ZSiffARgqZ8THQ
 v1NbMYI6OsPMBbAQyeLGejqE968lwdciQ0oGK8vGQTYI1qP5R1g4pSNH3p5uknI2yR38cauU6QQ
 I25ltw2fWU8izMlADwVTMMGpRbHEQQ8X82XrCmU5N3MO4yo0gYOE99sPEitvJbGREaApmm1XXLu
 SBW8miV7gNswfL8eSzYxwsmMmcNcFFk0l87P+Qw2887I0FCFZePWmxRPsLSgOr99/me4RVwpyy6
 x4jqQnVPCsGn8qDpp5dgRq+Bnft/oDrQd1R7oSCMQA94e2od7k9sXVWx9jthj/xL891DTpxLSaf
 kA4sHBxc2gzTOtbq6zA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX8qsAY5OYTTK/
 ZAdPrjiGVuawdPxxYTX6gK5LsUpLSbjk7R2B2SZea2++9o7FInspcnYO/5XvhGtau3dpJwMiEvC
 xmcaVwh03OsmtvFV402A09XNqtlVS6k=
X-Proofpoint-GUID: 74mnhW60IKCiQlt2O7Ip93KL7eYxxCjC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280069

On Mon, Dec 28, 2026 at 11:14:49AM +0100, Krzysztof Kozlowski wrote:
> On 14/12/2026 11:00, Monish Chunara wrote:
> > 
> > 
> > On 05-12-2026 19:20, Krzysztof Kozlowski wrote:
> >> On 05/11/2026 11:19, Monish Chunara wrote:
> >>> Enable the SDHCI controller for eMMC functionality on the Monaco EVK
> >>> using a device tree overlay.
> >>
> >> But why? Why would eMMC be an overlay? Memory is soldered, attached to
> >> the board, not pluggable.
> >>
> >> This looks like pushing downstream overlay approach to upstream.
> > 
> > Agree, memory is not pluggable, but selectable on this particular EVK.
> > The board design allows enabling the sdio lines to be routed to either 
> > of them based on the DIP switch position. 
> > 
> > Hence, the selection is required at run time to enable corresponding 
> > media. Since the host controller (and hence its address space) are shared,
> > eMMC specific properties are added via a separate overlay.
> 
> OK, if this is hardware dip-switch, then overlay seems fine.

Wich points out: Monish, why is it not written in the commit message?
PLease update commit messages to start from the problem description.

-- 
With best wishes
Dmitry
