Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305174;
	b=crPNdEfWB4zSFXYB9zHbB8M8h0GHkLAX6Lcr4WgOVjDYWEq+gvBYXnVjm7ZJSRRAaytv
	 uwnjQHzQwAqWsPcxBbLVgh0a3UwY4Nm/gdqxC5ELoqr57vqWXPkCdlDZTU9DhjprmwJuL
	 qQf+csJTpmKJsPlyYXyfMootLD8ba6UfiWvhE/d9gWJyW+vfn9DBjhdTMEbIeah1sA7F6
	 8xqVNzyMG8SQnipt6sl41+t47mdLwW3KAJb98Nd2c51eL5ShE0FfZda2SJ/Cd7ls7Ud4w
	 3iZ4/QKXNMjw1Fb0iTSQd4e/tiGKfjOP279RH2veFtKkQLhizJ1H8sZ2IP/9J6QM7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
	b=w0JVDKszUQUCgBDKv6iHNcbHG05ibfnq2vWhv5Ug3Up2ZQAcxjE3bnSSkxrLZFYJiv9A
	 yJoAOnJqn/XdCbbK04RmhwRM5PXS/WjBZKgzsmaPoMWCrkcE8TBKuBboUKSyxzMBDVSDx
	 qXpaUJJsiJ50fwnrYBijQYP9TwDRdKcmBJKcoZVURhfC94KZ/cquAgE0HXXc+2YqjNwK/
	 BxyrjI9t1rx69b1Zv6CI5+zDk3xlpSAQ28/poECGko9SS7kfT6BVR1+WWzgL//1hKpbgw
	 6z2zp7D/gY1XCQYe+WlfjKRF7jIn2B45fDlRjPnU2oct4JLA4FFoY2OIrK6E5OCToDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxbcmId7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWRs8AoV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B535606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B535606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxbcmId7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWRs8AoV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGeLa1494711
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:39:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=; b=HxbcmId7q46ViPyi
	clCy+Hd7Ducwlc+sHKg17RZbyxBYksw9VH+mPiWjOE8aAIXuRJgFudMzWLVmx9Mx
	zU3gxY3wttrQbGSM6ZJxWnTq+3lfMrTghN8a8+DVyqAZegHrCIWdNcBaJVSP3QT5
	N7khV8lKBdm5SYI+jS9OHvpkiaOWi4Km1S7zxTV3qWt+AJ9wcLhsuXKQnNlWSHpS
	dEzpfxs+aOW82asrGUYJ6iJupZFwuDAH8jp3yXGbnhUiiU6E7Krq/XBMvorkh3Fg
	Iq0gtlPcjE8SG5SzPRaRbZUGe+ori1RyJyQ31lEFPTscmlhPaXE1b4QtIyjVG5sd
	D8MlcQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtrcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:39:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso22935751cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305172; x=1796909972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
        b=HWRs8AoVH8MimCQwD5xTX/jGRUuH37ZYjdUdPpxXHZYOvgIEcvEBd3U53Dl5yEBxYc
         UeKR/lk9oWTiXOJMB3yfWJN4zLSX3xHMjQSbFbz/MtERy+81lxOnTPkDR5KwpW96XBA7
         b5O/AF/UPgIoA+zCCUHnVvh4aB5wEQhHkBdtWRRt7mcLrtvPxTIzUDmqNuS3QYYDCC8c
         bzeuAr5rMQqksrdY9hbgsnaIvciEDohfd2qfaQbBCHxeoblBpLh015wlbmrqkgXXldT0
         A916sAYFh7lqHYSn2vCkg62R4CwbloxGQOK+r+BVsYxZU3aTTdiPhJwGEmwTV05/1s20
         4eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305172; x=1796909972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WvkPYSKzG8UxYyXJ2Z+ezHu3RF9f2Uj1pQmhLVGMSc=;
        b=DOk6j2G87C81OLIlond5IGDE6D2kTFi9qrA3ScPH/Qusv5HiW8woJhtsVFO3BZH0LN
         1Mqj93cZvaEJzDRMZMbOzBbSnbhrq+s8hh/KdekoGn1Z2XVX04wl+SdjbIiBT9mlV7RL
         aDHqFE3a+Hm94vOwLwUha8paotahzlodn9wwP3uIC4NzHztUtgabVojKwva2KpMeeyBF
         n0WX7Kl0TS7rAkMZQtLZjON/v7FlATBjyBLFzPtMv5P6uE22Fcym94AdlVqT0sstfsXL
         Kzcape+MJ3Sag/cYNBUfwMFknBRo+GlRUgHNJJjh18pgHpmtGDlS7ezMBOXYh4zOSdfL
         Xf6Q==
X-Forwarded-Encrypted: i=1; AL+hErGKzFGjo79/h96oYP+/vnO/QQeluN+TqFtB7+Zw1tXIGPVxr9+IgTPZSrCqxh07DfV2YOrrLIG6a4RbysM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cMjBooLGmNYp4ZXa0ax3tC0GUYI6gIMtJ1clX7te5YAExik0k
	KCkps44y9616DGJFA4r2OwkUYl8qEX18D4HomOkULpBaAVAg1lJ/nVNJJZxE7yzTgCPGRhQGGk5
	WQ7fNAZGug1/sZigDv8R3t++Q7H2t6dzZ3sZxVFARjbquWXJ9PXjFKabAsa1BMfj+NkI=
X-Gm-Gg: AZFdTZdyz/hsJdHo1QzJb0ZwuHivNDPFGSDP12UCTV7muQUkQb6+7AJyFIWZtHV5Djq
	vkQkTWUl9S6sZ+FFTWzj2AF2lf2nNw8XCBpYBLKgpWYiRUQMS3gTk/VQ/DgbkPxquXH7hSArKzn
	bvLsMko2hNCc0Q6WAKGjyj9e3eU4Gwigw8D97WO7VklZ5Vy637QEYK0tKwUzVtUyOm+mV1+pBpM
	OEn2Pi2TMBJVpBnZGrjjDp6CyAN/L5+KDeTWlEe8Sluo33v6VPx4eoMZ+EEixMBXaJZ2wk3Xl6w
	lz3wfLXbVHzN+9NDheCOM8PI3CZTeOpPJPVmrexCxegkBvZ+JoHM22byPwIK75at9EjzzB/Aysp
	FzevUeNbtjpvpYvt1a8yEdAOmr3oRRIUTnmltEyfwIm34pP98HHyL/Tc9SMH5ssP3nilHRA==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr25472451cf.3.1796305171618;
        Thu, 03 Dec 2026 05:39:31 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr25471821cf.3.1796305171001;
        Thu, 03 Dec 2026 05:39:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1446122666b.58.2026.12.03.05.39.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:39:30 -0800 (PST)
Message-ID: <b0d40ce2-bf56-4c4a-8880-77371054bbdd@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:39:27 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -zMuvXupYbqBNsWrTUdh-5vP3u_NeEzO
X-Proofpoint-GUID: -zMuvXupYbqBNsWrTUdh-5vP3u_NeEzO
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b117114 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7Noqv42ESsYJqCCnGdYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXxwO8GZOG4gxI
 knuPSNgRVxl1WJ8XjWO+6PvieTH5mBz9lW+LEhvu3NedumUSgdo4P7Vqu0qPwZiILKGI0+iWiQh
 fFWzJIAJz4Fk9cQVO2JFdlzziRbMfFY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/oKKFN7QSfss
 1P4rMpBvuj6Lig8kSwRsR+dldPHbJpSzuFxrydSsIwI/cE6DGQ933/JVQKDi50omGYDMfUqGwaZ
 T0/Nvs/XQXkIdNsX/LsLF390bYFZKIbR1mf6pN6n0nfZA5oRZ3Aj53pb8irhi7KITo99prhId3H
 GdQUCJnPnz1sQBx+kdu1PLXDHK3W1zVmkwYjRtolW0FRJ+sjXWFKK43f1SU/GQ+F3AVCF4kxsbW
 L729Zn6XdKZrpLuQlO68zukqHlgh7rMUHIE6MM0LpTJbFYDIgmnZn2vzB6yMZ3SS0WsCSckUsfj
 FrqGdyFKJPLecRflLzM9hqHCp9ojSG1FIsMxIhPjHO250Nh0ibuIrH1YW6V18CqWzMrGdpcRjWN
 HrwcLgrc0Yxsens6mfO177xhQY14VD6Gyvrx+W9/dC7QKWKzCMrXW2qK5H+9dqnqwvhhNkWI/ja
 UJumsMDXZEMcueqMk5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/13/26 1:54 PM, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> This path adds nord-embedded-el2.dtso overlay carrying the iommus
> of the ADSP, CDSPs and SoCCP, and apply it to nord-ride-embedded
> and nord-rrd to build the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
