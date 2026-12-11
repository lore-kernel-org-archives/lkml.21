Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=MIzapSOvjuAfErOGsPUBaBxrMjMnDRjfnWdmqFS2L4ZgT5aHGkVVJcIBuskju+vFWcyr
	 V2I0Tf1VAo0gylHhU5+GB8484s3PhmMkds1/xkWC96R+ptMv+iLFon/bvE5G2abSIr81J
	 tm9EYF1Wk4z9sXBfZl7ZWQB+0fAJDeewtf1woIU/6EqzJFOBe9LOygvBguxyBar0kRjbf
	 t0lEDSB6U0jmDI10oCQk/iD7WxON7jCDSLJ/aDiaWK5Oe3VCmDeqruiWRL1dBwapYYVrO
	 6kwvKvggU9XvvtkBCCgKfatsrPFDkI5VknJVeDt02xu6Gs1H/w3iQ3//vaefGeUghKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
	b=RpukSPQ0xLeK2AAsG5Ppkd+KTnF1BSjsE5EiMt2fNEiRMNQiNCbhr0DKguLJavCOje7T
	 FBVn4c2XP7xdkSLUyxavOrkWW+0Q5auoCeTHp/EKjFEKYItQ3GJyRUbGzHSbJGNPm+74G
	 Rx1CD96DK7PVYTWQ/qssst8MjSbFiUXjemQBORvclsO3fZ2CUsIbxEgsW1zoqYTJ371tU
	 sSZf6db+B8ZW73IK8eBaFEcY5fXFpw3OfovCXuoxWpWDL7FNIebBLnbXKIb965GTTL576
	 b4XAvDmsDHEpDtpiuJPWGMcCspm+ytDtHVPdTYxt/aEjGDE6FzeWxPyBqPQ9mgqvkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24B7606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vl9N3jwN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSiC977t
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5lG1483855
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=; b=Vl9N3jwNgVWn+Tup
	eK9Vh+fB+X696Y4pFeA5oEdgXTH+pZI6WpKOlJUs3Nzr+wlrggH+/W3PeOFOYP60
	VMv6WRfEVD707ZKRDfrusPzr7+DgQUJmKk8U2ts9ohRw9XglmdKaU2DDaHM3rOAq
	NuEBtAVxiY4XfKUv8UBIhxpFmHsefb7wct+Zwdw/vIgQrRZtI5o3S0/6j1Okb83L
	uzfnS0tF2Gw+lFl8IthGZEdFu9DvOK6IYjw8at1eSn70Q0sYlrvebrKDzKqFkvln
	RQA9n3D+Ne4HrCwsErG6XpdmV97vcf+Ts2J1pedcA1DpiLjq1WM8WBDkuDrbgx1A
	jBS41A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgych-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so3035391cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986776; x=1797591576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=TSiC977tji/S1tlrBrmTwtB1wqNuKy3RQ6inwVMaXPMWAcEZYmH/keQ0XPEZSnABsK
         EgFgVOoj4nYq+2/htZMCKn+DoYI/M6q8eWo6oXttgA3RFf5+aQLgHqtXIV+ok8p5b+nm
         ChVyWig9K+gs51uBENF5BSey7Pd0jvcEEbzLTgtkGwIUqlIGjJx6+gAPMzucY9+8p+bB
         VEsgPP0TJ8HCnNVO5lYUfFzEmyflU2ZykGf9XzbQytz2fHJuPCq8S0mBgqv1MKKBriQh
         w7+B8Zn52zxveHSKqmWs2fCEjMk02Mfo6cleDXZLVtPWlv26MW30gH+fb1eJE28tiqO9
         RxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986776; x=1797591576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1evTBEu5CcCdAjuAHDICQ1oQOxVraUsviE44Fce6zg=;
        b=lKfpRh0K83l4giZqdCvfQt+eZh28lNo3K/Yt6DLWjyAYqY9EgHWhAM3NGqxiqDfPdS
         /CAXYq6qHKjXbdwB2wsPDc6S4H6hiaTG54Q7MFbEy4/E6tz189BH8IYyP5z962UkHsaM
         nxYDn/e6dy771BmjX8zMcqHTvv2Xn+Urq/PJf9sRtS41fpe409P5tTSNdIwDsnv5vjxb
         YchvKifXXW4PkWl+haIyvCehx64IuVzHCyrr3+cjKLBWO+zTK3MQ24iRrh6xCZ2o1uGl
         znRhPT8+yyX3mJK+YfDg4g169yoeD1xJDap7KoEuRi2nySR3ngy9FRCQeopw62BcdURs
         XRHQ==
X-Forwarded-Encrypted: i=1; AL+hErGm8OfFbY896sXoB0wG3YUPL5m+LyXm4c9YgxM7n3OPjJMqCEZcSyFFj8ZoywO8/1ejDs6+zhdcvefABE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GcyhBzqr2q0F3lCH0K8dPbx7eh3KRg5Fy005l0C1GEy+pes2j
	Gh5M6bqYMRPPzoPKs/HAH4pQarZWHGuutVJeZkAc5l0pcjjM0z9IHhaQv+UkDZ4G8i0A5A1V/DC
	yZUwHAED8d37q6MtU/JAcBwbHk75Zi7hXhzty/J9MksJOX9S1nXdkb6Ecg2dP09L0seo=
X-Gm-Gg: AZFdTZc67BoSKkiQGp0+wcR+5yTrplHE2wKR8UeYOHBqA3pzTx/OtJaYrn+AIJ8ooz5
	9I1ddIK+ha6yfVZ5vfJ9ncrvXwlIcYGToPVEwCvZTwLb4vH0x/fKzyWzSJdr0QWrBzhxFwzqxow
	zJzbEDZ+St58eSUx+ZHrwxtu+YUuLQ1OAtb/dBXDDnhc0gAooWsR/0712W53G73yHOh9JrfPXhG
	RMeq9ldhOokDS4jDt8lfPvAV2CwXJPsa46J2y9PG4fQfIf6eMrObOynz6yffKi7ClWkAZOCkDLU
	3b7k/Y5NrOHpbK0oOLgkf7yCyJFTMVdchn8szt3/2cOerb1EDmbnWvc5TItudRzjYHAJP3gDHA7
	/cEwBuWhXninmADYynNjOwGsfXQpuouxyMRt9Q4MFchZBYEkyQeidiP0A3jVrVTGBJj790nM=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673361cf.1.1796986775879;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr9673061cf.1.1796986775288;
        Fri, 11 Dec 2026 02:59:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm70343166b.26.2026.12.11.02.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
Message-ID: <d4f22ef9-5f52-4ecc-a20a-38408895cc59@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:32 +0100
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
Subject: Re: [PATCH 3/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Supply PM8010
 LDO6 from BOB1
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-3-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: f1gTQqGfFJq1IZl0sUzQddDquyb52cLn
X-Proofpoint-ORIG-GUID: f1gTQqGfFJq1IZl0sUzQddDquyb52cLn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXwtxIOZOtFVdW
 0lKAeTJPOIZty3VZMNGipbxzQeieMPlOTX8lCvT6ExkfN0YIwM70hYcilM5WccClveOzuxwu8at
 m2G7uK7kjwaScH4QNwNx/3mkVWwHRlDsFqIVl11NbOcua3D1AJVjYaPGeUQbGecJWngROdR9BvE
 CtMXEgUlZerM2hpGEzGP0xpLZej5dlefVVx0CScKXdS7wSOCaPeph4bbe1EkdukbSJjKrNcvgtd
 pOzD3/VwR/lzl93z4HyIE3LrLZFZv06pAJmOu42yrsflYtHNINgkbwH7uPK+Im/RbBGWMqI8aYk
 HTWL6EEIpO5cEajQk+E2vIHoUr9shb9KcV+cYJVtMyqJrPM9j+X7xcmULFm/KvAcC4M43xq0LCC
 pMvDEb84E6OVFevBSxA6SnqIAG4+Qz0q9DmIR6YhRRGMaCOGOG5M60XchBsjDraNy4qbE1UPOgm
 TehKME2v0wDpj6beWHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX/eBnZNbf9bZO
 GKVVTtR7xgC0KrJPuiMusnm/3QszvLkvclov6B/JDnoZeoMTwhfQrKSsg0FTbJbefROT1WCdGsr
 Knjt0TbafMQagAAvdW5bad2zPppbkfA=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd798 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YRXPKOlQMCt6I_PfEFYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> LDO6 of the PM8010 at "m" is a PLDO that this board runs at 3.2 V, but
> its vdd-l6 input points at vreg_s6g_1p8, a 1.8 V rail that cannot feed
> it. The other SM8550 boards take the input of a PM8010 LDO6 at 3.2 V
> from BOB1 (and of one at 1.8 V from S6G). Do the same.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
