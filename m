Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845315;
	b=FfkeBoea1X1VXwIvz/9/lw1YIwTNBzcO9NlfmPtCv/7GaM+R4CJo9oOlfEYaM7dRkck/
	 4aJNP1UPA/tiG3DfcDR+TB8k5YZYew330xIwqtDUTo5BMwVWn5Bk8hgIZIcZgd9VPGpJJ
	 kEPwMEQuK5Z3fDRS+n/wtnVYh4VuVuKvgp2+595abpR7omFLD7KgTtazaus97WedhNJdi
	 jQMbG61fvIxjH053jy76+A9736fCWSXePPy9YB04PVswtxa8F78r+4keqHiyVYp3JnzVh
	 9Sjfk6pu3+k1rv+kBjCN64GDESOfa/K14vppClxOUKwiXvNQ2NKN8IKQjo/62gIuGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
	b=LiZ5GqOJe+6HVg7nCRaYjrIhuZc9G8U8IGi/ZGLohh3Dm/U0PUNG1qgoRGrbumPIS+ry
	 GmdvuYSydQu1OUCLnE/IBLoJkFEN/ob6fdWI+egWBlllrM9eemchKXygtwnjdiwaR0fE1
	 Q2HKV22nhB5D7JeYwOHHeP/lprH8kaLfRkx74UHwRhTcrAEqVA9tI5LSV5o0SSBpJJ3Jl
	 g9CAQGC54VhrASztU7FtI3uZCJ6FgN1dgumHlLPWw5JQ2wrZ0CbxvbR/jqZiBjlv5boo6
	 DIh69x9wb3s0NN7oVpDi21wFGUOOvynjXS///j5emrfZipWl/19XIFPQwsYEc0oiiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUswJrY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ep7vqD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF644606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF644606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUswJrY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ep7vqD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL97Cgu1559277
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2hG/0pvEg5TXzAZ0ilOlLRh/
	muHL2XwD4uWLE/5ZGcc=; b=iUswJrY8xhGLSlHDgTTWGXExd1p7i3NSNUC7an6n
	/YNr+y9D7rVBwgICX4UUi8joPa7OoGBa0X6k8aUBWeHzMnP36qvY+NOWDQTJHsLM
	qU7/2Km8t8/xceSvOr50e7dN67Mz+qwqNHOUK1hf5auUWrb+IVE3keWQ+7PlK/lN
	mgjgGY8TZ48wBmIgDRXgFIDmdU5lRfhY0q8Df7Vde4J7+zuHpnd5bQZIJ63RXSfc
	TFNG1H5Bl18VLvtaIDMn8xClQjrpVW83NbqBvQKQcPRfW63aPvyMJUAufsakl26l
	VSzUELS9gD2j1ZERdqoUz0gjuqTLEKjvSrTgbJScFRUXzg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg2fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:33 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so3119159c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845313; x=1798450113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
        b=P9ep7vqDdG06ucO3TKbf9ISNHew8gYJf+o+iudZIWgQMWn2RLNsdXNoKrVbO4uWh+U
         UXBpW/7uK+I+6Qgw6wqSQeMjNVrmB0TmjayR45i6H8Q1iEPXyOwZ2d/4aTHc7s7dfDeB
         9J9rzakHlPzkeXx8P06mcqr/CZNs+PdDOe7hwHFnipsZBRxbxL5/jI6hCLcSWa8DwPaU
         YvGLTJWzJvMmJ0SZ1YGvszGkFKRg1egiE6fjhDTI+WHWLrqJWRMi1LsOBCneR+LRgSSP
         UP5IpJDJmclQvXQHQ00u2cp+keCY83zCuMwAib03WgFsduG81S99LwWhoFvlhgZx9Qcx
         xn7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845313; x=1798450113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
        b=O358TtwSrEJ1WaeyeuTLGC3LfRWkV65Y5WkfQz4mu6l8owutGIHA8hz0Yh+bWM2Te3
         +b18yJS0RkinG5zLL5RNYwUu6zTjKpunpZGh7s8MTimCTyMM0YXVnhY0oUvi/gzd79un
         NP+m8v9qeR7xcLFB75KfljjQ0jlp8I289s8CN520KwYEYczrr+2I385p10+r9JgwC00j
         L51W7tH0sKy0W2/Xta0y+I5FziM/nHHK4V/r7QHoISHaC4875Z281uCc5kDBkKQnrO5N
         wzn6s64iPL2hibQqUZOZFJcZemXXsun/ZU9/vo9KeKdOIM2A+gjTqSwbny7HZUHTSQB4
         t04g==
X-Forwarded-Encrypted: i=1; AL+hErGSdiG1jcmXXOagxkLzzsNgwLjppnRQi3373m3iMC56Twrx7Xeva+FRaKDnhfcNdS9svlTjhUsRiggwtvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaubiEH7cgwBXRdz0HSscQZjObW7gmxfKmQoCb7sXrCfILT2az
	HBQXeGVGd3/x1lhLIwyFhNNTRTjeVxi7PpJXJwFhR1X6HTCN29NrhTUJAhoCMnbdk0DNYPTeM0T
	C7jJOr9usHXaNmEO/28gq1uOMx/v8MgyI7cZt9q32TXNdmc+xEVvK348DhQ33QsDQ/zU=
X-Gm-Gg: AZFdTZcAvxv10k3jcq1GeU1tFxAdCFtSYMRkhV6SpPGfma2DaHPSghWG+8jtOvf0YO1
	tF9y0EpW+K6o7Hv5PWilMtCW1WIzu/Sr7SRlPBNlb72FdycrhUBvLYb4lESKr3q4rp/imd1a+tB
	9VAjcAA/R9TymKTDMFqryfrPSmLaBuI8s+QWFWEe+vxHlGBlcwyq45Mn5xcVwNTZjkqjuX+xr1K
	/QaJDQxG6kC4YGyICUK5p880iylKvGu8b158U5Ai025oI1mJcI20SqW1TZzsXYnXPXzvw60BOrz
	bFA63m6ng3NOw3xb9VOBoM2XjqwehOt6rm8GL6iD24aZf8pxC4TKqOpEyfwgTaqMQYu6FHLYkqk
	/4Ulmdc8W+TBsPWnVv9+ezHpIDiEMJ/5BWH8TEXT/ws1hU0NBx0ldnO/myuXQYPuksfSMItiYcM
	ps9x1V+6J/FBcQJGvShkIfeRzPZA==
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c15152aa5emr9427759c88.32.1797845312588;
        Mon, 21 Dec 2026 01:28:32 -0800 (PST)
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c15152aa5emr9427729c88.32.1797845311937;
        Mon, 21 Dec 2026 01:28:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm22081517c88.12.2026.12.21.01.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:28:31 -0800 (PST)
Date: Mon, 21 Dec 2026 17:28:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Message-ID: <ayjxOVxyeoL_RlCB@QCOM-aGQu4IUr3Y>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28f141 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h0-5A9aEHOBIcx5HuEAA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: K1tSXRXrjQLyQDkCp7KQeei2NcWozs2J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3P0OuEGVjfwW
 bcKE1xIkzWP704yKkVIqKivRYp9NZpUHc2iIcaiHOamf9zrV75vGC1a91r/PqM+clswFuQQ2CIK
 e6R45UnfbOPDBci9ydV+5FlAubRkJcG6NIuOELdXLwiLzBaGvquBSG8gs3wOItkFTHLy/z5F1B8
 mTBHiN+LqdP/W9h63BhElpH6kfH+3p2Tj5ooevEn7VpWKEDuV3s3tVw0mbpcCFcXKWcMEJshOKF
 fVrJUM1uCxZliIjy321Jbd+NwhJwGnMHbs+TXJeIo1lOCJe1Q173bmxd7J0q914oERakAgsMGfN
 QmzbZrKYVdcf/JKqngcqtw8nydPG7IC2FEFHNO4OKj5sjfgW1YK0LLsp7Ft4j5O8uNpKNqbuoqB
 sfgw8T00TCYVlAtGdZ3YadIL48W0utlxOrEWAkdez7VkwIll0ri/UTyVGrXxEBZnxOJBOR/K9xs
 CV02v+eAYJhHUMqR+iA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3f9+PlI7B0W3
 CRrsND35N6TTWPreZhOaEV+ocLh8AvJDKkvgn0E6XyOmZ5tPx5dHoemqoD/PE4TJv3Ib6d+5KDl
 IFGAl92MiKLQnECHfEVKyAb6L2kHZhQ=
X-Proofpoint-GUID: K1tSXRXrjQLyQDkCp7KQeei2NcWozs2J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On Mon, Dec 21, 2026 at 12:21:19PM +0800, Shawn Guo wrote:
> Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
> enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
> resources owned by ADSP0, which the remoteproc driver handles from the
> per-instance compatibles, so no extra DT property is needed.
> 
> Dependencies:
> - [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
>   https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
> - [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
>   https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
> - [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
>   https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/
> 
> Changes in v2:
> - Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
> - Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
>   ADSP2 is not available on "AD" SKUs
> - Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Disregard it. Sorry for the noise!

Shawn
