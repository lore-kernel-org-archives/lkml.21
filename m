Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419570;
	b=kUFfyxYY6oFfiRsHKNgiiaWLo9WP1N/0KYLcw1wgkf3B3K0fJHTdLQYyJKv3u82i83FW
	 ltOkXlZiqwRWsJMeP9H2UFAOMqFZrfhRAMkDwjsMjOdAVS8q54qCxhH07jm+ZPOgWdn8v
	 QH1uh0p7vDx92N+zsMna+G3D+sVLkjFJPqQDmBH2W5Qt1ID2UGauPBPWaQkMhFcRGF2sJ
	 quEY5eN9y7umgQlZKiJZ28iUfktXlJ5FvLf8FTQl6aQAPnnUvwhYUyE0CiWetHXsrjqws
	 HYr2QnjDqIiWvROmHbTBVhi5u0l6evI0Z/rhqyrtNBpvUplo9ktXfJJgUwFK70yyXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
	b=m1lWi5Z5kbMKM8d0aMFWypncFrXI/tnYbcQCKLphs0Ppg8gKBEjLCvrom6laWhDLe4bZ
	 OXtaUlB1X6EzN8oyBmZ98U6E8PkK1wvdyV4LUcGNmb0Fv0TkdLkf3qbUmxEz0lTG2i6ml
	 eRrltQ0FhIwd9DjnRKs+P/icHfbArK/QE4NwLeyxUQ3m4TYDLF2zNF6bDaCoeg97aWXhs
	 1+BczwtDvqSHBz9rYUddQuQalFHJPp+ROcRS3YMCLK4ozxR1G6Jsj/Vi3VAgIxPgVDQ1g
	 Vt7lo9cfP/Yu1szJNKZa5IdQ4CRDPYrKzVcakhyGHaX9FvfghR5StXLkOeO5Qoigwgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B502606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B502606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4fOdToU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIjmu68a
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7Ux1859975
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=; b=H4fOdToUckDXN9PZ
	bk2JJKVLdf8pLjHIWXQXWP/IBJtwwgsEk6gW4MSciMxzZysQ3K4zyMGIa2tCAw6I
	5R34cYvkkUyewpT3sokBp7egQQZTTVfFDSzT0xf1Ito3LENJ/ppcmSXblItYay9h
	MQFyzzqmuwQdGmMHvoch0O65NxinAsdOsbUlSIrZzHbus+C3mC6LunJaq6EPtI0C
	fZ00ejH2jX3/4cawfzF0k9vAI5Uf4LoLlj4jFY01M3Vtj2GKjVLh2jSr+2Eo1lJQ
	xvtN2naidTWOzDR6MkkeZGRvfmHZ2+I8Hs/myfnln2R1l+ixovQoimvvObexbf4c
	zVqQDw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53fj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:12:49 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8072fc6so1334551cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419569; x=1798024369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=dIjmu68ax6fpF1foJVHsZPKVJCibiwI6emxGz++91pSjn+bKdUI1IVAe5UiJ7o5oUj
         /g1C6zqdQclwaGpV37xbA0TMUfnxTEOcTzvNajJbqk6Fu6PqrM0UjClNgTddlt2lyvs/
         qtZQSAlofbZkiATChFoDm1+Eb9XOjdR9tVd7PN1wEYw4nThh2ixcjbCprsSlGmc5ozTq
         AKifs46S565XrueJjLc3zBJGvnRyK0GLOqNbSCDD77ee+rUQOYHIwuYdQcjod0TnjAkI
         V8xHevWV+WlCxl/UUr44foQpBXeMsfX+usZcy7qHzR0K1xvm6Eo0tagd9XmZ1U9ysXvW
         Fdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419569; x=1798024369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EN1XBdqaSiA+80OFkEsrJQb+126hbwuiyvofR9PNCsU=;
        b=WU4zQtmnOr+dhj/0uwTTmHKwWTC5S31LCOIC7lWYFfk9XlO7aYWNd609GTTB8xKB64
         5UWkGwcb8tq8TzscSya9v9ffR0t33dlnzDlEC3gheyWTtCxVLTSZBDcxVuP2prEPac0J
         CIYajZ7g62TLRENnykLB6d+zKKw/YDPCqGY8rUAHGiC9HbAQxjaAAHyP2I5vZo8y8g+i
         wX58abqGKxxd7I0lbf9GKqyNVBZRcuK0EjzGP8THIf2EAb0IVDlT0eGmRRpWvYq/Fe+/
         DlG6vqJx/bExkgDNjKsVN1gF3ankKa/bsuJbY0pu0Z16Bhc5ThR5jCTq3nvfMHs7fG3l
         KRSQ==
X-Forwarded-Encrypted: i=1; AL+hErFFlXRhB4ypyNvgMMGuyl6KjsjFMD5gMpBwVH9u+3SGmIqFp20EuMMUxNzQy6pUO3QrD4ZY5Id5gJs3Hak=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/hZM71isQutoaEPqOYUgXr2g79cC5sw2kjnxeimevmIrpehjt
	DrvQcZOzw4lLRzH2CHC0okFkHa5Ud7n5ppMdePO6Z5yqhODWcRsk2MXbeThOu8xEukAmoIDXiy/
	82drt+I+Vk6Y2CrH0WiDDsH9Fph8ivg31Mzl/GP2ZqJuDLaX+KpQKb8Zd00FEgZtjsMw=
X-Gm-Gg: AZFdTZdj2QG5vt8CKdf5zemcFHavOv2t0OPTwrcY/XHyRs2F9Td8zOLBcYiCWa4vv0U
	HqsTU2fTmPzRwD2HA/0VsQN8S6jsJWbWQkQzS1BUYLR0nAZ9b6uXtIUtIh3WHY+Uxi0kAbbIZJO
	y22CSn9ma6e4VA8y6wtUMy67rW5+Auefj8DrQmepj+t4bqStfSF6vwtH1QX1vnjK6szZF9pS4aO
	L7JSkPiBLqswn48/8znDuP1KIJ/5aJYD5/vDC0ZtwOcoyKzQIqyG187owOyXMKqSDZXZNf0u5Rj
	WXthdpP4iIQJEiGqMaGoOcaSFXTDLNqZe+NQE9fccxoulTNcgfxfTtPmeFXAH2l/MVJ5qmpvQSH
	GAP4R9UZQYSEffHM0VJsjrIPOBz/1vEBI8LpfFs5ptvZnM9Qn19oH4NmCTyhWk+jXxe/fB8A0r4
	crc40y5Q==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640641cf.3.1797419568675;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr39640271cf.3.1797419568125;
        Wed, 16 Dec 2026 03:12:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm68790666b.49.2026.12.16.03.12.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:12:47 -0800 (PST)
Message-ID: <001391c7-fa83-42b4-bcda-7ac44a633e61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:12:46 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 splash region comment
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
 <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-6-a5883c2ebbc4@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0ILofdoEa_xkApesI2XUZCZFqmaNzU1h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX5Zln2eyvNL5+
 RnD7yb1y40HcfNqE/fDuX67Om9bxtbXwWfo76PKFswaYRDHL++8WWFozkWiffiuCU6eDZ3HeJhd
 ICsfXgwx2rtgCyTfYyjp3Dv3r8U/2Sg=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227231 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ScJsT_1EkTnALdG0PkQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXya2Zl8d/2dgZ
 ndmvRfdzbW2KTlN79ZaDKdpONiNtkXgQyvgTC4GWeZE7AQA8CbwDlSOAFQXKDrJG13fWdeLoP0H
 N8nt2pAnaH3hfohLEPsJG8KaVNVzyGvuqjecllPuxmrL4DaJptFgZK1DD4O0GDDRq5Ba7oomfPo
 0GVdst4lhNJfpsLQxemTSAGklUChkJh0KFHDHU+0qNfAoNXyYw3ELv4jADzrKbssy6HG6RIAVz2
 IN85HnaMqX5VB1aGwPPk4GOVLrrqaEhXdJpfh7VfvStNeN7vB4fQ7cV36MO8Dnb9BwXBkqkJp7K
 Le4JKQpHzLMDEy70oUj8B3oyN3AIWfAS8Q0KRRnhvmCbKhb89scdoac9qahHkrhn33HniM9x9bx
 2ndePjhAt7WXUAFYmwUEj/FYmWq8p6xp8+xhnFicqXd5pZYlnE/GYF6ztry3ZAVTeAU5YuQqTMg
 iqgkb/k74XpETFOF+cQ==
X-Proofpoint-ORIG-GUID: 0ILofdoEa_xkApesI2XUZCZFqmaNzU1h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

On 12/15/26 6:16 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Drop a comment that asks for the splash memory region to be named
> "splash_region", which its node name is not and does not need to be.
> 
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
