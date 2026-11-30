Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032272;
	b=hMyW24eg8oi3Yyev/S9UJgqNaHbvsEmh8ZjxKbuodWS4lhx6/zveUbMmnKTfVizwH4Qc
	 CR6DH1g/LyYrNanqcLRpJWT7UTpqkaWyaeIR6XmJuHWX1QNgMDrj+hsODsPDOs9OKVHhF
	 3ysbpmz7wYFTm5+ZRQ1/ZPUBK1z7aYvmhXAGpPhXJMpf75NI3Rbgbp19SFWUujz8MlIWu
	 phoZRnf3BQMV1B/TDoS14t+UgD9CYgHk9sPTN/p78ggRlxiHTOte1S55s3ewU1W/nYrqO
	 AScft949l6PpI6IOcNtxKlLE1wxikG3d0n7+gxAEwnNGl1YkT03mII8/T5fKFhy0TIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
	b=J4hwUNZrHcZOadIEOzhb8ZBv7Mnrt8B0LUasE04268r/rwTDDOOTP/HUH2XYuVeCcnrI
	 ATOESI0yZg2l0/2n+lALx+eJyu6D2p6/8e7/DbFNY7Ob0Ch9ym3p8FtEjWN2q1oAKKepP
	 KwcJ/1n/P6hqDWpNblCsqmlDKqNcWRQ3hDmmBDPFb6enLIh+5c6iX2Ujuj82Wsh/E5Uoi
	 wAH2JVwYPhAvZD1TCOTJbbD4bBPmQttVwgknx28hT8OY3NFw3Hjt4j5Pwa5hTBSylO3fK
	 Payc5MM76W3W+RWvDJnWhMpwScVhHrN3pfLKFIbcI1qw29JKm5925pzQ8eRXg1wIa3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NIOI/8JV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E97A60A262A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E97A60A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIOI/8JV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6HE1866208
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=; b=FmRYOpZoiputgYnq
	E37JSbJ0uRFf4xdYKBpZFWprTB+OuyQYwCsb5U/eMznUB5JL7JyBmPEL3k/a1gzx
	l9wV4N53Z8017+3ZmM7JcJEfJ+1sGwh9n2vD4YsuImnoDO4f6e63DVONVCqB85x0
	kI/gTszZkvmFVs24SySLOnpnoezZeNWBlJkDUK4Z7CpdKNgZ4VsUsVD/xM0M9jri
	FvficSUU2jBq8muWK9AJcaDFZ09evE9PyNh1op2axpjg8/gEgSpUNi05ExnAL3Dv
	4NXmQ2OPdfUQNuZUuFndFO8P7PLHd1P9iGi0eSzLfEgz4oCUzvhLoQyJ3+kiYdiq
	uDtTcQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqkb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16792351cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032269; x=1796637069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=NIOI/8JVqDUM8suy6LniZ7r3cwPT9dd5PYolvQ/2JRRWgr7iS/aYgadTmjeAsuDWBz
         Jm8sLfSWLyhANOwwspPty8cWvlf96hkNxEhfTITrcOVbF/b9Bgy3unEmHgD0cHJIMxup
         e48QEGlb9rLvtkPMC+ZZYlaKpo5kQG4LVXVKuiEMkuEgNvqK/LcuYgfJBrgh2LYPxLsn
         4g1z30KirZatQCyft4CAIq61A2OttawCfQFQaL7ssZ3A2kLK9pKWWugx/uvsf6i2/vQ/
         srOSJ1DWi5LSCMsugT3QNjJxcKhKDikNeJ3uH51BxOzDYUdW1cdUkz65lUqf+BpKWbzi
         fNog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032269; x=1796637069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=c7IEXYxRGGve3yng5zPH1bgSNzN61MpsGFmHELlbl73r+qzVwrd/QUsSbMNNu/sYUg
         7QH6k1VhVVHhiAeEE0PJYYpXh95U2qtVBlngBdy6MJkpV3B8qMYy/HpqeguZKRHYVR6w
         aVJViUpsaLVk93I0VH4K14mxBS8fSqEAt8TG8kxdUUC02g144+BRkAqWHbgIk6ct8TQj
         +KI3SWFnY3a8//c27mwb8yaHYE4bYCKNUqVUacgCkZChq3iKzoDZXGtqMXApwq3chRDb
         SGwWK7Xa9Lumby8HP+8yjW66Or8rYJDxjWEcbyo/kf1pneSTKTXSa5I530Q2YNAGAV71
         AEfw==
X-Forwarded-Encrypted: i=1; AL+hErGepBSZdsaVNCnL5gVG70YRpfudhGFdBJO49OY7YOiRGwRZe3mTsjkbl0w9hgfboEuGJa8FogQd2gSS0kI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WfI/+z4pwrsz3UeTzZugyr7ceGbumGMWqgCCZ+rxaXjqOjjdA
	DAC1h6ZS3xMRd/aJEzMJrxaxCMXW7RDgcgt7BthwEvShduQT0GNp76UfjiVi5BmZJ1B3iOWtIal
	XWegunnocQsthsaVWEvOTF9TSOo9sf/kDw/nzN+XA2XPCUIvPeMqImPMIYFlw7zLhFRI=
X-Gm-Gg: AZFdTZdxfkbeAe2vJW8ZE7epM5jmP6mByloUD0CVB9/xIV2fP+R2ufcOKu5LV/EvZID
	MbL4fINe/Hb5VVI27bEQvDdZWEjfAMFQWiFEnpz9Wst0PxXntS71MNx3Z0h38WG7bt8OzDBH0A7
	BpRPF3IKE8DvwgAlWZqlRry7nHQdrfwAXFD6luj0hNflRNzl3kpfw/qhvd2Z4JO6uFDbC//ohj5
	LolKRrplTzXQpDJpcxuFSJL9Zr5fbiX/8B2k0qiu7eAyAhSY7mv0VmBMM6MrajrAFAyntINRXzm
	SoC1JdxV3qMbLtUwmQt+eWSXVdELJ74voepe977e8COhIsfdx3c+eCifYgsCT+3MpRc1kHVABUX
	3GMASjRbu+1A/KCVhkB85v0TLvensLODbIMr5a1/FX/vS+6UjVaXXlnZEztV6DdQ1axYk3x0=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465731cf.0.1796032269488;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465381cf.0.1796032269073;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:08 -0800 (PST)
Message-ID: <b24e9e38-e54a-417e-895d-2db5c101b444@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:06 +0100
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
Subject: Re: [PATCH RESEND v4 14/20] arm64: dts: qcom: sm8650: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: BENJM38WImc2QabovFLDPZW3ZCrD-6po
X-Proofpoint-GUID: BENJM38WImc2QabovFLDPZW3ZCrD-6po
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d470e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-6LNK2qfndYdNMV3lHIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX/9fh8AFEXB7b
 D2+ws5Z6VUWZaEIJvNRlJDgquj9uxAU2w/wSyzCB79fSEdk7j9ecphNthpF5XJ+g2fYLbh5OXoD
 qnedghdDYnuDjHnwFt3L+G7jFYFmxJ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX+9oxA4UxzvHB
 Sn2hVHxGjeLfJlZABjoOGawdCCVdneXDMWA6JSALZOdyJ2iNWtn3XBrhoy1j4OUs8UCnQQmArL8
 ZRHIsoiimskMfCITTJZn7wOMXYOp8nqSXT/51ZqBdD9z872edn95ApPexwsfF1QpxqmBLdVLHaZ
 /IOT4Nz5OHvxmMtvOEOEZWNmlZGq/KCgJtlAsPSYBOZdk6jBKfVjr+5Z6eFFfLfNSK7dcHpoKRr
 SZCvKGGqgkX2y79uWh1xPVyvLSeE/nofzXNcg5zi6s8tDXWoaOCs/wpdo0Oqn3jJGw/BZsPdtlX
 qlVKQWF5tOYbb/l0+j6CuX6G7PUENoKblxLNyqmazScpRiNAtI1DjLUi28Vl/meIIWr4RWfkp0c
 K0eTF4Ykg/i1ZsJQ9abWvbnbt6+mh9+EDhXgq7fSHYEqC3aVgwdpPsPq4T3gP3kbojtjweMbdQZ
 ElBLsFeJTkI33t+IxWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
