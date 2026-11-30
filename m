Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032200;
	b=UlmhfNP2RWxEbkf32TUs5QcFLuCAVW0opf6ic5pvQDLZVTrwuKTRYFMvTPPqpz5Hep+D
	 kGnnT8JmlfUHkkJQnkInvawtAvUnba8WTLKLXxa040fYHvIHITkGONIwHXciaChNHMscs
	 4oFLMz+oJ4zBkQpkz+T0bXDcYszRCMoeFtaBkadI4JUPTIMYDvdbVsdE32Mhy4j1SAEpX
	 CgkALNA3JQBeHsC37MGqLTlwyxPB57MtEEDG2hyd2JcpPp0i712F9UjJXIz37dzNwq6+M
	 12+nscctqPZd4DQxr/BlpKk7NFwtF734+gI8ZrlPX8KWDefNnf0fnZL28rUodhd654Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
	b=dj23G84j3Z0IUJ6ctHhxBcLspvCc9OIyIDsCssqMYXIOZW8FRlhIgxXvk+bI0tHK2r7g
	 kg3dkmyTO9uqoiHqfEo8E3xIHncd/rP5Rt7VTTq+1LXOBUe+zrD0a6JwmDnzvQEfb2dL+
	 QtGUWfrTZeXbzZQh5NZJR1x8h1ItwdiUWq/0HFpg2MW8zsx15TLvkzeOtZfHBaVopg0b7
	 tiluHUwnI/ij8t/9O40Go4ZKLmxv72D5CrzmBJ4V0Q+BCy4c4oCfEbO/S7TRk9lHrfpZE
	 ArUVAJulMc0H7CDDxSFcNRwsIq9X+ry9eTBwG8RoyRhaLw6qGXe/HEQ1vGI7CBNdUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkqjWYg+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F57606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F57606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkqjWYg+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V7MV1721718
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=; b=OIEt0g9mXnn2dJE4
	k3omR7l0urXU9VVwrFx/0zTPCGkunyrPXduDtHO+zSWd/NrXJQGDfAVL/pALjMXI
	3xiKlr9Lhgb5gI06M3iKOWQ4Znwl5Z7T4307Ci1+neAhhDBPuVTVhDcMB0mfop61
	kcUKm/6DZonXbAHGA2Gvjz3ADmLf5/5khjTtjbpJEAkUJROvUnsvvb57ESS7hnIX
	In7ykv3pe/QZINZiySBDugaBfCW8CQ0V8H1BuzHnU4htLy0kvYhCoQmM71QaaZP1
	ejrmKt3C9x5VQjHWlIeXaT4g59HxGhL3rzC/cJ+7OPlUecAJJLMk76bYgFQd7p3j
	3Emo9w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrj4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so24932951cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032198; x=1796636998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=AkqjWYg+pt6J9bAg3o4YYKOIDqs9oDmLmLWbWI20J33ZLEe2FyFXrXBaq0sh0rWvwL
         5wK5V2LvRf9de+sc6fZOrvGZpkLhJZeolwuPkHnTPqTXh8F2Y/nSqriu5S0OtwehDLKL
         N72ZdYjd/bxhZGzjxSlO1uAGjJLwCxxTnFIP/+e3IA9wJg/yrI3FdbNHuvbOIhDjjWD3
         dnhMwGqweqwKdqq3FTjAokQqLgvNU9FwNvJlO26AYlp374CoDfIm/3TzrH9BsARtGS8h
         uiCSVEvMQVbXjyRSl4m45hDH0LmwNUHfqlEEGjvhVN5cn1yQV+2+3A6HN7uzM/SDqW8U
         Tvwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032198; x=1796636998;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=efm2sKgHSwoPdgcQJp+MQqKTp9N0oQUzUYTraT08fFhwDb+S0XyP38o2VirtKZUf5E
         ZTNxWAZK9G98IIuvsD2/hzBj7k43njs3gtLYSYcw/bxZCRVXsmlTLUbNtzS+1I4lNkhb
         6Z8lSkkUtLZkkEK4LVBtbcMip50MUu6+GgoNgJbuX6NYPYfDJl5Hdpo9SYfmpNWc64O4
         nzz1J662PX7xedSDuD8An5cLyNbcgIzdcHBVCWOPgBa8+lyDZppI71UXxGTQKGGpvzlL
         H3IunROURkAvx0RV1QMew3bKZxXANFypTzGq3P4vTZpGevqNxylaFDsVP3TzWelBpeQs
         ncMA==
X-Forwarded-Encrypted: i=1; AL+hErGwwdZyyR65V/iV2XTWIj1lJKURLICG67MHH14DJrBwOrpgS/50zqU0fFKFOoCKmyIiqqY3H39Bu/GSiXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cxQLTDotdoKuPuPus3x8TbEREQTtVLPmZHZ7y3kU4eOdYiSys
	3XpGU1XcM73b+cFZVfVSLbOQgXii6ugczdTU+mgvSbjuySjrw5ZRXiKPRqDC3wVYt4QYXe88+S8
	sOJzQ+Xp3LS+XwpTBi4VePUraZaUZdTIOspTRjFLpSdLzZfQLctt9GRzsBRg2hD8/T5g=
X-Gm-Gg: AZFdTZfxdNuCAPrlOzv2myCy/ZO/11m/scbA710E8miRyU0nC+g9O/TVxvZBxh31oI+
	noeAWp3agJvuM7Oi13XJkAROpkK9+vNDZ+fEjXjb5ZW08ECnrFkjxTyCVW/CC9IDiwqptwfKMLJ
	ciFoqeH2VA0hwJvjBt70UEAV/rgxoOcYVT6QcHpaA49MXfNYRQgHqURp0Nx93FU1IphO2n/YDZx
	cKEa9f0pLJC2TaGDxaaPFg+TPrhN+3W0IgWV3aiO2Y/zjKRVf7L9hHiCh5G/Xg2GuLn7EcNhPp4
	k0oQSagRdmkLLxkvfj4S/6I+nEj44DpCFuOMfCV4R2pQ8YncvoFoXbSAor/B+sgQFQEQBhGSLmp
	qT0kZT3q3nEfgxE8Q4utgsVXirJfhmKRW8uALZY50GqbUDSk7wR9c9xp6gdJR3Pj0ehA8EKI=
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550671cf.3.1796032198547;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550401cf.3.1796032198125;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm159169766b.32.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:57 -0800 (PST)
Message-ID: <34b51907-f875-4445-ae33-ca4e1d4c8a46@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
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
Subject: Re: [PATCH RESEND v4 10/20] arm64: dts: qcom: sc8180x: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX2Zv+zBSvpD6C
 Qf6Vha7Ij2+h4B8DXGaXffni1bsu2OJ/jb/nrCxp5qTAWIrPFyoLAdD7D0/h6eMb1ntj493UFjJ
 1AuNnabfpRZgkfK3jxs0eV/SrDZwysQ=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d46c7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=DZhV75aefbaiF617SlkA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: cYxNkUqB_OvobKVJRIRSCakoewjPM9sJ
X-Proofpoint-GUID: cYxNkUqB_OvobKVJRIRSCakoewjPM9sJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX94RV5oTvY6TS
 O2lD3NkVMMCYcOSTWCqltmZT+YSpmPcyVs74N6hTlL8Ye3/JL3hSNMFRA5mCg9fDZkn3wRVHpBP
 ICf3kluWYjMzxKwEGadGFFT23klPKDm/aBkp2GcVh+l7hZCv1E+5mxpOaDXDeJqRcKrusYhM5ZH
 LDuSgWaqGaKPctnFgMc6HnIi+KwMNEKP7mW5g927cQj/HbJaNTc7uvt7YUiU23Tfh7nQDLpXng/
 nB1+ypnJ+G1AYm5Aschh5lb6g0Kp8ZfnhbANKE5+RCQSYjA5m8OAOupWiPZczqjVOfdgkbkmyZ7
 y7U5bSszEKTNF+1zO3mGPnvBNwcfWM0Nbfu2g8fm0U8hxHZY7JIaw+EPEx3TG0eA95Sf+iYm0iw
 Btfa9R9DUqQ954THwDQNt3E1H8csGm5A3udsEQIeAdfrW0Got3h7mvDGeB62OpLWVO88Flx0XQe
 gUIalJNvW/s5aOQ198Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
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
