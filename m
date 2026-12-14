Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241525;
	b=5OrBWYtMqtSS0/6hcpDwB+3nhglwJxfmA2gfDw9SmgMNGrdebhpY/p4psxEdRpo5vDJs
	 EgGG4qkPpCotpYRVwDSTO7f5XJYHA51Yb+2n9TGYEIZsLFiCA+BzhK00Rm6O4FH9JIFpD
	 KJh0g6+BO5CKjZk+MOXiwrZNblc5MRH2I/ZIaOfVhS0kNPPjhcUPsDMv0cKUxDPG/cljy
	 8SaesDjSaonCYKtBYXm6L66/Xf0IwSaJtziNu3bJ/7WXMwNJBNb7tNcFbd/WJaB3muiLD
	 /Ox7hB2OqmWSgakgkBpxAIgZvDt4GXuaN8MaH7QB5k0AV+8Soc9lMsxKj/s1X30OcmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
	b=vKhSCn1uUUyc6u5kwAnzVGGRjLQ8lcWvFbAoz8Uo6ov3a+CeqF3OlApJK5B7Anv0lj6k
	 bbC88c5iUVbzyi/egt2/PAZR09lbtb61jeg9f3kzJtfScaJIeR8+hn4a3Bhvv6fF60Sbl
	 ZgMuZxgikcH/iUcMzEYFYBJ56zkJr2UO3asmEi7omPNXOJ91yrqFFc/DVqdyFCC1ZzDm6
	 wqBqtRddAk/nAyOS6beqO5igdNwf4/12G2GPydkbHbYQx2w88OyfKo5pnrQVoCJcfS0cn
	 wyrZrZusuoyRQgmS/epmVRREiskERTUcRLwZpIaej+MekhtbNA0cxPCcTexHK0EEUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983B6606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Q716410390
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=; b=Dbr7gIJKDlZsYpmw
	X6S8a8TQsEKau/sjFJvIO4ymqw/xKgczd9VduKxgTIAesKFmBO9XfF9vZ8XKvjRB
	4ZintldO1Ls7ZwJQJ/GER74EaoocUubZYfdfaJg3uGqu+aEZgEdtI28EM57hOdk3
	kL78Qme033IoNkumS1QoZDIV2zBPrWx+N1/0zgVvyGt2mKdcKFHdmYAzU1NM1Rrx
	JL2579kaSGULuUbWqG3+EO5iT4f+ZrXHt2Cy6CH5HWKpLvhBoL5k4R6rToB7cbhV
	a4ojQehoSGm2i9S5Q7WUnsP9b0smkSPYoU8IiRXP0UMC2Nbym9wm1Zm8yBeERMvf
	cWdRGg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpg9np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b17eb5792so7008385a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241523; x=1797846323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=G80PHmxu3wGTUyLxoWoP241UQW3FAUeb8lbnuIQskE84vvhuDVaE+kxE2oL6CyhmAK
         /oZsTIFPq2xR7OjddgFAaHMbXmFOspLtyds+aqiEYCYrfXVsgkhwqQFc3qoPZAX8ff15
         zgY81aJbjqiUnZTCZ36a+UNqC1nGGJRCT6REzXb5QLVbPx/posloTe92Xq/3gI4xJHrh
         sG2gGuDEATLyR0aGg3vyrckuRRG8fzMUgGi8VYzyAhdtxdXBk3fV11Cbb4HDDZSgwpWi
         jhkWozmis3xZ6AoLDqXPJ5TyupJyYYdAPqPf0jtf/op43p5yV/Q9KM14wnqRWiMjuluD
         oFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241523; x=1797846323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=crMOXdDWJp8l7RPEYVxSVFQxssA1lgKs1yS4Bd72JUmzXe4ZOYtbgaP5HjrcBTTqOV
         lD/8Iauj6VpDNW0b/3ywsPbsMnCR3ES3OdmWRZmTr2P8LYk3lvGDTsJ1JIKUtBn9svid
         Rg+c9ZI4hFvecPLa4EcDL2fMUaR+S23LhkFZvKzd5nVPA5J0ASKloPR45WYsCgtIkPky
         WKCzWaTa6GLHwc+K4AHtA/NUAk5auHpHElxA391HHVR6A9dEwROCBIIujx8NwXEd9ZH2
         pRM+aeRF186kHU7Ui6WeSTp3WIJ3dNhNXa5ppX7BArzH5tmjG+riNl4Nr4+kOI0MkFp2
         7/gw==
X-Forwarded-Encrypted: i=1; AL+hErHiJ+dUwD5qmv5U3+a2wT0wWIzJmye/rxhtAyBCGO3N+HkGUp1Z6M38xsPdboSbxPYGnHWBIESNZdYC1U0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lpqDKAPApca2EQsjJJ88grHK0SUAnD9GJbkwloBEECkAu9Mol
	TmVCKmw50MmvYvZFR0OZpgJG3YVg7k6ld+zfp/d6bk6tLV+pWjmjNcnzuIuNVC1gXMxhHm9XzB4
	SWCFanYwwvs6L/ppe9ab6z8JbLQBDeOdczQxcOjdox3d3IVNzbzXEiJk3f7AiBquVZXBzkLcuUd
	s=
X-Gm-Gg: AZFdTZdYkMmLg09/RCXu5vsEa929S30qfrPPSGpjF3KSaANTMNmTTOoq6w7RMyZ5Z1T
	6VH5ZS3AB/le6xpZitLMifiDH+zdWPMEgIayt2rMcM91kXv1brICE6lhzmlAM63Kf4hrZ841lRn
	85ZvCZZBCf8OTRGV/WXGLdLMPRdVS7H1ciA1E37q3/gHs1OBxcz5EjGGNrNxovOagwGEGLvanpb
	a/+r970xKuETpE5IiD8BIPkoixtdCrdkVRiHf9kMulNL8r24UvDcySBm3ry5rRKS9xi1inP7oas
	ygmjRzNDY49VY/WcwiEpiAVfJB5KKma/n6nRzEFWBO2WuG+DqnhnkUxsLL2eDI9ikS7tO8xd59o
	8zkxVb94+WsZkmjRUOOfT+J9wrdj+1+mSPXY2GykvHRc0KzpFWNMV3zlag9/hc937jE5LzXk=
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476777885a.5.1797241522659;
        Mon, 14 Dec 2026 01:45:22 -0800 (PST)
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476773885a.5.1797241521967;
        Mon, 14 Dec 2026 01:45:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f190csm1825953a12.29.2026.12.14.01.45.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <a66d4f82-dc95-46ba-968f-8731102a1e8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:45:17 +0100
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
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXy5qw3yw6lhZ6
 Rd0tdUPeNic6iYISuZGt4gYSZG2S9/jWRjPqDMBv+6iTYf6JpBeM77JlRN69arlgW+Tz/BdnHYJ
 5bEkparrQ+827J5t6uShykKngZ8IKgHGAbKfZzRbJx+o0wXUQ1dsT1jNBINXp+n0hBgDNtNGMj+
 AYxo7ahiLhRWpxrQtDwRuPw3+YLTxKwTLH8QWdeDt2FqfLlup5aMgIQ7DM35HJibWeW6WaMTM2X
 OcDVS+0J+u+9sW3H2iiIIBWYTW0wsu5iTVzx5wRBXNtqeK1+x0u390WooHTWGsH9ATb5tGBQnPS
 GI5J41ilvOoY5Qb97An1lBdtlGtg6H+mvBlTmUsCR72qHpBBenzcdCh6l0NAvkXiEXp4H7SkfeY
 aAiyxiCQhZue/7XLAUhLRHBFUJdll43A/b7YfYuDxT7etjikhv7jyAXf5rw7nGYvAynCs36lock
 MgPq/x1hJiVk/VsVqpA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fbab3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: DzkdVs-xRObCUsdjNFso72WiNwlpkKsA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX+rM/eLEEIDhr
 0NsK3WpkOJwAZ0c+7hFI2t6rSEu+xhcV9J6hoHvw7mFuPqpaGUTnHZrd2FJ4k3h16CygrUc5Whe
 5+Pp5svX5jxcEGksGckdkk0QoAWLTzA=
X-Proofpoint-GUID: DzkdVs-xRObCUsdjNFso72WiNwlpkKsA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:17 AM, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
