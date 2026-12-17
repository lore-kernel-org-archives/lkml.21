Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516147;
	b=Xr5vJJ6vbRjqxd6r1K+M4MuA+GBNBvWVg7sgxsY3CWb+/kIOOK64fZMJtyv8MT+Mt2Ro
	 bUPjV0cN7N4QDLIE00XkQ/Lr3fRvdpIWjMfy2yibbIBV+aCCSwIL6ZgTLaFF3okv/KR53
	 meVGOy934euMqIhRa2n4AbkXzLdZkw7c4OYeYqSQ6Pv2Bw6H+b4o3v/GTkFUF4etxVeRp
	 /7Rswi9jEruupwLcr3ip8KDO1P1bqfcCTbnXjo7Olzcz4YDCf2oKpk7a0t4vBMtONgehz
	 yj5IKrlWpRPw2bmLLDy6JfRgW2oy/7osCFtzLXcKAj5VEn/dCPwKcIvpnJbAYzui4bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
	b=nFHWvylISHL0Vf8KZdrDpHyiiNMSNl5jis2FWWk77v0lhOPMlMkQaTzPhkShEdXT1MyM
	 PlibHjJIp4531MLsu5bbs0C4GYO0fRITD4XDzl/q+odXY2etOwu0E9+PQnhamLr+go7zr
	 tihfFyjEGm/dbeuNFoVrhnYE7oWz5YKbRXHrRI9niDa0o+SZHo0DBZyhYwQUXOk0CCqlg
	 bi7grBAuvr8zKZcnmkwzyVsgm749ttD370N0Y8OjVTRlpn2GxXqlNqZWjVLht5ZMslLcT
	 ivpIhRgUZo0ZYYqceg2xSR0HKAOdnuM8q476X7BRlyK/K0OZnrNQiBjVxTVBNLyk5Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC8D606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC8D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLegI5sE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLVxCk4F
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqNX1023184
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=; b=oLegI5sEBp/QgL34
	srCqhFwdcWF2U6LFHXlzckrEpLfqnhpfG7aKrvzrh7HSFCAel0w3pYVBSy49/seJ
	ifsXfvyLyYXi768lyLckf0iDFZBBDuy740Zv5/m01UIuL2uCApfQElaWCtUgFdQt
	3YGqTUukE8LqlTsUYHmibx5oMZSibZ9l4JCr+k0/c3SFBJPqDvUFqn4vWvBPEaOu
	X4lDyuTyRw3kO0n8F+lO9bTQV4KZtFCz19cDBNdKSeQvcvoh0987i+Os6qQwJ+f0
	NlnbxE7oULs+qizLUJb++WuGPAxkv4FBWk5Jy5sEEz8Q3Naun1xUuF2ULV1PUJkH
	b1nVEw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3w71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:02:25 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce3ca4adf02so516557a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516145; x=1798120945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=eLVxCk4FQgqBxPJZ4EADNyEL/Q0Am7ULJQjcrnpaRnqXkKnBd6td0D6IcMsNza4Nkn
         IlVbs8WdnNQelGCvQf9kvMIQPynHXcNF6YytNXiJXkcFJmXYz2yqVd/sMwEqhY8YYf54
         CwkH+lImokQ7wbySd2XeGpy/gyTGxLT3Oz75ofiAx8TD8/05AR14h+oucpzyrEDFaunk
         re5NBbBjPFGqMrAOji7F8dge5Xb80SBSiZHLZ5LTpA3mN4GGh4AiHFIG7rrq4d9NZ5rI
         me5Qdfb30AU6+F719cvQWTpH+arLWW5D/jTIEuzh+fHz7FVOkYigbY9KgGe/pHXx531X
         gacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516145; x=1798120945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xm0ePPZOX6G0hTT7sq1Rn7832CyyBpEdHh45gjscpkY=;
        b=T3GwDONLI4buzmp9OSnMrVLbOpLhjjgStox1Q2wdmWF+n/RX9CT/iuQdpPvfS1A1v+
         rehyS4esrmJt8ofsAqwi77dqRzCC0SC9qN52/1FsKuzBs0lxUT5xVAs3zgkbQij/3au8
         CKeutAVGLb6pRUpJkErVM+6+HwIYdFqoApLH7Y1wXB/oIlzVFIEGQAm289I/jwhGVqlN
         o/qFhEqeer0/dA//eboXQbSnjSw8nnbvTmZ5yrMP29PebzQsyc6DtzoSmMLTC7zR/BlT
         0ErZDTsBZ+NrunmsaA0K/mDIA4ftyoME6fUAovfrLbx4b+9Mdj/O6PNidyv6YEp3Y4DZ
         yzHg==
X-Forwarded-Encrypted: i=1; AL+hErGpxz8H+hivdJYj6aoqlSEbnysTqHn1sih5nGekz0udDZoMp+YdbTCEW3X3eTzmpUDklwHFYnc9voYzZ3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc/aXDafnBoJhCxI9M4irWFiKpOHVSBnibabBU4Z88H4uk/8IU
	kdefldvzg9jz9ksJbi7LD3eGEOCx/WT/fFIdsi7OfCSU0CN6sGfTokhrZCj++uRoALWmKh7ysr+
	dhKRt7nzKPc8ptq0xppXAII+ktmdjyfzhqLsojbPVSi26iyRmiXneVWuAwG3UaUyMfz8=
X-Gm-Gg: AZFdTZfvGtqIESR7R1RBfl9TqepCMa51JGv908GRfUIw0YlkvBv5Mf10nE7QKQV4ATl
	BiRkRP0R21MPTc8tD4iSDNKZl95a7Jfi6cf3TTcgfUypBgqjx3uPuQH/9RzhHZjF0Gv3cptDBp+
	haLl0Hr+sUbqu5+DwlkfkZFxYo2fX+0nS2RcLgKoBrw8rvddhSWbuYPj368u1lL17i1o3rwbR30
	XxI0JlxEc/JEmeBmnkOxRB/Kk09ShndZgNR63rj/tlTutNytYQ5oQr4LfJ3IigvnkQFDGRAgmZ4
	U3QOvdS+mF4BBzw6c7J3iQ4UbvELA5TzKDbQghbgcGzagXAFuR4yV91KCPmN7MYyvWvJrO4P6X+
	ksfXZS+KIRp/rqPLBOQOFBTkZmV7PsTawDJddPA2y1SY8oTg90bgOr1TXpcUpD0ZboDX9Kcwvup
	fLg0RwJtH7JmhDA3rA
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203235637.4.1797516144817;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr2203186637.4.1797516144312;
        Thu, 17 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.31.121] ([152.57.111.100])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm962238a12.25.2026.12.17.06.02.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <ad7ba810-1993-4d85-8b1d-1124785cc943@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:32:16 +0530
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
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
 <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eNOM089CyWJ0XNJlHlIFfFIBkpTN_oYy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX8v2lxav24suH
 AcNf06T+6oLM9BxulXnr/duFUTAIudiU8+y7m0sPaBGxtYQp47JSZ53aAFSP4Vpi6EYsZccU0BL
 3Wxpkn1cv9P5ApQbbof2UlT8HDk5Jw3z7mtrkQK/fwYhpgctCAmA6/qprUSw0C+2bd2E52mWn3e
 qBWkmc5mMz2uIO4I8EP4qFGOjrWwFRXI0R2cK60hjm1whvSC+n42XEHGv3OugMwFb/MXMju0UjV
 XTpkqws1Y8XlZejLdurEb9ytAf1AbfGzzSJGnEGndgviIdmO9vdEu96iFlDuEKmaN5G5ApzWCva
 QSGQpSJ4Rl/w2zQZs04OHsSUKJ1LdejEKCM6OA9rPUtFDuVZfE1d0WCMWoE1p0wngfG0Y0fNlq7
 zcQBES+M40EWjcL2g+XGGUOgYFoL4uOA0J/d2T/1QH+KFTWwj+maXxyhc2wt7B46axbdqBHqA73
 hl8GYB+yLNIo9lr9cEg==
X-Proofpoint-GUID: eNOM089CyWJ0XNJlHlIFfFIBkpTN_oYy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX973YTalbBYpw
 7OtteW1r9G8JT9d2S0PaH/985HHMqfLi8VVsxvkJLHiPtWkQILUvfWDrBH7Fgg2tROeb2OgLD1p
 8GoWPZUvBy64YxGf6rrJH8gDT23JSHo=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23eb71 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=gWsHx7cjBfqgOSqaTAx20g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=QIGa_nkvD0U5bojFYRkA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055



On 12/16/2026 9:15 PM, Konrad Dybcio wrote:
> On 12/7/26 11:35 AM, Anvesh Jain P wrote:
>> Add a helper that registers a GLink subdevice from a named child node,
>> while keeping the existing glink-edge lookup unchanged. This allows a
>> remoteproc to register an additional GLink edge alongside the default and
>> have both edges follow the normal subdevice lifecycle, including cleanup
>> on probe failure and removal.
>>
>> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>> ---
> 
> Sashiko has good feedback (the second comment)
> 
> https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com
> 
> Konrad

Thanks, Konrad. I will address this in v2.

-- 
Best Regards,
Anvesh

