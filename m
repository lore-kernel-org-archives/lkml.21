Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649455;
	b=R5U/qzXrJKjiDrlbfeCtBKT25nswHQpfrXfHhRakwI6U0blbIOLbii91Ns+oTrzHtE1M
	 4Fkrcipou3xnZv0v/TcZHdEUNCci8UR9L48KGCqmwfn27XDNkdQpDVBed4fIdzOt4XjVG
	 GyqSg+8O7Tfb0HFPubJFjTBbjMJGuSlVjvt+fZtvnU42hYlY85bbQKVrfLr0815/8xLgl
	 OoW+8vGHiKRZ5vIlTy1aMVAOxhmiJphLWd1qpSVPhnCP5qdFuNyVuy8Y/vXFjJurRNfLu
	 oZ4uwCy1yC0VTjNzRsOro2j05oehl251CE69/WJIMBb4XEUr0KPdJl8jLyrrwbHMA1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
	b=qkOd1owprTJHinl8lqV51ZsiWdju/52+9SdsswoklDjVK6MHnfOU+6uorP/lhgJ8H6lm
	 BeBI9wy6KQuECHHM9R2DN32tlow7xv+Dux9vdN7dbrm4Jy/CDrvs3nGpMUn6EAmmq7P/Z
	 s3A8pb2cVg2Sg5MSJ3nc8+6inBhX0xhhyDYCPJIInBnD/qHh2ijDWB7v3/GlsawezrkaQ
	 xPobVMQDQihLdzNbRreXur/KRrZKZdlydeSxTdd/MLxWs4qRKnBX8YI4mT3pfo++GVe4E
	 PIWEBeH5fciGDE1+8jGOyk1ORsxU7U+tHSLBwgn9PIkgftvrvmUKSWQxS+XwaJ8Nipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfdf+GjA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j/MnLfvR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0E4606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfdf+GjA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j/MnLfvR
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CdNOI3642051
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 13:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=; b=Xfdf+GjAa4KlKhSg
	G8JAV6awuQssaWiTrOnIFuA/RAxHNsX6YPA4d87rBIScd6d4K8q0AhUfESC/dgYM
	RyELAzTEVyLCNmVDbSHxTmU3iqhyrFWy5v41lIncDRfSKpT0hVNVAtODgbGMfE7o
	tuMowSHvVb+e885SGF3sibGHNuxL35bYzertFhGGiBs4YOBtU0xqiEVcwJpVO0Pp
	9W6dUkMIDifKcyv83m+Tv9KQmeGtIzY/jniKQdpGaX9fUxtS4o7C0vxrnHbyPiKs
	nEvhLRmvaWYaaBKqA+aLS2QT8UNKCFt/bPQ9OyBCNNw5Hsbpa0gyD58GqWWSzAB8
	+OQyKA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e845m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:17:33 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso55345241.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796649452; x=1797254252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
        b=j/MnLfvRa0rbfaDnupp75qRaoD9ZuMyOPbTjn/pZHp3/00RJoVs+NGTU13MrQ3jGLU
         Nd/Y0NuctEGMy/apm2wpqgTcfFxfqKGPwP9nJviyVt7AOp34TAX4atPht3styaSnjEJA
         X+COVUFEiWlEKNIYruNs2a0dGM+L0XhDvTa5P0s1fgo+QyC/rP+bI9S19I34sCFm+o3h
         w7tJVYQldiVuW/vQwuZlfy5hePU/Glsq5Thm4ebOdRU5xYQlwGf/bZu7kJZhm8f7yHbK
         1OKseITaUYI95zjrAWli3uev7PN1BjVQ1dQzvTuKGjFfqgUHtk0zv/ykhfCAV82Sfeag
         X31w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649452; x=1797254252;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pf0QolfmuQDVIS55i3jKLIteeydKjgmp5cBfWZyqP+E=;
        b=eejAEVHG4r4cOvUDUD0QmQ5N/9s9hdgdYFWClfjRshyxq3I4KB4PmRFTFyegCqDrqM
         Tyigvw5Ii/e8t9BZrLLR7SBLlu9Umg+18aiOTiiytWqCQBYTYmL5SY3NsVRHLF+jyLNb
         AaQAQCgnD+f3Bsj8WSoOeW4p7ogwOipxAYZLZ0Z+xYL7acWrw3o3GcWo4LduLUAMz8QD
         sZWcRKtpLKNCcf4FJEzAJ41Wuz1ga0nQin772uqm6j7kt1Gura7LAirSb+q52v0tiXxE
         1YXF2jHPFWQVZEf/1l3jK1PxXmrrBuTmnrN5RjdVWZ2EqeUh37dnTJqzhcYTk6I+s6tz
         8ogA==
X-Forwarded-Encrypted: i=1; AL+hErEvMqqAGPqV4hzHXD8Iir8kudUNpVsy22Izk58Yh2/NStfAj5RYU9OIvn1pqvsJVqb/4CMp47mzbxl/TBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOMlcY7EANve4H5vl95R/hDh+Son+v+IGnnoE76V6zwv0XN1wx
	qVJB1RgX2hO9pWf0OvRA899AUeoz2oVO5UkpK3hySyEUnrNO1/qwyyI1FsaKq/jpeOSRECPeFN5
	dTVJKUOI9ZB2iZjdNdT64r2eLX5Nb/yFgMWxUvhByjmE392epgWSwvHcVEEDtL8ZM0qk=
X-Gm-Gg: AZFdTZd1ehiiRAXmyO7fTA+SfXg5Nl1C4ixqR3ZdaQsY5D1gF53dCud/gB+HizW9FLV
	uq0F/9EcOIuqZhe7oTU/57m1WyBfr6cq3egXu+PWitY/c9XgC2ptNAlq6oTGl/43IiIR8DGOSzm
	wA/uikKVMZj/nRintRlHRLO+LIcoLqpgzizjVFYdRDG1LycD8MdDgjP3xGsDtvr4AC8N+azrDw9
	BVUFHDqf2/aZogauj8I4zziUxSOlB5EyEjxTORjQMUIN2w1uPmC9s63JgBp2PdSlqI0BXJjmwJV
	aTC9l4W8o1NQvVICRU/K1j93EeInN4rj8G5rZvTOpobL9ws2MMeSl8zHkaTWwgi5UUptxRm1kdi
	/tIrw06bQjh4AoeOpTtaf0nGi0jyh7kYJQWwro1B627SNSk7m7K4Arat4zkTF9TBeIOqnOw==
X-Received: by 2002:a05:6102:a18f:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db13e5be90mr1714170137.3.1796649452290;
        Mon, 07 Dec 2026 05:17:32 -0800 (PST)
X-Received: by 2002:a05:6102:a18f:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db13e5be90mr1714157137.3.1796649451874;
        Mon, 07 Dec 2026 05:17:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3f85sm3179873a12.4.2026.12.07.05.17.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:17:31 -0800 (PST)
Message-ID: <71707848-50f7-44f7-8a9c-7a16a8d294db@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:17:29 +0100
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
Subject: Re: [PATCH] clk: qcom: mmcc-msm8960: Fix vfe_src MD and NS register
 offsets
To: 0x200kb@gmail.com, Jerome Brunet <jbrunet+clk@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-clk@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-lumia-01-mmcc-vfe-v1-1-ba3bb6118e03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LkB8WjZ2hz-izrF_J1wATthdu_gKSvbT
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16b1ed cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=--LMsirMEU9vzoA_lfwA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX5698Mk2TGs8C
 4H3dnuEAROCfJ3+G1MFA0gAIANI0WZFSpnY0oZnSF4SeyQAJkljjt/IibxlGyYFInmneB89JAXi
 Hx8FvwsMHXIS8v4YwoWLzL4otaGooUUoH5DdhLumLSdPVN80zGKbTTiho+IZ2HcBxHuRZWb4hFt
 F12QcmWcMBxOE3xByeLxRDuujplxflxcdSVgeGdidqj7fA5dOJt0Jmq16HrXZa1Hy2ZnWlJEWc0
 WpyJBFEvAK+SUPVEQod+jlO3+2SFyx5oxGj+Eqhz4XqCHoEZDcQT/vU1u6/DkcnfnOVxP2dYiGJ
 JcmQqdvp5UncHKXI7veW7rjNTi4dKYNd9ClsaGCiKCDdB2E2DSOzh7pC467aaISmlLFWRxQ/cUk
 B4rk0SdVvCgdL1GNeUf9AG2nqHB4bQVctdntKwTCu2HPupr8holIjsmmD4JBsknsldF/T6FpFNu
 WdhR1WMTdJx4mRdVIGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX4Qqqkm8DFo9d
 JtbDZOH3Id7/oXfy/xn0p31tciFsv9tX2sG2T7wZ7HT1q6fYqFvN81tBQGq19WJajuD1XnhTuUG
 fPCEbKYDh0Aw+pQTU8ilfmas9btnvPc=
X-Proofpoint-GUID: LkB8WjZ2hz-izrF_J1wATthdu_gKSvbT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070042

On 12/7/26 2:07 PM, Bin Kong via B4 Relay wrote:
> From: Bin Kong <0x200kb@gmail.com>
> 
> vfe_src declares an M/N counter (.mn) but omits .md_reg and sets .ns_reg
> to 0x0108. On MSM8960 MMCC, VFE_MD is located at offset 0x0108 and VFE_NS
> at offset 0x010c, so rate updates overwrite VFE_MD with NS fields and
> leave VFE_NS unprogrammed.
> 
> Set .ns_reg to 0x010c and .md_reg to 0x0108.
> 
> Tested on Nokia Lumia 1020 (MSM8960) while bringing up VFE33 camera
> capture; before this change vfe_src rate updates failed to program VFE_NS.
> 
> Fixes: 6d00b56fe8c6 ("clk: qcom: Add support for MSM8960's multimedia clock controller (MMCC)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
