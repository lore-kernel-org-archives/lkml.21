Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300261;
	b=ttgHBP5H2TAOhMAEv0YxZCXETmyRISYp0jIcZsLhFhZs37iBobTEGP38a8xHQiyD4ULe
	 V4wbz26mcrX7IxkwQSIqQG3z0ScavN/6M+E6z/SThedXdG50Q1GGEiLVydyBK6lyp2PBe
	 US7jBBJr1mE3p0o3QMHZyFzZbm/EBIsZZZf+36H2VE+w1qtmnVD+ESOGwdiJrauvurkS9
	 yLTetBNX0lLWLq0dc/sG5NsJOG7hbdXbPuduYbu/9ODCiSO9P6AiS6zmSXIKJnEx1+wtE
	 8PnBSsCv01sAbIdMbJ4OksUm0kVeNbuDCiehXmrOoYYLt9/5uPg8ZlCGtzqjmi4L6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
	b=jMmPM9uLZagmV3wrpCRpb5zwO6KAW2NIiZKnRa4yJ+ZuQlprv6fCbqlhgyhJNmtUdRZo
	 5gNmxUL6+NxMeCGN8NPyOxGgPiVWl8d7ngELCMReHnyRNpdWyIR0gORPeK2KH0sIAdg7q
	 m4ot3j3/Ey48kUVmQLqlCpZiX9nPU3satDgP89QOtg/iMUgA/TGElyaklLYWlXXqM/Byy
	 PLUKh8YBtaAciqJsmSljKZPJCB809pkDhLwU5yP6tUh9EyRtoJLmc51OkqLurxwsOMiQV
	 sihgDDzc7dmtnApqFoGoyRQ19uB/ImUlthVSpem0KpgDkI0X61GutDVaCYAAV5GWAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aX2kHIUK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cor+dHxS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998C6606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aX2kHIUK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cor+dHxS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHHG01091194
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=; b=aX2kHIUKChb27RYl
	LkEu7aGF7uYd7MjpwRJPheO0WlKjRNGMNiNLjCM8vkK6eIBpYt3XzExhrWBw5JR9
	+yhTc8Y8ATPEXhDdVT29pZBWT1e4XqctYBmKr6fzKOpC5aib0tKVrPsKCMXKGGGM
	XA9xpCai+LZ6nw3Kffaw7ZrE97lhVGetNZWcdWFOT0be4X0xGKFMXB0CQUYDOPMr
	P0/flvExvO6FU8sFyPoEAyVp3jz2gt3Bnral3Cw8eBzIdrsF7mw6hT5idIWtbaJa
	iLtbMrjYRQ1ltBJSENSdy8dUsPaW53XDAChX+4evbpMOfkqrnQyyoo6gffedIMtD
	vLYxCw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdteyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:17:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so158891785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300259; x=1796905059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
        b=Cor+dHxSzTMXUzJrCjUv5XgjdZCu5nBeIfuYUgweYQ4FkF4/D6+s0GCqxUq3SWKvqg
         Zkdv2+7T9osuSIgqpNIptRKMO6QFsFwXsspZ3GoTIL4anOZxfWwztAGzXY3wuBJ5ONzd
         udpLeQBBU13FSSQAO15c9npIIntB5HrW7hvViNrxIVvf/LYMjUiSLEP/i0mA6QYpqtLI
         3beYsIQeenljPMBvDJghSttdwJoVlY62Z4rSF+wlHqHP1YO+GkQFtc6q3oDy40bcLfsB
         HyX6g0nK0Wqg/aSnDkCoGpqZnidEABgOzZL8utn9shKY2LYySlgEyIUcQSMXnH3QIh79
         M5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300259; x=1796905059;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3QyFUw0lQ3xfegir75QQSkNkL4Iu/9NEmkkj5Y6l1U=;
        b=N2Wdwz+LT4hHlKQutN+uKvx9STNK4TqGVF3MO7oTfPrHzvml/sn8Nf7syi1Wt8e3R6
         qCzF5R4R1ay3Lky9H/li5nkxvX0M77eBodtv/KBNEJAmyYFs0j8HP3fuNpl0LTn/YDSh
         /NhpRxt9yLk5hDWPGot/MASVT6dMH+T9c5sMd48sLNwmEmWVVzkzlcl4r89wwGSmLzUp
         pySPbdUk/8jD3Mc6xr4wYJiVVaTNz0f6qWg1cP1rPEjvz1sb0TAf5xCCnzYW2XULFvi3
         ErOE4xA236g2rD0SQcKNyKo2IlYdKLhn60ibOH6b5wGJ8oae8qR2c2c0Yt6s6v/lhAy9
         SeLA==
X-Forwarded-Encrypted: i=1; AL+hErF09TsNy9rSA68Y9GxCX18f+AQPTLDIjm4xPeFio4cbZuVa1bhHqOYQEkUGW5uASzg71ZkEDOz3DwelqHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/prh8hi4qGyrARsf5mug6ainyVXcMWVSQFcXi7c4tNEZC0D18t
	1CFrRRwUi5mkONbKYCO+DgKvjvmJN754DyYz3t9OfRaRvRAOnHL6n2MHioReT4c/fOrFTMKANWH
	ZNWariJYLr68W5j70+wdZNGdOaqhF58U2GZDkBJIYxqV5GHhA8GeYH9yxVgtLKP841IU=
X-Gm-Gg: AZFdTZedSaQfEwszGYpbdR+R4n6rYVQi1/gn/a9vVYp426+RPGbTt0GoqKjTNPhWHsl
	WEPBy59Wwp6ahvu+5MB1IMJqxoLyxP/8j7UXd1gVGSKeVA5NsQnfG78Dt823F90QWmYOCt4X9T+
	wLx/wKBVC7vSPCCEhQhISBl07E7O5v9gDtrwCnB5T+ALiNiAsUTrbbXptyaekhkRzumi+MbiNlT
	fDzYCz1s33/jVhWDu175Dh/b8kvfu3mhz2N0LT/KYg2+Q5mhypX7v04x/FWs05DHABy9H/tTIF0
	80ulWeo+3GcNBvfvVBayDAWgm5MsFD5YkMASZAotKGsz13AgkTLNsvo4WBtCAVobNAc1pK5Bt3j
	0ckCutssIZTL/jnx2X/CFOrRrVEO2ri4Ac5IBGfYX+nSIDljXPCX+rU/HvttAY//EAgw3BA==
X-Received: by 2002:a05:620a:8f0c:b0:949:7642:6de7 with SMTP id af79cd13be357-94a745a86c5mr211296285a.2.1796300258481;
        Thu, 03 Dec 2026 04:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:8f0c:b0:949:7642:6de7 with SMTP id af79cd13be357-94a745a86c5mr211291285a.2.1796300257889;
        Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1430802266b.37.2026.12.03.04.17.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:17:37 -0800 (PST)
Message-ID: <bd15ee2a-8a50-4a2b-83c1-8fbfc45d4145@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:17:35 +0100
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
Subject: Re: [PATCH v2 2/3] arm64: dts: qcom: sc8180x: add IMEM node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-2-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-2-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yvf5L8cFbjRkkuV1mDfFt19ra27n1koP
X-Proofpoint-GUID: yvf5L8cFbjRkkuV1mDfFt19ra27n1koP
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115de3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xEwACXjXRqJ6zTgxJ7MA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX8VEJ1e9QQtd1
 uWXAI2g5Ns+buWfTkFSA6WjxJCFBJc/ezrpAsE2vjYCrT7FnSq+ra9eR510Pp2Pzi/SP2hSHw0/
 FJY4spX/uL/HbLUmdCCGdU0Fcmly+6I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX7iaMDN4hywYi
 Cmiu4KB2dIZeNYIaI6d6gtAAoEseTNNbRkgkPHSYNCflwaHEKiDmzbfnk1OCIuFK2yDn+wtwr8l
 NjvxFKp6OpPE3/tVreKqjKBuEdfcM/Xf0njV7rn5YqYdP9jiy/C4kAG5RrhShghWDgY3vyYmtJ6
 r/RJXPmraPRZ6UnAarQGcCGGbm3t3sUfwdZujFlFVDQSWY3P1YsUY+sSZ6TyJKKJM5sj0SEpYNk
 iLSmTauqkncmsvIHBqHJh89u9MWUhdyYHyVjz0hpQBScyRtlH5a2ub2rtGZpyfKfkGrRoHZjYgl
 N+tCY8rH+Z5o2Zfd20rpDmXJ/ZfBi3+hULzaYT819n2hB0pcf49X9/tXaYrRpoTPVHfvtCd7uRG
 qfk5W6UPmoplVo9YmjZSF9yo6pi9atDOym0aYn4zIbzcAkbECOyJdBCypPLiP1/NX51Y3cj4Pag
 6PM0MhO+BhYUagtrs0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the SC8180X IMEM SRAM node (sram@14680000) and describe the 8 KiB
> IPA modem tables region (0x146bd000) as a child slice so IPA can map
> it via the devicetree sram phandle.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
