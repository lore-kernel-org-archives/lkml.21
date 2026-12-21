Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835514;
	b=H8aKbu8r8HGXDumCcJMLPqNe0Bvi4gFNmdJJu0fW1JQnWGkwv6nAhD9GCLEClM7uPLu6
	 8OnnO4LCtf8f2haIXnBXXOoOUeLlHeKSUOiC25mXSTmN67s6XCG+gyHLg39BGBbi8B3rD
	 vjsHgVRv7EK/etnFnwC+MFdUhz0JDY/22eUDGZo4yu7niigNYJUHIXX7APcYsIVchnyX7
	 o8ZWXkMCBTd9p8I1WfcDBZAHSOA6H6XnxHAZE6s8rfQSUFHLcbkK9IvkjjFNmuN/9GRMR
	 Dqcc3VcFuHZ1hlOuFlkYlW5sqFjIzbnV73HDtk0mv/IInwkMlWy3i+Zq0IDDEY5ZLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
	b=yI5jRtuQrW3DV2zvB91PapxJ+R73GOr4Yf/Qv+EdEMpMuFiXSIv5u5AxgSwbSoueDd9a
	 hG2fRIj7iWe71wTjv16BOFAwC01uycwGJJAddmRuCnRHOqZHAypGTYCdH6XhHuLHwplbL
	 i5CrPJlgcWDXVmiGdwezo6tjViGuu/EfsToom5ikjOqwQHxS/0cHeREfxzGIzsLKiK1jE
	 isb36mQyMFMy8ytz3D7nSs8+x7n8ba3IO9YvdDe3mtij4kK+GmeeFcVDSML/ydi9E97kU
	 PbXZ+Yi8D3ZlnbneE4tKLGbwWsNpIuS0IROJuBhBoMS83q8dJHJG35T+b0lMD2r2O+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gy3xjYfR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C85606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C85606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gy3xjYfR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6iZRt381146
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yQvHEzUIq3F/7a3QE8eRq8ZF
	K51VI2psjtC6imdLld4=; b=HS2XdzG8M2MBt/DK+94x/BpsuSDSy0A6nuYyK67s
	FmpQXhJQ/9XI+xb6CqNTjdaIMBdOK4MrztthmP39ADTyTwNu4m2NOUCblMQNCN4T
	fL49r4hhZBmvRpIxocid6OHcW39tn/pbsZ16rxniEueoF858ZNUaXwYRsMR8raS1
	Wn1AG/VM4hWEuNqmGmTuJMAbHjryS2vBCVHtFeahJPohvDYWLUa9UnWnG/buEo1p
	7EKo1pknyGR9p4wDGSbIQAXi8Szs6FoEXF9hzK4HIw7w0FVgNUepgWxgVKJ1nuoS
	PYro/UaMqu9ptKQKUN4v0axP8fuZff1O11ii6eo0W1eA+Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rg04s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aad61c18cso4823974eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835512; x=1798440312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=gy3xjYfRQmqu08p8/LmV4b45Dc88fRXNs6fV+mDIfJ7JHA93KRrN5Qj+seN6sifQlr
         AFdUaraSs0VWdGViV6rY3dAALFkY6ynGBI+g2QbqLNrDWAFps1hqr1OaCuzRu3gn7bWs
         Gxo9QYqRDG6eOfizDigg9wSZqlk7IQ0Q68WqCNXGT+/aJagWqMBbDtMzlSmUhLv0nXh+
         gw9r1TsXvpgyhH1WSlBuSqSiy1skrx3ITxEU0NdIm3z4rtjOaKFJfIHqY/BltdmBdXCM
         QfX9h0Q6zYjrF4qHj0t2NWeuhLHKSPn2rGw7Vi/IQvTgvhmSXpGPxftwlGTU4LcATJtW
         46nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835512; x=1798440312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=FZBYqBPCzU+KCGRIRVHqis7I+9mB6rlbFdDwCwS9Hfdt6ayT58Lsrq+FG8zEal/9t3
         mJshxhe/2aeF9IIbH3VaAdbaShRj7PO/krgn2iqtYXy/5O/VAvMg2DOUptfNqG9NK2Vz
         zoHQ7GDb/YCMZUmON3Au1HHEi5l5fSH7RPyCrSxYItEWdr2GRyhqnZI+9bVjd7JYGmds
         U44cjdCIpy3HAvWMW7NxUoTQAs0kn0t0w3j15FCFscH8TKVeigIg/O2XE9EyvMFj8Hlr
         pVio8ZBx7/gL2q+f3qnPlTdTKbSX0dy24yThyaKI5rfNuDJ/1WpPAi4VqtkwSkFLxV6o
         +UvQ==
X-Forwarded-Encrypted: i=1; AL+hErGxMk4vb+Y3oTpO4/UCEUp/rhOk4XwvehbSniVLRGRiH9gN+VHY3mnTppvbSKAyumV5AHdlEN/LlVACPEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOU74yW94sN+wkuh36OWzS+ADIPhk7qCsNXYIxjH/sVcEel5FQ
	hAuQb/URa2Gmm4vsHKJDhVSuWl9wqfVhVLUhCvNMt05xQ0JKeeOROyr4/Kao3J8nBOIyBxifF/j
	x8UPnUIZOAcCM+DUiOR1+2NiUN05gNikDzvFRihEXPv0KFXBhyQwnUqELF2pTwaQglfw=
X-Gm-Gg: AZFdTZfwugdJ3S0JRoERX3HQt4YxubJ2+YeCjxfdTszsbwFajU9F2Jfyn/mZ4b6/F8N
	55CV8NdylYpjSkKMc6x7juexgWS7x3a8jwqCkdgCUAITnY7Phm2PLFaV+quawJ8xfjL/5m2Qn2x
	cXCgLMVR+jZbMcuU5XZj5IvxU0g1sKD8jyA637UY0CWrPefyzXPfJn0WBlqJ8ycIxNKeye7Wrv4
	/mmKYp/z/9hn0NBMlHtBgCKhiWJW/SFQrrnycqEmT5dKIfcyFRe4RjEQLWf6ub/JnwBsl4GphZS
	+6OsakTkdINM6ZFuM8b1of5dLpTZXdwbje9W3e+xLFJPSH4uKP0hBLnEPcoBEH4vLy1aftupbsf
	E3Ffe9C0WgSm0pZn2sGWaKt+m3MxkurPO9WTRgiNc9wT8/aUlRocA+o3LKzH/2JMkyPM6z9TriU
	VGanxM3grfSouPmoo2jhkiA8E4wKFKwbJ6P3PrKSbCGYFiS49kHIBDsmZMN6HHFgp3hjyQbNEwP
	Rll6F+luIbQd8zTqQ==
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671176eec.12.1797835512591;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671137eec.12.1797835512049;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm22056449eec.29.2026.12.20.22.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:11 -0800 (PST)
Date: Mon, 21 Dec 2026 12:15:03 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
Message-ID: <ayjK76ZtMwgucFu0@hu-varada-blr.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
 <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
 <20261220-curvy-meek-oriole-bcc63a@quoll>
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
In-Reply-To: <20261220-curvy-meek-oriole-bcc63a@quoll>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXx47hQ5DkVVPv
 1qHYgNKhwvERYab/CgjKqnOMIr5ucyqPVKPkJFKzWzAWjgb0h29AWb8Cwkgj+ke6ltAJ23lNe54
 sA+qgW5XarHKNQRAoOXcmQUwkGPUWowEnVY+ZjiV1qgDut4Bdkn32rkdAIhzgtnCDwHAW9gfNbX
 hjERIuxvG57O2uWNpgcqNhfMaEpolIjyetOd+pmILGPk7y/Vu2sYuTJqe9wvK41SuY0Ld1ZdXaH
 IRdzKlLJxOKHaQq6RiVwjmrBweyU8kA18nctl08QkZBZ4On7U+nuS73RIUVKYYgQbdLP0bix980
 UewpT21NhjMlqhNHUF1UPfpKhQUSSnPLetLAoZvMikq9dfsl+1VJhPsxMKfzBqXMd+WrzleZ7Yw
 Qy9lXwd7Zw3lW0Sii5WAnKWEExKWvQXzj8RogSIev/NNPJ4ZUuH9HJ3ch2JSWXen/mhV9pRLEh+
 mF3aPyXG3e1E4HkX5aA==
X-Proofpoint-GUID: KaW23PvCZCj5ifBjz3B-FppSoQzrXrat
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX70qKYTQ5yLxG
 erbBa7Nr7U8pVIYFGDtxB7GLPKAUuwnl+urVhVi5eSOvrBto+11j3psqRZ9PZsQgew32cu1PfmY
 +8oL5oxbsQLNLYAnPqclz4iRbxmHfOw=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28caf9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-MnNO0j6CHifb_yWe8A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: KaW23PvCZCj5ifBjz3B-FppSoQzrXrat
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

On Sun, Dec 20, 2026 at 07:56:43PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 09:46:33AM +0530, Varadarajan Narayanan wrote:
> > Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
> > interfaces. This will be used by the gcc-ipq5210 driver
> > for providing interconnect services using the icc-clk framework.
> >
> > Acked-by: Georgi Djakov <djakov@kernel.org>
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> >
>
> <form letter>
> This is a friendly reminder during the review process.
>
> It looks like you received a tag and forgot to add it.

Apologies. Will post a new revision with the tags.

Thanks
Varada
