Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912581;
	b=I7hT27wbY3T45Q2iwaHa80BwHJElKw+lKYVk+BVyMba1yschMUfMwQAJtPE0aKnPwdqW
	 tkkRMo5Ns1R7XGkVZk/KymzrleoBrZEt80o9CV473kY/lBkaXl6RX1lj7aw0KpDfSJSOk
	 CMv/DN8vJphy/vmI9w2tKnkgwVjQ9W5Pbp0YxBap0/7804p+s8iHkpppYpzt7/YCNaLc9
	 g146oNKNckJcYsuH5uIHx1JPKpJDCzD5oEAzbGbCUuCpYrqWqBYE2gppDfc5P/PPyjIyn
	 LUWqwjqsdQFIFdWkGZrzC4FLshreQ6H0ezZ3F2eKou2fUDZAErSgFq/TMjQWieHt+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
	b=0Cujeqc01y+u4Ux78qj4oXD/9BzFvUIp33LfvXivi6eKdBuGNpOVIp3pg1oS2qhPKlM/
	 N3KyxqvRy79Mu/2POUquyf/SzuA7pziTv+VeFhz0n87pAlb4J7lz9nJ1hE+K8kZrwgmU9
	 fLq/q1kFnkCzRQ7W4bqpP4A3MkEST3l76NqRz4lpMXP3UF2soIVXabV36jYWm+0yjhPH+
	 e7KdNRgn7jDEYifGGC35dWbmLeBEhXVtbJKDNQ0LhcUg9inTGFAw309jd8xggiHssxwGx
	 J5L7Kd6jJWP+bjIPURWTX0Yj5y7hGT7PH5spBMrg9uW+wP57DT1YjwtoyXx08KGdLJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD85606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADNF3K3178419
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=; b=MTGdztvMPbMaHuPD
	8vNWtC62LmvSVTbf1tnCVx0it3UM2BWGZuGhxQLSTz67sm4KbonqK9xeWOlF2wVz
	rMWOcH3mCZMJVXeWOIRfZIxKUeWKsVgqaT9c9VUAz2tA4W+MK9mANtmipNePTQ6b
	+ZTyAjOwxawyivQ5lUmVE6uFFisPc4ml44b6w6+1/9buOfRiCNNzOFnoIg7SsBWX
	F1clo9Ei3sTPVq/f3aHjeSpAGwqHCg4WyCxUIVG1VhfdERtPYIPloEfVdh03Y0ok
	ZcLuF/vlP3147cFE/D/+i5qqQWmMhVAXgOtHhoANtXrGNFsjlnkgeN32ZMMG+404
	3n2g1w==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8hhmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-869553205a7so2524467b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912579; x=1797517379; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=X7lGz8ut4j4YDiVG7wqG5jyg+PLXk9C/r6qmU4LogbKLn65NV5D5AMPoAkcvCScsvQ
         ioHArmIT1sHM+RNssPiCM8okutNSC4rbNE1bdR62IEvGxdJciZoiOIe9/XZKJPdt19v3
         8DZZsVCa4LKwyvFQbZ16j+UHozR2mcrxzKRKGN8WSU+nsGsR81gozsoUBHXi+fBxbTjW
         2D/aF4o9ZPZONKq/p1wmBKNeIjfCB8yukUSsOUnMZw47DZWqB7VIMgBkeEBIggMryiR+
         l2FpPL/IOx+Vv6bM3XL//H6z2GPr3yXfMF+TdZTuRyMAyAeWyecsVa3QL6cjmcr1f2hM
         Ynzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912579; x=1797517379;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=pYmutze5cE+EatuH7i0yFRTHjT/u/6pQy9NuyOjufuqUtdSl1uT4+agA0a4uSscCZA
         ti1f1BN/wqOQz8c6bmo+iNGpaYIE14gjBubLxVIbf7E45IynagVwKNyehdExdpG09w67
         BqAXz5ddTtlDTsYfsnfnP9zjbVZq4oqv9G48Bib2HlGsIuDruyPs/2a9e9pxkUchKAm3
         SELT+6xRHSNrFtZAunWX8/gwKmOthpxrx8bawmfm/NWcEDE16uKxPXeroa1q4d509SsS
         NQDGrXKMFJJE1bzVEvM+3mD+O5JSHDHvnFFpUcsYF4FFf1N4/1FRd5+AFylw5/XkDYyS
         1J0Q==
X-Forwarded-Encrypted: i=1; AL+hErHvG9LIUyxD7aWTRBL0EX6Hn0NKlo9NtcjT6OTjWx6aHGZUCagmiZIlLNSEjZaZ0cEFRI1FFEq9xwtJI/4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bvlSJg5rj99ZQgOaw7HaoHXAMvhVcKoFcanaCkvMi3OCVz1mB
	z5KcjFIGpX2K+NbyDg5qEwek4UnCHL9tmoRT5oyzVbEBnqshzgiSf22E1NvgBWr/KdYS6pJOMY+
	KSt5DnhQS1s3PZ3ACSRF0Iatb5NhDuRi/iknydgQ7TxBIjrR0F+iitNSo0oHIcRg2cWM=
X-Gm-Gg: AZFdTZcgrFpd9DjQvbUDgW+ebZP+r67pKfl+xcze2YDXXLMrCRAspvG06RMgtOsjKS+
	O6biD0phmtPXjuZrfp4P+ptES1gWJyxLGlJs2cQicx4MYuAaTrLd9jPVXezU21gPmodXK9YsgRR
	M5CHs1d5VqcdL4yjLLD9H43qKqLkzhQK9nW3GM+PzObkU0khKvvZvaWkxzTF39FwVpmXm6J3xSM
	lV8UfZdbTuj4Ent1XGAk1hVzI4CYE9pLm8ikfDl8o8faUYSiIvwhJYZIp6bjA9Ym+/nbPwoPmbX
	NK/kq8vdehkOzVqA8/+d5rPUK/Wl1CU2K58jObJe4YeQqfxvfC7aYGpu4R/zgKvW0F80LSRfEu7
	B29ayoNfQGsfWsMow9Ln7Bj3dN4Ru2mngoWiRycdEMeZa8fuNSi4pFH8W57udjWD/CFdh1JULek
	rB3EnFkMMRUz9Ttk1KfCl8rsaHWckN986lajnGj3NBGMii
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851827b3.8.1796912579028;
        Thu, 10 Dec 2026 06:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851677b3.8.1796912578457;
        Thu, 10 Dec 2026 06:22:58 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cc74esm24539717b3.32.2026.12.10.06.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:22:56 -0000
Message-ID: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ab5c4 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=orrYEcdjCWz63NzwMQgA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: RP4ss1hgBf5M1mvVf7rvs9OPmqxYFLtq
X-Proofpoint-ORIG-GUID: RP4ss1hgBf5M1mvVf7rvs9OPmqxYFLtq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX0t8QOYvqG2rH
 eTRVljhTg45nWuLgXZpOPYfKBYjs07HYy+s5YneiDTYE9GCb6y48juRPcLQq7SegQRiX0FbGEyq
 UoSR9+1hWzIEJdYfEt/omE5OGfXCYn84rxIyOTh0TOaLlTaiDmF7LyFfoVmFy+al7RBUs87ZijU
 sWq9NDv+go9bS4+RmBHLcvW1TzIOlB1qDlvtpN5/3qawm7cJQCf+IP/gPZC9uLu1lxcBV5BPmxQ
 yzpcf6Qd/tk77fBUeUBH6Ioat9LiVC+LVItIg4YWvT2w3iJed/DNMjZmrRrh92iZvPQBbT9fIu7
 HYaKYnaxTn8khjZny/j+fee0ywlsh9c+dOrhnnX3EM0QJuyw60UoS+xT5kr1bSen93I+VamvpED
 dczmfpWS0FbS+VKO4O88hEfyFR/wZVN/1E9PhmyCNKXKlr3oSlBVtkXTLiOxWlUEhmwKCMxhFH2
 6clLiOa/Owax28sSFxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2jiOrzW3VXPz
 fveZ3bYtyBcBjjrCK+qzFtMGlkO7ZWhp0gXmUqLk8wnqpaFmHIKWdV2yt9bzji8yuUsBIkf8cEv
 YkiZL6aQIQx0ie89fnWGKfSZuaEY5lQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
> Hawi and Maili SoC's.

Tested on the Maili MTP on next-20261202 with this series, the CSI-2
PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
and colour bar patterns as expected. The CSIPHY and sensor path, the
lite blocks and the CSID clock scaling were not exercised.

Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
September version no longer matches these bindings (top region, node
name, tpg and csiphy_rx names).

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Maili MTP (TPG)
