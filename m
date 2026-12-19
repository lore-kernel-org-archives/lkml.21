Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646132;
	b=xO5WCMMa1NJLTNnl8fVrZUEa/8UJXTd2et7En3Lxurifp/yzZ6nQJRt0hd3lNbkIpoND
	 kaH7iMeovvTH7coSE7hY1cRh2oMmc+qPEr1zAi5Oi+iSW3ZyqKwttIeIUe0Xl0vYeUFoQ
	 x4TygCZ3/g3qExc3pyXz1WMfR4c/gnsyITw1hAlP0TeytcsCsdqKR+0QxRCfgiWeQMEwJ
	 HlryxAOc9KW3sRUAYoYXN/mV7vI4ySiFQV6sJWmHU5uB4Pmv+RQxHn1yYjU9BiUWgCrAk
	 nMH90EwWne3neAvj6tdVcipEhRlc38cqTItWLci9x+Fq9Gs8PHqoUeInHX9r7hvI4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
	b=eQLOh/ClwGTRUtNiyLrMQkxF4c/VDG5hXaq1nQalbRmbPozOK87XHldJ354qOgpTBtPP
	 fulpwmmEKtzoUPcPPi6b1CyvzHDFtlAgLNwgbWkfWL1eoOG/zqf/KXOYxJdpsVOgGOLTU
	 TTh0k2KkXFMviaktrhDjp6JYlsdJhpTQIc8Qsm95E/Au38zjnNZnZRToEMg+XjRS5tfpS
	 bGx2bvNdZPBQIb9BYLhS2F6LfZEhPBuu5bmzSvt4DIqUNeT8RzbAno1cdkthdJ0osiHoQ
	 d2IuX9p1axlnNPaT68fueMMtMYmDKoViD4OoCt3xNCFyUbDay2DUUDUensQzTAj7kEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B0C606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B0C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N17KUNJ0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRP2I638219
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:08:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=QreJOpebm3SwmHMC
	p1twLO0ofZdn7QiFg1ur63WaTq78wDczOg/fCUEC8UnfC0QqJA20GfMaxY1wecZ1
	3LIeIsezRKo6CdcO4b030eUp2KmsIZdr3qWVTMLsfjAEyQbAxxle0Xs/rXq/BgYX
	8lwbgAHTqMzHfao8ORevYhohiWi6DzeQwQrsU8ny6ieMowhnB8XAOwfVKrDihcYs
	a1Z/d9BI3oVleps9bv12dDwM0DX+CmwZq1pM22QjpGkISa1tWHcc/omhweViJ5TM
	iOHk7OCeXr43w59QWDfaFSezMazp5gBW7sOUNKFaQXkXUgZD360v6OWxVIrz2nyj
	4XjMgw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk99t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:08:49 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so3387230eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646129; x=1798250929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=N17KUNJ0YccKGSwCpJTnnE54KeIBfVXm3LH8i+EFjgFD4ycRNG8kPt9P7cHU23mkEM
         0J584IOVrWYby5wRAg/x6LHT1UfQj4gOhlYvJ41YizkEPP7xX0lBczpZar76wfkkr9Oy
         IcSvvf59IU1E+EpQB41ymnFdI7ZmUv6dGeI09sCZHCPt99YA1NAakAGLcSWKs9myCauU
         mtomKDkT21SpICh9MXvcMRlo5L/nrifn0OJ8BM99aPRmC2G5faI7bNRlEe7CzrzIUsIj
         5Xrgmq8Rj48HUD3WVdOGHHA2kGyq0783hfmfFQvcoVUp4D0jWyAaYRj8A7KmRduQxbPp
         u0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646129; x=1798250929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=kKDURUOQn/dbEBw/Sja7/5j+PJWbLGHu2HsZTB5pZD+uG0fc8GxRNQD7cCri7HwmuB
         +EaMDiDt7j2M4i3/bVQXzuSpNdYonVfiltVZxzWQCTsKU2a/E21CTUDegFwa/qgc2QWF
         Y94lt0q+ZdRYrXUYTTv7aJKubKi5iG589DQiVAowy+aw6O/8rwcYpFCU7HtdjNRp/GGV
         Vw5I0N2CdeaQgsusccilWNOBd2bBkDug1g1GmcNN9jr62GeRKvnjZRJacg63i8fp3BKa
         we8kYBBBVXQJ85bNTDQtQVp68HtFDJq/JLmrJCyOIWsdg0YtvByiD+S67NIsiscIzOUY
         B/YA==
X-Forwarded-Encrypted: i=1; AL+hErExtVT8DcBLemTiDQQAcuuvypbw2Ce1zmuKKmedP3rANN1jAXVhtrMvfQ0v5yZ7t62NmG1AZxb+N0XUD4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO5QJP8q191jLhv3t473X/zoRc0aFx7r31zTpBxP7nXsTMekLZ
	THSEYSC16o+HbiCR3uuDJ42pOJN1tM4S6zAv23uXnN/yMMOicoUL/3pLagZ2R4vIdGOD+Nq256b
	KQ8W2uU9Pkb+CwYO//Z2f5pxf7lTLW5bfSRmCZWylr+rmJABNXBbdLBA67pJ5B2i6CAA=
X-Gm-Gg: AZFdTZewQlDsbM98MXvNdB5cM6sS7Droe5GSGJxN36uv4f1IlFYiFE5k2blJN+zCb/z
	7O/6//RvLygSAaIJMouRwmvFR05fKNlWuNKnoK0X1kvPNDhiZYdgaVF+G5e0uVONodtLKCh8788
	vIGWNtywBcK7f8Wx7otnO/4hchyWKEXy7z5/w/Lz59KNFiod+7ZgMRDy1owo/sala1Cs3awsVpB
	S9BSXxps3d4xgyGXMhr3BhcUeBGKTu7T3D/9bVzM5LN7zK5HtdLnXdt4tvcRJOnZ1F8KZ1S/QCk
	piLslWEZtYXzreCg3gvxBFHXpQTZqfpd3Mh2k+b07aT0FkgSIYCLRwRf3WLNWDW0fLTsggZSZIY
	1uPhjy7wQLnPdhRv0Cl8C63CM91fZzp1uQxEyvICQeHslw2T4jgg6keNTSBfRU0dvgijdHjKA96
	TG5pj/u3+LQoRabxQLsQ==
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200273eec.9.1797646128536;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200246eec.9.1797646128074;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm1156287eec.3.2026.12.18.18.08.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <f5673cc3-dd96-4bc4-a0ba-99a63e84fdb0@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:38:39 +0530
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
Subject: Re: [PATCH v6 6/7] wifi: ath12k: Add support for MHI bandwidth
 scaling
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        qiang.yu@oss.qualcomm.com
References: <20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com>
 <20261119-bwscale-v6-6-9a9a715fcb46@oss.qualcomm.com>
 <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OLjkQg92q7jwhUoWQggufHnfZ20pB3PJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX45TsnzPJSLbP
 bBB1RFfXj7TI3sX4ChVkUxnCnQcnY090hg6t3UjL12zTLP8exeUcK37SZk7rwrg7cHmUF2w+OZL
 n0NvuFfordLBzWtS61nXQ0gYX+l0yqm+zi+WpH+o26sMUabcq5+RLwQyClGoqpK3cnwQiZLeGvD
 CXUJE/LjtaotM+fBVb79ZfYwWCHvlzoP7Yve0s5E8GmVt7JZLEuhdycNeH59DSyd+vbGEIKDToH
 /K4m/DOhzI90rCzC68peD/qs+RV1MlVlc8VqXn/R5bJh68eVcUyy8KyeHtbR0mNKkuv80ng4cr6
 RIxCYRXmiQ227eMIZb17DWiyaoCKpJ5pNyHyLZ8a7wYo7s6IgAIbHNSh1lh2sKsdRvl13vDwa7A
 ladDQCrXir242RFr84FToPg1Ty1vzyIwoiDVLFB0HSbWajz5Yr09brTb7WdzOOZaRoQhUMrGwCL
 UFsqwZRRCuSWmlI3hQw==
X-Proofpoint-ORIG-GUID: OLjkQg92q7jwhUoWQggufHnfZ20pB3PJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXyG8h6xAj/lTC
 2J5G35mv29uIBwljovO0ARHIn+NBLa35UZBk4yjzi3k6Kkv96DuLcdzysOIhHGS4AWbqC5oOZOZ
 O3dpy0A06fLa2cbC5RHGtQ4c8gEYPHU=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25e731 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=592zgw9_dL0iBQcN60QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008



On 11/23/2026 9:02 PM, Konrad Dybcio wrote:
> On 11/19/26 1:56 PM, Krishna Chaitanya Chundru wrote:
>> Add support for MHI bandwidth scaling, which reduces power consumption
>> if WLAN operates with lower bandwidth. This is only enabled for WCN7850.
> Curiosity, not necessarily a blocker - do other ath12k chips also support
> it?
It supports, we didn't enable it because we didn't test them.

- Krishna Chaitanya.
> Konrad

