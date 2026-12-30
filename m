Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615412;
	b=TMFsyxja35ZKoTkCbJ7m9RR7Lzvutas53brjL+ViKu3ILd+bmqSaxGDinh7oUKzruiy+
	 E7tQlKjr2TJIkkNNtEwBLfVb6GKTjE5mLn5AUlrPgMKJDf3JuBINrB0pXsvvsjSDSmAUg
	 +foVCosRpuV6S6PEqsldYkSTwLWzK1Une6IYqLOabOChSg17qfF/4wQ+oR6vjY+k+0hLc
	 VfDIvut3yzpkgNJh/hVcKFPalSYDDIkPJDcZ5WWkFHfDKjfWjFPWWX8EhYsyKv/h0jYaX
	 Th3y779E8XcKRcBnSrZ6tCiXy3XP1ilxSQSwVgnX4//RHg9jaFZR/lxdxHlv0Eljm2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
	b=Uu1hDZ9jcZGjNcLl9JvIExC9rsJEggJuXId2gaHuZhmyN+reUW4B+ebzoNaeiybrUJoa
	 py4iLCVDfC6e3RqBoLWkEPyy8OpHmnSxAOCqcNRYNmCqk9+ecq1e1smfyC8OsrFlXTTl/
	 7gtpQCSrp8bZ1ik3RpxoetxDhHoqez7h00l1Rnzyhf7Qc3fQ5QR8KK4fn+n9urC20Kr4e
	 qZxEDjn1ENDOdRPDArGdWwwFkQ/LhLOqWUyCsVAIjSvS4V7uROVU/FnpRlcCvo9azKWrT
	 ab9GZVX39ECdrS4tuGnGkqxi4xjCJV+cBqdxGIhefF5HwpBfTfk0dssmTmQ5/XikRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjCQv9ck;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW26yE73;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF58606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF58606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjCQv9ck;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW26yE73
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a2YG339719
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kjsAcIPL0tVAnN2TdwV3nyRp
	tZL/gqQiK0HrBOwHqGo=; b=pjCQv9ckMaT7RpEIWHdRD4D3VoBbcATvp5/d6gq7
	xtEV3J251B3DewcUwH1mE8dxQeuFg/xibBsLnEG/qdT0jbKF96MtrNZTvN0bGAC4
	qemkx7V+ibJybohxQSmxI8e1tSgVAvPMukoH1APWoTEv71wnv+QhSUXWUbNXdSbI
	hOJ2YZS8XhVTBmpdFqB5GAMfFgWu3HhNTGwyaS8RnlRrHgxUhuxifGvqe4nN0+ap
	/DbUemyhRCyZ2X0I9hjTe3Iv0IoUU1VRW2Imb7HaZGhQLGWdINKSJ264mK3Q3cO9
	Orjwfz+0OoYvv7r4cuTyhqabh/5a0InXqBq9bFz3wNx8pQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9uye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:23:20 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138f05715so6584108a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798615399; x=1799220199; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
        b=CW26yE730xMY4zz0JCr/bZuoiy4aJGMIr0XXTA+dLpcQN6/RfK8kxTRPwCScBOKUue
         ibEIfIm2UqcCSvboN93cLGL69SvgXaaBSGajdTuLmVEQI/tNj3NBntx6zMWq1ceX7HFb
         WGdE+fbj0GhTD8xb6GoNEJs5Gho/r5NkvpQH3lg726s4xdFd4OzT4FShvvF6HcyIbfyj
         ifS0PAeh3HZtjnIeEyBXVgHgxehfS6/gmZ3JSd/MfBldNgd9dhlUIMXPr0CbY3P+qEHv
         YiAgpy6xTBW+Wl1KDOXzG2Lfudc/V+PTi5Czh7dny/o07k10+CtouoLh4KIBfVMiZ3hl
         Sc4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615399; x=1799220199;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
        b=saWxVW3GTYwCwL/BUkyiHH93g6AckufswqDH/wIble3DYvTAil6y6WGD8sAGocg0O3
         DOU9V1iG4e44IsWJiiPS/eNNCwi5XBsRZpDY864ZCXV9bo3iTnz4/EBWooA+t9Qq0y16
         GHjPfIkHF+a3h3/ZL37DV4XFqYN82XAb3IEVEskf4sfj5DMq+6i4ddaT2U5O0UnvEGvS
         I+PUS2o+szPPOq/PL5bKvc5ciYCRiKzqC4MqGbvZmHdP5apUNTf4oWWzEHa8LIGXnSCQ
         hQPumxnIG9Q4zfapkUjrbytmgFiRdZiYa1BCdFmfbEqec//KTWFLEYfPL+O7n8PH0mdT
         ms/A==
X-Forwarded-Encrypted: i=1; AL+hErHe3mimy4gNHYyQvQPTCFUFvo2SxJb6EaXcqPMw2mIliGaj+TWuCVTYVkE5q4rbKvHjLw6vcEK6j2bQBfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5l2ggtFwAn/KYmsPQaCC1lhEQfdYZM1UhyeDKf0yyZd9r42D8
	NkRAT70BzgleqkYoJiYPk0DQYU4WAhrCfbzZzA51lantgsn6Hbm7E80g/a0vV7IGwhf1vgUXzZG
	ogIVdVQD/R/ckdbI0sDRf1aUT1H084Oc/ssc/hDNrRb7ujsBUNeGBygxjk7QC31UzCN0=
X-Gm-Gg: AZFdTZfjPKuPpbjpL+HSsffdqEZohNE6shGNJQb150sToK1/+RWlMdwoM0sfKE3+rB3
	RtCeBPZUGj8lVhLoSUHgezJ1m+gRGxDT5mtRN5i4HF++KEUl0paomkog8q7LlXMzOrOStG8VWY1
	DQsDHZw2xQs+jj2rrLEGAvW9VYNaeZSH5jhyAyIvh3QapKWaVcvcc3mg1NYHfxe9FRp4Phyxply
	2MUjX15+KZtoQKY5T/NlY4RxGVIBzYgfffEnE109DRz106Ad+oyfdOglcZCeEqLe+etvOley3nL
	32ciBejtsMfLgAxTlltuQ33xmMpr1MuTV/zweHLcobLY5R/RcN0BhLJE5Z/d/UMkHEUvgAh57a4
	lvy6iNqq7Rxeb7o11T3l36FP3J1fAhKNneuhHA/Ba1g0ESKTQGvsRYy5iI6B3G0J14fobhuii8k
	wH2ooDL5J2CQR44WulmlxjxOM=
X-Received: by 2002:a05:6a20:c902:b0:42e:1cc0:4542 with SMTP id adf61e73a8af0-430e01b4f4cmr24312734637.53.1798615399508;
        Tue, 29 Dec 2026 23:23:19 -0800 (PST)
X-Received: by 2002:a05:6a20:c902:b0:42e:1cc0:4542 with SMTP id adf61e73a8af0-430e01b4f4cmr24312710637.53.1798615399053;
        Tue, 29 Dec 2026 23:23:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm23119197a12.29.2026.12.29.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:23:18 -0800 (PST)
Date: Wed, 30 Dec 2026 15:23:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
        linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
        pabeni@redhat.com, hongmei.xu@oss.qualcomm.com, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from
 the PMA
Message-ID: <azSxYL0d0ou92jR6@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
 <179851225643.2435140.18089726308780788365@kernel.org>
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
In-Reply-To: <179851225643.2435140.18089726308780788365@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX3E0zO5VjtNIv
 Nh3b9mwF+FUu+JqYXUgq+cRK0JY1o2k2ljLVB+wfN0PcjRK+Mnvtq39qRjggwwJXz0ZKXWn1ciq
 jvVqrOL9VDA4zSoxauvLCnFMcgva5SA=
X-Proofpoint-ORIG-GUID: twD-s_SmJKGOTPll9iui7bC5wLe5Dgaj
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34b168 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=nGvx34MLXVsCRFXr9EAA:9 a=CjuIK1q_8ugA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX55H8khsQrv0w
 i5CyXHKBN4cVCSdE/CZN0fmgA1M7bWi7YUlX5jfvqhwdyoJV/eGaiscWL1l580puKT45SXBX1Wj
 6Gsv3UMqxRV6GipqX5MRC+c5F4zIEObp3gHGrrzHMtAP4e6V7nDvg5d9RrpEFwHM0Fs7vJ9l+IE
 Yt2UrniseS8Cms7WVQnvHY0seQW+Aka7OdNZ+9MBZmKb2EI71sucZdqZkNbDfU1b7aQhr63O0OP
 kPeTxdU8rcyhj3LrrjOpuigclDmwsTLX3/r5aq2QvFRH+lAKp3hA0cbEjblViXMBARLpQWtj30x
 +6SkGdinTq1JbOlgpUDQJIi7lLtw/rhvPMn70jKyoUFUqk0qBpOqewTO/yQCuH4UqU3+mEzh3Lk
 XUePsekUhe5G5Boty9YdP/6Om/idVyZdBHUBlDMUB31j08l7nbaECOJxs+BpKPF7OHdOcJGbgMN
 +imdcccKGyTBUz/Wd1w==
X-Proofpoint-GUID: twD-s_SmJKGOTPll9iui7bC5wLe5Dgaj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300029

On Tue, Dec 29, 2026 at 02:44:16AM +0000, netdev-bot+sashiko@kernel.org wrote:

[...]

> Should the three backplane bits be cleared after the PMA read, or the new
> modes be described and justified in the commit message?

1.11 does also report 1000BASE-KX, 10GBASE-KX4 and 10GBASE-KR. The
driver only supports the BASE-T MDI, and aqr_config_aneg() can only
advertise BASE-T modes, so v3 will clear them after the PMA read and
say so in the commit message.

> The old list also provided ETHTOOL_LINK_MODE_MII_BIT through
> phy_gbit_features. Only TP is kept here, and the commit message doesn't
> mention MII being dropped. Is that intended?

Yes. The PHY has no MII port, and the PMA read doesn't set it, as for
the other Aquantia PHYs that use it. I'll mention it in the commit
message.

pw-bot: cr

Shawn
