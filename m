Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326797;
	b=piWVPudhi2VzN0vYvwvaqcjYl2jWeuiWAmzfFUrNWDIUU5TDHo07tczd2PQ1mjCYrYGb
	 4LEj6zlSJJ0RJ84J4wkm/T/Bx5GHRCM17qPpARztYPliypunPO7uJTKX3PJgK4gO2Tjic
	 I8eGuXMK4D19/j9ZBHuPBNcwuD5epH3fJzkerNVFM4lAHXrjxLBpSc6YuE/nhns3rS9k3
	 /3y0TAiYEXRcrHj5z8lLfHnA/dICZXsP+Ab4WoWQeoo/jw0EIiMFtudllj7xwAxHN1S57
	 WEyZkFfqDvQuZ88QMnaTD/dSSihIwGhHtsKCI+8+Gxv7eRnBvgs6zu278Io4jGKx16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
	b=Pik0tqKYCK4E/EFqfL/NFg424JfwuMd/CDHZox/bbN4fWvOPFZ3Ype61ORBxDVh5Jv4w
	 /yGgfI8eAr7pYkDDJtpZf1rfc8VXHf6aXEuLPyjxGuyTev4IsPVSJhkLvnwEAfb7uiclL
	 scxEi4aOstSQtGblLd71qO2dmSCDYscTG+xhw1T33F//MHhmVRhwI2VTy3MCpz5O/WOgO
	 zrKjgwMooPvzCnyQVPfqLaAVSjHSiSvP3Fy8hMhQbwjWuTFxbmDH4MMhV7Wez15kBerwg
	 ckYfpAtIeyh5Q08V40Dz34obxAfUq+ydNpZmBWckam84RloozImZmuNQi3sbBdkJLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bDMRH/VY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406D8606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDMRH/VY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53V85145027
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=; b=bDMRH/VYfbggJcn7
	3DDLKBI49C8NJ/FLRrnn4NW5hlXoW+gddi+SzoiaD/XhYUWt9QMx7iT49LxLMz5v
	fslAy48cmhI+8+M8TvwxrbxvUI3WmLzOhDFsOO5ePOgvbXbiqOsAbEeS338FqF+R
	bKmummVcOxVBnDWt+fADX0uafgMMlz1xsmBN4T1tZK/OhwCE1ppVRNVuiJlnK92h
	b2TypTcYSwRjrYiCHo6pZxzvoHfHWvJ9Yv9iN1NZfAgCyaYhx0VPTN/Ulq4Ydm5n
	kq1WDartbvtR7WbuKZTYIsCtF+yorkIeluwtGYHi72AMtZ5VH2BvUoYqHzzfVMx3
	KsLUag==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1qm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so691031cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326796; x=1797931596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=EmagzuPyrEni8KExBZvq0NY8HGSqmoNiqqeCO/0sJbXVwjwjKzh6lAnSnhS38XX7o7
         JuBra3uMwRk0Di+iLiIc6UbwcO45QKe0umMVyUHD/yOWqYXehCLG7IeQv7/tN8k5FtIZ
         t9//IghbwO1LdOvbLDZ9yY2fybI5C2zFCRXISlRP4oSmWCGoqNfsyQ/sY5LrelgSY9sh
         FXYe6e+wMXMJSs8nwmNtA5g26wEYK8rjnczxbQQ1WXluhzATAg2PGQqAfCb3V4XTpfet
         b6tCvskO+016g+NbLQ0A90O/Te0uKFZfJc1CWpNdDo16368z5Vh0sBcxndFUTGnxhtA5
         kXog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326796; x=1797931596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=SwFKh1RkRs1gqZLHKs8KguhosO5GOHDliXjUsxymeeswRFPLpGuWy6nR0p7v/Kd5Jp
         mHlxAkFqfW77iP3Qjov1ebCBCP0TUQr/URPsMp9k1T6RQ6V96n12zZfSsMittIqmJ/dy
         fAr8zY6jcn7zi6mglrLXECGK/jIOudOH+wK9BUp5q4jOqAcdcP7CFDa+4v1IDXVnH4+h
         N3Os8VDzD/n6ODsT7NYSYUHnZp51KtWI1c/O0ZhJZgEVK2n/R4m13Nl/flpVfo+FagpM
         gNzLoxBNhToWGzF9W97f/pf8vsKOgmpHr+hQWzotdZxjlQa5liz1NANE0erpm6jEOffQ
         89Xg==
X-Forwarded-Encrypted: i=1; AL+hErGna2o9mfj9u5Vs/111+xNxuLqHupA9wGlqIrl/pyx3E/k3A4PSbrIDKp4tplez32hDPAYCBjBhrQ88D5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z90zrUNPEnEbGfTwI/ZZRPxE/EtOid3XILM61aMunIt92SdyP7D
	My7hw7hIfK8kahutMXxm4z4Og8qvYn19YVWqnF4j9UwlqTHEaQ0ikWnf9AG7Yxf8L1+FLqy6DyD
	dpSSERDoemMHRZ8Pn2vwwQA0KsyUhR9mxpwNWZwn0IPkkHvL/VpM9TN9HC9ubuOHPGNw=
X-Gm-Gg: AZFdTZdyJQLZqX+JMFGz+FGJYojpUa3DucgSUiLjzetEphj8dopF8R4/eGMCMQn3Thh
	3LDQhjrvutPuyEYNlDbLZzsMP9pzJwGNMCVFvhgJAKW1pZdckx5cAmSikPRt8IVmejU6TgnDsob
	l6PjDXJVPQQdwGpF6bW5h0WIKPM/v0ciS9pwnTfP509u+toxklwEiGFR2FEJ0DMCbW5z6YS+zcG
	2aRmt6tpd4pWHj7RxSvzjT02p/viEhFzQ4yUbwoMusRVYQoKcw5daZVEsslKRoHPWe7K688CTJb
	QiEHIjFY1OnynlPm8UnMXJUd6N+xjkAswZUVo0QIRthETKl/8SKQXmAiaCBL+yLAn5VJDE2Wuc9
	w0+w/aqvjgJNlXLs7jtNn08bVzYGAM63SSpdg8UgPb74KOkSLIg8ZsqJ7r6zyoaRLkfCQ6V0=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695551cf.4.1797326795812;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695241cf.4.1797326795274;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm35847666b.34.2026.12.15.01.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:34 -0800 (PST)
Message-ID: <d6fa30f8-8e0f-4385-a7cc-0b3891c991fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:31 +0100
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
Subject: Re: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: B-l4XoZVSDaD9JAiDgGriKN61Z9IcD2H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXyKKayZbX0xUH
 mhYNQJ5Vpm4ijrJpcm8BH1AV4kQyMrckZPlYAwx8lO+LCjTCoB5w0eDlbzsd89RCTNtnIsKjFKY
 +hns00kF+RyC3ROSl7G8kpBk5wAfYvmh7QvvauReBEWUxp3CwwNct0E919WtLvDaQ2Tcfi8d56b
 /VsbanUCDJkSAdwmFO7BwVfSWM2xhgU8diGU0OOMQPV08Gn8JLM79eKHq2X8Oz9JXUW0v32tJld
 f2luDjCeEoWlIHnAPljOiWeJ0lPtufZnhY/7Le3Os665er8wccZEzn9R0ZzIcIHYabYkcfKn+JD
 daR6TtWGpAGmjS+lUbDLWzstfmBsFqkQ5Sdq09m/FFo+1N3wkIB+k5oIig4gFjqigaNVMMzwGqv
 3izXR/ro4nw76+QS4c6wcnGTHdRx2AIw8yXp4uyyGiVLgFWD6eWZuUrhscD19gIfox/aK134NY5
 Q/OOr+wePlS6z40K5Wg==
X-Proofpoint-ORIG-GUID: B-l4XoZVSDaD9JAiDgGriKN61Z9IcD2H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXyiaBIC8oBPhA
 eF6rAFoQuUJmVP5pi3BJuXoENcBUtQ5D5gmsi6G29tHy5FH2u3llJAAwxvTY4gff8Pyxv2c5fis
 1nMiJbzHoOJ92ivQcmDyYkAwZvpXyYY=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107cc cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TriXAu4JL0vduCoyu00A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Pixel 3 and 3 XL. On Pixel 3 is used as
> a secondary fuel gauge, mostly for purposes of Qualcomm charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
