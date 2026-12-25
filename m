Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165618;
	b=Qmb0809sqJIEkwSlkNv44ii8pNry9vX1akYkxlinlzF7pthuUdOhtcGCsvRZ7odQZzxV
	 OCQP1tbQrVTyGhF1xuk7aaiFaaln7krRTQ0J/EqeF/S2xuCheHPk79MSNnqi7+h5nnlrI
	 fIK6hDu0O6AUpVgN3MFj8MdM4U3g4GNxcGl4hdf5qC7Oja2wE2eM/OxJ7zGc4z3Ons0tY
	 XwR+VAr+KkH0gIPveYOOBnX6BDXO54lS30Hqr9Xu2HRdPzhWN/hzEsatQBdMwF2h7oDrX
	 dbxho4ckzcpxM98vS7Y7wVJ48bmZI0lHAHCPX3YleFa0ucTuRyYzgAoNkkVPAGH6nFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
	b=vrFIQVpDd/nnpDnsnv8z4fLrClsC5GfP99Cu7/TUJuQm3XzRSiLuqWrdANqwF0dfCoEa
	 N/TjeCiMYnksDmAIhhCspmL7wW/ipjmhcezPtvbHfoYedvZSpyBNEMVtHxOq+40RTl9nc
	 XelAYxciD3Od+pbX8Z0jC4QoN3meDxKrGbbwcny7ZNN9gPrAsE8xIQ9SV5aoVbgrpyqJz
	 Qjxfs1xBU6g92NIoKfHadhr+ujPTT8+Fz7orIvH1RKjKkmU8JOw4xCrH39eYF8B5JSSWJ
	 pep7PLvRnEmgK493LqxPex7LlrIFdbL/QsUmvl6lz4s2R+tIlwzDgnEmv1c/vgHG+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbR912jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVKsdy3u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE112606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE112606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbR912jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVKsdy3u
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RijD540209
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TnAIj9+nJlqkZEHKulXkv2gr
	SkUjzBz+v9wjcUeJL44=; b=SbR912jqu/YeqCL6TEgsXqh48aW9w49eRuecC8mM
	RTk5PaD953d582ExJ1YEfidr8XI3K82q3QpKGB3rBr3xIERO8E2L1KatF4pP23jZ
	Uo9jrtBtDIShaBeftTODMPisFs/GF5Vw1CR4fS37OG66T3JaliX6+9Dj1xMmaX2O
	ec+0yAG/TVxAf0bmzcjZWiVFalRT/CsfA3tCiRkGfQyc/9hM8k1Si1aA/Td40RUZ
	s4ZwI7pL7GH6rnu9PJzUEOmjAD3bh8Q16qVfL4nEEn21G6CanDKcGZdX3CI5RbaY
	a6G9Jn8hTOYtQMG++CFdYQZxDBFGuBSLxMAjpjA+8TcJKg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw7483r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:26:54 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso3313017c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165614; x=1798770414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
        b=gVKsdy3uVz6yNb3THZcqzgtyRiB16rKaDo3aSz8oicbbT5twZH0VKDhtxeCqGdf2NZ
         ooh4HHG4prnx98Cii0cXBUs1NCKvZ/qIOfpzGUT4CPWCSWbBBNGmIEVjxP0iYRMS7TeX
         JCLRwKvH2Ogdzoy6pqzt2yiaBQ9NWqRIgMSM3FMkhwtlT4woOEA9YfpTx5VtwNOaTyx6
         6K+vVrJKvRj1/XhKvHDTO5R7VuY/Zm9tovGlCHJ12QhuU7Y6Vl/cfa9lyMENd0O93VYY
         m/ln3jkbcR8simKc18NuBlNgoM3RVZjZLCZRxuVmFqquNPFlRQteijX6xZ6GlhpKJXU2
         k4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165614; x=1798770414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnAIj9+nJlqkZEHKulXkv2grSkUjzBz+v9wjcUeJL44=;
        b=vxznaxqIcL0Dr/1HV2WxctoOXcTBHOul+heCJ6RnQa3Yf1g1XFO8eRDnbDwwLJ1hMU
         nGtiAJ+iiFYy94YP9YucZ5rIxcW26pbbmE/+YhjtrWdbxtVXPqfDBArEkMKVy+uq6I+C
         9QLPULfTVe2S2ugBMA7laeE2blmix8CSrMFdp8U+WCjPNiSeElWdLsPBAi3gEUeoG8ht
         j7IjaozEqHC4wq5mF+MMA93jtV9FiHMat6PaIQjH6edQ2mFCTQp7dmr11vkbElebi1Bk
         wipp3Z5yN+TGunPVjCKdoX59Sb8hhYmcZ6Yg/GAA9d5/wI2bfextQPJc12smYdcKTkqp
         N/tA==
X-Forwarded-Encrypted: i=1; AL+hErFIbQs/xuY+qvo5NHgaZBF/u4EHjmdRu0KpZc+rY08dka7HtZnHzNaTmAgcCqRzhEp1K9uu849FLGhxu4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bsDU9y6S3fkk2GWDgNmjMKP7K/wzTGrCjjigoIZX3il2uCb8
	exMsu+WJ2hlo51PHEXPq3/uK8+yMkFqGAxt7pwcVaAb//CVqrzMBIpRFq7AMaY2yY79T1yMiqhX
	/GJoIjpG5iM3VI+NIjhyJ6bILj8NHUkePrfiZ+m/vGvdH5FdDK04669u5aOcjypFS0Sk=
X-Gm-Gg: AZFdTZdExSpAY+RfGyWYRRo0w16OzsLNfoClhfi5x53WF1hMCJ9m3zlnB9QH+JzVahB
	2A25xrbg1lFrZA2QSL8olaN7K4KSvhFPsg5AOXHoY5YEJZhdVvLf2XdbWih9AjuXX+CJVnZHfL3
	+wJYBbd3X7JFqzG8v8NH2OkZgtsMTyVYCo3MIpR5oBqPhklMOteo7WzsvPCXsfwx0Q4RXs5STsE
	ezAfNpIEjE306zaPL5q8Wu8mHwyjfpGapZC8YsxRpBdNQyhAokSIRTxIy/oo2jJ2gaYex5N60ru
	74MUKyL3G4mTubUoqZw60F7kFwSsXfWUT6L236VI6USHS2TnoJgVvU26flqb27bhMDj7FfShcBt
	SKfbDPEb9HKQcVyW5RnxomY1xD9aEzaWcXAlF5GJbegJeY8EcpB0JWZ/QtIxmYO5r5w68aD36dE
	TZWkwVwS67BY4muE819pENnT/+lw==
X-Received: by 2002:a05:701b:4184:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1c9b7db1095mr9834390c88.20.1798165613613;
        Thu, 24 Dec 2026 18:26:53 -0800 (PST)
X-Received: by 2002:a05:701b:4184:10b0:1b5:c353:7f00 with SMTP id a92af1059eb24-1c9b7db1095mr9834371c88.20.1798165613035;
        Thu, 24 Dec 2026 18:26:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm54319781c88.1.2026.12.24.18.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:26:52 -0800 (PST)
Date: Fri, 25 Dec 2026 10:26:46 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay3UZn4qcKo7HBT2@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
 <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
 <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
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
In-Reply-To: <2212ad09-a0ef-4c31-9cde-2b57a8043482@lunn.ch>
X-Proofpoint-GUID: gkjYgyTm77YZX22raH25TT1c9YUUf8NR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX5GL5ZKMNoYua
 3QK63Ikh0gP7UzkpE3yQ/J7DlBYGhf/QDM5fxwS+lnNU/XqS0bhBM9VZe0VYMTdFDSaom+E/9q8
 wXGKY2xhiFtyg6wiTyNVSoPh/91yFiCplAnQBcJsOXDAtcAPD4LUphhPHGFMlM9y9M3QRuB38ye
 NqvttCwXqrQS8soQZpNG6TH6c9LfT34EdmvkZJ/pDJU0wfcrAKOtf646Wdzow2D71Kamj1if0io
 cA625JgET9ZtB3HtdaedTU23dR15AvxFRGY6jQDPzeFVnHleDQpfIol4hW5imjTEWz22OxBAq6o
 YsOQUfk0glOlUT8tQtvEj5D69eRBEHZevguIJ7Kq48R47SZLZYS6pOVmD2El+tv9wLw+FmgmLte
 v6xNw2qXmQ4KZn816jWoat+pzt+84TClz9gl7XwkqT5BT1kStGFbeOgHrfmE9KpKqZNORxbFzRk
 Yn/aoY789bfCKcShYQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX5yCO61oQqDjz
 ZSTygtn6fvoUfVywqh2ncivfq4rv2i4DlT6CZG5aNRRji84D1kVzlAXp6gf3dnXfkOoTORd7s/e
 QjE1r1C4VHqh56FZLwQpLBs797eYxo4=
X-Proofpoint-ORIG-GUID: gkjYgyTm77YZX22raH25TT1c9YUUf8NR
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2dd46e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=3L59odn948ILZjuWtkkA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009

On Thu, Dec 24, 2026 at 04:51:26PM +0100, Andrew Lunn wrote:
> > Do you want that changed? If so, I can add a patch clearing
> > 1000baseT_Half in aqr115c_get_features() to v2.
> 
> Ideally, the PHY should indicate what it can actually do. Either by
> reading capability registers, or using the correct hard coded link
> modes.

Agreed. For AQR113C, this patch reads the capability registers.

For the PHYs using aqr115c_get_features() / aqr111_get_features(),
I don't know whether 1000BASE-T half duplex is supported. The datasheet
I have doesn't say. I don't have any of those PHYs to test. I'll leave
those as they are, unless someone with the hardware or the register
documentation can confirm.

Shawn
