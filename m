Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245450;
	b=Ten+8GZno/u8SwhzMBHjKUDIzqQo2eNZEORyuyfP9CQv5JNealedEcDRIyeCJBYtsRMb
	 JtAeuNpZ8TQuqqW7nV7dv1pG5eAcjHsyvysCi1vZ/N6DoKEWBGbigwGszOfSjJGhE7lTz
	 Myr+KvYY7thihRpKcw7/ER+Ryz6JEI0uNFaDKKHxI8DSS5OjqmUA/U4EyM/OaWEa+m0JL
	 tArJz7GCVI59lmY0h/R6dHS5UAx9ChFvEwNbsfcyZyoVDWyTuHVd/vWBCC8ww5GNXrj4q
	 3XvD1VxTMXYAwIwiNwgCR4dzyw7M63mRuuWVISzhdeBYnsmPtNp6LlzqSQpCBFr/54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
	b=whME/bDuf5aYKBduAaoohXPvFqQ2TMFqLnmFUMgpWu4ui16J+RWsablRrMzgVYf1hHUA
	 l8IBw8ljgIl3prrweobH+w3tRb+oST9QS+BlrkniQloGYZBmDRAzVgcNohRcGjRevPsOf
	 tnWkqYcJYU7cYXxumGRSB9MRSfUtKaazrsHHMMkEhMDB63JTifCjlCK0aHiQAnq4CYyDa
	 7Qyt0WXozkQEdLt0wWHxT+ZxhdQKfl9JoiYzBiaS0hecvTBsh7roMBXdvzQb4XyqAbK/C
	 Tu2kuoCpua26QBIxdG2e+eZmmGA9+Y1fpFjsgV1KYYtVTlXgM6yp9XPl2GJJrAeH1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXKp5ziA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHFn1aBJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CDA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXKp5ziA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHFn1aBJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8Gx3848948
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:50:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=; b=VXKp5ziADVQBhT0A
	53Hb2kipAy9jboa/fQFN66zeZuwcsDxr4X6lSHz5P5Tof0Qqg0222GDYinAaJvEe
	EcrrqJshAmjB/SwR1dxddcQknhAihgUzVMCK8P2ocRSWexZIdofDZdT4HRjalpe0
	6ttdKqhJxOfYrAmnPOxSXsCRp1IzJ/M6dR8IAODOSWH0j88elJu0F6nJdQiN7M6t
	qD3RlMER4SkltpxwgXIn3BXRCcztYaTrbJ1GZWdnnVjRiriSXsJ08LlKzosO93Gp
	ZPVsHBYMW8eGCduNZ9XeGQVkcdcUDBnJaYsSjGutm70KTFUyP/K3K/8pI+uZum62
	AWJ3Nw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg498-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:50:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso5069581cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245448; x=1797850248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
        b=NHFn1aBJYoTTkF81Iwn6+V8zYY7SonZuu19RddsQB7y/cI7dhZZvAn/pU90NAs3HkD
         4q33xUfe/ripRnYU+FnvjfjW1k9JoFc9u6jZGlBZhDPIvrFesg5Y2KsmN/3KWZHXaTPz
         d2t7hALEwjVNAZMhQJomiqD+dBliTAOQaVAecV56nlQ6fkNesYY2mUVy4AIe9b9y+v74
         p25hU+lEtNhxII5tPOhA+3hIy5FB4IQj6l6mrc2zQKT1O95/Gp4a0lrdIvbV2AFTws4q
         LRVMgGM1LfYPdguNnJqZGoPZGLz3mrcCcHibswi2aCBcfCT5pzFRXgXWMeOuQxDmvarz
         h+lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245448; x=1797850248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
        b=uBwZBOL2T9o2nZmB9H743zuOZytUsNv69NBi6Bz8udEs/ltzUnNubQXLDyYK+qtUEP
         qGRrnJOpVACljgadEW4warEVAhSvhsnveeqpjx955tOfdrOo+X8N9qUysBHPsDN1ZXP8
         aesZOz9td4T4rn3Ss+mpvMQjh85wezd9VsaIXxSBoWWXRU1onDoXv2j3mc9hxyMCRXNb
         YWP50xIgUC3AMVDoaBNGcslpQ638pOLrY3Xcc/JF4/KIZIAzk2T2uZo0yeK0iGOkW+vs
         lhgWUsTg+wmplP5N6dK5vZhgpTsAW6qCLzaaKnG8ZHGqujnzKtmv3pskrtRKa915FkMG
         o6EQ==
X-Forwarded-Encrypted: i=1; AL+hErF0IWpEQOMvVEiKpdO9db8Ho+Y2aUSL+t+XcelPRgjNa4MkETdljprKE/eeLWns2HqcYps1wMUW0UESaz8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PthOd/mlDHs2PGAZ4RnH4aR+LdrVIJMik8+ulR0jnEw0btfnG
	eSbIo337vxJs00pvk2ZIYObvEEoRX5IyRIihnTPMxJqawuypmJamtn5pX55VFTf3gL4/5ysRHkP
	3WlehCrVkVoIQ1zTWWfS1bst+qLXgBwrJ9dxKunPndjUn8s1gwTyTqxqcqcLRvOVDEGg=
X-Gm-Gg: AZFdTZep8XfsRpDJ8Vr6uiFPjvIVz385+I5H5B+76ndCZ/OeLHKjmf0fNpLPUNJ4JTB
	kdnHfUu/RWEjFM2mKZutjB+LxGwR0G9co87BWGGLaNtC/Lbg159gT5MwBaYVLwvRQFV26GwxbmW
	fAsutB8FnYGE9fhinmmSESVzuyqwEEoUYoJ9AcqDOB+TclUNK+Q6DP7vTDl5VqnNuowZhbxGB8C
	N//mftMl57wbvn5pZtJf7S4z/boNugcQGuiy8l6hE0DHJr3udt0su6RAx2CjZUFWj146dsqZZ9H
	6QVQGUAJ8Rz+AJiDWPd59p3OrxMDVoxijii6penh2w/zC8vFfOLv097ZKmBS/7OJA2liFYzH9FN
	p71VsWkHP7PoTaw4tAs5orlrjaG4X/FaUBj53fJ5oHUq0oJK/wN3XJhWztRI4mCiuv9q7rlk=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr168843211cf.4.1797245447896;
        Mon, 14 Dec 2026 02:50:47 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr168842781cf.4.1797245447272;
        Mon, 14 Dec 2026 02:50:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm161793366b.7.2026.12.14.02.50.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:50:46 -0800 (PST)
Message-ID: <f4ef29eb-bce4-4d03-b3b1-b0a93a9b41eb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:50:44 +0100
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
Subject: Re: [PATCH v2] i2c: qup: Release DMA channels if interconnect lookup
 fails
To: Yige Jiang <yigejiang86@gmail.com>, linux-i2c@vger.kernel.org
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Stephan Gerhold <stephan@gerhold.net>
References: <rc-review-20261106-v2-vc48-group-8e29ee9ee1f6@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <rc-review-20261106-v2-vc48-group-8e29ee9ee1f6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qJr_Wrqqva3i9XmaeIcLABb8ecR2L3K7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXydTnSfIZ6g4j
 zfmOGcI3bJJyg5W6UtB21vtcAmQWcick4npbsIjuwIWZnZiGZ9RswwL69unTzKCDNJTiSY0cX7s
 14a1TyfjCOwbhFB8JmikxSKcyJt84BS+UT/lnOjb/YIabQEReFQy784hFbtOVNbxJAGYar5VI2s
 27XqlOjaJEHcg8VSOPKByVDly5ucEJsJfSNHJAdOpv3FvaJouwJF9x+LcfOO/loF2mATB9gTx8w
 yEZZg/srqvoCJdn3PzDituBth6OCmX9MM7dWuy3EVA3KsSP7VWWGu1za34nXCLG4/DjHYrV3Ycg
 OFTy5mGEq5s2hPDS2eo41C/Ibz6EmjYnWVmTgfEqmlIYPPJ99Ykz6cKfe5+RaXS0i/RD3Yqkdst
 4nZdmi+EelpGznyikJCN+J6MynWSGuZglBHCoD/EbUlfG9rVV8YIqJgi4m7NKJ9QdDEt75JSOTv
 WjbgGrjgynStOO7st6w==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fca09 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=5nepoHteBdITfgiwhNsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: qJr_Wrqqva3i9XmaeIcLABb8ecR2L3K7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX7M46DMxnPhH5
 32iVPQD7E6rA/dFAS2h47Ju+AIiKn2gyBYWpi/Psxiys6UQLaeMUdd/G+ZOdt5GygATQXh6xH50
 ZN4pIG15r+Rin+6LLAKSjkVNinv8P6Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

On 11/6/26 8:03 AM, Yige Jiang wrote:
> qup_i2c_probe() acquires both BAM DMA channels before getting its
> interconnect path. If devm_of_icc_get() fails, the direct return skips
> the DMA cleanup and leaks both channels, including when probe is
> deferred. A later probe can no longer acquire those channels.
> 
> Use devm_dma_request_chan() so probe failure automatically releases the
> channels. Group the two requests so a failed RX request also releases
> TX immediately before probe falls back to PIO. Keep reusing the acquired
> pair when the transfer path calls qup_i2c_req_dma() again.
> 
> Close the successful group so it can be released explicitly at the
> existing probe unwind and remove sites without releasing later device
> resources. Release the group directly in remove, preserving the channel
> pointer state there. The direct interconnect error return is covered by
> the automatic devres cleanup.
> 
> Fixes: d4f35233a634 ("i2c: qup: Vote for interconnect bandwidth to DRAM")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

I think this looks good now, can someone else take a look?

Konrad
