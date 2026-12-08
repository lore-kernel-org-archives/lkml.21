Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735511;
	b=SXC2zefuajThWpJStBxhRXgMkUGug91YkKqL7paBWCqIVD6AvI9+30RzsU4W2rKEFiWr
	 T/DdlunI0bU3qsIQ5/hH8g19eyA/fMAk+R5Msd+QStr+zoCppYJGikcQK6MVSq4ScSAAO
	 7Fu/1iuRVOyGSxgO6x3KXnBqt9jlGD1KT0DT2ilqY7ROCUmmrKjUNGpedFdV9qIuhIbGF
	 Ft+6VT2YQUZarTm6sO8wa5zbyXie0nEnpCcdYsXaoUkcmURi7ein+Egkr5Q8OiAGWlTNO
	 yIiWy00uhbzFNwz5UqK4vUPIIpfQtio2PD6zGF3sEjZEt3wN/CEF7FWlfDTYl4MfdBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
	b=R5B4TO+fJRfVgJuBxvTy9C000+y5LGZNRvH+mWW1lyPnV1GFm0KbJZjUhd29I6WvsfuN
	 PRBWYeLevLwHFs4OIYBuO0GqJwoSja+8LRK1Eq7CFmkTAk/D4cnl0fQ+M7BE4N9rhLfRq
	 qYj3KLUkWE2pJE05/FSy/O6E9e998DlWU8Xps7SIejymlN27BNsIAe5G1INif6u9jru9S
	 sz5h1unC20+8akOs7jsb5p6sdBopYotnV7j+Uogey2xvniE5NQFnMuKTSOWw12u+2BnLh
	 ijuQLjFBnyDbyPeGNCx8gVESY6Q3AFJG2TLb5KLrpf8unrKeh6gfPS/owXk1hs9yIIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S9I3oq/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SNkw0fu/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA12E606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA12E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9I3oq/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNkw0fu/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBomR229085
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:11:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dj91Otf3GcpqoaZMxcF3oBnH
	nS4+XJB6bawAjN1lA0Y=; b=S9I3oq/Xyutptvg6TaRZ3Zox8JrZ+R/L/Z1RSHmE
	2wWhzvtk3hYrWtFcGWffP1fA/aSZVoAyCHwNKuoP+/ckH/admud4DYZC9Zh5SJ+r
	6q5EptoCVC0XbGPxvTSeD/goXQ/7jEupb7HvQ+na17r605GrGtO1G49nqeBgDzwz
	ZOxaYBmZYH11S8W0Hhi+t4wY4tpPO6xeaMvEhRsfMroxfnd9jsr5JvS3N3XrR6Ua
	QaxGTTYGI+OqoeS/AFc5axWUHdSak/srnOe7c0BYvBCSE2cW5yE9ZIMDLBOhlvhz
	jt82SRn/bkO6PISEBfLL/6SJj6VwMVHtQzIAucygFUOKUg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bqhm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:11:47 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dafa1ce6so112261996d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735483; x=1797340283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
        b=SNkw0fu/i0cGvdx3siPPHRsWTs4OdXsxm9CbznJgECzH9kyNDPNB9p0NPYvbL7fze9
         hfw91xnNe0TmDJbSBIf5aKVfUAC7iI0hFivIBHQxfT0mK6GKKMIBk9uRQTSLjekBZPvH
         J5H9MHaYjpijqKszdPn1Eg1lxd+GzdnzGk8IOjA226Ws84ZrLQhjBblStzNOEVivAHoc
         Vxx/UXvwAl6MH0+R3hKr/2KUGk+355PiUidRgx4M29uDGa2ui6MVvMEjULpdwijeGt/m
         5h2gaRV0rC+LeetQw+J25txvoK2tReuJwTBnVFJfYn6qMm1tlDLWzF8EcTG9/wbOXSaS
         sTRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735483; x=1797340283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
        b=XMQk7JM83YRtAbmIyRDw54zfRGMagS63NnjP355WFHhf9oO2SoynPRua/nHLIOl+oo
         6Rg9x7rwY/Vvj/57eM4AAzh9cwORUmXIQHsEm6u+UyZzOCyPs+mhUK7CX2IjhfH5gukW
         q7rc0hZmMlybgRwCwaBRdSLLlBdQGimNy+BI/4Zr1emgFSDhn2uoTPvz4m1P9WRXTHUu
         zgQb6aUaoy3k3PBtunDZys5pTV23jv4JvkRIAwRPLaTG4sZuonozHRrB9Ecy9DBbsnPu
         eK4ualrQyVbhESol5/lfRqGq/ssLs8dYI6G2bOdoeyg8Qobx1ymievNNe1eULlq+j5Nz
         37cw==
X-Forwarded-Encrypted: i=1; AL+hErGVdKGmOQfAyhlEDDjSPzey4prIy2rucJrOwxeP575DX9WtuihZU+UMINkbr0TkSaq4BA01+7HQuUQZo28=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XJNvKqIw5jkCSmvFPWM1404svsZxJYAW4zxWEr/F2ToQDVxPi
	O0aBFvZwovJBkGMHLrmlSaYs+SAa1l6TzptcUyr4CZtk4ksULzsmP/3Lo4kiDaDdFyuP5uz22B9
	Eb0/uIt0bAJqHGY5LnHfPj13SisbUQaK/QCenWax5Q6Dx2oTHbGvv9L0XYH2agw/NDWY=
X-Gm-Gg: AZFdTZdOju5dvdCw+/Hnc0syC7SXImNGOoV30UlW/HRi7KuboznOIZeM1z8hTCKvhpx
	n2OvkYLsXgNy81ZRsNUeCixYuJ81Zx7d8uXMpI1sTX0yjSqHhyLhWKFYct4RI58cVMU/wLrzAS9
	5KodJNXHcELwH4GbduEGJQXgUNgAglKTbmfVBZ4Cm3HBwTPS9co4bgh1uD4kvifYL0sfulLjMIL
	Wn0lN//3tmAnEsoSSkJpKTAFPNpWrkAh1AVZXzrGAG6rPTDl6USKqbQZHMvi13+4gk2he7KSNim
	G/qI3Y8samV1VmgkG7U6huhoGaIjuTS+J/1W1FLWBhT9kUpumxEnGy4tsZc0FDmtl9+cl7/50Qf
	jeAMibQi/xFndSY4cPAdVSLHvxhGge/FYqZEFBMVhCHmTNLSZR9PlQYpXromYeg==
X-Received: by 2002:a05:620a:6407:b0:93e:c12c:43ff with SMTP id af79cd13be357-94a82f4abe5mr1969608985a.76.1796735482564;
        Tue, 08 Dec 2026 05:11:22 -0800 (PST)
X-Received: by 2002:a05:620a:6407:b0:93e:c12c:43ff with SMTP id af79cd13be357-94a82f4abe5mr1969601885a.76.1796735481666;
        Tue, 08 Dec 2026 05:11:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f6cb4asm29242085e9.4.2026.12.08.05.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:20 -0800 (PST)
Date: Tue, 8 Dec 2026 15:11:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v5 01/11] soc: qcom: socinfo: Define the SM8845 SoC ID
Message-ID: <ogflcgcvl4up6yq4zy5rpdm67tpapb2qugce6bzmoisobythyh@bcwbjywg2ozi>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-1-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-1-144801dfad7f@yahoo.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX9CXWly70D/yM
 EhHIbnQ2u9KJIdE1pUHeDnwku95Kz/Xui9afqQRvnXhb0Rk73FTCc7/g7S/oNEwFCq76OAi27Oh
 zB+rAaI1V//2FiQBp4qFVOewdtfuHiXleyhXEDZ6SNkOOehfLiRXj7lyPxFesOB73iMJ8/AyISq
 tR/hl3lufoxNrnLTfyVSXtZeq0k1GaWQlVtFBX7Ng+asoyD7esg2rjcaRoNIlD8G1PxPBsA1Wnr
 PPF6XVNez/OsBZqoAqRoPXyKW8a12tlBV+HZMtmezN0C1j+FfIgNohyJYe87mBVdsMuyenAH7zW
 ErqviZ8WR4qUQRKdB/WxRalkuRTWVK2zX/mvNyxcIJ9iiwvJm5eStxqur4LRq6utY7C869CKa5+
 Fkpw/SXn1eBjR2GJX3uRD/oFu7nnDO1TyZeKvB4jQAU+gc2kWdXVLm+4Lab7xeaiVlLifVlw02k
 tAPxHt6OxJopBXl16JA==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180214 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=mnGMehLTTnrgF2KkVicA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: e5cZXFIEPbH9ySL2dBxaJQAfMW6pUl0E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX1oKhc89VZU3/
 SoCmXmeFJVI55ekTDt4ZncR1VXBVSppvcngWPQRw73dpq6c8ANl8oxHHeSkxlQMNmf5GaFExjew
 Rv5W0MTnIlO8gC8OcSF/IncoFTYDjAI=
X-Proofpoint-GUID: e5cZXFIEPbH9ySL2dBxaJQAfMW6pUl0E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:21, Venkat Yadlapati wrote:
> Add the ID of the Qualcomm SM8845 (Molokai), a variant of the SM8850
> (Kaanapali), as the Motorola Signature reports it in SMEM. socinfo uses
> it to report the SoC by name.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
