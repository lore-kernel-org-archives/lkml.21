Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412558;
	b=tV3Sqxk6PRMTE4mj25bI8V9dQq34k3tPla/cUF6PGNeU4+qHI1hwoSKL2iIaj56fYc5j
	 GSgv7O3FcLOBbSGHlKslkh3kNa+uVfQ3HWUjODyfGtdFRnhJr0siY7tFiSs03IRStM8pM
	 2iWHFIY+v2XNlS6f/NpUX2HSGfHhHZA8ydVvOX9/jllUHRoQ8OjMejxuPiSBjcyaYmEfX
	 jzq73vEPCfBCYztGJn+Ab+QSNQpU0zMQRZxJpM7oMbS17vzs89RTIcbXuJfDy0A463DFJ
	 /dOlZYQq1j2Kb0Cr6fdXXx64mDJMQp9KXZAwFQHkN505xN1G+MYuDrhBzc8xcAY6KfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
	b=xsAeNRY2OxmDBKHFrOTOfGw2UPh8Co+WT0i7TyHdOglz0I5C2xzMD/DuukuHRvShv1/a
	 sJviSyMDAr7kWQ5Rq2GVIvtJQzrdzwbHrQX76q3FKOXjCHGyVehYZBJGVMxbhK4tuMpgY
	 oo4MTXyQu/iub8siv0ugeKcGo6i3xhnvf8/CLu6I9nRxv29vB7LU4dmhYjIHuAavhEOaq
	 AzoXmE5rXIZpLw8feDXXt0k791USlduH4wxvBWiJDEo07gyoPOjuqGist0C1t1a0LP7x1
	 4wc+GZsh/giU8D5CnO9DzGgDXKkNKCxp8XVnpo2gXTqKOsA8lzhD6ftrmByj6gYInTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCqtOUkZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C11606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq5znXbu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCqtOUkZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7mo1860015
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=; b=Gq5znXbu2+kh4pCn
	hTdV/wzweLt4n3ZGmYsG0ewMQx1z9QJ/jTcLZfpI6TXft9aQmCzi5KrJ0/ts9zy8
	ZaZhOeDjCn2CrZJIKUpVHjqOoOybC64fRbl6Y4C5+Q5COAeewzuhWskZ3n1PEosJ
	2cnqGtGi414JrRvIMGRXLxPyP3eKpzzpJMBUvl3i/V/7PEkxfG/KPTPdA70UL3n1
	tVkEqr4VREpftSv+UdXJ23ogoQ37zGODpsFirKggGVTEPd9xqKLjzaWvPniCzQ5W
	UwwTog86Ap7n6dyCEi+ckF5J6meHKAgHmCrodACvsJ+jheTTt1Ouxnpx2ntJfkdC
	JeLSxA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52ue4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:15:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso2272161cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412555; x=1798017355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=XCqtOUkZe5gjyi1Hraz1luItq3UB7GNjuYdZQaV4qRn4dsFnRXvLKs2NH7Btjq3Hqu
         ym27BtJ6RicW60/D8W9XKSZveu6ggf8PCw4ah6cB/4StJvno1UrHqo0DHBWRnJRcc8lP
         j6rMLZTJnZpYnlhTbxrcww9kJkNar1DFfDcBDrCG42rGI2YLu09M5v9EHKwGi/5Po7ut
         XelkGmBT6vNLTCtDr0PWvtogpGxd67HLEbRKpLmqUAZEVH8ej3QP2sfrcxWqrBbqz5vu
         oWuXE+AawsIHpwQ5vNHDPw0xJH0I9uysusO9D/9ap0Tq0uwtjk114IbNS0n2yIcN7Mnz
         D6Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412555; x=1798017355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeNe7rYWZLHIWjn0KhSPe/n+z2vUNW0N+xCVUlTnxtc=;
        b=SU0s1HWnrC8arEI92l7J76+5j2/SbwmsSahvUQNtqMSBAu5vZUNyCZOOhAKgIb0mfm
         FfbXhRlQRDnKn0lVhEVSkU0DVSFIWZ+iNvmnCwuVTHsI3Q6HvfvrqHBegsQDQgZQl5dv
         gqFIDpTnpONM8W9YGEjVKSigGv5oJoUATZPKBuMB2tB9KKcF+1cftbtoMV3E6/uyTDjW
         YtyvDielW9+q0iL4/pHx8VQMNzqzSDAo4BULpu825C74616XT4fnbdW96Gf5SqrnCCec
         safsHrSErmcTSusFj6kPzquAuAf1PRfghcNvAiA16lj1c3FAY94hF9NE1UvFuClVEfWz
         wU9g==
X-Forwarded-Encrypted: i=1; AL+hErHR5PgaLdHseu8c4DqPAYQ412MUBgmjYOtNAE7u/ITTOC2O6lQ5EkDzopcVSEJu5qApCjyYOuCLisNVCCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX6LRqIR4J/eGh0ZkGStoY1p0c6HV1+QuZEI4ycMlEOr5Hri4i
	0wgDYiqKwszeEjJfhv1fASKvpgwsvLm29cT7KGtlh7EcaRzVEWABhqql3JQJK0bS/St7SZ0M14k
	d/CZNLM23R8rM8iyCJ5/sK0srobQM4sNTxnN95Z6uE5Vbr3UW/7KVs2l/SB+RvYdwMvE=
X-Gm-Gg: AZFdTZcKBAxbU/xHeDPr8tTFlrcEMIbO+29cKySw4CYIt5VtFdN0Yd1NcD71ychut9t
	/r/kRDkwUTFWKqrp+pUmrlCgekDcoYXwBMviDVlsATNeTVnqvW95/+weDGcyJbfj/b1y0idl3QL
	KtTaBl3AdXS5gWny/PjkZc2CyYSRQ3w7vHtMDdqDpJUoy8RXbQBp2saU38JXre+pRs1OHdb3f2q
	R/NyIlZPa+Hr8DveXQelrzR7W4zdExkDICpQRei2bl3icSuGbvZP+/i0/Mo7UT1gvJDgQPxBwNk
	1LkNsP2FSxJVI5dU1C3upaglMc4sqER0XV0TXbAE76sqcFEtVjaA6Cfaqpgo/bp3d5wX46cgRH1
	owna74cI3SzoFresG+DOjbyxvS7VOrOOHqu2xzP1nIcyqD2L7+Wa7ZAdU0j1GiRitxljAM5AcF9
	bwHq6Frw==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49978111cf.2.1797412555505;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr49977771cf.2.1797412555007;
        Wed, 16 Dec 2026 01:15:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eceaa7sm63275166b.58.2026.12.16.01.15.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:15:54 -0800 (PST)
Message-ID: <73b14370-6722-435c-a8d1-70cabfcd27e8@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:15:51 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] clk: qcom: clk-alpha-pll: Fix the rate of Zonda PLLs
 with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-clk-qcom-zonda-signed-alpha-v3-1-3a7c622695ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Cd1C4UaQvgyQ8j8DCZtGHvxGHP0RDO9X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX2wxg8PxBWsKy
 GONiRxFtTPIWPYj1B4PX1Eg+YbVfMV2Uw+U1KamW/aiX8FizbPqZapw+ECOW0zNIhiwLegiXS1n
 DUXdL5BQpsVlIE2LcdAFI/OlHgTgdDo=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2256cc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=b2FJ1yMV58xJQJOgxtUA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX6yPhTwRrKZPv
 ZYjVb/sMrS51D8hpMf52888k85yrd8LW5DEA0iTuVD1n03IgNfSt4NF3SeR2K9eBPiHEx9/h0cr
 w9C7yqQSxem9xKoNRiSoTdO7JRrfzRWDY24syto5SiUKUsC3SRAjxNuRmQtLw1JkSA6kgDLbPA6
 NYoDtHuqIlFTozhQKyg/8vjQkvB/A1ooV77gZ/n6HfFz3TatSH9cBdYlUTC5+Uvp21c4YLKKc52
 S8cd5mvUIlQdWxyxYhKT15w56OMQl/nFAogUFTyoFcIrEogknbvAC9JL3hF/BuvWnD5Dy+qWji2
 EZM5+m4gG75B/Phz7SptdE7TdX4oBavEe/A8/u5b6uHHYRYI7Pism6dswsmtordEbRo/4rF+BN9
 B+oiWESqn6KdeRUqwcR29HOynRGkVxzNXnRQevdZ9nDVk8/zrx1sQi0SPl0RzXKRblMij+XRkGO
 ygVOMETKsbU/XeNPh3w==
X-Proofpoint-ORIG-GUID: Cd1C4UaQvgyQ8j8DCZtGHvxGHP0RDO9X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160036

On 12/15/26 4:29 PM, Abel Vesa wrote:
> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> whenever the alpha value has its MSB set, but both PLL types use
> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> For such a configuration, the rate reported to the clock framework, and
> so to all the children of the PLL, is higher than the actual one by the
> parent rate.
> 
> Add a recalc_rate operation for these PLLs that takes the sign of the
> alpha value into account. Use the alpha width of the PLL to find the
> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> alpha value, which share the Zonda ops.
> 
> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
