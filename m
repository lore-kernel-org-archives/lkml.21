Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254575;
	b=G5BksQcZFyyPKJSf4m85Xf6w5/NbAwcO6Xsh3YEv4hm/CACOua9hxNfEqbMA5qtsWBA9
	 ea6kxAKGR+Wj9GEAm4bTeUyw0e/3rru4192jonwRxJQg52T71kEToRKyaowYiPqWe6Pdi
	 20QkMBHSKVe46o14x3vg69lZJYYMrvXpbyLjagd/dccWKB6ohK4L3ETCbsb3kD8uJVp7c
	 64HLvl9ne3xeOesl+TtJ7zerxH7v21eQ7ipCrrEjfa5KAwKX+Y+BxvCti1Z+pojtSaxIx
	 g6oxqQceWQLXHxIqe70GEMr54A0VitVYMaCnnmK4g+AdVW2TO3/3SUow3bauD36DK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
	b=NiobhlgpRIFQuauZAMpDCA6v94you+yLYHAJXsl/KOG7MAutVg5mSvspPCD0JHLVc/cA
	 0kJJIQIn0mYerPQeGX3pdw+0UwpcGdsWiwNJNx1zPApsPigBql+H4yUTMFs/oWShIjEXQ
	 mOZ03ReeAxGlKXPULPUF29KWzcRbaAOBrrMXB1qVbuqg/iZG7zZP/T9Uijad8gRCt+xfU
	 l1lJYPX82hRhKaJ3lphgGky5IaSF1ycAhyg48QCxlVMCeYxNxWpootTQjSte1gvhFiaZH
	 1L85cF64xGUIJBf19aa5gWUUAhr0omoaMy6PvcgjPkuNlM+BaB1G/bROsRh11/tAGHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EYQr/OCE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6657E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6657E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EYQr/OCE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKb91197367
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tQ5P4CNaAeMu5n8YFfotkjAh
	kfZN3Wv2Ypd2ahbWY1U=; b=EYQr/OCEGLEhIEj5vhJwAaN2d2BBeys+hCZIlSIZ
	nRa2o1UCIHli0JMtNzamV6wWjjISnFk8xTJDTps+4sLzA0cKurSvmmMhrGuXS0co
	aNsG52HX0PhGxsxEpIFztunel9ptgb1WfgFbN8y+9Vc40VHxL9eGNrrNtS5K033L
	3gWVx9g84jLsnpWXG9Qfl5DIvnXyNFx60kXAZ1GtQM7suwHT6/mBkaTv5AM88KFT
	tK4Ol4KOR52Rp569eR8txkkxgn96d+tnXS/ZRS6g96d3cR1OrH5hMHnTm9QVjZaE
	9XC0XODlM+4K90KOurC3i65rV+92rO1QrHDl38CUgcjNCA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8fag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so66413471cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254574; x=1797859374; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=gFi1KxfsWNPYmDqEetJZDm27gmoE7cU3G5uOvpOnTAL5NzQcV61qupsXMTdmBINs3J
         DsW7Lo0f9fJvsEWHmW39RPLvsowcVDRRGsZqdQafAg2O+HM8aqMmLjojS2BavzmAzXHW
         VnbzNouWC6nH0uzL7ywzAFBHb4tfYdsDLTbbSMFqitBVyje5ZbNugVLnZS5fXUR0iQID
         vQf0wXKndJRRZwTAKEbn4sThldbbyA0z4hrnwVPiCjdqDZkSXtoypyv6l9O2ZGn+lFE1
         bktLF0gM2fKre7bkXwnin3bxjLWlKGZsfZoY6e7o/8/cQq75pnpYXQTZX2B4LEFYsBIS
         CcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254574; x=1797859374;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=yIktTROlmlsg7E3Mi/TQ8TkAeCxMpVFwInOeiFsfEJxzqW5fZ7iSGn4vTy+Oj7Wntw
         Tnvps8jJOrfscv1ssS+ItpRADAQLj8FbknTqR2/7/7oA9yPDkOuLWXfCc91L3s/oVik6
         +TdXBV9hvJWJ9GCHTonTatT8CKIqiwiBSofduOhQoG8dfTgPnSi9L6NZGcIMtNEHsHW4
         I/UdHU76mtPHhwg4Nqkh7ohAxuH67en3DTbF/ZY5jJauzc3T7TBFO3s5fv/l0gDoy8kZ
         dZDDkK81dzkYYSjn45qGJWnD8pAr7tY/IPMavZfPi7eNpaobMoSDeQYOdwBIN5DndUgY
         dTrQ==
X-Forwarded-Encrypted: i=1; AL+hErHxtBV8crM6W1FsEl+S42ONZOZv1jYNOA5J45NIb+VdO8ACR2e2La8kVaL2GmDDdsrqkJZWasy2lDPUNlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uYX3939IpvwtNVeBGoDieEtUO6A5DQhiOi5xrYdkUaW7Az/C0
	gVUP4Cx13Dc+ZZ4RUvHLFbNLbscqRe3dPG7wZaUf0qU+/cYdzDq4pXDPnDSDL/b0WvoqvZ9wVWW
	iXG/t8Wg+ROmkHK6enTAjxtTQJVnjRK3smTOQGbZV4KPLRzEGE57+FK71Fwrks+jqzPs=
X-Gm-Gg: AZFdTZd14i2zZ039QVyVe5xL99GORniW8VvJMUrIrHleWDQ49PS4Bfr/npgT4bFbL9Y
	9b/CaTPhvcyZNdIIXAp8ugGfJ0jCe35CNSTVnLW6hyNYzh5z9i6n5mAboBq9Xil6FKTYUV140WF
	kYzU6W+pJR9g+Cu8Q1+0b3POldi+eJU45J70Nb25DB/zRKdG4ys+eOC3NtAGbXRDIR9QjLjYZOZ
	KttbXD3f1RXDQh4LbZaKZfxpRWAVDjtL+7abPhFIifo+9uo7IixhohWMwS7pdn83/7FoANs4C8o
	Ka4+KzWQVKYJupyv7QGx2BguHY8kmR/RE2A3aJtCARJ2s2opIg5VH3XNorPdYONH0P8iLc7SqWl
	iqeA3U+qlgWHGLgnJvO2Y90sD7Sjfp9ob6hrN91v4EkS+tJjlJHLEVM/kHPq21TEFXO/9krVHRg
	==
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208981cf.17.1797254573602;
        Mon, 14 Dec 2026 05:22:53 -0800 (PST)
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208511cf.17.1797254572917;
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm278616525e9.1.2026.12.14.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Date: Mon, 14 Dec 2026 15:22:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
Message-ID: <eewvgrizg2duy5fhjmbmblrqngcsmchp3ia64vvmjnrx4b7dtq@ozoyh7viaurf>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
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
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX5EGw3yjWzuVw
 JsqgToU4ibpzHcM+jNIj5tiIFZfYjMb9529iRDE2lRhiyeJs4uH9XqQGM1FqIxSmIj+pxVetVWv
 GQfmW1iZRCxYM+y9S3ce8rYWOhBZtKQ9dFo8SFm7bT1z31JfceHWUC4Pf6GwGlFiJV17tddfbkl
 ev/icm4REmdVcxs+Lf7onvdblvzPN50W8Ft43Fp/TQKfCrLGidOTsubsHC/73Wrcr3A2t6DzDsK
 iQJxkYs+BUvvrVuXPC+PEDT4nf3+m/AwGDnKHWYUNySn6TQQO4RvV1zT0871jSsGu1a37n9p2re
 YBiTxOUv+dtQo3QJz6KBjehpzwmiHcmLFI+csvR8/f7ZXZyxIf7HJo2bwD/zOj83MUqLrmVveKW
 6IX7WmFwgOsjMYWmbKS5E1HwNz00i9B86YjDCsUvqwyeebwe3/ze/3vxddwohDSBS43GQeak7Ye
 WvqbMrMctU0lL3VuCPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXxuPOdTUFcqLX
 l+eYv4pgEE6af9Wql715fCO9Xu7aGuZqzzH8TWxla1ySkr3/LTuTFEBXBWN1WIjT/x71vT5qW/L
 HSrv0feHQ95yeFpS4BRX25oHVt6FXQo=
X-Proofpoint-ORIG-GUID: rR5_dp66uSFgwgY60OwZ0GiAkGFqwu1c
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fedae cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: rR5_dp66uSFgwgY60OwZ0GiAkGFqwu1c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 26-12-14 07:17:22, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
