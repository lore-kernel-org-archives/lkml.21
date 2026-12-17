Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515219;
	b=tzqmS+oVWNBEaAAZarOXv6Ksn2tdiXJ1j/Zfc2aKbza8+zMIUWRPdfTcYWJEfp+Rq63S
	 9j3sqeSN6aM/d4ZP5+HzzSRg6Ibtx90odEbRRiN7mwa7UcRNIDl8byJASws/73BgegipB
	 AKq48mTUmVTgtnmuVhRYZpfv70v+S8cGGJAl9/Y7o43xLHJ6ws3l1SdZ1MdaEcVvnMfNG
	 JYlS3/bu/AsHxlfIG6D8x9BxAKRKjCW9jX0a6HeMjntfUOFxVF/SLSfwHd7nAFYW4qtdK
	 AuV7jtB6vftW/ge834pldJ0dTboLdw/TQk7nGYVnK3KaCmrRpD8/gy/UmA1cs4icFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
	b=rIeWHWLhx2n6NLIY115/HV8U2QVD4WL4A6BYbBmQgQBnBLSWxR2zzlb9ZIK54ytK8AMm
	 NfFoJBmQd1v4exHbtVJeIRyvR57DqfdWhwVFfr4m4DkUEw7ua5CtQBxNIJ8sftH1snlUW
	 XfDLb4awwqiz2whlwP/4dvea79qvXIjNmxiK14LYjwvV5DvYxLp/N15Z90qDxy41Vwu5G
	 DybT4uGDMUpAjj3zxmhJH26LTcJK0mDWVRzcZYRFifeyIDNC/QhsfaoTjZonoj4R100Mp
	 Zr05xeAHhK2dFgd3WX3eHVl35e99ULRb4LXaV4fLbzhbNh/CspIraOWirD9mnZ4Eamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CBC606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CBC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anHufddX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eldwnJkU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWLu2912992
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IR2LhO4BbSL3GcMIxE97E9F4
	Id0v3a8nvZTUheNf9cA=; b=anHufddXwe55o3SgVOCnS8/lbX6ITBcXW1IXTdlN
	7HxZBMXKQgnncc4RsQMk5ssQ6qbvHSIfzsVddygaD4uOFYprNTL4DiebLY+oyiDZ
	rFd4diUKPR7C4p7zVS/SPvPZYE7T7jhd84/yWbJbGsO3GaAy4Q4qZrCQjWAnqW9f
	8bjcKgyhEfFnb/Oth7Y5CDNySlEnS7erQOQul3zXr79GBshKJn+n8Wntda86zlwy
	NxpkB3F3wsBsRrY6qQ2H/csj3nqN30htynOzsJqdx7O8BTf+uIVo5bjBJRa2qJfS
	QJ1dqhfx+HJu+6KKx1AIERcMyxBoajAfrkVuHO2z/+SluQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmgpr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:58 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0493d1a16so240294e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515217; x=1798120017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=eldwnJkUEi/ABy+acPvyWt7aGzcdyiDHHGwUD7sNX54E1gZfhlFGCE8U9B8Tq9I38K
         xSrjJXLd7PCTq7OD7P2wmwHSDJzrnVSvMcFB3boDjxNICx2mnSC9rP0pC+mLmvn39yj8
         kYk/awEulWhJJw7t7PuZ75puWp/NVh4ASwPQvdoAHUiXIMxD364PkgQsSXNjjHmRONXH
         floddYZMv6hNIJDaDA9nFp8O2bk8L6Ogo7pQ4u19gGOGMgrcd16iHtZhrYg4SMzHZsjZ
         aXCW2lCe97mXxF+DKbmRedVaz4CHpeaOAwbGAXcVFbULrbkMknRF6rochc2jrHAVjcGR
         4R6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515217; x=1798120017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IR2LhO4BbSL3GcMIxE97E9F4Id0v3a8nvZTUheNf9cA=;
        b=O7QxQ3QZCatc45MQQR/2OBlIygwgPUPYwzcdPWSsOFD2BnAoc37CPfEW3BzvXzXKh0
         QhB8AuQ+ReR4/ctEow6XJtg5It6g8uVCjRE3Iq3tYajqoK5NLRiLN2ETr2EzzFcOrN+8
         N5koQzZUvoyuJ4fdUItkA8dIeS01CGyiCqx3IiddQwSfmnu3fyeUclTG1GRuc/Y70cXc
         ADzAOGfz+igsJPDeH/uBAw/SedguecVgsSvVMGdJHTglQiwtJSCOg9nAIgtPnZcqfBti
         mL7kzh7SUm5YXGVyfYV3cNGUXyh3Y+AbUNpLzhF5bXP7eKZYW2thWt0SEtfTZRjho292
         CHDw==
X-Forwarded-Encrypted: i=1; AL+hErGSnVHbanX+niyOtF17TSJvSyXzApwAgP29KuG0eKWzl/RptteD9bzWr2eCrcPtNyoULMuB1+F/IJQ45ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOnySjSzAFK3SR8w05G5FYHSl/L4OlAibY/N5uI5YqYIBlENa8
	ckev4IrnMqLDpoQU7bgGZXaKgm1LQnyTQKrIURG48IBvoB2IkRkWYnUBLWsAeVOBVgK7t0Yqxwi
	pL+WmfoF22T1mU1MJcoHXO/qgMegAgAVQoKJ5s66wfBv5LoAnwFDOqlMk5FLxMRdf9Aw=
X-Gm-Gg: AZFdTZfrx/1qxMNQndhDvlbp3U2E5FJXHw2T0FOG3XiIGovHiw1FaBD+RwVvKzLAro1
	NTMcJg2ciSev026/hiql7MICz59eXT9MwzxgS9rcc9o34bWJxq/f9lrE8ljwK6v28tVy9p1Sxdj
	8hL+4qDJT2EDnt2HuJX3YlwUI45Dwg5+EFOI8JjsjpwO7PAZ3YSgjmJbFOLzR87RxNboqM1J0Jt
	UY2dTCe7D32cjprAMA5xarJzUnt0sHdOCDryEH1sZgwWOrgo+ofgOjFVcSmT4xNviIetF5ZPqbQ
	4A0OMYM3FcJgfYsYa41o11pnlG05xCOXbCETtskHnNww1+gG6QwxmyZ852PUDCVlzbrZI1pBGfm
	3bbjC+o/DvLqtKUgRqOwg9f+x4NPvXBOkZrJlBdUvKPaIuDHO547CNVgTKyKqwf0htisfSZZSZ7
	WS
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508593e0c.14.1797515217215;
        Thu, 17 Dec 2026 05:46:57 -0800 (PST)
X-Received: by 2002:a05:6122:885:b0:5f1:a8e8:8d37 with SMTP id 71dfb90a1353d-5f1bfb6b13fmr508529e0c.14.1797515216588;
        Thu, 17 Dec 2026 05:46:56 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm13067555f8f.22.2026.12.17.05.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
Message-ID: <kw67up76m4ue2co3254wotfo5vwfq7qsod77zojhfdlnebukv3@klpqmjbpfprj>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-GUID: F4Ibn-q2c_4Ne-dSm2nTwjc3kYw6GWFa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX4IgAap6eF+1d
 ij+dbzSbbp+HasMPzD28xM08TTBNefr9PQsCLy2g9mtNotwbEsHvK8eYKF1A3xoGQDDUa/WA+pK
 LrJiIuPJeOat47bU6AeubxH/QPtsQnE=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23e7d2 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=d0-ro9qWe17rWg8CTgsA:9 a=CjuIK1q_8ugA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1mhQQHLBmyuA
 1mRW7VvObKsgqpVamo5hvFciOaWA158EFCu7N5bwijHiXT+3lDXUMOEFhZqP6fniMdEU2Qi5Sdy
 LHYTNgUO7Q3tN81AHf3crA+GgmnnCPcKURYFP3hGiJcnJf0ISQm12gs6qfFE7AHaf9sdeSSn+1a
 hGjYI9/Y9nsuUzQQTBniWB3n4CFKRyPVoYcYacrSRpu9As7iVnOTsV624lJ/ru1GmCjKSso2FeF
 45rr0uqwrNFiq7IDlus3WADoDQwl/mZzDmCM+5hmHtMWEIEci/f1bGnaJBhW6ZfNTnhuKsR7FZV
 ZE0YcYr8At0deekBpXy12XLyJ2jaWdkPKfGagUCQgrRBhVh+WkW3N7iexEIfZx5DIGxK8HOwsIw
 sOIvGL8nSeZeCXp88H1h6uUHdFIm9rnw2AwKVNQudVIRgDdVYyN2HrX7215t4Jm2xBry6wz7/9u
 3I2R05BEHh7yDWqL4tg==
X-Proofpoint-ORIG-GUID: F4Ibn-q2c_4Ne-dSm2nTwjc3kYw6GWFa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:10, Taniya Das wrote:
> The graphics GX power domain controller on the Qualcomm Seca SoC is
> register compatible with the Kaanapali GX power domain controller and
> exposes only the GX GDSC, with no SoC-specific differences. Add the
> Seca compatible to the match table so the shared driver binds to it.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
