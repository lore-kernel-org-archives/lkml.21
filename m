Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435930;
	b=tm8cC+IdGjPZLhqy9a6GuHOOUTk/EqUoTeRU7qd35YMb4weUNM+SMo0pa5IbVrd6BXqw
	 TFsf5ZhHlmZFT1hHBwu9Z23CDOpmz2H5QMaLHrRA8ii8Q2HBt0ZlaE3VZdzKVDmGeGKA2
	 Zt+J08pXBJAgum3tiZ1+sZxEMpGQB/zMdCKBcCAyKvI/apwPbBUBC+c3bqKm6vMy0vDkl
	 KR/nz5kOkclW7Zb+AiWT8eh1M1zHEchQvGdAnZ6Z8V7hozKnTQ9w+mCE/awZkwEZyZJHv
	 tJvuYS6k6+vkUBbKWpxjjOtFX4Ro5JtyUiGrGYhX4ShhpLHWJVTKeTaa/teiih2M7AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
	b=2hOUVoe8+15txQB0NK7VmZmA4x786ScJ+D27QLJBWy3RDFdHzYUrcGUg+ve8IwcTW7qY
	 zVqQ+ayEjTVnbY339jFr+bXWVz2RQ/rO8gmLupP6DFRbnQHEK1gjwARz9e3jzfeeLT7uV
	 8mwWG2/cbChOSGu7OVAeGvQxhFcKX1d9efsjLYdpHk8dlmmIBp3GLd5y3fK8Y/OFGPFnQ
	 f3LX+qGjvb30Ir09EqeHrXwTub8Zq+NtAA5rIPoa03WNzqTToYPYG+kiQi1FfO0ZWzfcJ
	 EjsjoENZvvf6RFmPSWsPmPPlEydKP+JiRFs5bFbSGZmdGK5OwKdAWffnhmGiO7NRHMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFABA606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFABA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7H82935555
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:45:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=; b=ePbfuX0JICemw5o7
	TCyWGSDBgQXcl8KfQW2S9gttLDLFs8P5nfuBDLwvjfeCsDySOCrxFdIonLdZH/8A
	jYK4v/lTk1vzlOKl9kbRutz0SA2i5MWN+UpDmAmUGOfx+dgHqhr33Zilpy/GSsTH
	QN4bkiRJxXA/L/YxDby8DeSsccLK4YuClVFlkSsgX1ddz6a0Gh6pklOPB4XFSZZd
	N19TVDj2iD7bA9gPt+HV1+3cWIejy39lulz+wBfeJsIv1ZZJU4CJhLv6GUD2WOmm
	iVGXeAuyChPtkyDgHZVG18P/pQ5e/4LbrZd5zZz1WWhqHzwYtZ2YH/NF23P6qFwV
	VSKViQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46hm66-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:45:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso4853481cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435928; x=1798040728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=ZxmkRPHc+IGyX4enGVhvG9T4sH1iAJM7WwAynx1qPRR77zmSOuGCpFDBUSCYacojF/
         IZiDLEEnwN4ON9EoflC3488aqlMAWDVVosz1On4PjGIr84N8LzXwdwWndDb+aldY3LHL
         3Mu7ZNNe5JSpNTkbUQDb5rwKqzv37P+enPww7je7iLaaRAo9zaoYvc0crz3oIOdoU2nd
         EpACdqDhL7kmOaq9rEmxUTvW/Gaj5c5piPyL+KSyAmQ9NK3neDOuQchG83EkoUGLzLst
         tkAOsrirnh0QsUFy3V3U2NhB4Vx/xVjEefMIGJoIqGJpmbzpy17hPr8k2RoqRj8fwgyM
         Jf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435928; x=1798040728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=1gOg++Yyy6CgWx+1WJkyX0iRasK0yXVE951v1UZKV0kgrUtv5LCAFvTsxIuFZ4ltyf
         iJbTxiVpC0u/0MYCGLpMe1UaNL+OoHDEgfTHejXEz0FJX0VPl7Sjqcm8fjqq7xX8FjRk
         Hfj5l8yN9nTQP80QiZYqaGZJW8tD1Lq5t97mwtkIqWw9924wQWZQFh1+jF0aFye3a9PS
         q+UDFGqEYsIqE0JuKfyCdSGRUNU7uW7aY6T/lGAz+r5l5FtG1y5D1o1LAc1FC039FLN6
         MB9XCihi5ZM3QqjopEXBnXnerLRCGAdOUTvqAVgrbbhi+Yb/7FsL3cgKpMLVnQLvIARX
         hWJg==
X-Forwarded-Encrypted: i=1; AL+hErHHsG4qUvUl/S078HFYKQEbOa4uYtopefk2JQgk9+AC3RqrIgZjOwBrs1JraNF5+dZmeCDN0+oqeqBmvpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN3ARKLyhW5oBYJYrDRx5+FnfIDKVHSKIXRHC/X0eSi3YjCylU
	k1jzMhW+qOItyXfpLAVhbKTYs1a4Qjf9w/orG9YFBTfaHG+p4km7dFEmAuZ6fZGETOhbv57TBcn
	z5NFwhynG2oWU/fRmAvEnl3ptsrEBasz+zh2JbW2wsElXt3yKjV4QsY4yfBWYZBWv8p4=
X-Gm-Gg: AZFdTZc1vzzEZzAhTDalU8apXChecGn9+sWFScyx8l7mbmP2DO+21VH9X+DtzFgFZgU
	ObDyFeQlQ35UqOvaTLTTIZ2v4OlOExB1g8lYllYYVo1krViesawDE1dcesjYgIge1Y8OkCkNb6W
	yKNq0r3zEddSBNQzw0GMKh7cdSLdXRo8/DpK2Weo7n3yFMFEXvXjMT9X81+A6NaYZCAkqF2MIru
	rXt/M/4HG9xsn5/c1A4sTDYM5kJ4sj0V5ZC02i1BXW0GikKL3+Ex48nZ89A5Z8wHeGfHj78NnkR
	u6ZSQ8sVCZ+A0VZRVYmCX63tytQ8tI5yLPqTiogXv/QoJjVLrXlx+eD9Glt6ClJG15GKPlz0elx
	X/lYweGviYKTyIymH6S9Pdwo4V1ZuD0i4U4BISJDoFdtmNRt5ZzMGvwxYpN7m7XqlUWhqv9a9f+
	k0rnqoEA==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54342511cf.4.1797435927905;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54341621cf.4.1797435927285;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3da2sm90606766b.66.2026.12.16.07.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:45:26 -0800 (PST)
Message-ID: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:45:23 +0100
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
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22b218 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=0lX10UMfl8eVD4Y3y80A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: wsA47gMFRRNrIpevYA7lA6xR9RgcsGDq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXyRfaVvbAbEEF
 ttv3rQYm7jp1Bqz0EgOsvvN5LWzphE9TnCIpan/HKjD2CZqS/tv3ypn2dZN4sBOfYalzhFF2UZ2
 5oq1Y2I6r5zq0O4HaeaGTiL1mrOE+DU=
X-Proofpoint-ORIG-GUID: wsA47gMFRRNrIpevYA7lA6xR9RgcsGDq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX3nGNQStdR/lr
 Du4jV0qGQGibq2p7AAExYgjLGSRILL7KVPlF+aL9dcXbhODXwCeBvUDnSFBShsgXoOTOKJXITAm
 yxNs1BpD0mlhgyHJnstDIVunVAT+8By3zFNaZ38rzJ5NL5qrJlfltxC+sGN3e/RjK0IKWEIr8us
 HdNL8vbiO8ZuUbYPMJmQyYGOQk/pMHJ8928fE4Aw/JkPSPRyc77DekGrqIvL7pYh+lJmueGVl3F
 MPkCB4ZCvFXJB+LrMZsb6EMwcqFHztr/WJO+gOqN+n3tAhfg6IdoWYJAmlvUl2mzzcezTAC1ofR
 HKay3R5d9GBBvbBMUspRpIiC3a9qWOl8tvpF79QUMJIbRZFopfUgiyyjHptAncEyi7e2v7qA5Mq
 2LgGzNlMdG5LwqYr9v1JtHRFTbVjoGlsjjfF2zhmOdcd5WEeHYz5Exa2EPSgkr/aP6XqSLRCeW9
 FR2l2CczwFNM1HBSB8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160062

On 12/7/26 11:35 AM, Anvesh Jain P wrote:
> Add a helper that registers a GLink subdevice from a named child node,
> while keeping the existing glink-edge lookup unchanged. This allows a
> remoteproc to register an additional GLink edge alongside the default and
> have both edges follow the normal subdevice lifecycle, including cleanup
> on probe failure and removal.
> 
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---

Sashiko has good feedback (the second comment)

https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com

Konrad
