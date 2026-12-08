Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736179;
	b=ONo8HA35+/zJ4FHYSXUGpGXt2bwLM8p4t0szCUfGhVGajY3Mebn/2NLj6mNdQISKlPFg
	 T/i+f7Ztd/gVH1Opx2wHxxAMXXyOtPCanFe9Wg3E0HP8lzJAoTOt6xGtj53i4ZiSxZMkb
	 6rl5JIJiba4pbqpjIIpDDc/EJ6OVwC5/QYUaWz2nbh0ybn1xDcSdc/SZgS9QPofmaYO5Y
	 04XKcGl99juCy5M6RymMczIMVcx5oOtuXyYhz+kYhHBCPq5yWu3Vrw2ZxDC1N3YdOPxxO
	 xYKHvPAhxb1Q5Hspxh3XaOKyQPigsyK7Zzp0uZSaJqunlPQQ3f8nyeBhIzYrlQfoL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
	b=2ZBykJ3INKf3TYdAPdVuF0dQfL7fAN0Mc8IkMr1oNYTSPSTzaBV4D/CRjOcM4VAiNqW6
	 uggDwwJa9gsWYAbnpyZK2ilXOKvbXrHapNjmS7kfG+EdumQRsIgdEezh9drmjfMTaijzo
	 GI4k7RukecG8EipvgjgaW82RFgB1t+LAm6KExj5Rq0BQvRMK2abMHH18MHxn3frNyqFC9
	 cu1BhdQZkSITyc+XY4l1BBdtOxp/i2LunSX31UshsrY2Zj2FaYBuuwM39rzxBGcWjJsXU
	 S+8xh8BrsmsqWIaWsrurWAibVU9SijKuDg4Yq8rks6zL5VhwV0xBifKzJizIYztdVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPevgDy+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4F7606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4F7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPevgDy+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB4NB884381
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EbgNHpq8DfZ1U6lok5pcv1+G
	tMoiJDgmsNvhvlO1Uvc=; b=oFiYEzVQUgj4D/xEHnQ6dLughjbgZQgRNyP4hsh4
	KowzLLXUYnBmeGRf4lkmdvDc6AyzJNmfL2bpr81pMYKSIVLhAoRPRaC648svqqEU
	9wiovF6EA70REvhx+y4dTtbXGAKC5+KD7KCwe3ZruelfDjsMxKwopLXW54+cU4Ym
	Vg032LgQ80VdAART2uYqnbR2BTMTxpJCWCG90QbOfHrmWoE5rezr7B3xU43lqWSv
	a6STW/TdJeO0ihv6vyfPL+E9fF2zLO6wJBptN+f5SxMBqIkJBUA6GZsgUyb0762O
	F98yW6GM5WuWE1p7+tzrPCT5dx8lWbSuCMM9hMPuIQF4Wg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yh1gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:22:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso936377a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736178; x=1797340978; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=DPevgDy+TYQIaFGez+s0SKijWsFmHbBTINxn5DRvRRDCmkwXTLPq0h/3DDksjLi79d
         7uSMQfpgQdrbcmVshkYIIPklidHWJOOihFjcjYed401JUe/BIS4zOE0gJja3/Blyx+x9
         r3mNx0Grq9ZOVnaseUCGXW8RA5A4SLZ8BgHwPvSVwsFcULkffTh5o5f1bFhgTCzyagPF
         Ebb7Sj9PeXtgoE7+Rw7g7G6pVSovBTm3A166gkgyyyahsyU5qMxIFEwwJdNSdKxBU3tX
         zRdQ5EqRk0ZcZWxMB7pDpAQFGkLQs+vUlGYE/xFikop5BDmTgbesWi0kGlpYhvraNnG8
         QopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736178; x=1797340978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=teSOy30Gi3zyM2gSzpS3vbI8lC9F+Vwb+vLO5TkPwQvlMIhjUSEfKWf6CuWs2QaKt/
         o8tJ3ozFbOW7BeQs4VnqEbbhfMdJkzhKECF6k5XIT5TbEJBVOEOdW4ytupQsIcUGLpZS
         uuOqAEOYIDJTttXEkEUVTuNampzP1bDDhQsU6Gv66vfFzmBiUX9qeg0NIoIT6UDGzR7A
         NUzUXJBuvPjbuuJBRaN9SiR19c31bBuQo35UlvyjD3lJWIWEt0Qjz/7gzdvuRjT8S4rH
         4i2nhPrLuq9yu2q70jvh5IvDHWSDWvZVJuIUpOTWxXF/Cq8Zw0Xogw7EWtp+fHEam4Eb
         KBXg==
X-Forwarded-Encrypted: i=1; AL+hErF/KFhQGsxQV87eC/O3yexj5ymlqI5kxG6Cv8wlAQlrJFzKIRvhbXcaM2bYFKXN2EBpYyV6MfEqLwJ4IbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqw4CNzkSPeBb3eCFpLFR0XjAv9+fFrWpNfGGsthgk3CtP5Fs1
	pHD7iHt5ySP4a/o4L6vl1JBMEeRQeKwzhpltb2KhvBHdtwuyvmvp1TgwuKTXAZ8OrXY4zgr9g0y
	6tlykm04eUIiljmIh4R3mc0QLXt1QSrotKm6g84kie611rpQm/Bnj7v5fTc4JqmKdyqOnS0SYlG
	Q=
X-Gm-Gg: AZFdTZc/xZZwcr24gt45DAHbNAmyCVp6I1IJT/78R7n6r7IvQVdjxSdmxgKqCxYrgBR
	+9tPcniht5gLk0NrNBQz0z73Mh4RzaaZalDGR2o3GCL8561vw0Mns6AN+gH/o9ezApqsx9Dz4+2
	ZK091dkhXxaWMj2laCAqgFh1MF6OmLdfOvQPGI059V902KkfRM2Bwo4F5TwbBnp4/auCBhecWfk
	6EeIaFzJ91QTaUVU8S7O/vPOGWoTNPApINMQpVVMbwVe+eCLQusvMWFY80suCc/zDCw/4dkV+Mx
	cpVtxlOdvxywOO0UF62mvyqpGEY6PQ9SzeMHiMbJYLzICgCKZi2yj+HQdPnZPW57z77KkWvMcgL
	hVNX1VKT7Db+xMyPT8Vf1y7nrR6Dh8c6bCnb6h/rPw33Ue4E5LurLUcOLT1WoN7NINgu9NuF+xs
	HoWzRR2w3pFNPncQ==
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512117a91.11.1796736177664;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512072a91.11.1796736177013;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc846csm4315039a91.13.2026.12.08.05.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:22:56 -0800 (PST)
Date: Tue, 8 Dec 2026 21:22:50 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
Message-ID: <axgEqo0atUYV47mI@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
 <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX4yiRKihiXi9p
 V/hh7L8Eg1in4h1gkrr4REk0PbQi44cXnWMkq5Xmt/JO0Hqf3owG+xDY2taANmMfXPxI3b9pT2r
 QlhJRx1KbQqgMDk873xyhZ+6+gSY5laSObcHwHR9KHF/aOTMYipW9c6yDHKzm+iGo6OkmFFMCs/
 IoFeyVH4+YyIsD8xfTE/2WEfFqPDj28AwjKEk47EENFTrTUtcTb2kA2ySqDsF3K/UZ1VK4xvNzF
 uqncVhFuYlVJ8KzFolhMGhtWGfNvnHCvWtx1cg373E2wqMHb+JNusdmyHi7YTquUsJTgoSY4cfl
 8F2YY2uWfV8R8dEoVCf6I+BZCgnaJemcE6o+8+T+ZRYK1kRkF4go4t425FD/mzTrEkWQ10Fp1ji
 xnmfI7EOztXB8iG5bZ5mIZy4ULMWz0XPyHkUst6FkHVFvcLbhAgdutv4nylXJS1r4meuo9+AdS6
 8c0pcnhcnHUXvCeVwCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX3CbKlT1ewBke
 86clBDeJvFtc6PcUS4XceNL/9BkqIzg/y8wbZsU+1oTZ96uFtBrPelxO1qqZc2XY+3iXwLXcv7o
 bev1NwUv7a+MHeAhe5/IhIYHcJPV5uQ=
X-Proofpoint-GUID: 1wUepyxAgc57sbaOz_pP4jQt-GB5I_dz
X-Proofpoint-ORIG-GUID: 1wUepyxAgc57sbaOz_pP4jQt-GB5I_dz
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b1804b2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=M4rgeyPDLdse441410cA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Mon, Dec 07, 2026 at 04:35:13PM +0530, Anurag Pateriya wrote:
> On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> > On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> > > ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> > > Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> > > describe the firmware streams of these remote processors as well, just
> > > like the ADSP, CDSPs and SoCCP already covered by the overlay.
> > > 
> > > Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> > > apps_smmu_0.
> > > 
> > > Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> > > ---
> > 
> > Why is patch 2 a fix to patch 1???
> > 
> > Konrad
> 
> Patch 2 isn't a fix to patch 1.
> Patch 1 had already received Reviewed-By.
> Since the adsp1 and adsp2 is enabled now,
> I added those as a seperate patch instead modifying the earlier one.

I would suggest to take a different approach, adding an el2.dtso that
can be applied today, i.e. enabling ADSP0 and CDSPs only. We would like
to get a linux-next kernel/dtb that can boot Nord with open boot stack
right away, instead of blocking el2.dtso on something we are uncertain
when will be accepted.

Shawn
