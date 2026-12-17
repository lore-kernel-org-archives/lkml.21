Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514930;
	b=abBM+QeMQ+PICuPcKbbLA+PJmyZDR0TM3mLvhBtAnaJGNs9dxOgIH6il6080vozUFk4s
	 fDTMXBllU1Bq+6wbx5Q/Y/FMMXPct0WFUGX0MUW/7PYQaVLcmFbmk9waK8+AWmjfwzaIm
	 uCwVqocgQ2B/+UFgYtZBi4Gk6697d9MMWan3XnrxSANulxJt/3nd33irXfrfufIBaXh99
	 SXRMKp6m+Q9Lf8UAk2tPggov9boqVv7xrBHoro3SoFLfRUJ2ZnQDedBbNPsmq8d6pcnEm
	 /pyYIiaf2TTGDMDH9SJXhLozODpbLT+yqa0HnkHMNBd/JK5QJ+fZu+X2udmSwzsqluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
	b=aVhGof2f7/KcqHmrT1r2eBIHP5YBxGxbsFIREZ+NgQDq+RXM4lKY/yDhelC5nY7oE1Gj
	 L8mZ0CVuLoToMOr0vJBcTdXWXNfgPkGt8k4T3Lk+FRrt4k+mptAF6XqbVrhKPT4tnO0b7
	 tattvnTzfgVRl6upS4imCv9r9CwFgYvJTRmWkSPlKp/Jzk+OfSnbkWJAZIYA3Vvj5HJyg
	 ejkgHT77287I6+B6NlAJHNLu0AK1X7q0IMkGWZ1QHf6KaSvx2WSd77qU4SDcbLaHtq3NE
	 +YBAfR3GbBt+R29ivCa75n9rWyF7gdqzDVxdvNtUdijMIeFxviHQzo1r+nK+kyPgySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67032606A697
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67032606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4VHVNzG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bJnPxXXn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQR2j2912905
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NhQNc+3Z28CYIPPx7BB+k6LP
	fAVFKp6099a9kL6kWp0=; b=G4VHVNzGBnqs1dV1pqG9pCALHi5Cyvj8tuw7qJTW
	hSZkkXyoGYqpYTGayJuOwV8R7nqoM8KNjEb829B5pyLg13NXw9M2alR6VIGH2PTH
	1ZbI9D568q6Vu4HoyD0H3pRsrZQnbpTlT1zcH+yugjhPoyCyklC0gb3/1hDFXJWc
	clEwpE5zlRx3ANrhTaC1p08SeLut78tMfEodq06IIOAkvBdaeepdpCgPLCpOI+m0
	Qq15V4P8SpOqECI6BxqtCiQ0I/WLi6ycghPMBW6MI17/OvqOOwP0l1t5nbFEZWTk
	h+ffcjeQFhSmuLRV7sVVJuKT1jYrYWhqYsfrrGpkZw70dQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmg3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:42:07 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db3623d63cso38738137.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514927; x=1798119727; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=bJnPxXXnlzfwFcQWdtKu5dTlaOaWzS/SDqQ7gWn2kRTTXZ6glWjH4dIjQnRYirRRe8
         /AfkChKwmkXmQPJgbosdX7vJvHJjUu55Vc+Ox8arARK79bCBDKDWgbeNQihST/hxE0td
         gXxGdz5PFlAVVZPFa2p0sWgMsdaC54GlZqydbbE8XwEAK9wKtDziK0TvyP35Fc/iF9Xu
         313M4eV1C0VRVNr0aGUIi24ehR+HklL3CWhM7eMJRQ6kEdKWdgCwTbBgZwTUvGUqEfnY
         xIE34dIsSPzxkV8C1jaEM2CpTpGFVchTj6h95J2RP+i0ZU61Q6Nl/8nEI0tb795IhFhT
         /Rag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514927; x=1798119727;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhQNc+3Z28CYIPPx7BB+k6LPfAVFKp6099a9kL6kWp0=;
        b=fqWxNsY0KVZUSkYukshZ3qB0VnXi+KuZa3O1LzP7uCvyz7i8J/Z57dlIb6e8IDmQ5c
         DilrtxGQqMfknLBw1RcR3evVCuzcn9xFy6/8adqWX9gok49rO+LQXhQNfltluc/C1mgf
         mvzu35Fs1coe3tDs7graUxK18KxEYQw7TOWAPvCUkwMVUOYzYE9UGa8WF+HhAwuweWVS
         7mZsmr24TIYte858y2TGz9wfvi/lhUTMGjfY4FzvmvTaWu+d/nHIY6gWmQ2cNyJKUWOs
         iyPjB+358Nc+LeV++hCOOmh9be9KBv4Jds05d2kaoJq1MQV6SQcyRydIgnmwzK2+niNJ
         KqKw==
X-Forwarded-Encrypted: i=1; AL+hErHeJbmICCIfoeddpj+9V/xMI4Q0jP/TvC+mIFb8jO6juLTKnbmGwb1mxBVzB0ATRkhclVHlo9k8K8h1JXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBSNCwwuOVxjmzKNFgiA3f8jRv1DkmkKieeOam/YwV3wBYLy7f
	KZAvm2xtF4D/ppr7Nlm24uIF9l4TM/2YrQxMV8HXPjip5stKd+0+0HvT6EthknnidSlz8VDpkNY
	6FWtZEPNsItZXvL5oqaU84/VLJjDrdHhK2GTF9MNF0JOozwQGzSS2ld+k5MGu8Pk0Sb0=
X-Gm-Gg: AZFdTZdXSMzrDdpKsUt8Ez7SpNCT3DqcFB1KjHvbkHPnCb4bHcqIWOTkVx6nEejqRSM
	wQkjTE8yXOTuzUzCB7kVHiFwt7LoI4JjajAVAOf9PMyoWXbHcQp2jcCjE6MTW90FMd7jnwkkath
	46CFm1Bcx7R4wRH2VfoEsguhtk28yJ3sgKkTbXN9/TxW9Fk8cZkysjfr+G8VZcSWHROTBlU4Wz8
	LMniZGmyI+RVR248do0NRSYYVS7rLTpeB0tHIAwHLcxCO2X94xFjuC3hTA7Xh6Gc+4hLlen6UwN
	h6pfWxX9nlgHUph5KMZ9ByAohUhO8/slF9FUzXo9DhLjoKpf8Ib0VRc7OdgJMu5t02KaOW4S+qs
	/wND7YakzBRZBTNiajFyIgsKHA1xQ5tXPLR0i9MRFTXjKDXH7Fzz8+OgP7J15ZKNqhcfaQFsf43
	ku
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477208137.30.1797514926626;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
X-Received: by 2002:a05:6102:6a90:b0:7b4:bdf5:9307 with SMTP id ada2fe7eead31-7dd6c36663emr477202137.30.1797514926062;
        Thu, 17 Dec 2026 05:42:06 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm12179025f8f.43.2026.12.17.05.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:03 +0200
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
Subject: Re: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
Message-ID: <yij44bw2rmgwgx6zwl4kynlxpuutjvjaomcwtx3ufyb4ihtuyb@jp5jnrvx7gop>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-GUID: 4QKboEdSGerhotrFrUwnLy98LFqdoAAc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX1QsshvuBWT9a
 4mdyGf6moIcmGgE4j9bXIGKQFqxebKYtLekf30X7xb5dMAB/Ad2QRf2CvgjI1ORDr2VMACxZKoT
 GLhO5pWmALFgJaB0Kabm5oCp2awRkbk=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23e6af cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=WQaxdvr6B3WHgvLNe8kA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX4FaISnvm/o3O
 ASvUYlwYgxqkoCDzozsxcZJPFxmQfpDpk6vNOM4OgT75Vat7ZtQI0/1n5mDs+EqvmbM4eXbxix+
 4blgKX5+yQNaWkrGkK6YzfFietFhzFh+8C11f6ymQIyNJLY1kTv8kw1N3DyI6aPotpYv2Emw7Ec
 wlj7mhwh8ebnzA29gNz9FsHxhcJ8YPV6xhRYFFtyDZMmvHlCOr9BZdasBUK8HFHkjA8vZBSblaV
 ctTL2UlFeb8o7wsockOUCvYZepiftSy4PtBCCvvlTwaYNLghxQvZ+Z9LYqUzeADD308jYx+Co/e
 PdVrDD4NIfftdkDdY4gQxuyV11IBmJZLYHCM4NRycq35GyLHCU0+SZ+Gpt7stEMzMr99lOzb30G
 q1OMFsmQJKuKU/aGDeGts9p+7656jqVE86tZDqylAf61SAeU5Ou/dFielSU19CYFEaehhLEoNrE
 CvXsquEWBI9koBbX9Ug==
X-Proofpoint-ORIG-GUID: 4QKboEdSGerhotrFrUwnLy98LFqdoAAc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:04, Taniya Das wrote:
> The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
> SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
> register layout, clocks, resets and power domain.
> 
> Rather than add a standalone driver that duplicates all of the identical
> clock structures, extend the Nord DPRX driver to also drive the
> "qcom,seca-dprxcc0" compatible by adding it to the match table.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
