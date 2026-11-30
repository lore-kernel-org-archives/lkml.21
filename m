Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032178;
	b=t6+fy4Br94W2szKD4k4dfBuHfDSMplAqKcg+mvlcQOz1ELpZnjU97SGVKUjwawqfQKqG
	 2CW7p6nlKQ4IpU56AiK92ZIbDMhklmFBqcUTYNl2HBAEiBGdq1q+W72BdspyI203m7Yjk
	 mshoOKeNZj6c62F1Y9s8kes8SgeyFcYjLFVLM9UHcZyb6qY2FQUE1w/m/3eEy6dzcZ5sJ
	 kLe2s446wsTm4edqn0yteNQdenbqtxusM6kbAsPpq3Comk/JWNlFx9GZTSNiQIonfws+V
	 fN0U97Oc0DdPs2n5+la1/nIECcC8mj8MlN+GOC+XzT+s+nE98Ab7OB5Qa3Nnmx6lPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
	b=aBvEwhBjWmGsQ2Mn+zsRHj1uC6G+wVTpbjtTeKXnrT7J3QgnLHaTu2vs2wYwmIvGfYvU
	 5SbzJXe5qPcz6VPnKqSoVetLAl8NbppYjEuY7sIzUoLWTAtRBDR6oQfo2e7eMuCLNKFcz
	 3s4JPRhXwyRT/5YxGXMX3QRRLdttonVKrXt6HuRhhb6w3daMMR8JYs+mHzA7RH6JVByn1
	 yQLN3WEzy9Mj6dFRYlHiuPWofYxpIeMnsep377mkVpWer615ZRnMr1pzLrLM10DS1qNg1
	 h0tSGJhNQtegzK/20nhPc2rPfXZNcom8yJ9WzcL8egewh+OaROdE5K2eK5/G5sNk7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW81R0al;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5233A606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5233A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dgjFil+0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW81R0al
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V89p1866284
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=; b=dgjFil+05vMTqy3j
	8PLcGOHhmmYdlNwC6VusTIDdmdAG8qDxuA3Kh9fIs+E1RCA+/1qrrBQIie2MRZ2s
	E+xRC42wiE95NW+9p8UYnXTv4lB/gjOEcS62hFcJ8g7gDWl8AuGq3FQjBIn7pdfk
	hZ/9jvUDImM6Y++KnlpVVtskziEifIh7dpaZNePQG93Ok7p/o6zdmNGU5tEt2pCe
	I95PTuBs2+GJTaT5UyqWuvL3FVbxnbcsrejeXFs2py1JruGNdeWLryrJdyKQceKE
	4BW8U2DFCQ1WnfSUiSZn1MUB2EktzpCcEvgcd3KW3RhQynZ/zHIt4G8ooaK6F18G
	VlH95A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dq90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso28235021cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032173; x=1796636973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=WW81R0alViZJPT5cTwbIA/m/oRtYqi/7oxNkXHdsuNuXNIh2zzuX3hCIy4DW51g+Yh
         eSCKOpZY2P3rqKrhiqRN5kHkR1SO7XgTo3xKkgM9t46mSgW/PQLufxf/VxlQmrM9/hXP
         hiJ7cnwdcxTci93W8SOMtnsuVl59TFhVfTyEV8iqYfIA4Tn7rvIdCvu/X7u6v49pc3V8
         L/f8I9+MHsbTtrpdpEy0C718jB+dzed2cfxGsTfylH6gvch3VdsUolxjNp1I/NCPmR+A
         ZeXGWD+k3abbOpFVnQc8RdYwQXp4VimzOzLXSNAMkjsDopswyNtqMyckmUMWgYklRN1t
         y7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032173; x=1796636973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBHocJPkpBQQgiWYo/as94HG8cu60HuK0lzDAv5G2OA=;
        b=r4/895nVy6+ZTo0kNhMdgUra7woTKMz8Ilcl0VbOjH9D+CuPdQyORx/rH+8qn+eOCc
         +GkhdxbEu+MrSTUsAY3yGx/NCzw8Xxzw9952hhCw4NlY5QIO++UBF+z1ZN9u/hnWvhqY
         qNWa/QEkQ7S/8ikDBv6FYnQqoUKJXlRfzaFgT0R61t71+QEVpZO/XRWumU+EChVoT6J4
         ekVgLhzk6gdCNaRjY6563PG1XFa4CUEQLTVxWdQ+UUfuWV5kQqumlRgG83mvqBIiOQd/
         UeQTqNmCvGodkcaaGflzA04S5UWRfQ3mstOwny2aKQ22sqAHOYCCZkagaD06yAn75pGN
         7C+g==
X-Forwarded-Encrypted: i=1; AL+hErHE3TQsz6JDzWV0IGYVzjXlMgT7stPmVi3ZaAtAY3FF14PgGAj0EfGPq52mzmMoOMpcgWULb2DZMZb6dHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yEHUkIgi5hhzVVeAwyjKhaRz4DurcRXrRc8f/boMmyC07hNZs
	L94iLbCcC/Yzk0oC6oFRY2ZiJV9F7atltDatoyBGlYbsozFDKYnZGxZir8AHCqreVVv47qutaBU
	BU58hc+QcxALY/02qQUu0J06yfH2r3bBnKKhZq+Onv5EbttR+ZVd5gC+zbLhp25JP8y4=
X-Gm-Gg: AZFdTZeUkDiyxiRabmMP6DXfC8WFv4maT04UgxdlmiTmyRj6pVKhX0GtRZasepTMNnq
	1a4dKKuuvcgXRpiS2lPGiLbO65vhEWpfv9EJGpztivw3C2KSTR1jaEhJakmuoIqCTwhMtMKYTXv
	ehfm+Z7ajUo/9u+8CmCV3YSzlvli2ixnIpkNQ2Y+TUoIhV0EbRlj7crPzFUD8bVN4w7H2U+BOJG
	inwb4IKOXBFCYmgqHUExNJGwcLoEqnuPGsa9g7RtFwTdJwE+/vSjmsiExhhV0nog/jCS74DSbpa
	BD/Er5UtshFKzgXgztmOZyDhRO6Db3/EAj693Xt1fqmK/wIB6zMBtGvMG/0b0OZLoHLTTkrPzSj
	MtiEMK9gSDhPcAn6nk7XknPTIkpyKlMNxRJzQ1At1cdKx0XPJklg5g8fkeuz3B+9UNtVEIpw=
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618782231cf.2.1796032173429;
        Mon, 30 Nov 2026 01:49:33 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr618781971cf.2.1796032172982;
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:32 -0800 (PST)
Message-ID: <45f18994-fa80-4ff0-a54a-0bf8e32e676e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:30 +0100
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
Subject: Re: [PATCH RESEND v4 07/20] arm64: dts: qcom: sm8150: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-7-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ZROhKEbq9Y1yAfGb7BM7W8aqukXf-XDm
X-Proofpoint-GUID: ZROhKEbq9Y1yAfGb7BM7W8aqukXf-XDm
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d46ae cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=eTvmNgPZDR2eqZchzDIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6zsh2msZ7gXG
 FNOrjhvJgWUCmOU5NgnS4t4emp672lKa45stA94s7IYVyUcet6F70yNZefwb0ikSVGUFh41PT6L
 v3qD4ysoEACXZDwGYTjF2TwpqFrEqeQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXxbdBvO1sJOtJ
 uJsHlQQOgrggZuKeHIfxY7egSrvDtVWk/nP6nuQ4arZi1WjaXDtsC1G6LUN+uxBGgQF2ZND7If7
 pLVkoFX6auU+OX9mB7D0pSM6kctmA4ichwTFiBRpyhL7slMs06eoz0wBptsiR3HqIDe8Nm5IOoj
 zrCO0qZ26URb6kJLgXzAe/ElFWdpM5hhfsAQKLd25xjozlRArpmhKmTu1Fvc9yP/hLZ9sfpxx9X
 AvVDVo+SjSEdcdW+ZvDr/OI5Q+0mYmVPem+gmAdbm8uvOpsM0FJVLAfIUPuoTS7Hh6oh0Nu3QyQ
 avEM6kQDuH0CzG35ZBd3JluN0GYciNz6sesFAKyZIDDmFgbTQA47rQ+hPjMvApC6+LbOz+nkjOz
 p/9WqeZxm29FEJhtWa48ewcPWSkfDEs++GUrdJYPoISeZiA/XmNQGv+CIyGtFbayUSotBguTWc9
 Cw8v4d0ebHxW8giYAKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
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
