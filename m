Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636666;
	b=1PQjyjawdzo+BzyJARb65roQn9y1Arlh/zl2IG3ChkTNfv8n7W8icUUpQqiHlFq4h56j
	 TyQ8TdEaDSmlZqy99zVEwufXKKBDFshnQvFl4K0jIJXiwT+Y10pKEkcRga+NnR1Sg7Qzc
	 6ImSchfQtUtfOP+TBj/CkIfpkqPY6Y/df0k/jswEwFcCwZwAX8OKMY1wOIKtTM28LDx15
	 1ACY3VjvF7A1kwep5E27U5RKgz1SS8/hoSk/sc9qdurkUAsvo2NI4CbP4k+eDrP8KSCXU
	 foN2WHMY8C9dOV9EfYGf6S77VTpYrhFRh73bPCoLntt8ZblOUKNZyoxQuAD8+KjSpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636666;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
	b=xyFD/Nvwc4OVGQz4X6Y16Dk6v4vVRZDqU13cTBLZACiWhLeYngHH4NKgc5i3mXdQba0l
	 92Q4ADBbwFTi08ZJAcwrZzt4rG9h8rPufznE+wbJeKyQvo3D6yv9JB2pf6kf5SeMwIw+z
	 BXn0/62KU1o+j4+qfQdHWlVwG/nDwaVeO/dxEU+qchWt7JMeDT3hzhUi1oLuoRcNT2iLq
	 vD0LOuH7bIP5Hj//X5eEMWcVq6UpNtSc4FkHHLgE24gr+ZHs07iBPW0TyQlmzscE+WBKy
	 IbexZQdMVNMjzsur9ISGmdLqyVMrW34vJCR7GXsHTYhUujT2DLzPQhBOXJqsX/s3bxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a286XF8r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1DD606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a286XF8r
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvvg1026184
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=; b=jckb3NNBldMEj7Io
	UU0xVKxjzH49Uv2xBBF0kNTumqcXKMQYWA1JTlfveuTaRRzqILdKV7qkqxyGKEH7
	MNhrHVkCS227xdJOdhH9vkQP/RkWioIw/Pfy0fGUJMGmsdniGz9uwB07+jOAB1OC
	WMB5+zcYkueqa90NFxq74/M9ay2RZe61/A7ZBpg0Z3DHBLKf0c9Ofgvlg1wdnKl1
	vM4W4e2a0b7JI5fWs6hqfkvybNXPQ/yRd96RbI21n4s5PSebvJZEZGbsC5cOJ4Du
	0D+lOsW+rlelM75NcNaD6+M8US+5kGZqi+ZOPlQi0C0sRSrFFIlHpP55vax6Qzkc
	Zq4VXw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpr6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:44:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so5809491cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636665; x=1797241465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=a286XF8rhKIHG/M3y4Q94FWrSIIC5+D+4bFRlaZ1SQHDTKsfknUtIiaQHc5pi7bAnH
         4JnoHEWgZV0ZKi/BH7L9kD9HIKSMwHS/zUtbaeMYsD9LwyKA13b0D6JV5/fDr4jCPWpq
         f2ffdn9QLpVR+jq1FKPcwEnJJepH1NXT5xj3LDvLarsuHbc6n/LhSq2dZU+ICl09m3g2
         G5utVr9Kvm3jk/VXdIT+yiYRsB2GRh8YFgsKBOBhv9mCNTj5oVSJv8v+yZh2Eo5DELNq
         JQ9mPtn+vWC2afoCecHy2jF4gTXfsdZB/xxP6jPoYHvkeOo+FJ/MVcjYwfCi7bQMWRH9
         hu9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636665; x=1797241465;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=07bF8j65nenUchh9e4VfDjVMPHdSwwiYeEkzNy4dvLt9zxWcZR8GxYtIVa1wKpNQ+2
         Jvt/vrFkiKxjjdg+7ILdkY207PydnfuTMZOVvLHSDV/Njlz7piNX1x8+wiMEXC/muXRV
         kCo6rdOO3OdQcO1m2xJK+yYe2b34z1mRafFZtW002dQ+xQNqkYKcFEF56CcEaa+hRWlU
         Is6fAhRO2zmZ2HxHZo3mGYKO8mRV6nd1aqSz0RfedKYY6MRVU0q+Ym+o8cRBDrcNBgZb
         vQhFMMm4/7WE9L2QSHbPqVLQCf8Dug3lD7DpixzslUgCN5QN5Ne/tjNZTLze5yUYNmIV
         mUvQ==
X-Forwarded-Encrypted: i=1; AL+hErGIwtuxV5Gc/j04cI1k91jSFraXDemx/UK+/9zxLSV6380aqW5u7F5K8fBW/oNjwZ69G4LFNBRZkPo1jps=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TkGBwLAWMC8GHvjx6fobhT7igUYs2sANdAQiS6Rl9oqj5P3V2
	HNXA5uXqAbYzGOtG03ouyulNOi0uqf32DyFUjxgq0pHVHpB0jke9gEST24zUuFhzRhi3Fh46LaO
	v+M6b+m8q30C5q8QCnrdAxk6YCDEciwSV9ZHE9U7RajBn517K2XEF9S+2iF46Gqj8FVM=
X-Gm-Gg: AZFdTZe4sGoLbPizpx76g6oDe/mgJoCbAB4G2mGic2ZvFVQCoMwCw820GN25kZNLbwq
	zOybwNcNt9wI6GGqsKD449Ie3wjWv+wbLD8J7qUE4ZA9y3pq207GxwnEv0Z7+N5T3nnsQjDS4v6
	M9YGjFPR7UdAZAGKyzGXqrCva445gbcgZ/rBrsfpqeKYes5989gP5TuQhvkzVDFf/Uk0VA+h0py
	TekvWUTdRctTfWYMi9FUfp0CXT7H3dz7PvDz1UT4fxAuYbFCjm3rlrpr/WNsAQUkRUkXUwh8Ykg
	MWvusGj8L9Qo5Bdc+6Xxq3X1ywSnbhKdQLB7nKLH4qNlqq6/DvBsq2MUe/NZWaknPInZHhiWyCh
	G+H35iI2Anq3c/VSBa3g1vRB3tUHnhObviSaWoij0MSKmvJLN8r7U/OEC31AR96VNRi3ilA==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195527685a.0.1796636664547;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195524485a.0.1796636664050;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm411451866b.30.2026.12.07.01.44.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:44:23 -0800 (PST)
Message-ID: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:44:18 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX7i5lQyPQ9dni
 8grJYZyyKKcNI9OnqZhHKbYlqrTyLr9x6PJw65gQ2FrKL2aYrpZz+6YRwOSMzCKLOxsXw5Fyve9
 Q7OfZJvH7sAlz4pN06kXKX7QlNSDQww=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX+VgQR4qb83wI
 8fS5rswYZuz7dyFFggZzyIgappJ3eZ5hLA2NCYN9bXXUPN58n9FWzWvF8f96ZkFdxr1oOFxABpp
 iYSXsF+oHwnYSeKpBGGepE0EI8JxnaIFcbAozpJqL+vBkfXVt1+1Jho81+CBLKeichOPrQtCpCU
 DQRa9ulratshmucAe9H9k8TRC360fCcabgc8iRcHK5TRl0nFORopLDYTgIxWfOg7cSFpFrCruMz
 0WoHXfS2cdXHIgabFmba3BJjbR5zuc7jTlC4aYyOWXloo6PUP9/1ci8C4hLNyk5NSvSzANKIJXh
 /s0gZojV9jG9B3opV+ZwV7tlQehOCbut4+8hGROPm3tv7iu0pr4Sti29GC5yQ84NYH661p3SV9b
 0fOCV2tALWI6mRL0AExBx6GzNpzOH21qdkEXpjU9aqfdBhlirRKePRpGULyp9OKvUZfhk1hkaMG
 8OaHTacVdD0juDGsSsQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167ff9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=5DQ7ndiF4k4S2Tq0LCEA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: xvqNNm-QS2_-ExHwD-u9qaolNF9s-fVP
X-Proofpoint-GUID: xvqNNm-QS2_-ExHwD-u9qaolNF9s-fVP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
