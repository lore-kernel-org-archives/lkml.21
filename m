Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318239;
	b=gFxetWRadizRVrqRBxRYE1h4iwTBuPtxB3BI7OHDfuojLQgfe7Dx09eYN++7qx8YyVsc
	 nZehsG86LWrNwjS+JyKC9N2Hhb3X2/xOIZlaM57LeX399jC3p/STdNQyiQaIZkvDG4xD/
	 wNXnST83oHp8//OEGAFA3s0/83jv4hMNFx5xaezfUDjBX9Y1TTdsVEhPIGrJrof7P2YR5
	 fUSu8sX/Gsv5vr7QS8vBU6zaHbPZW1Pl2pH7pXGwqnGexTNLqbvCBdr1HiHqMqWN2O9WG
	 UyaJKq02olO0ZNEGhoUnPVdeD8BdRk++Q3rMH8IhVNO9O1O9IugtZkFY65BRmCyjbmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
	b=1wNBzdTXctLn2KyExOdGKL0Arhj0C6ggoMkv6A+vWQwTDzaI52P/uVkYpnUX5s59DkLd
	 tJcGQH7bVkD3DfKphTNEst4+5NSyZaTQJJnxI3en5UQIfWdnAcVfZZi8rLBydBLQ+qHzK
	 I3RWkfWxZ0An1C33njCJx4Bl4Wu1y5/sK9HrifC+bMHaLDIIbM6EAAWf2Fs5rUhXqdaZ2
	 Mw606D9upjogJ0tK18hRe9U7xwkIB0OxkzqyAdSDxnLENR2X66VI+zAWkbXbTSVlfG9CA
	 fEmQeaHZDgZwycQici91NVYW0BCLHUh5OLi8lNDmQH4yKeP7WC/cRs4gsaknO6bAz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDzvWdLF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B31A606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B31A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDzvWdLF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDWl2932268
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=; b=GTFzyq0V9/Q7sG7D
	cfKnifBexY8Nti5Jt4kj33j/CLhyND4vfe8CDfUyZrOGe00hRInRuxZ0ZdDnppNU
	NPbBAams46v1AR7G39IL0zQMHYnS6mPG64mCqRSByPY9bWeh+eLZcqYrlFCn1QY9
	p3b2W6PotdlVBD5RBwyuLE16xMVwweZsSRQ/FlipYteCUkMEBBTHGXO5/dAhk8er
	7eEEIfmH31/nMFYrvf1qd+Gr67TGGAgWAtNKlgfHFQbYR8hRQBN6rr7ieKmoq8Hr
	hmoJlTiYEJ6J+0JSXqwXsaH5qOGjiMOXE3qEmVOev6KL2LFw9FsTOAOOBerCuWQw
	bHKjwQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50r6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:03:57 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso714780b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318236; x=1797923036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=jDzvWdLFXsbxlD5lTt4nETXxiJlRegEqCyQdouSeCIrCUkMAWTKjfFgwO/dn3KbfBR
         bHjiPgR9MJL6CjtA4VeO3rz3RHwlf9w7DYjbgC/q/mNZucKAdq1raeqryqSz1Ac1k6KN
         1gzvVBYSHq4Nw0d23XpBGTAwWms5BcguoKxPFJoz9lc+NL2JeRQBpTETkqAdOXiSMdE1
         bbOGx9KJK0vfbAdSsqTF5QmB4CruKmk1cUlBAXks93ZKl7FW9r2ep8zv6+6yAatFo0Pr
         6f/Jpb+6yEhYA/12mbAnpXzQobImdEALAeiXsNeMuao19jdmHAP1x1ViGNImBrDpOSw/
         4OuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318236; x=1797923036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=jMNRlV6J3mdhoUNyJK+XAQI9RUPxR4bKepMTajR2gsYnyPVm4NRnFKvMvuRKQfLmxt
         vrsYJRE+pclyXxtQzHjYuk5gn5oF0eErw9cjWizMDQiw2LP4gUipRgOjIhniRpJDIvlr
         pUyU1d8dSGb1hUiKwETxowWtLM5n7mb2EYkTBYipCjaV0lI9pQ/DaMoiodf1elfHtDCA
         jniJshsq0V1xlzYK2GCZcPlLqF/cv+35ieusuafeKRqZLNfk2ncAtCSG4aT0/Lf20RC5
         cZNB4VklvgH6I5a1q0x6erkGFk2YGlmzlgYn7g8DYPMzP22JTHvC25wY/bEnnxmrtTv4
         Xl4Q==
X-Forwarded-Encrypted: i=1; AL+hErE4C2sWW9TJM+ObkeD1+Ujv+dBmlSEsnTY0/YtceCECn9LX9nkj+9yOFsjtXYKSpE9mK+ec1OkHSAvfVj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOJR57e/AE7OZ1ACJW1V0ucNkmogp777JdOKf30rDrZri4WrHg
	EjyX1KW/paFJyi7+9lmQjLLXaZUi6ORzWeqmKaC0+NLLUyUPyKCC8rA/TiFNC+LhzfoHX112RCM
	YEh8omSB/h2AZl+NXAzi/+7ohicWDagTDJUCbjfvzovtOt5YWN7BAYJnrEE5RxmlzFtQ=
X-Gm-Gg: AZFdTZd70Kuu9SXaI1xc7dXQ1jWLBEmwMnp4vhnWw/hGzcHzkjDOJBhZzsQ5sR6MRZ/
	PJ3eAIomDBOb3VUFqTTywsmSvp4a9YWpkYzpd8uiOri4rAzajIezDHl1Z5Q4UnU2GJZQk1rFvFx
	yzT2g5yUyLgRbsSt/5pEapQWqT9wXQh0EPGb3eZYXRXI1Gab21gnF1d10NH8BSGM4AmKVc9CIbY
	8a0p6LCkOwPs/gm1Q+P2jvk/S23QLL81vkjzaNRK3P0bLbRTn8xi9Ck66wK1gnjt3+/qmkItbJS
	sK0eKMGWBdboT1LHBQvYGwGljkkte45M6SC7Bc9gzzTn6BCLqDbkJ1fFNFOwUnqC7VDQHublve1
	yI07HElRLHUsXbAutUk3q8tegXBhb3n1Q12dnSSZchI5dBM9SXklWkfcp75sJInCU4csOo0wwq3
	KFnwBj2tuylq8Ab9xpqdCOI8hn7kG9k9yFqfHb/zUJavJsjQ==
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815782a91.2.1797318236449;
        Mon, 14 Dec 2026 23:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815764a91.2.1797318235962;
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1924194a91.17.2026.12.14.23.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Message-ID: <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:03:33 +0800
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20e65d cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KhlFIAADrHikXfkOj7sA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX8oWDTD+bUymP
 hx0WS8ve8vOBBHo8WtXJNKp9ZCfzqC9A7U9x+H5H6s9yYp6jRb67+R0gHzpDedLNRhdhqo1L4w3
 iz+kcrquel2jrKPGzh9NghZCDXYdQpgVpc8+RTS5IA8y9QfINQHTOq8Uc6joupYUvlcGzgOVomr
 gcqOR0Yg8/UYBVQ+jpJfROabTxu/2m3wuEWRk3RfhzgxRLjzIMsEID2HtMj2TddQKHeL09WcS/b
 3vfYuVqYo0IYYZzGvm5Nsp75nO6n/t7CiI7bO6y3i90Wlb+rxXixKYHnoXYbJsVQDtITSR6ikRo
 64HThZm43hudQJDY0KiWmFFfalmpLYWri88OnoxbkSG4RlD1KgNVKuMHJVBciM+bhdpxAPOpmie
 YzEuQAk203mAGVtcTqTtc1O9hI//1SWvAsdY3Wvtwp7GouWBOhvHk/+UQpXgKxTefLCA0FQqzW7
 gs5irasPSkDJftuhx4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX/MIKGJv+eccK
 IgWWLtYwulHbfHky6GXi5XxUIy4bEBqs678QFpKLNxANb9UBM/dHIYOznZU1RTEpc/xkX5aiV8u
 L+8onj9gIiH2/7qgrmQ9PNrI667UFCA=
X-Proofpoint-ORIG-GUID: WUXywiXtJNZ5lokDG67wkcdcWejGgkk5
X-Proofpoint-GUID: WUXywiXtJNZ5lokDG67wkcdcWejGgkk5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150027



On 12/15/2026 12:52 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
>> +  msc@0:
>> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - ranges
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +  - cache-level
>> +  - cache-unified
>> +  - msc@0
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    cache@19870000 {
>> +        compatible = "qcom,nord-l2-cache", "cache";
>> +        reg = <0x19870000 0x2000>;
>> +        ranges = <0x0 0x19870000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        cache-level = <2>;
>> +        cache-unified;
>> +        cache-size = <0xc00000>;
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
> 
> So the same address space as parent meaning it is not a separate device.
> 
> No need for child node at all.
> 

Hi Krzysztof,

On Nord, the MSC is a hardware sub-block of the L2 cache, and that
window contains only MSC registers.

I propose keeping the MSC child to reflect that hardware relationship
and dropping reg from the cache node. The parent would use ranges only
for address translation, and the child would be the only node with a
reg property for that window.

Thanks,
Yin


> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

