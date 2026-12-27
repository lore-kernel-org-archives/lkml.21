Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340473;
	b=2f1VmLwkSla6ZPrZmo+F7h5lNR1YAejxW3zTCMGuBDDaaKndJN6GTxNrH+rjrOWA0CWj
	 erkdmhlDZmjU65FxNkCxLxZECfKIx2r4Tw4VKfH+TmCqXNS/YrvvLa/BDqaONj1EjAzPS
	 0xHpUHnjJvKtstWMGmbyis1Iawv6vSViY7jGV7rTkS6LqzF6wBmjGC5TRHaDmzRk90aol
	 s9sR2D1jwopXv/PSvzqfr1UsBkwq2sB2vWU9yq2pSnvmkRopU0eQ9lGvraqvfVrDdK8XN
	 QlBO/coo7aRa2hpQnNaB97a0p7/+j5s8QlVFDXNkrmrAhH0allilVDCr9Cd4IL8kt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
	b=LfQ7O9xEIvNgPraCfcgj2PlgmXe5wNztZvSQ/qDpWjYU1Sgw4ynAvOTWx5u2nW2sjMOg
	 5QpD6xh/4mVcU4HiPD2YFc6uRl5BaF47My65j+HfAjkEY55yZeqNHk2pR/lPPf+zn/BhP
	 xpoVkroJyLW0YgkOVBom1aJAD6OFHUBLHzPKaBWk4TIxMXm9dCE5TBWi27/i5o41Lj4DZ
	 kbrTU3gC1ZdJZuyGAMRecj9NmJPxSdS7xx/CcW/swZcF5C6OQZ4m+/I2Bp951HPO4BUb9
	 t3bgsvJfVn2O5i8YVUTU8+hZoL7CM/D7VYALbVz20ve5JS/BnJAveTV1s2EXURhvEHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj+1lGWI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfX4URVN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9301A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9301A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj+1lGWI;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfX4URVN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR2CK8n1820387
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4T1AnGbjSDHNDSAqd3vDzuJQ
	n7nkg7JlUwHz0/WZabo=; b=Fj+1lGWIDyGNE9Dzbp3dHNXizWdMksK4a0ZJMQak
	3C5UrAyUc+vhJVU3PFgFsE5ST0rcCky0W9SFPjioJRAGz2ouFjAso/h9VEtU30au
	r9MrXdPfoRjcLJ7cQQ9ucrdlbp3FbgeZmhWXSIOpZcZbHw8cZoAcQkv+o4XgDHzM
	XoTD5el8GubJpCFLXaTJJ/Fz23H4OuhCdX5S4BeDfA58ZHZdq6UMfOULugB92OG+
	h4KgFx8A9wC09tBNYndDRo/xKUS2bMdyz5IYXo8/ZYVoFl4guysHuXSZ/CnGIIxP
	3+wRvjThYFkBUE+F3QRkhGt/lVRsYm1NNUHgfVXkudTYRw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfhpec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:01:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-952cd9b0194so916106385a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798340470; x=1798945270; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
        b=IfX4URVNYt4LKPJjibjdN6/KgEz/ciB6n/cqLU7jx0KnU5VprSxcU2mMfKzqVq0Cfb
         3nFR/drn46TJquRTe57Ulgrs8/6BoAOHUEtBVPUJqYM2oGWP3299P5XHB2gkAgg9Lkqi
         c6Mo6fJI8GtNAs6UKz969Ow5yCN6QmlLxn2+aeTkbX0+K0D10tF1TpK7tNTPV2kaK9rM
         FtfcQewpKkzBGMQvQ+CcE3H6vnU0tO38xKX9a/eLfy+091Es0tYPzwoI0wZfz1QMXB9Z
         Rn/X+Ws7JufuX6U/JLj66K5k0Kr4VwhB/plRdfcWQHvr2qOMfNsG+itcSrc9BKKf3Qw1
         mHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798340470; x=1798945270;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4T1AnGbjSDHNDSAqd3vDzuJQn7nkg7JlUwHz0/WZabo=;
        b=ADL3HLbyWv21HWiajnmTUB8+cZlHKGojjS/bhL9U7uSABRCIOS1ZMvib3YC0CvNx5H
         jVnxzUVQG2aqMPbxPCgCEHjxDjwnyqdYKxMiP7fbMcrsWg6ifinC997B0P1xVonyNeYO
         JQjrR+AhN79mpxw4cn8wDEtDWF3Yuhd4y7SMhr6KUKQo1Pf2+GpXn6yv5kdpiIADi/ac
         hVwmKTb4J5x/Lt4jlZvhb1c4OvxktVzQYrBOXaZOdgC4L0+3+voIqSSmPRbuiNZ2j7lj
         x93MZZt5ZSEUxaM8S3aX9+LWB9VS5/8wGrLscKDBnJIz708gI8AmdEplw+jvo74RYgiR
         sejw==
X-Forwarded-Encrypted: i=1; AL+hErEE/y0qPLPUuYWGC6nu+8XMAse3DZYEh0bUpjuL/WZfFifZiGWd1fTzj0eDiWpz9jGOyMnfFnU7ebDq8KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiHageCkx6O0Lq6SuFi6Eqb0WscflU7cvo1dZM/tlWqulEwcWB
	wxIv6OuOii2/U/e/GlSD0E8LHahSyNnPkbK8akrUvp8NfixfRcmcXi9HtPjMmeYr0kuE9KBC2iQ
	ko8SIqdNmKbMjZnoQHy/gxvV1R+edLDCacI5PQJt1Aqkk20++uKCsiEP4Hm93+JzRBzvJ0no43v
	hk0w==
X-Gm-Gg: AZFdTZfA27cY+9cVfNrZWKpnKw7IK2L6y0/o7uH2P3LFsMyBrbDVXb6inpQxleJd5gn
	tMv+c7bZwBZHPQmIr1OMgGuTZDGlCn4G/BB8Rlg76B+FH3HRfsgq+Dt1oJ0yRbLp3YePTi6u4Bj
	iAKIOl+fh/Cqb3gjz1ZOwzOGXNgk5WYdiV/h3uXxowWuxRZyGCo5YJzdoNSD2YSsBF7Pi+BW1ju
	w594wCJ9m0i/BiAdJCuAY7GsopggnDpcGv33IIxMGaj4Y/VR37uQeTKH1MOOxvK9hq51tpivoHv
	P+g7nrz4ennVZ1lva0+KBN7F88WuSdA09dv69f8hXJFiOqhWL26rt5XABuYVl6j/H4N8V99j1eh
	C9wQJIYcRbzoLyfq1TGFWOT4eLqr4krS48KqihFPrB2kL8TrAlIm0M8033csLnL5iw6+r3T2M6R
	O4ghC6ChQtCKiIq9G9+9Dd8Hf7f13h0W3CCmhCWDpjXXSNLv/myE6pk5imNCTE9qYLm6zTGk3J
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr2947376585a.78.1798340470492;
        Sat, 26 Dec 2026 19:01:10 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-9562d65651fmr2947373985a.78.1798340470121;
        Sat, 26 Dec 2026 19:01:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c751f9838fsm11795651fa.19.2026.12.26.19.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:01:08 -0800 (PST)
Date: Sun, 27 Dec 2026 05:01:06 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Dzmitry Sankouski <dsankouski@gmail.com>,
        Taniya Das <quic_tdas@quicinc.com>,
        Mike Turquette <mturquette@linaro.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Boyd <sboyd@codeaurora.org>
Subject: Re: [PATCH 1/5] clk: qcom: clk-rcg2: fix clk_rcg2_calc_mnd()
 producing wrong M/N/pre_div
Message-ID: <rove3scpgpw7s7idmxh5uxqgnciahwb6p4j7befdgaz5xxiub4@2dszele6lfw4>
References: <20260406-clk-qcom-gpclk-fixes-v1-0-7a14fe64552d@radxa.com>
 <20260406-clk-qcom-gpclk-fixes-v1-1-7a14fe64552d@radxa.com>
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
In-Reply-To: <20260406-clk-qcom-gpclk-fixes-v1-1-7a14fe64552d@radxa.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX3OdMzlJhDISG
 2exWcoc7einYFfA0k6cO0xEYlxwE/aCNdVks1RB4WAA4fAqyIAIh0NfXGymUmJPxOdli03ZuJII
 zrHLcm7lM3aj6/BRtn08cYUhE51j+v61+EGgYo0c7zSeoiopCSWvNAI4HBAMIH6Bl31OGEYV+WO
 M4KxcVuDISBO6E/RnxGUmm/uhMn3V3O2HF2tH32Us9QIm1uPO0430FkSkLFt4PPI+luDPVLszJG
 0sCEQRylKhvzxglfAIoW6IuluHMNaF/B0+iOabT6DaoR2vQqo+m5QVN3KTORG4z+5ZuS+wYZdxW
 uFtBMUdME93uQK+ivvJC/HrdpDX+QVO5DdA/hl3VGntZnNiA39a46JNe4JFht/vhhE617bQFbyT
 wQEXaNa9Kjpe424fF6uMzIS5obRj2EmX1uxIXa55bx6kNAzq9wYPwrSz2MKNws/j8jSP9YuUfpf
 tmutgS7vTEPg4ZtWqDA==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b307f77 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=ksxQWNrZAAAA:8
 a=EUspDBNiAAAA:8 a=hSOxjqH0L_6GAIPPKTYA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: zMmmTxbH7-3FWbbk4M7ESmf3bM5Odby8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX8TVvqEHHg4/G
 mKY8HgCTpIEZKPcPQPeC19Ffy1YZoviS8mDkRWb5AjxJB59Mq4nPx9K3Gv1/azA8dsZ47VwzyZt
 A/pYwxlyX90QvLqbZYErVPVUzdGqxiQ=
X-Proofpoint-ORIG-GUID: zMmmTxbH7-3FWbbk4M7ESmf3bM5Odby8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270011

On Mon, Apr 06, 2026 at 11:54:33PM +0800, Xilin Wu wrote:
> Fix three related bugs in clk_rcg2_calc_mnd() that cause the GP clock
> MND divider to produce incorrect frequencies and duty cycles:
> 
> 1) n_max and n_candidate are declared as u16 but can hold values
>    exceeding 65535 during computation. When mnd_width is 16 and
>    mnd_max is 65535, even m=1 gives n_max=65536 which overflows u16
>    to 0, making "n_candidate < n_max" always false. Similarly
>    n_candidate overflows on intermediate products (e.g., 15360 * 5 =
>    76800 wraps to 11264), causing the wrong value to be accepted as n.
> 
>    Fix by changing both n_max and n_candidate from u16 to u32.
> 
> 2) n_max is computed as (m + mnd_max), which only accounts for the N
>    register constraint (n - m must fit in mnd_width bits). However,
>    the D register shares the same mnd_width bits but must store values
>    up to 2*n for duty cycle control. When n > mnd_max/2, the D
>    register cannot represent high duty cycles, silently clamping the
>    maximum achievable duty cycle (e.g. to 85% instead of 99%).
> 
>    Fix by computing n_max as (mnd_max + 1) / 2, ensuring 2*n always
>    fits within the D register's bit width.
> 
> 3) When no pre-division is needed (pre_div stays at its initial value
>    of 1), "pre_div > 1 ? pre_div : 0" sets f->pre_div to 0. The
>    subsequent convert_to_reg_val() computes (0 * 2 - 1) which
>    underflows the u8 pre_div field to 255, programming a 128x
>    pre-divider into hardware.
> 
>    Fix by assigning pre_div unconditionally. Since pre_div is
>    initialized to 1 and only multiplied, it is always >= 1. A value
>    of 1 correctly converts to register value 1 via
>    convert_to_reg_val(), which means no pre-division in calc_rate().
> 
> Example with parent=19.2 MHz XO, requesting 25 kHz:
> 
>   Before: m=1, n=48,  pre_div=15 -> 26666 Hz  (6.7% error)
>   After:  m=1, n=768, pre_div=1  -> 25000 Hz  (exact)
> 
> Fixes: 898b72fa44f5 ("clk: qcom: gcc-sdm845: Add general purpose clock ops")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  drivers/clk/qcom/clk-rcg2.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Bjorn, would it be possible to pick it up for the -fixes?


-- 
With best wishes
Dmitry
