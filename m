Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951206;
	b=bPycQ1nzCLP23kYlHKhG6IulgbXt62QgmUnlYAX7KkDpZDPmm47Gd6RmV4mvWyfVeTjx
	 hqcffn+115Vo1Ymnpa2KY83wMKTEwUn6mPFXqjMsAWXneG7672KReDmJVb10J2YdX4rg7
	 kIOfEteLvYIOrwHrVF3xDOBToE+ilBHvhgFvLg456dcVyz2TjeCB5+uw703ktwBj2znTe
	 qAyLaJr3MM3ZXnDXZF+yk1KOM+JlJn5wbb+Ui5P+O/TJLUQpXV13fdAi3YBmpdXRcum5p
	 YHHlf+NWcm8h+mvmhtDt1X9vLC634tBdsTbEyMsBxT5Bbnr41g4krL30m3PzGQlyz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
	b=mJx7TuRNNnCUzCFMc2o9Y+NxiMj2mL2GbB3kXlGns1mlB7lyleeYPOf7s1dimN3CPMq7
	 Nd3lC5IvAO9ZUGWcGYMmlZC8lv1g8H7A/frlOg3xGKBFEN9xO6bqezyRRjIGK9CYPrXbH
	 9/9z99JNRQHUFNs33/j48r1rZph/lfYLEBNuJ7MKIBKr1vheGG/rtl89dmidf/WjjCVOE
	 Y3AstJL6C7A/BUkTQ4PAILahZ7jpiu5jSOIVbBtBSAxOL20VpfCuNVUayJEZkTBzzwQ6L
	 YJLx5MDEG0BCdA2olNcwqlPkqFZwWH0xOU+3swFoqj4tqIfN+mtIZkGCcwH8Lyv/ACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DBD606A684
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DBD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dD946kse
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELZ4t465067
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IJ+TNmiYT8YvAdQWZJXADRu8
	RsAed/jdJLwfG/HL9iE=; b=A+4JoxN0O9WqPCh5Moupqt6mGRcFchwQXJreyrZW
	9SOo6DMq9vtY7vXyYrAGbylMyN7RrxWExoC1ZDU6b8G9gesUS7i03MJZ7ZNrPZoW
	7meC6CpnVQQAMNWCNzVBDgFDg/b8ukgwTeFYs7LaI0ZHr/AUvKnsUZnNjZMAWJ6H
	JedxHmksdspa41MLTS+/JVKkHscAa0N1WNVk3OcCDY6+js/2C0Y8PbHIly3g6VRd
	4bJliJUyk5yC7JITWNhx95M0/0QcS/BpRWGG3JmDFcN6FJ3bAQqb/5qoQXBg9yen
	klfHIdLUfMCzpTVwT4YVvYQvBn19mMyv7BB98+d7qWjL9Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thn6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so119900685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951204; x=1798556004; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=dD946kseTZ4piXTF5xjzjkyLq06/oNNPzljCgcB5arpd1wGjASMnBPEJ3N3gQjNUam
         ZNe4gXrEVvumipQIVCrC1081Cv9KNCizOCcUueovlFn5uGjPZJsr0O9W9iGmJGNBwjaw
         +we3cM+j8DKzPZrsw6dGUwshgWzZE1rRsMCu83hSCNvG3VulgCrQfSnjq95DaEDIcWmF
         lFTjKJ+tVY4JJj1NFGbTNvkusPbKmr6UZ/UmSk0mCw4p8+PJdElV8kq/yeHoF65uD2UG
         Tw9XPvECuHgGzV81EF5cMtagQwGNzkSFzvo20JZZIbfDVJmkt9d/FASA6+DD3CEBMvnw
         z1Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=X8nmC+6yJIlZRP412X/8lBTtxE6Lyctvf9CUpIZ8DsuY/oYwEHIRmC9avcWaX4k540
         Wb4UEmQUe6hEHNcMrj3x5VVe9VK4/XIomHmQ/4B8+D+X/sN4726nU6lo1M3Bsvf6R/E5
         jXgo0/FTqBSomnNQB0aT3hp02OYu/WP6RmSCEN9SfgfdoY0MD7iX5d31l3vC3KBGA+S3
         ieCQjpdZ3n2iXPOOAv0vXzOuoPWqUInpoxHXwTjzyXrHsslejqt8JmQEBKL5MU7dVX1X
         XG/v6O8RPVpMIYJqsmaEv9Bu4giHYx/m5lC8gy3oqY7SQG8TvcGwIJs2WsTatUIPdymP
         J1tA==
X-Forwarded-Encrypted: i=1; AL+hErHsjuUqaAp8CWJq1zpRhidLNSwu2iUcJf+gQdvfOKtXptD2Ly8YhEtdJz9KnqpiHrgQXhJyjFykZ9gltk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSanSWvHp6+yNOmd9zUD7pm5SCtl3gIdxqjApELWfVLfrF5WfG
	lLbKun6Zsrg7RI/DgW6YuoBN2cVeRO1iG52kj4uq1z7FU1PNpld4UNXAHjeZGsMvIRuKVJw96GQ
	/0XfpzvRcwkJOwvXHEQCmRY+cnUaHrmPqIA17wLBxfKAAAQg3ajRoF2akxQjaAkcZayg=
X-Gm-Gg: AZFdTZeLR6qOfvod+loKA+UH0pJFEcZHTHODiNsneNRfHmgPiKJ5GW5hrlWkPaeYlsu
	VAhXsIOxTpUdKXEjrCuedzzzYsCpO99ZCzdIZ8SzJOduosIg3GHk/saV9vi3VEOpkHVSR6D2G2f
	t5cat4J+cTj8mpkFqsCi2SNRtz3RDaQJCEpqoFtQtBkifQbM9OKfdP888XXUfpEivGQtlRv8Nbi
	gIvwMB/VVerHfpWqxChNSnQ7Ve4bMJNqRGwqEdB72bVbLgx7RBUA6EBfSDP0PrcZUuEqSk5dyAz
	K7HrMj1Q+ls2Fgo7/rrryVebzPj51ntIHN7kHeciX0h8z26hZKsaMsVomZTRwdmLSIXacefDI/Z
	poQFoBnmwvZaWabWruflSpLpY5mNXhsefVfkupaZ/uAfSmT7UcTyHtWfVybrRXHsjIv25wz/WeB
	y8mHjb2iZW4bd18wUfo/GKRL3ZzBDTeLudHo7+SWwbeGN6fmqVOJ7AuUwsJ9mRCS4bOuRgkJYO
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396872685a.22.1797951204315;
        Tue, 22 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396867385a.22.1797951203846;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1241272e87.19.2026.12.22.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:22 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Message-ID: <q7y4qzjnmtl5eopwskgzhrlwfvumr2igw3pmcyi3s247eu5qt5@6zwix2rxd5lx>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX4iW+oVDl1NYE
 rc+IykknLzRtXuq++LsYS+78TPNo+k54cFDeo09W0RV5Hu7fJ0aGwFShNynOHSlMZwgInk/87UZ
 dI1Ri+UildIG0BIRI35NrgM3K7en5mE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX/eapvsC3Y7aY
 hgk2Q5vyDcZrmC8snm7ciShCegjkyxRwUjpOTXVfJTM5+Sb0m/YnljM/1KOkr5IVPPtueHew7t9
 T//vVy/2Lq/PPLjsoiYV1uCxe5gA0sosMYR3F15P2/bZFz5bNg1yje3JhPRQ05gXYslODfN6Dpo
 94j+6HPTJvjXQMEaefJPA0sShXhlp+jKZQwWvLzsEIyqK/O4WNhK+EHh0N5WqfNgBURMRkcsEoQ
 /qtTpzJv2uENbk3DpKeTBukwWL4ngkVD8VbI3BUwL56PZogDKcbCCkdJ/LmlSeFtKed7OEwoaho
 wnzeI5wYqftFp990Ti/5i1If4jtycIlR88TUYZ6kpnvXZf+aiGooLu8muLZdencKLyPTyRbsA37
 9s+dA4sN/U3urlGBLUkdV0JK8Nl83bpXmLYlhmdwoEJHTVRIcPaWixwgRdutCRJlU/p8K8rjNfL
 FKYTi6RF76wX3pcbmIA==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8ee5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: r0I_b1W8v1vEyQlWSpZ4jqSPh9-5_DBk
X-Proofpoint-ORIG-GUID: r0I_b1W8v1vEyQlWSpZ4jqSPh9-5_DBk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:21PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
>  1 file changed, 101 insertions(+), 3 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
