Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595953;
	b=VE7Uu/rYSZebrXJyE2Vuw/20U6Zbh0j0d8Ko0r+5D71csWqjQfpwDBYBlv1aNgAq91d+
	 zhJ4UrTLdZTR8p5Qv4tbNWSs0xS7znj5hbwJvYdneZ6qhm4Jky45D4771ypHUSaJDTDfE
	 CtopacIowTMJ8tjl1eaxH8Dl2uSnsWMbQG85L3v0xnMWPkGzNB0yXPcMpK4RIXvXlY+Lk
	 sFhlAyZLmlCsEigMNnFBgmVYCIbMCUNAxcREAiydy9YqBdTp/idlMWgru8auui0isyX7Q
	 OQr+W2tObmh9AGY6FiSbGOgFwApZvycK3ppSpd6rPhVvPYo2X4Jn7Fff5pP9DsJ4STg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
	b=1dWZAqSDuI/6bmu6d1NQKlfCuKL18eOIFIGiKx6Abe/I/7/Kxirz4Yzk3xZ9GNl8LA1b
	 yUjBKYL7iTLKxeCwgYrAsWirZHGPn7bI0lWxaoa8Kaunah2xAzSx4FY/CUEQHa+fzZ/ik
	 PHvMmSxNaQ+oPJVg0zcOAEUoK+CSg8S5gO05IW7/5SFnKLe8dZKzWPk8QAxlhrWqvs2m4
	 WRyIWUboKU3Rkoe/j1NyNtsxoi8lNEmSOx1UIzQ5jai2EP42yfut3opwfBbzQAIrbH3r1
	 EahwVEUWrtllIK8q1HvhR6Nl+pVRgFYRNS0axG3+BMeMMeN/glBrgFL/do6Ov4E3GhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73B3606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfqgc2454430
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=; b=XojyBbPFOk3naXtx
	rTepFGRcigd1pIIhnv2C7zP4wJVm5FtMbq4K27Ra41ERS4eqpQDFGYCVGSe/ujWN
	6FsFEMFNatCa+MJJfisaODNZ4Fx3tKHOctzl3SEPqcFcq/1bsXbZ3uW/GPhEoSyn
	y8H11CjQwJfRJIAGUO4NSJXlDUqn26z5cVM0eYyMDXLxnkKpIuLHKDWYAJXQqHch
	5OqWpOo23q/f6QCtGXuirZrwpdX9KK0+NpWE5GckasvoZV7zWqA/jxzMiFV7ijQY
	SzO9+aaxyhqfC90J/Q/zk4m3M/OnLbHuF/9a4Q6bnJ5g900btrbGG7fAubXWfqDl
	E8lWMQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1e44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fd8fa45aeso25466385a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595951; x=1798200751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=h1Ngg1XZvMG8MvntgoyCF9WMerhMSmv6LQW/6i4vnaTm/0sWSSvprjYBDBL4uILPih
         XiWWOHCMSGVXJBlFPuR+dFJyUtwI0CQuNic+55Jf5c5y3kKNRY5+ESNYG5IJOhKINyLK
         VB0XQWvRhPGzWKsb+Cwt5jo7/Z/Zp7HnB20IorAy8USCyDXzINzmlnKhzb16SAC+1ssp
         rH3WEiaA1S64ohhSW6buY4lDlZcKZrKaBWo4OExL/odI8AQpqgSNAoAcU+RXYfeOUbwf
         e9WjFTP/1oRdSetctd7EBMOhG//2Dh3RFl+mcvP+ZMtiw6AfO5oGD/j6kNJdFiedUTly
         /+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595951; x=1798200751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=nKGP5cULGxVvGF0ca0YwLVI7QIPWcO7xiHMwVn9WrkYDODZMZcplFpaMDpiE7g3Qny
         kpPZNI15CcuJwFkinPx/9DNJCCOGk/MffTcR12ulwanAvHTC4TOE2AcOove/osQ5MIgV
         BN55axSbIbohFG1TsjWxVRdJJ1E1rGwSLRglp1z5zL9Su0eMW4RwaGU/cZVdNSjK4Qvh
         iJlDQ0ug4Yi+U8dCYxEtO30uebJ50z0t+TRS97aHjI3PSUtYuYWsKQJ75qZVQpmGPGG6
         tJ38hpqy7NxcgZ/cAyHJHa5QQHXaBrSfzqxWNuPDej5zPSSkWlifnsi5C8SlATVKLUqM
         yX/Q==
X-Forwarded-Encrypted: i=1; AL+hErF9rGO1rtoo4KzhAlnl2DfVF/YwKmbbVhS6M5TYvFBfBoJeoep3lgJRg5VNIxaWCmo9sK69bHMvAySRvO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyddRExo98Yoos1GrmgrrhmljXt5KVvzwPlbN/2KlZJp75S5cy
	6+aIHmgYppBO9fZ0qXgUjNhZsCL108M+WFXsCIC7RQZgiRy4P2ZhAOqUZeUY0RFoDyxwWAi63Y+
	u/UZkcBrTZE5rP+uuwaZbi+WeBnEPFVLG9cia+SvyF1LTrXAn08ltiyd28yxpO9chUqE=
X-Gm-Gg: AZFdTZcYa8iQFn7yvlNWaOiTwmtUpG1AAvHtkBSfuu3MhgRvfNABdWXxKNdovuns2cc
	85iGIXQQonUrhufTpLshGnoI8nL0nkHK3meRt8NDUqcQ/bu+L3kxPd634H9G6FPqSjW54pCzAO8
	LNEW1lfTX7BJenAijfFq9KC8NqQxzsH/vj1uwsviyhwbdSXuqStFi/zAgQOQtTugocXV2rjq8jA
	foM4X8RPgXvP3byRo5RhoFrl7dy39rMW1uZnYvnYGnv8BYbbbnh3wespD1cibC1Aiym7bDwykNF
	0nIg8tJSjE5YwGvv9yYEvzTi5N5nsqmlPocGR2s9ixLhQhe7a+jkpqvc9rwV2LjcDXocEXdlZc2
	Zwf55Gz27EW6pz9NwsaG02f16Pj0gSzU0dfE2NxizKkH8k2KhulPpOB9kFQQ/JS8QaQgbFMISK5
	r85gYFhg==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885682085a.0.1797595950831;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885677685a.0.1797595950253;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm259184366b.63.2026.12.18.04.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:12:29 -0800 (PST)
Message-ID: <ee88a3aa-f6b3-41a5-8f8d-8690f7f8a28c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:12:27 +0100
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
Subject: Re: [PATCH v4 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
 <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: HHgH3QVMGIgQ3-pSE9t_ZKSrQgdZPNPa
X-Proofpoint-ORIG-GUID: HHgH3QVMGIgQ3-pSE9t_ZKSrQgdZPNPa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX1mksPeDjUeWp
 Npb7UWdG3LoyJr9daXuWn8qNSobR9C8y88mAR9yOrBlEZnz2pF1Z9x1cYakL8hURqR/YpvtS2nD
 kDg7jivntLVCgDDP6a6IxmcWkoNuHTcp4ji+AJ4HvJcTHX0pVbJoAijfuLYYBRkAFYJmQs+ViqG
 80CFT9cIg9xXsa4E1fCwwLEhATVTqptiqZIbMHXJlXayMbIl9609DJO/tRKNGnxaJt99B9R2dG4
 WtrhABRAgCTUXGR+pCPPbtQNDpKtE6hiA1FBFE/5d3HufZFDowBFMsOAr9GjZ4WD/CpXcuK5gL8
 otaUE0a2dDfGAY6yPDp0eCYkMWJKMzO7RY58xCU3xg7BXRET09ZkgPm7P9vgi/b54ZlX06TBLVM
 3e2tkpBqe1sZmDoayddnxrJemRU1rXnXTQKO90ukipYHfVPd0yUzmcDpyzBV6NmzJSNtbJLBfK7
 T+y3jrYI1gBkk3NZWow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX9PfuzydXHdXb
 7WrWnEzz/6JLhHgzwoFlWnFADv6LYtOKoPybGx4IJCSsFbfVbwHoVOahGBu263vStgeuDfvANIX
 LrEp5Z9lc3yJ3DYlje9eYv+uEGYASBQ=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25232f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180048

On 12/18/26 1:01 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
