Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582743;
	b=oxSopiWClpNg4knDP5K2BlRhguGtlMmD3rydf7AWAETJ6QqcBHYtQPpPHudzir0po+6h
	 oaWzhd8zGrkrJgFdeSzdIKEEsPVX+5/S5j2/OAgC5u4u+pBD9AgiSy/HwshpLs6TocBvv
	 nJ+sV8oSMlZ9+XABrISz443m1EAf1HO2yYNnF211S6hBIcGOHIG6m3MTrmdpduUYZWwDa
	 cValHKDiJOkwKH2vSYQ60zj9pXaOGf+UrfhRTh/eD/1AjOkeeagi3gam6IlxbKMMuzTbV
	 pJFlJLOsBM2Zqjd7KlbwP59xZovvmcXNaATyqRTSrg9s0FecGfJ3QJMijQPVUMr73JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
	b=ZGeky4UfiJywcuo6LQ0+JL+KTrixffxduEY5hioMFMkQa8YrKr+9kHx2jMdEv9waVgGm
	 BPULhcflV8wyg9boDI450AmTs7VhPnWnoCSkph/DfGm3cUZYTBrnX+4ujL7YldfeMcXVp
	 dQ4vW8V22fpqt5d8qZpCH5hQNNqdjYRa+fVPp987TGZLEhD+QXsLdaHEUY0+XMvDaSYS+
	 QT7PW3AG9o+OdHKQZFTQd5c3FgsK69LRXXCGKvuGN3Zp9wFAH1+tKJSHrpoYnKSepdVTO
	 1So+/0M5HZoL0w4yXfgWfxxQXHfxixG8aXWH7MJublQLl6CNEDX2gDUYsL9AQZA57bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3UsNpY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3YTHc9O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA91606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA91606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3UsNpY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3YTHc9O
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PuEW3125119
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=; b=aZ3UsNpYIcxf46lH
	cGM+hmgBumWz2UpMgexO1ixBXnMU/GwkSMZ1VxHGxowB0YPMhbnzxlCvDczDYOpZ
	uiyyictOQVVKvKh8v+GCigaE42ieySWKWmKb6DT4uCwRtTzsnCB0+DVfKEZzBlWV
	OLkLF7pX7YifX8vAUZRly2GwQ98mCjCIfCZr9gupx1SIw0UG7MHO4sY864afIw3C
	A+XfQQJWFrRxhwGJqm8G8V8i6p1VzF3Ey5F0DVZgxZRIDNkP0X6slG56hXTKjTSo
	gpqBRyL4I9CXa9wBS+JdGTCOmREb8SvsPmrKpyEymkJTknxZkezXxBAh6YgL7LM+
	IygNtA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8g8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso3532631cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582742; x=1798187542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
        b=C3YTHc9ODcGc3h3k/ee5jVe/1sMY+W9q9FvhzYeLQBzRjz+7LTHq4Z/LB1tmRR4AQt
         HlgzLotG6pEziJ1xzTlNcLs5icbzmIPFvZgEU/oydayxWtFr2DP3aA+k0EOlcB6/c7Wj
         PODTJz2lIKUA11FfQsxqsE7nZ2xaUwXR6ixEVL2gz+cUUJgASv2nEHZdR35fsEZq9v7I
         xo5L6Cnpb5QyUraxumZguDqAv3nV4+gwiomS4W8cayECBgkSnOVByuvMxO3DAGkls4/H
         344/IvgVuMpBXOn2yhLaamJHm5AXj1pZ3aLEV7jNrFQYzmldtN7jeB0ejdkO9M/JAjNH
         Q83Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582742; x=1798187542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUzlZG2lfFAGYXAkTTMHiH9E2pY3+DLUR5wQ4DmqH5k=;
        b=EnnrCyC48uQ8kgkB1P7T8kHoFjmtb+Lkkp/+xlBMLnPb/hsFX25kOsyaqZkfC0MYDI
         aTUjUd4wJv6WK3toAAILRJYu+tnAM9WyFWnvdxsyPtkd3yJRjCtpOYlICHVDNZVQxufN
         pkG6WNYCpqZSPk9onchm1GVHD0fGkk/+5PsDGWfUCqpF964CyqCrUZbBE509QmnCx8fI
         LHT6ZRnSnJT2dMLBu6CLJEWOWUpqnD6uYgfuWj1vzlR4uKAYdbjlNgBwhhAXRvdx+2Oc
         xrT8zZ4GwpKBYicZ3KtrLYdTr2MMBEFKFLwfYTJHxZQ7Biqjkph0dvAte6amkrCuIXVb
         ZaFg==
X-Gm-Message-State: AB4q+uFn8OmpsZeFo6pbAmqjX6aLikS/AkcALOj8ZxQL09ejjEwnuztY
	XaH/tRX8A+2N3P4hoPYnDrkKn/8dggsQoTJFmz9aFloUQll+odDyRfYq/xc8xHmunHRifCrb9Gi
	Tbz8gmlaNfIbUqjMUXWrfy8oHbgpS/qtL3Rsc2Y3GVMlnGhL2hgBLEqoYDnuV0IazpLc=
X-Gm-Gg: AZFdTZeiPpjXK2GFl92nP+YXNqXih+Srja6ff0tkfgq9eAiO4AuHbVO8LHcTVDJYT7T
	/teSb667frNV2p47LeDHYjqbNYuL44gEeJBfdAx70eVZ4Ax9T8lu3+mlZQahnoBF5EeIpm+UEFj
	IZMgwHKZ9WY0dy5uqsb5DWcnsK35tsb4lkgz4RF2hcNpJYnCOaF4gjq2GA8umc3WRmxyBU2PQdQ
	jm47/7D9pRDfEryhdzRvBnup/tmbzbDUIvmEK+BIOhj4B7ZLJhTXytzVbQlof5lz8mx4yJw6XCW
	i25bMpiWiI3tVlWhfYs/B4HmAuWzUJYiH2zAssddS4MGfI+rbhlJaMNAurLWOhuUkg1/8QWh0Ll
	cyx21JXLUldRBVMQmaeINX+U/pOaNqMe62ypLHEUd18yP/FLEz6o4YkPpiR6gcZe/f6774Sl4wW
	8DLplxBg==
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr72796071cf.1.1797582741873;
        Fri, 18 Dec 2026 00:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr72795751cf.1.1797582741262;
        Fri, 18 Dec 2026 00:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f16683sm242908566b.87.2026.12.18.00.32.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:32:20 -0800 (PST)
Message-ID: <3b149e5e-d96f-46dc-a8ff-b8ecb3850089@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:32:18 +0100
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
Subject: Re: [PATCH] media: venus: drop platforms handled by the iris driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8Z40TnFofsXP
 Fyxks2nxDeO76rSAsWLqxC6sZrhBiE+vAjSgsfHPpcvTbFVFog6tayxQ+VIZ8lDL73akk8ZjyfI
 Aubo1xOa5X2Eh+eXmt1azIkLcFVvDnGP7DINoRh4wDXtDpRcJM0N/FD9aj3aT32SqaIuTQfHoJm
 IrmI0mcdYAz8aYhr/HjlLTyTCojIpOxYPPY3bmyX6bCITfkISicFPMvNSl0wH+h+hyUC0kNchoy
 YtWFF1ZY7A7jXgx8elipIY4C75+SO51dLkkjwqiNiS/K/IyiMsg9X59TF2J3aSL/5eIMtOtcPeB
 csSj6pZRR7E75T+nEGXX0rgIa2w9RbrzI7WhMbA7HLeAnOVmzMWq9YxiYImPp430dqQgSoClEma
 kKE6L6AlPZ/c/jQe6uXf03H+i7TeMDdeOlbElVdm0NywbwGhXnucGN3gWCaOX/lQna/cx+7ELxX
 5gmlKGck1GBD3mn8pzg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24ef96 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=WPkHJBhtddNFyTL0300A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: jihxz7t5Mo7Uf9UAaxiUcn3YeAEmU-zV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9mR5U5Acqe+1
 a2W2SjFzi3YxtsRBZpVywKjBadMYLItDZlb2aS3Vb80NkNLlBF+T5II3r5+ZKhQKyW7WqqkCJ1z
 2pCWVyPDsKGNuhPWTlEvnsGefYJrqxc=
X-Proofpoint-GUID: jihxz7t5Mo7Uf9UAaxiUcn3YeAEmU-zV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 12/18/26 1:03 AM, Dmitry Baryshkov wrote:
> SM8250 and SC7280 (Iris 2.x, HFI 6xx) and QCM2290 (AR50_LITE) are
> supported by the iris driver, the venus driver binds to them only if
> iris is disabled. Keeping them in venus means keeping a large set of
> special cases for the HFI 6xx and AR50_LITE cores, which are not used
> by any other platform: separate register layouts and reset sequences,
> platform buffer size calculations, UBWC configuration and the minimum
> firmware version check.

Sashiko demands some more removals

Konrad
