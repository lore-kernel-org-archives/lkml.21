Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359828;
	b=CkSZBUZwd3ZyWI+tTd1j4WM0Bs1iApvsN2c5LckX6Bux5v0r9Do1u6r9xxD+H+kVqcvk
	 2CoTRUXNx+riejsmQYbBV3eXAfpw+XytbD4SGF5y5Yf9MoT5HHcMbtaXl+37yP6mabl81
	 82YDPqP3j9gGexNxMk2lYBNpwSxoXX+rKxRBtXWFnyMven+UPx5C26j1efeA8/0K6bEGD
	 UDDtQKEkTCPtMMsJ10FcTTqbUeWS87mq+hjnxP1Wc0FVJuT9kBNq0adD5k8ctVfo/eUbC
	 4RRm5TonjISiEkoCPLk18Inx6J6gXyAYKpkovwk1zW1gpV/19284nVGGaobhFFHmSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
	b=EyyxmSiupZ/Z6I1R1CSwIxqIKYMt6j7ZgCtu5YqacsvX/SUozkGbPv6b3QK4HzgSrXHs
	 3U2Pi1OzEEGp3SeimX0loA/scuximIFy1F1J318RVvPwwi4qK82AdsmBzWbIwg4gdFuJN
	 sIDrr+Sll8LXqvLrTFW42wUVR/N49p7xvFsGCzwBIqkDPG7hSrsuSrh1jNAHwC9MkSQVt
	 FYGxKiL1ZoR+wlhzl+uI3v59zy8f0eHmbc/lH9Bxcb3unthw5/x7IeA1WkyLynhd+QsPU
	 Vy8w1agz/+/79dci894mmFI0U8PebqtRfWmKuq2Di2V45+00c5ljiolVVcpWyQbMhag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2151606A339
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2151606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKDr1406954
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Iyu9ws48A5uO7gkaE3gKxY+C
	EqzlucYW5kBXRxyRXdM=; b=kMP6y8fOYhZcPrCb/zz3uZR0naix9lO/kcVCH3P0
	61m124bnOJktxl5/BBFCIoPjDquNLO/GVPWbDwB8WaNP+sN6p7mdeuVSLLr2xrVQ
	CyPPZNFbw1FMvN5lO4fliajYG7MCWDv+dt9BmR0OT2VwJok3SGA3hPHLXOvjI4Mr
	uknGZhRgFP4N9XhZMXZksDIupOgKfyijKqh0KTd1nZeCCJPq12p8qoRvlW+YPGoK
	Iq4NYLjf25ZHgMEF8a7QzAMSm23yUkcYVxU2LMPD9JxKV/fj9Pg1qBRDXELKeWDL
	Yr3quC6/9+IMUwLrBfafc2n69cb1D0PgxO7P97aU4m7GvA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bbuu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db11133c3aso827901137.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359826; x=1797964626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=ZJ6RJuOnrYeNJ42vG/o2wLeHLlonRwoiHf3KNlKtQTVZFLrCEaYVDYrPJfyDkGOXTO
         8SGNGF8nm5Ashvkqrn7+5pyLpnylAUOhHQ971qeT+047e1Dh0pLbeihEK/nnUs0YGNb+
         Suz5uoyD+nMdJFSfCVc44+D39Lg2YCTPcqaoVvtS0tfRtTFA0RzwRstnreRz4jzM30nF
         6WsYsSaWCaDUioIaGDfFM0Gi/RwmTuorRhJfoHYlElg6uNYbvnFJC7dLZrv9j+IJtZ6x
         408wyBL398hVgphdC4ez1VhoAnTyqaPBydGGjoxzXSXJpeuTvuSiuryg4oMznpFeIL2I
         4xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359826; x=1797964626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=UR7fibjxhR8ukBarskeVP2afmHsCIQ1Nv+fQPU2rKnSP2EXEOUZPB52gDO7srzhYA0
         RSi2Abt8JkNjjWecCephLGh6wTKbfXDrNfr4LAd7rx2Aol0cib1NuafyAIHRhG4nQA0B
         Imd0a1XYJ54qJkqrW/dYe4hq3mDG9l+K5ENPOG+sSjXJ/kNRQenuezGBbQRayiMMKmd9
         ogJ7xydJVLrXRTqZUmclBVj/H3yZbVUxnx5MIRAYURSg+RliBudKijrdH8s5IBWYbIjk
         GZ5gSXmHHEe8W7EbetUPCSHLGOF1BXAfKua+/r1ll33txeEODK9dn0EawJ32P9H13ui1
         EK9g==
X-Forwarded-Encrypted: i=1; AL+hErEL34UHZn1RheN5HyjZzvXIpHQXjgRWh0uJwcRQhX2QYPFRwZ4W6Bl7HN0LcnJ62/Hm1NyUSq4A7Tv7JKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAIIJRoL83NhJQK33a2ErjmeEyFj5E4xIpTq0znk7RjJivcUJN
	3we3BuJgBd+lM5TGBMHmdcW7lQd6ipOrpaz4TiMCn7swH1nfCd+I/c7bmoE+YS2ZpBICqlUvQjZ
	urQN+kgU6vzQYCAP1u/+yu7+xiJJIGGx4vnn3m2lbWIFxSUsIWgr9DZDY3tkhkG5t8dE=
X-Gm-Gg: AZFdTZfK+G87i2y4tuDZ6MJIJtMZEoPi7rhDv04Auyc2VIQA+6gn8yMnVIWUOvN4dUP
	M7HLpVag8do45b7GXoQz7uEng4Ac6XDjJsccgnHt9cSLuebmN5pxvJJzzOFcK6MiNAI405m9GDw
	EktrS4/SPsgP20swuYd3tsENgyzdXMaxuu/y0MUupYfkjKiNJ5DC05UkpDYALPbvFs/Dfm9bNbC
	50xruBmDbZx+jcg1BcYmYb5S4vRMQuk8Sz7J/cNlXDpOisQC0M1p71eSTYhQPBaebOrEPLHAurh
	xAg5POnj/z8HigaYqEXE0/p7tjrLNFif8//3mTj7O3OlcKdXqpW4xJZ20Bc9YufCWaQYuiUFjBx
	bX53/vsCqodw3jJc+jWGASM9kJD3B5XHYlGJ0gzyO9Exq3eKnN97qHzZZiJMq4/X9m/LYtmMn
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253350137.3.1797359826103;
        Tue, 15 Dec 2026 10:37:06 -0800 (PST)
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253320137.3.1797359825522;
        Tue, 15 Dec 2026 10:37:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm163347f8f.10.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXyiNF0dBWzMS8
 WRMydt7GIWxZh0II36MJACai2EWZGNI8V5QxJkliwO4M6KrknqhYN3gzjnZhiCBY7oqFEZoj7V9
 R/iS1AYGTQ0nrIz7a2xHcWrefUklVnhqnD9F6GcadWGixKyL6sVlIvK4IzmsWnOhwzerH5s18C8
 Y3c2GG/eq65ZLFPh2NM+tYTH0YHpiYpHFx+dyc8rDnSd8dN+AUd0jKo1rG91tv4mor75CGmKUgQ
 50lxzLxUbN3CF0OM6OelRRgCAoqLF46AKSKXZXY+C6X6i+d3+D7yxb/c8Bj3cNE2+nyYailYU1e
 4HC4qnHCdg8CCpecrGw6DhTxup93xbEA3JCAxuNGzPgVCPoKrzl2Smjz+CnXd8g7nZtSs3DjerJ
 PzVIyn20v9kbhD5CDeBIbjlk9uJ6QdTNyrEMOdHSiWDhrPUcnrAdUnDdwizGnxkxFNJvbgQuyFw
 UDID10SRJaFezlsJJYQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2188d3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tzBPL-TomHu0MZ3JZtIA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX8tCxY5JcMc12
 OI9klrhy9j5Tsf+NqROXurusAFlYzNOswDTUGNlCbxMSBNzDs2w7+wLwQ5dUran7hbqBzQbERNs
 BfI2UgryeXyj8rsJBtzVKggi8Lk32VM=
X-Proofpoint-ORIG-GUID: tcuF5Hq_Rr6Kml6FdIlfzqFUTVqF9MOW
X-Proofpoint-GUID: tcuF5Hq_Rr6Kml6FdIlfzqFUTVqF9MOW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On 26-12-15 19:00:36, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> Kaanapali fallback compatible so the node is bound only by the
> Hawi-specific driver descriptor.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
