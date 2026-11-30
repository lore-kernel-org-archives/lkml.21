Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032153;
	b=sAYoMD0sa1w88cn5excP61nfCePIGBoSurbEMcFeZhsNvAegST/f7TzTERRB6uZOo747
	 N7OSzHStK+H6KCC8Yu+JeWdO8QRjWMR4mK2FnX3fbm5dGlOe53s/Zsi2QVEbRVSlUpcz0
	 TtSOzwpAolsPm1jjTsoxND0BFSDRtuN36F9/aqeLqgR6y84lVnuMKN4CT+CaPnyB5Wgf/
	 cT2+tVqugqcvyvvS+LNwo0Z24USGCsoO+MRhEmZ+Vjug6H6kUCq8VrkS+Ttj6iU9raaZB
	 F/nhJxu/EWWfJBhYth9oqEmfX5/kxjPFrPJiQ11r/wSF/Ioqqwj20udMu7cSyD8zx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
	b=4NKrI2X2msO3FdslRj/d99KPP6sJirPUUDs9+Vcdpj2/RnrzhiIRrO/yv7WZlotpf2Fr
	 5Je+gffPCFASINBbwB0GXiQuJ855vH1i6ydh1P0Occ+RVjm8x8LMaZdceKi82eqKv2SLQ
	 fPGGyRpqEh59zwBfGYSiDLHrCTZmlkmKV9afH3nazIt/ZXgfpnetVvx1jR9oFcuZuRQcB
	 fuB5f1D5ETe5VR92ZhNHKp4aXzUYBCPYeLnPKHJysQbx/UJOSQcg8rR2hlCrM6xFXD032
	 o4LtxEBc4gritW3Gf40cX/CZ8HNCB2cumahQJIRA+kdOl5NTfJgCr33rPNPGyJUFt9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iC/xr+RO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=diS4A+2g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6994606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6994606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iC/xr+RO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=diS4A+2g
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfFG3935114
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=; b=iC/xr+RObjiUFNs3
	Ahr+BvRXHxBroV1cE8p7jSMI4Rjts1OC2d1eXdd9zH5Uubh72AHMCuuyQgi3oRdu
	nJm/U//R2UpY0mQhewPFf2PNt5C8Vz03TBRe+vgxSHxn7a2SkP14EGIpbqoeNHRy
	CfZTlWbFR0Mv/FVzL1lfRS2p8hWw/+Xt65/IeVbapoLjkxtO5K96bfPE5F+cLVuI
	t9j5vsMY4NYtcd6xkG0jtci0J32+1icZrvdb+ZhLKeUpAnPiIXjG4Rgn+2zo5aiq
	tR0dVu8TTSE9Xm3lnqUz3jl2v/qr0iv+2hT0JQ483l+4B14mpTCLVQSq5kcGvPJl
	dvmfow==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj62p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495e11a684so48632885a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032151; x=1796636951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=diS4A+2gQND3NTupJYcEgOA7eJZxD4xa+teOzdiEjEypHIjfUVs6Ja46tQOqls/d0M
         eCjZwms9ibmpZSCroT7iSMPYTL4Zg7ZF2D5vu3k6WQrx5ZQxHZz13VlhCqnvZ6vaDNUm
         2FCCpcyE4yxGtWBlnSQJ2dyqQ+3Q1VvVYA33ZKEvYAjohjtMCRzSzoXCiw/KpUyRtkHH
         GbaBnXUSYOwWK3gW+u52Kgjln42vq5xvM8lxL5xjSMxkywbcIbTYzVJI6L3zPaiC1ayO
         0s0fvF1LpEN+uzRmMomDG8jPwQdXy6JmIrLK0pj/tTsfOShUIAfAjYMfzuiW0LhAH8Kd
         Ugqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032151; x=1796636951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=KlJoBmqToA71kNcStLZUGyXL9nWVDUs7tloFikqCFOi0u/+mpE/tVEU49JqHwZcMlv
         cC7FshQ4GviorLF+2/ijsLAeuww6zpxPTGrDq/qC/DdWd4/Cf93mv5SvzaDxpO0a/Czv
         QO5JKVOb3XhJsy81P4wAEsrqpCfMiW7Q3tREpesfHLq/4Pzj4Vfwz8CmEd80qn0D2k5D
         aSo48K2TQJ8mAp2IeoxUodwOeZDW3UiDxs0AHp9X3jHUW018CABf5ynMGgHKYYo3I/KX
         0l/QWKyqAfxDxTAf8aTuB1uL2tTv59Ym3LPg+MJMXQUeER0NMYgQM8ro7mUt0mlBZ9ZH
         n+bg==
X-Forwarded-Encrypted: i=1; AL+hErGpkdgIO9smRS4e48li1YGq6mb0bjr3E1N3MIvCmFUS3KL8Xn9UvcDSjTwpdIXbaaA+Q6AKM14KInMXenQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uZjpDpXOx00harlOqTlgwlvcSgtGtWoEw84yHLmQYgfG9V7Me
	B9CW7xQzuaOCFjYNKDQ3KSaimbbykuEHmZbO+7NcDmezv/gotxLWQgGl4AT/IYsVOyxRHuutAn4
	JIvksoT4ZeyAme8r6/gWdFhQljypXItpnlKKyFqQ0V+cGcbh3uC2mBSrpaW551Me9huc=
X-Gm-Gg: AZFdTZeIsbsds0wgAT5JrosxgfLdD/fZ4Q/w/eLEFOXqsANs6NNSwmDeZ3mZDTkCjng
	AyzHhRt7YLYs6NSjLYN8G+HSMZNOdfp/9yrr4h9qsKN7Bu7uVcvxkOp1SSiN6cr4GSJWelAjmkD
	eqB+T6Pp2HjaDAP1oN9RAN1mo0/QovO7NdyJfC9xbEdJv8jQtcSbiHPyldUmyaz7n63ix3bsxAO
	Gj6bQCa7xQPPQ3Wtyiu2L6djq1ZztQcPudw1kksb5WzQ1xpjtqHLkDhUSJudA25ET1Mf0kSSmp9
	XikaIE2QQKp1VzNkxDIokFdUY2+VHtCgk42FSkvat0XPPW9XBRAYqVJRC7Jdq1OGSOhv5BH27r8
	hMvXnvVucewNtBCNLLKKK6u1nlUhi/Yp/Iqvyxu77v9+tI0TepKDOh6zqqQO12Yi2vG8sN8E=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218947785a.3.1796032150983;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218944385a.3.1796032150587;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:09 -0800 (PST)
Message-ID: <28d5703d-8e29-4864-b06c-ccb240c4cff0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:07 +0100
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
Subject: Re: [PATCH RESEND v4 04/20] arm64: dts: qcom: lemans: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX3CP6N3A+jhh3
 O0zQj+FSV2YS42EOB6uplwJNDo08JnUB21SCNFPuV8VbzCvcsM/51nZn/O8ML7SGjS794FpX1oR
 kan11X+OWMhqhgCbrKjvNC+kOTXgMBrXOQ2tx/jTHm2twRj4c63cjzHN19MmjOPLOm8OmLLHv+r
 nGVSZjt3cOdQqUhXpho5B4O5nY2Nr17/yfZfhS2Si8IW7eSU35bOQ6WUYSBrK1evK94c0eZHbJb
 0GHhAgPCQSqsr2rGTCdFBMO3jTBTsoJhI0a/enXdJZqsLsER4bUXjDm8hy31uPNXTMLSH2bHCVD
 5pQXnbhhJhvJKzfDLlhd7zOehkcBsyIDUU1y/cNB3tsUvdyIB1oJQQ0Z50sbegoWZYXFbJ1b2dW
 fwEvJ9M3/mqLUO0+UiXt8le7igWQJfPXbrc/qIaAjB+Fmn5vpFeNx9zy03Opy+OSzYZuYm0JtFx
 rmpRvoT2vZlEDYs4Ffg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXxWWGKKR+UJAd
 83GW6eLx4pu8GYOb1ISWjmkIjqLx44DAZpCmVb5A3jo6o6kEeisaxQBrj17zj7yQEueKbuNPQvL
 7Bvb1W6RXg71kC/dlp5E6vCb1F9N38I=
X-Proofpoint-ORIG-GUID: Vbk3fk1124Iypsa2jACVWgaLc7r76C47
X-Proofpoint-GUID: Vbk3fk1124Iypsa2jACVWgaLc7r76C47
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4697 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Rb4spO3wO8GJKjlRkwMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
