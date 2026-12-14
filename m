Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251822;
	b=DJPdcwYvLy2SARWULWdbMqm+z81/4Pn1i3h0bzzDpifSD7NAbB6DA6Ql6Jr9Vjt1vxHL
	 iHDQTInjT3wM+KKcCNdXejepo4v9MeDUf3XDCmVuA7bgPxzRe4WOEWInseUcNRqSXz/oq
	 9nT3xHJTu7EYacLxkexhlKdt9w7IZ5zGn3kAp0UC9CBifj/eLyN1nSqkOfR6V/zaJFgIs
	 7qgU9EazLlE55MFMtFSGQhab8NU5BqTdXzz758Qk5SXKecHxsOdEHiyrGjmXQPzh5vf5Z
	 eUeJfGQLOHnj/nR9wffefzjmE+qf08dDf96ZBt0Xs0XZAqlwcnuDVCAOEVmPkDo4lsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
	b=4EYoJIyw6vg8xAjJItqomCVPV2CwoOTZODhPRCClXaA1+BkI9myxaChz+F14wi5OGIXd
	 rYetCzIh6SdUak3Rbuu2wkjX2MGpk9XtM3sBA00hAWvm+nrRLAWl+1xDQSOn5ix2cxocL
	 Wy+V+A6qlDqPBQtovac+/PgczmjHDPKY4WAdmitxiCLzL4pwP+d6vDYy11sLXa8peWpkV
	 n/vV6y91j70EvQ3Wl5iTneqpqcA6JmyASojmycd+tTmHEoMhsb2T36q2otGSczjj+z+0Y
	 KYvuDTj8iAX38FyGdjJY6Vn/OOKFTIANRagBFdR39VJVQzFxvLPTa5lpiE/A8PUI4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dp82Xf76;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVLlG+2i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEDC606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEDC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dp82Xf76;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVLlG+2i
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHwfS040272
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2xuCsuF7vltBm0do+qUPWEcB
	SWKddgIoYz/nsR129jI=; b=dp82Xf76LTaEWMDd71akcWC9tPckGU9IWi/NSW+d
	ddxmQ8gocsLpb4HKjju/TSPetoAYg/LAGDRX+eHM6MwvH1cnw2yKRNPdFOCAwGUe
	s/ZJVyuH0LO5lWw9+WBoTAP1AR6E5a9levIji2NWcRRhNNz5+jVPG1WWjWYrYl9J
	uIwujkLB4e651K/0VwwfmZ6GuwHd649ZkPPWc4/lIttsIQX5hJwTolwjDga+YoIq
	qxv2usd0HdYKteHYAmXhlFqAMGfoQ3MToC/i027xvmFesJrTZH1ymjvb2BOLSIla
	Cb4aUD38ZZLValT4GXqI1I3A1/njWJNzoFm/932vulR0Rg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gtr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363b06bcb2so65693751cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251820; x=1797856620; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
        b=AVLlG+2iQf6kTHoSJEYVXw42dObXluD6Rk082DMu4goLWsvqn4fx+k2FgDjvJO76k3
         c56txWH2fCv86Zq/6iTuMqSu2DA+78Cx7qqkS+/FZeoVr0ZRLqKnztG1Sxrp2NNDEQB3
         QFl1B2u+trmyyeZXQSzkqSxviqTgI49CAHOEzyVqjLVASdribGd+XF3YstG1LonsehTw
         pebnzIiqXFP9RCl9tVSIdZ/QgGOL+XEQYZO4jbIqgP+NHbpv+Buj5Ch53/h6k9WdA401
         FtGHHoVMnTyBdUpnqm27Ixw2Px6WrJYvml1DZrpdzWNpYwtLvDvtjK8erziCABIv6kPP
         lLzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251820; x=1797856620;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xuCsuF7vltBm0do+qUPWEcBSWKddgIoYz/nsR129jI=;
        b=JTak0i60O75+oVu/SuVie5xPEIwdwBldL/r9Qic0OY2loam/De1ixUIS0N0GqHQVYj
         dMJVcd8Nk2ZVPxTwP0ozbzsyEHUgFIH3HuMB2DXuRkDV2OYn/Pa91KTY2GTl0DT1YMv5
         dHwvI7WktcwIiyAbmB9Oo/AQPj8RL1zexWBHtPLWqSBsG0lgPygPg0BpiFWNlyDUP9ya
         4p+Yv2dqkYJdUz/ZY3cl5qOdwYcylcZLnejiO4PmXaL1Zp8iS4ggnfK2lsuTfsH4vtjw
         /ywU4il8zNXfGUT54IWgYc3yXUJe4JfkRZQVxSNrhNi19KuLvUIn9+CZ1TFMrIM9ubNZ
         +AnA==
X-Forwarded-Encrypted: i=1; AL+hErEK4T5FkttBcVnxK8vaUetXxIyjYLtdSOK35m3eoYueUidBCgZ6K1K4TTflFlN2v9eccNLakiZxD7r3XGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z//tCwv+4A/EuPq7h/h4PvojXXwsObtcrYgh4UwnW2jyrsYgXRZ
	tJYqEn6HgsILQ5g32a2goyoJTJNWUlfcuf1UD0vnLZ9w5MNifZ4IsgmrKLqkSVV/YwKwUnnJr+Z
	L6jhVdozv9RN03y8SILdOUhAZTSP9pSaSlNMIyxk6qFEYm57gIEuCiAfXKDhIwIcmO7KsM8o0i5
	w=
X-Gm-Gg: AZFdTZc6EaXmpYkKDjehzWZHvdwPw7kPrICSDRVk2+T3P0wfp02n5g+MHhFXnquoiu9
	HJ1KzkgGUH8hTrakDc8awctPob7TyDwagExbVnRXl5BLQYdFgHWzwlvhO9Ue2SiEUht1Cg22yiQ
	lOa5eM0B0MezXPSO65l9d9wRI29UaW6OyC4Oxlpl5shsDKWsnM8RZIuIDoE75mGPB0jxMRbsyqN
	wacWs9o1Z0VgaEUAcMgdiggStVzi6KazLsV5YjpQBAS4OHp+3dNZwaTCn2n7t0KsYtuQtas2BK+
	LsAZ/3eidTQDAGaHyAuDb4B98hhwghG+dwgykXCgmchJBrhfmRsK2sD5MnDjyHsu2OTcPuE4i1W
	//SjVHK6gtOWqYHiCyZY+nhmVvYXuObEwqOuyQynrh6PcaB4R2Uii47t74LTtwiKd14rlqMz8
X-Received: by 2002:a05:622a:178a:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-55eaf7e9187mr110516781cf.69.1797251820055;
        Mon, 14 Dec 2026 04:37:00 -0800 (PST)
X-Received: by 2002:a05:622a:178a:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-55eaf7e9187mr110516341cf.69.1797251819416;
        Mon, 14 Dec 2026 04:36:59 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm361660485e9.8.2026.12.14.04.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:58 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:57 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <tyq2ws263okbo3i2y6sigufvdgiatvppel4gy2rmmzu237wcaa@fjjitd6sylwm>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fe2ed cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: qcO6ZI3lGl2TqQsk7QDmroCRCxXs4VNj
X-Proofpoint-GUID: qcO6ZI3lGl2TqQsk7QDmroCRCxXs4VNj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX5VD2hwWvS9rd
 oCn/75NEKMsk6pw5eNd/u7YdXxDishP57RT/wM0QH7xPhlgwanvf2ckhqFh97LZVJvTehW432zA
 GEoQVSw9HYWis3v1ZiStl72qszD3zg90CZZ0fkunG9ZRVrM8/sJC9W4Anr2qsMmo4nRuk7bVIsW
 JW8fl/aS2yZGfMQO+6jQ3ar74T+6x6/Fw4forX1DjtXqegTJud6tClZA/kmdKyNB95uAqKUiq/l
 RdKLHGEz7zU35iiPBSjB7WAzSkYY6DvQjjtWd80tNn6U+BfBeGRQveYdrmv2am6jQOfPBMAPbgz
 QHFoYGPPjWjl/m02W7llUd3snC/nQEoNrY1D3NBe+6Ua/GasFYkMUl2XITvJzTRQD2gtE9BSxNq
 LawL+U1V2Pg9oauRynPwHs08agFfeapdKsnNn7dIxaugN+xOH01XknHBtNorWE6TNy2P9Ag9yWC
 ja3Y+u4fsHt5Gk69KMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4m/0ngTVsPP0
 xIqoqNgAxttwMglKK2b3eaAnjPKjD2R5PyIoSCfPuogZbBWhdD5kCb37kQRuG++iZJuDZMsbuvi
 gm+qR8ODNW+vFDYAkHqLYLfKh190Wxc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:34, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
> Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
