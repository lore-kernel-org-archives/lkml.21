Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000279;
	b=xBvlEPdefzMHxNCw3X1v26ljYwmsWppA1y/46m/TB+AxZ3anrSI48L+PaoXD4fUMj4oa
	 9yuJPLiDKwjETsFHzPh7kM00Fss1ikBi2N3o5E3mht6RfafomL1Q6SVdAHoslXeLRXfRc
	 vaBv48Wd3LVzMiMn9crKAlYVv52ilcIer1+mFk6FpdQNgT+YErqKIv1+uIshhD7DouV61
	 jq4L3DmQZSXhmgDrTMyRKZgzy+Y1Wr0dQJMqDLZp/AOdKN6qzb6QOBwgjW6/A4dX9GiP8
	 YHtix+bfeubOe5ffc2XkLq5BF1xhxOaVno62e5jW39yqTIIKWDzc4gJTG+DPgv6vO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
	b=oFrPTN1Rsq0o0INt57m4OIvwinl2p71/Ud3sCqkwGaglLSPHc6k0qghD6SitQpRY5nJ1
	 vLld4Kckx1f5lBNJD6DOlKKBlULTz9aqe1TvZ1JLkk7ry81seYDQaoABWoa9cG+/m9MNN
	 Yx0wwkYMNRBY4vMWL0zmOtT5gJVC/g9QE17JsQ/Q0JmaPpn6Rg4i27b0OIMjklCjiK9li
	 v86m4tpVrMbAhUkofHLysglp2o08nlHYLNcVWyTkrpHMIWBeRAOoUMw2m8kTPlVvlDdMy
	 T8xscM20cJNiEb6mhGhk1r4EN5d65JIsqaWlnX+XoAMsEjoJ7yWx/yIWYBvS57sIcIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51445606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51445606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAWr074105
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=; b=LPfSBEzwypEAVY9a
	N8M7J1g0FDaxEmn0YpUoItSxkjaVCSKcWyg6JZLDumqCr4+ShmUZ8+YKTgmMThzq
	Ea2Vk2Egg+ShH470Ex37LeKtrjXvrr0l7OIZdYYnGDOLT0huVu3jhYD35+7bb6G9
	H+eJ9cBqvK08UkRerwYMgJk8O4NCjqj3l9cadesmGdV+4/48WNubKOcEK7Awa97P
	uTtzu6XJw0+Kks5NpPq2DtLJAnYGUFq8LWiTnhbtpskL343VCP9Coksyf7Bh02jb
	itiZbSJrUFl4IC9dwOEUXb+kSYOey5hLSP3fzWLYU39iG1zgQooQz4rst7AQ+NwM
	PZ4NMA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91qmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2982061cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000277; x=1797605077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=UGjwVSzpH7x3nXbQvknuqm70F2vU8F7VlHNI2aAJqmriiRfjM1RR5neuVMucM9tVZe
         0OxfW5SGSb2Eh1y4jtPqOnaW2rAI0v1SncoSi0EETMGLctRnsf4mTIMdDIBi26Y0hfCv
         6GOH0L6Z8in76Vjirgidyr0E+NOE1WtABzyAq2roBX2tq+vg0DQWUjn2RnMgPR69JroG
         XN6XN1jNZNl0n8E5Uc0rc1qKmRnh0bL4uEM0kQ8611s7WDtejgHSPXSGx5/p7TscAccv
         /tF1SFanxtjO61ngB5V8XMfsiURDnqb+sfD00w/c/uksAKXcQhJs/jXPrvVwTrAQT1LL
         PeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000277; x=1797605077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=yg26JM7oJ2uR8iCNWYBf7hxxI7WdkG0JIR94C+wst99N2PKs2qfk/848e5GzuxgNj7
         cEy8b2NKWpHAbOyEpP2zSeeYSBx6AjDJmjJGYadgmoa0zkRKAemj6uK7DrnIO0klt2JO
         qlI/2IpTywtCQNw1DQqnJR2ypzalJuYBzIvRP+8hoJHxJJBEiZp7rZfQyeiv+sOfQB8+
         xl4eS72hs758OlOO3V9xgEBW47zMn/egF0+GSt2Wyyb8J+FPTxJoJFf+2/t/BmYu6tLo
         dLJIu1SCaG4bgaz/0XQ8FQTnjAr7PzzgcxeNQDgB5aw1L5JINCkjvLMiGs5c/Q7x/BQJ
         5P1g==
X-Forwarded-Encrypted: i=1; AL+hErGvhLhPWOTRRjF4IHMi2uKBZnOuVkr6J9GP4mJgois/bBg9n+Gfpqi/osPetq6pbtV12KjSmjVIa1XNIkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cDf7Z8odvbt/SOU96DIUb4b6HnYEmguIM4FPhvSyWC/RHuB3R
	iOz02oQ5gX0Yh6ne8zltjZxoiHfrGv/SLbdP/BiRAdZyI4SvCq8DQrZRUL8jKbMOYe/5p+/znMW
	T7744lko7oj3XF/bI7gwGq8aCxdCW58IF6zLBzpuwSCxRQwvpdpDZaVIZRbo1KjSGsEA=
X-Gm-Gg: AZFdTZfV//Lp+9vahA2m4Ho/ZENd/R2zbaq6LbUNDwwCouFc907FYAHezg/JTuqQcH4
	rfLLIRW8y9Uhclo3RaqvITV/O5sOy6C0xbtwkFKNJKmay9ajXgIXozZOh0KN5jWewWv5cb+QiDd
	rQsct//0fh56JLGTjEIdGCw1hxURcaOX1Sj79cBRolE6N8J7cqoXzZ6U6QT1zsLuBOm37lfU0yw
	NuB8+EdPUDCuvh+jJpAHskUdR/4W8vkFeZVtgmXSt5V9vC6Ve/+j47jh8ONUtoPMBnlfIWIf523
	oMakLTwGXSa/dk031//SfbnpyQ7s7tSEHxXxh9lEevPnWseCHM/Yy/Y+t+JYSmXolTDu7PEb7ZC
	bLrm0zRFoRg6yJkJ2sMLpvzSNZ4+FdcoinOG8IXEb66LKpWlz/ELyaPm9sBszgTOf7s/LL1g=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185509885a.4.1797000277560;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185504985a.4.1797000277035;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm586265e87.13.2026.12.11.06.44.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:36 -0800 (PST)
Message-ID: <8146e28a-ca5d-4709-a938-c27cdefd7ae2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:32 +0100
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
Subject: Re: [PATCH v3 03/12] regulator: qcom_usb_vbus: Add support for
 pmi8998
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX0/8ZBE2F2QT6
 j8EBpAFeybWYajPk05bK97NeG5M5R8Vgk+0pKY6IfPnbtBvdT99RXGSIPf7vxEZVnZEFTri/dNx
 gTK8fF6yF5WRdbrge7AJA9kyAw0U/cY=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0c56 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rMP0T62nS4Xgn1Rp0PcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: miRGhZMbr0fog5YuRhDOVz3WRa2EjAXK
X-Proofpoint-ORIG-GUID: miRGhZMbr0fog5YuRhDOVz3WRa2EjAXK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXzJULX0oT+UzR
 uml+nzOgiDzHDQZYOhSv91V0g77TqZII07KMOHwRi4FsqtN0IQsmUMDbPefqZxGxUQgTL0HT+o+
 PJlz0ha8D0uEYrj5vMsKXhdEuULU0S88blKEYNS23i2qX0IK562bT0nzEjr0AyUJbQyaFfjXUj4
 uuLpmFOduWyKrvUg/O7dyk25QHlkIW0wBcwFVZu4AnPMF8okfdxc9U+MULQMAcLEmu2MaG5sfM1
 ZxTO7GuQvhd+goAf/nZ7URR7LNKm1oledgcVgP4jATp+R5we2Et105jEPY7mwg35yvAOc8N+5U+
 B1+ebzrb1T5ENcITBYUJuwVfwZLVfDvbV10MMomiOFP22b+FrNG2g/FoeXnkB8OTGA9pU/O9meh
 sEkW9ttSszwNhu5JZk7VscNLg4iSisyfK2Dr1gf45EtCzBgg1FJOkkhah2dieuKGp78P6pkf6WF
 kSufQ4ubGPm4dh/xQCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The PMI8998 uses different register layout, but due to the limited
> functionality of the qcom_usb_vbus driver, the basic registers are the
> same as the PM8150B, thus reuse these. Table of currents differentiate
> in steps and maximum 2A current. For more advanced features it'll differ.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
