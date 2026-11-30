Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032168;
	b=ok1aaj9GBpn85gvRLoWAZ0TrDLliXPpa9y5za84CZVyJVTHudwOrB3Cd1TJy7SNQnbz5
	 /bRvuTHxqaL8RlDQ64NvJ7dBnYeGelwaY2SBLhrxqNjyvnLrio3P6iURKhE0UVICn21Jl
	 4KrgzbTpVkinE2kGhAum2NMWSPBF66Dz/52c5WIun5l6i4tXLi8D4IwCDu+PcO1YUxQqz
	 Ch1THa1d8v87UakqEXLbpR0Yzrx05pb8f93obGLQz1BZNjsR06VMzgj3uVMFWDfb+eIQp
	 5sm/IU3caV845i3quQf6MJMb8brVjX9rdTd7Zy7CPfLfqelTHJqgNp2BN43IFY4d3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
	b=E81G5yzY7lG4lDMy8LtU4SvU8izOYEXUqE6nEKZJ46/ryw9m6YAbapJBFemC0936ORZ3
	 bBm1DZwB6/WnPqbRaZ2jyANG2BFZABGvXj2nq4K/Py54CNyrv1eF+f8+AqkKAixJFhFQ9
	 CEfi7FjtmhDw9NgxaRnPJ64dCDhZz2SopeA7gzE/o2jI1F6Ylk2r/Gd9liWSWy97Fj/Bp
	 aGntoFGHc9wWWiYYSwXA98ZEJQOVBpaBrQGcuo+MD8epDxM6B33e+b9umtloKlVV4ptPq
	 E0zxUW/hLhHtV55APFS4oxOgnGE5DhoPIgxwAFdy1VUqGCvUyMWcAK5kdscKSP/HdcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n0Zj/bOZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkSL14Z9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D832606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D832606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n0Zj/bOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkSL14Z9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V03f2004039
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=; b=n0Zj/bOZvkuJ/jx4
	SW6d0SV74DZeBq02EAOxxTab1jkTH+JYof+NXDQAz0HGrUcAZ3+a07F7QFSi9391
	7VIh+Hw10u01yHutCjynAqJW4gDr8nviI5BKI8KsE4KjYZY9rY4SpClkPwzt/ocu
	h9CduUp7r2d7UQraRgrbynWsG8rXADYTvRgR1UEvx94PF1VHqKs6is/901oK9Dci
	30obl2U9UcVpS7+RUc8MLxgxhGJagZWafGj1iV2sLGV7DIh+dbDzDCKKRNz9ued9
	CkOjBdEkKYVX6v0r+/Dw2dxkVvNbFBHx23KRF7cESuqGlq5MxW+VU/CUJAINmLbf
	PNuAXg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gq2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so32397531cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032166; x=1796636966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=hkSL14Z9qcvd7whHw6khIw12P1PmM9GCFdtLazCxIQEoDvvKmT9+WQ8jmrThH/CLeO
         NQq0yAadqmPDe2nekiIBCL4bLrQ2MS71pPjYkfHGMHbTKrPBHOMaO9fBUXtO6qIlDuXz
         JOM9i+kUsNwZ0wUJ78dvQX7GUwVk7BF6dIxSbf7L8D76OFDxqNck4sr1EX7FT8w0+IvN
         n+lHi5ECCUtvnOhpWcHMUJl3bWwbjfrFYfO/nmAa6tvtlMVnpz7LmQhLjyyaiKsIFpK4
         esx1Fvko08TQpotkKr/4lTHIjvgP2XsOMCpywR+OrgUxqXlGTwMhDgAiwf7mSFZiqgHO
         wRfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032166; x=1796636966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=AfJmU1bFb/3Q5cJPivIqFgiQQd7EYCvdBW8EBh37/igm7KodT+UWffWQeumHNt0wFl
         TcDQu6hzIbSDR348sq1QsjDhbhdtS3qURB1+0wMDYljydRPmIki9ih2ZtA2wQAEcjUc4
         V1VOnu7Uo57ZgPj3hljcbzdz9Zrk+hi8/q9cdzCVQzM8S4KguGCTh3iNKk+0bRM/dhex
         WXfKT6GiF4j68Y8Wl9dSOx8H75e9zq4st7gKPAQ0N6GMD5Hur8ILw1GgVNLOS0LY7WBG
         a//n5UjQPGkxA1QUc73KPkqvSAv5p7dpFlHe0LfxsmFSuQV6ZoF9CDbmS04jy1v9u8Pi
         0mrg==
X-Forwarded-Encrypted: i=1; AL+hErF5hKwg8yyRIy6TrAjxj7b6ORPJgk/+A0GKSV2K2aBVzRQdnwJMbpvXsCIvcEywwEjOsMSGHRGCjZ7fnDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/u0YOA0Ys17i+OaBaJ737WAlSEX7y9h/13r2PXQZROnnKPMH7g
	+uj/s7TW76guKjQXQ5aj7IdeIYE9DGtMhYBhQHHORq6VzIg2hVAs/xFKgK8x+3QJEWwBNVtpQyx
	O3EYXi5qr+X2Q+ux1pNZ2DUF118EWi7yilQ5Y6eN2lW+mklhiAoEBPF4Bs0pfatR56lk=
X-Gm-Gg: AZFdTZec1W2kOhz+X/ARtoNwtvK6wFPYimt/EXqus8oYuCTYHnHNlDjRfa1uMHi8prW
	jMeZ5T/gaP3CEf57Y9V0nD1708Yv8n0c1WmIfsgMAcOS/rS4q311PPNfdrCEh7+/Ex/IcjQtRbi
	snce6gJnU6mXrIiMT+qSL/uifOfX1yIGmYpQeoykaRG3A9+pl8wx/NMoyTLfz1O4jmBWXnMfXWg
	znM9C0Phip1/NVr8ZqqrU2vTGHzSH6rqKEiLpAl7Yruq41tHfJCfQZVKvFrqfDAamdnXydHdwbW
	ch8M1QxKpugY9efL6jbpVueWRNenS8s5TXXd/yUPlf2zRfk8/VJ3PCKObZ7ldExGFc785gSuoTG
	GQs2gN5+RRl7/lg2okb1SzlEtBfUdOTP7OeVIR4JfJjkhgRFKthxu8d7cD9bkZxEAe35BiB0=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166611cf.3.1796032166362;
        Mon, 30 Nov 2026 01:49:26 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166351cf.3.1796032165907;
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Message-ID: <5417eda9-e125-47cb-a7e2-df00e696d80e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:23 +0100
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
Subject: Re: [PATCH RESEND v4 06/20] arm64: dts: qcom: talos: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QzlwNy454BEDjK9h6cfl7zdC8OHc1xME
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX9xoXGU5yBJ4D
 XjPq7fNGGz8G4Lzh0d2+dmUh/n0kmNVjAR/FH/RF4y5jlIOniw/FDTy0zbDWvCl4IRfude9gVBE
 4uJauA+0nMfxpBKUKDArJIGdWzoIsmI=
X-Proofpoint-GUID: QzlwNy454BEDjK9h6cfl7zdC8OHc1xME
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d46a7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=llHdCVt3w6ifLJCDUH0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXw6NKHL+tqPKs
 PPpSX1xlJzaJtV1X0M0FtotPcxrua+XU8KAge5ZRGbaZCvi0jxVzhDNKq1iE1WU3X3peu2Lclfi
 PXcRX9sMPQTOFexn/8YV/Kn+uPRjYL2XOSuN9sRkLaQ1xnxs7VBnCx2xcT/jqgpVrKQ6rYMzkFq
 hz/G5cWzi6ygzeni2Dk10Tz32LEQ1mLt9ibZiq3OY+KGNE8u6q4UNUGfbqDtJzJKBoB4oDCM7Mp
 15CHvTXWsWwUZaBiXLNnl0pOVAaXqz3w1WN/0rYIOCnnSd/uDW12BFtf4ZkVu+niq3Wv75tFinw
 e/iEV97eujxmT8STG+/KQYrglBlYrvry8pPSM5+PtvFtPC+AmKqXMPXoa0BSNajk0iBbo/6DCpF
 6jg0wOPZ/QhbwY9WpkA3SD5/32mJ9sTBZHAjy5veQMUHPB5FHm5mVTi8984sxMgkNYIwQr0gYhD
 o93jkI0LYnr7NYQtd+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Talos platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
