Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736028;
	b=TshCFYc6tpultU5yNGFboOkNQW1I3QRw3Z5DX6g2Uqv93HyXDjv+1zrC95/THQLx9SSZ
	 ivKFw9ZrCdNG+kP446BUHJDdFC0su/4NX3YP5bdGJvifPD+7LGC/PuZ/bSeomTcoPID46
	 3TVQFrWGAO3FlVOaiAAChH1mIz/sjEAVVajAc6oTin7SyhaRoF8gJiaNQfuWyZNr0eeVx
	 3EznJu+8yArG85JV8kmdyarYcsxXoEfhX10OEf70a6zeNELxTitW3tzLKlj+Vn53tEdd4
	 G5Ylrlk1Q1Z08vnyukVg9CnQjcg1k3ivW3Lb3X58quv3FNwvODwjTOZN3msVzHpodRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
	b=XsfRfwRLxXBLp3R6ToElvYJJtzTiqIr7T70Xjxm41bgxpkhpWVZyaaP9QT6TdqHt13/0
	 2AzQta6Vm0VuNrPW1S5H6ONfGA5m+9UyUF/eiz83c4WrRih1/twxMqZIkBAUr86o82M0e
	 hdJd3+PgLM0/Lz2vp30V/Fqyd2F8seRjEv2vuAZQgi2RER4hnwXxis+O3J8tduMNNGT5R
	 UMpI71p57uw6dAohbQIrNge1ML4rVD/4EB3reLQg+OcKZ04al7MCxCiPSs8AXj8Qbuigs
	 iEVnczaEnUJ2ZCvah8hiNXn8OB6KtTbfdvqzTAuX2Ah7cE81zjie6cajL04RMePAtMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRBH0Dsc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+kIIUW5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57037606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57037606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRBH0Dsc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+kIIUW5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB2NZ3178607
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:20:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=; b=jRBH0DscN3MBLKs2
	8sVRkIjBRrsHcRehZjh/Lmc+/RBHoeYd9Fp/FqC/cNRFoR5AAX5pPH0U0FVNYw+R
	bKxQ1tPKghJ/opMeCj7sdXnH+RD6tUYTsnMNPVh8SUgn3bTKVrv7P8f5Ox8ZFSdy
	26MIpOONnPOqDISCw0qDDJf7d3cVSD/em7Ejz3Jaa+0CY8ytS8RWYu5UBn9bloxI
	o3IOhYQ2PD3mdDgOE0O00WhLbWE5RSdWx+aZi3ZURAL1ask/QCKnjpl+7U8K0wyj
	HOlDNcEMU/uvhaYuq5MHNJFG4aCsMTXw34x/iqr3v/0sStsK1QfSib3Z4SEGby8y
	PieszQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv694sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:20:27 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d9a3a6edso90939646d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736026; x=1797340826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
        b=A+kIIUW5urLm9BItQkLMZlJcAAfn/k+r3E4j4IKiR+VAxfOVIBhI45+5FRFl5Npalh
         RHF3d9I+cDCazPbKLGi/CqGDLll5TfPp6QtOJZ3EgbEkr/Q7CefyBdgMbDoGWl0QNMkw
         ts/IApmSHsrt8ZuuOew+DGkDo+n1HFnO98XTEs9wJQMuK7ikoDJqUXAT6TWA93zxf5KJ
         Y2qNIZfuIigaeaQNyUSAVRUfU4KDRuQUZVjSmiyGsfmTXvdNrioGnAZesNQ7bbUipakI
         0JOPkzhOuQaWTtlc1+nlUkgPtJTlPHeJzC4Rn0qYx+xbllCkau5WeRVU1m4XNs0A2BHL
         XnAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736026; x=1797340826;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
        b=sujPLunFh52JtNiKe+PmkSzEhWozU4Xi3qiwPFARswC7SDCycZmR5Jpy5a1698xU/p
         sbNOYMIA0Xs6SKjBTJaaZP3sB6rkfGLJfJihQdGupgWUMlun80ApB87Obdje3/8zYe5O
         kIH/MMiP3P/1MvEWyK1VzH5cCHXfe3OmwuuANAGP3i4N/Q1ny1HFJPpMxRIot+WSlfN7
         3nrh2e2keEqVFAsqs1HSeNTIRlbNJAZuOVOjwXMvcawBqH4Wbdeb4FVSxGd/ZSjelSGQ
         1Mw4arQMgEn9Ns7LM00TO7AiImJAtvYI1ALXC9PdBkshCkwyL4sLfQV06lq45gzk4Szz
         gT7A==
X-Forwarded-Encrypted: i=1; AL+hErFpyASkwYZPAMot0KbJQf1606SZSr0GgeyLopbVhSzUETqlP4JBlmqqLqjKmbp6C1AM9Lb2XIu8Pt1dVuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBkRfc6d6OdKboHvpAg3vYvU9dvP2n6l/3smrBczlKN01j6VgB
	ttG2Z/R5q4Po2QNjhnAYBAVwRNK+0VAFGi+iJYi42FJ5cAcsCs9uuwRCdppbLT3++YggUcXNRaQ
	MyCTWmZtg3FdXOHiAOQi0MlU4yJYwgsEaKTWmabeK1aD4aLbWVZRLClZnQNdTchBhGzE=
X-Gm-Gg: AZFdTZc5Rx3NHraAvqpbbhhZQxQCMxK5io51qYWgc9mux495IgjTqisPGMZqSyYqxAK
	wLxN7pAEKmiDphgpgDnJOZm9bXZe0GigxJAbrqq8rl3rOE9z/AnFqwIPCkprtg6kHQ2DxpjZ0Ey
	I4vs1I0WnkbS+unYQEufpZtoA/Gs6F/QEdR8X8+3EzPmTHn7d9iULBVEmrBTmKWKzBixhcI+q/w
	vy5aRWwoFBRsVAExfRv+vQZPQCOYdEUUj7Ci/Zt3c7pjLaHhVhjz3N0Jt5bfD80n3sH/3ZfZ8Us
	xvVcjH0jWYMDSyBl6s6SOFhQ38KY7MQIX1MR2iQ22DLOkPbGU1qcasEaLbryFbizp87+P6OoizF
	42ZCkgLCoD8WWucz5aWC14YusxPtGNheKztd6tcmDcUXdWB18nK1twNJyOGY6ZpbGgxM2Y/ne7b
	F1j8bmGF3XvVcQzXVu+EYTyHnE+OFgsgY7vIg=
X-Received: by 2002:a05:6214:238b:b0:921:decb:27bc with SMTP id 6a1803df08f44-921e2453904mr188092806d6.10.1796736026355;
        Tue, 08 Dec 2026 05:20:26 -0800 (PST)
X-Received: by 2002:a05:6214:238b:b0:921:decb:27bc with SMTP id 6a1803df08f44-921e2453904mr188092106d6.10.1796736025657;
        Tue, 08 Dec 2026 05:20:25 -0800 (PST)
Received: from [10.111.160.67] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm115110786d6.32.2026.12.08.05.20.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:20:24 -0800 (PST)
Message-ID: <d2f33f3f-b586-4288-9cea-f0acc671f39d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:20:18 +0800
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
 <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RqCc9XisIbMyHoOIsxXmrv-K5CVvMa64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX0lB33njq3GF6
 CPszAVlaGR/EVN1ydnbIL7xNV/3h+3hPwXTVWrQvuHEHqxL14udoRGzhLt3w/qWLkkYC7Ro8VsM
 p84bE450bpRubWLCRZNt/LKIbG3TEb0=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b18041b cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=P3iI9iZXIdoXVCZyqhsA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX4NA3mw2USRup
 GsWACzmN2Ek2zAXELovpkIcptYGo8+HtGRcWqekPqC/oUb/9CZNB5q6W8oypt7IBTcW03MolUF6
 I5SEY69WbyzLSHVHn0olJDNVvWEJPYp5ZyhBjPsnL+b4cD4Mevmpd/HT9qKzLCiDvphYfRwUYXV
 C3jrDOI5qyy/hG8qqP9rVqGlTaYibEJlDWM2TGvWuWBSEgUVzJ9kz9TRn8cMsTwv//XTaJ4JjGo
 28OY2p5BJsAb1iMbXdAjw/rTA8wx5WfZmoIJJUh7jGhBFw3QXOcfn9cng6Zzmbo0sxuwmoo0nEp
 lEj+v5IzXcxhzYT51Br3Rxk6gh48dDXUAaoxHw+fnKOHbnbi+amZoc3yDIfGVDwaYvBFdOX3CF+
 spGti8v14Swk2rse5DLqOu8jqIvIySuVJ6hCXwz/STe72/HsYCRp2D47EwTHPjrGzErQYBjLMRu
 MUKBLW8L7AirL22ChZw==
X-Proofpoint-GUID: RqCc9XisIbMyHoOIsxXmrv-K5CVvMa64
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080045



On 12/8/2026 7:52 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 08-12-2026 15:53, Wenmeng Liu wrote:
>> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>>
>> Add dtsi to describe the x1e80100 CAMSS block
>>
>> 4 x CSIPHY
>> 3 x TPG
>> 2 x CSID
>> 2 x CSID Lite
>> 2 x IFE
>> 2 x IFE Lite
>>
> 
> Commit says 2 CSIDs, but DT describes CSID0-2. Should it say 3 CSIDs?
> 

I suspect this might have something to do with the VFE count, but should 
fix it anyway.

Thanks,
Wenmeng

>> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
>> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
>> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
>>   1 file changed, 370 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
>>   		};
>>   	};
>>   
>> +	csiphy_mxc_opp_table: opp-table-mxc {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-300000000 {
>> +			opp-hz = /bits/ 64 <300000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-400000000 {
>> +			opp-hz = /bits/ 64 <400000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs>;
>> +		};
>> +
>> +		opp-480000000 {
>> +			opp-hz = /bits/ 64 <480000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs>;
>> +		};
>> +	};
>> +
>> +	csiphy_mxa_opp_table: opp-table-mxa {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-300000000 {
>> +			opp-hz = /bits/ 64 <300000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-400000000 {
>> +			opp-hz = /bits/ 64 <400000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-480000000 {
>> +			opp-hz = /bits/ 64 <480000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +	};
>> +
>>   	qup_opp_table_100mhz: opp-table-qup100mhz {
>>   		compatible = "operating-points-v2";
>>   
>> @@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
>>   			};
>>   		};
>>   
>> +		camss: isp@acb7000 {
>> +			compatible = "qcom,x1e80100-camss";
>> +
>> +			reg = <0 0x0acb7000 0 0x2000>,
>> +			      <0 0x0acb9000 0 0x2000>,
>> +			      <0 0x0acbb000 0 0x2000>,
>> +			      <0 0x0acc6000 0 0x1000>,
>> +			      <0 0x0acca000 0 0x1000>,
>> +			      <0 0x0acb6000 0 0x1000>,
>> +			      <0 0x0ace4000 0 0x2000>,
>> +			      <0 0x0ace6000 0 0x2000>,
>> +			      <0 0x0ace8000 0 0x2000>,
>> +			      <0 0x0acec000 0 0x2000>,
>> +			      <0 0x0acf6000 0 0x1000>,
>> +			      <0 0x0acf7000 0 0x1000>,
>> +			      <0 0x0acf8000 0 0x1000>,
>> +			      <0 0x0ac62000 0 0xf000>,
>> +			      <0 0x0ac71000 0 0xf000>,
>> +			      <0 0x0acc7000 0 0x2000>,
>> +			      <0 0x0accb000 0 0x2000>;
>> +			reg-names = "csid0",
>> +				    "csid1",
>> +				    "csid2",
>> +				    "csid_lite0",
>> +				    "csid_lite1",
>> +				    "csid_wrapper",
>> +				    "csiphy0",
>> +				    "csiphy1",
>> +				    "csiphy2",
>> +				    "csiphy4",
>> +				    "csitpg0",
>> +				    "csitpg1",
>> +				    "csitpg2",
>> +				    "vfe0",
>> +				    "vfe1",
>> +				    "vfe_lite0",
>> +				    "vfe_lite1";
> 

