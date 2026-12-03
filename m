Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294379;
	b=Pt3zJ0jhaUu+QNlft1BSU2YIdmzEO2+YKuT3YE10rvx8/BxM4w7YPics538HNDhayc7E
	 SZostZDEVAfG0Fd9GWpMjprEpN5vGF9Dju3FsvztqiV37HPhOKguYMzUiZVjLMg2B/fAt
	 M2QVdkx+ak4Nk0anI1yRqLtpZbg5yk8yHgUvZRvEqSfbHE6dGKWcIiJxxC6OkNZdMTb1C
	 SXIAoKzn2J+OccD4US94hVoQyP4sZbYrZ8O9lE8sd5/vGRQRiZ7YwHJwVN4bTYBbRRIFW
	 s/UjUph1Cj+QOdwcQjsVaRKzr7OfwT9OEihIKjTO+iHhyajBKXpCfo9nWJuOT++qx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
	b=I7RHhuvC+1moDVkQC/+Q0+i0lwGm2p/V5La0fTWAp2VibW8yZ6bYi5Zf+KksS5dGlNIE
	 H1UhKIPgGUPB7tPSdrS0Xi0cz/xa2LA/Gg+N/Bc814PqcJodqEHzvAadYmXRtRUPYWDZ0
	 jaiJAdBI2dMlvBllall5xwRO0eF/vXGx7ScEFp7PtFShzXwNWz0HwjI5wx7u5+LHuUTmq
	 oHY8gDYZV31CpfBKW7uDP8ZID33QXedLJ2BUYAPbLj1UZ2xIjU8H2OlJnJ7XapafONuVQ
	 jXTKuwxwu4j54/eIdQQzUPWG3p4UGiA2GTUJZMUYaSguHQLq7DetNWrKqVEUOIn5VvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nupcaNvN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk76xJ++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5C1606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5C1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nupcaNvN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk76xJ++
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRru3169985
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=; b=nupcaNvNpLuYFxra
	qkeJlNGb42ziTciHqazWFxD64d4H+iWPLbJcgoPyJFChfW781mN5gHfF2elMvCFT
	DE3ayiUg72oaMePK4dDoStpdQC4SiC8rM4XvExr+medDOVLcYdKLB4aO+42ocCzH
	G8y6Cs96bKkCWfQ/HevGZgJdKx6LYrT9Va3dG+CI2C5aovv6wrV/1JZg/PeBSm0z
	UHBjfNdIYJIWZvI+M7+MiOJj77I1dvNKMDfSHa0SYumjLtc+P6hJUzVJoxTwZYkx
	Ywzk7DW7xhHYRggtHLOIMzeUbgBGGgSrWmLSqQdaFH0UFFX5l81i6T/ANA3f7l78
	p+P/hw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypcprg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:39:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so21415851cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294377; x=1796899177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
        b=Gk76xJ++0qItPgChnIq9UkAgNqCXukyVdryUfUF/ZFyRlnuQ/8zOaErt+uOStMzACv
         df1YvU39OSWxGx60abfTAEXO0wOOy8PU32uRb6wFvG0Y7jM9bEBn4WYFwx2XNNYA9gDr
         xn1NC9kNL19qtbMaGnBV3H1V6HiNmpgbwrIg5TdtYER7sn4lBg4LG2SyDCna4lgXESMg
         nB7inUkaLF7RO+qbM53pNAitwug5sMimKCWDOJDF9vsmDHf7weCJjP3ZaFXWk9AXYyMb
         jzOO9B5J6SFl1aKTGzqE/MyEfQrp8QuvLuAR8zmi1tpopRkDaTFk6hV07j7j5jqYXzcb
         GQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294377; x=1796899177;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
        b=V95arELZkokt6qI8f2fWCo8KpzUyqf4RGr++18d1Gl2Ct31Ek7VzR/C3Ldh8Ict+2s
         m8WgmA2HsU4PjSs4tTw5IkoVarabCidx+7OQG92A/Zw202ydualpeqlcOYxz6oQcO4we
         LigLGQvS1Qp6FHx6tX3tToq16f/ErgNy6C/v1ygrv/e3bAjgkyATR9k0JCrSZjITKILZ
         A/Tu8SGjjnmfnIr/LQ40y1ujOAvLBtl87QyufbCHkiDw+inwfEECOVZMXilBaiz5gZTm
         Q7PYwlqLlEh2yxGY/cGMvwkl/4oa/QrPpOZEoGLlTnLF4zWwJPq62u7tKXJ0ujeUs4zo
         Jh6A==
X-Gm-Message-State: APuU4Z8v5WNRROtaIJkXKNRR2XN8/ms8jIvaRl8a+U4GjUyerriNWEwd
	ggdljlo6TRF9wJWdVij0ltm8pHrjxZQ2jntbLC+UBbzu4lM+nmyh/c+tZGqhcaCEvGzfFecJ+in
	M2oo5ToVbFdkA9B2xMHEZVvEiSlqpDoQpNclJ0vF08B/yNuWWd+stxxcsIWVyLn8E5yk=
X-Gm-Gg: AZFdTZcpNrxfozdrEa90PqE3NfOozZVFV/svYnku8WV7H5yiiwR6gPQlAfARp3yt4Mv
	+PYhdgKWRs7pImaPhnJ2+ykIl2Al4APan0a+fPeI2+MEOlrIerBATsCfWPyupfzrU8qMuukleJj
	h4oeAFYqYbF9qhy2ZuqNDtd1e+oUc9Zk3doANPqDTLheB7HoExngNS2+QzYPsqIR4XtldcF7W0J
	p0fdpcgJ2Ojld1io38q0V7cnJamSIajvxNvvxdeQUiKnXFpd8E0tcEKV/7oJE9hzpt8J8GaxuyN
	CjTVA6QxLRoatNcBR8Pbl/UiExuuA2zqPPokl3L7z/FD7korUW8y9XS37ueZhaAEOXOHTEs0o27
	/3cJ1pNH8j2nm9fYvh6TpoaKdKrCO2AQQhC7Fk+pJIHv8qvqQJbZjPckQ96mCoh+BSg92TA==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr18133911cf.3.1796294376868;
        Thu, 03 Dec 2026 02:39:36 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr18133721cf.3.1796294376474;
        Thu, 03 Dec 2026 02:39:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3701sm1492900366b.48.2026.12.03.02.39.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:35 -0800 (PST)
Message-ID: <ea010cdd-b72f-473d-975b-d95a2df07e70@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:39:34 +0100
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
Subject: Re: [PATCH 06/10] mailbox: qcom-ipcc: Remove IRQ domain via devm to
 avoid ISR use-after-free
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Kumar Gutta <vnkgutta@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Raghavendra Rao Ananta <rananta@codeaurora.org>
References: <cover.1796286447.git.lee@kernel.org>
 <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXx64QnC7gErgA
 b5eyzd8B6x4xbMEoX4i/4P7k7HERYa3pOB9qSeNiRUVOfY6nS+mf4bJjw7GZj4j54urlOmTw8Mu
 38/8/7xXAGxc4LVzQ2vzhBvijq7VxOk=
X-Proofpoint-GUID: bZPzq0dAU1D84RpzSLtyyFxQF_2I17eE
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1146e9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=61CPhN0ODZCNHQRGL1IA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: bZPzq0dAU1D84RpzSLtyyFxQF_2I17eE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX55fOF/nR/R99
 ZBN1hOp+zjXFIhf6ux0Sr7BTCYP5eRlmKiSLpfIbXHcwtEu+n/cTi18bCCvBubOZhGw/t36Sm86
 qvV/hBaDNnjWTPbYyEOqDBpT8oGlqx5YSmtFWO0laVaceY+qB7BbKjB6O4ZjdGAl+Zxzh+JYJdy
 3X82RAXW5EDvNWQPgFsOF9qZTBzaqgnMZGtTngJF5zxrPm/2cfSjop8OgxDfIFVR7Z7qI6aPw75
 H0NPwp3MII0UWzzTLdCqj+1QX9YDLWVRZcpswFbyXLquESkAYRP/+/8hLJZR6bf9ZHt7MvBjZTy
 hAQzbb/yn4UnqMVwypaTKdox59fAhp649HbFHu3DW+HZGnCVoMh4A2jLu1+Adz4faVSd0P9fvJv
 rwJMTyRZN0AG2b+OE3HRrvrozxrgdOhy96kv1LrfChi6B7OZ6I8Nn6ToSo2CF2BFpqo/5BVMcy1
 WodQaIAhKuowx9r7z+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

On 12/3/26 9:28 AM, Lee Jones wrote:
> qcom_ipcc_probe() registers qcom_ipcc_irq_fn() using devm_request_irq(),
> but qcom_ipcc_remove() manually removes ipcc->irq_domain before devres
> frees the interrupt.  If an interrupt fires during unbind,
> qcom_ipcc_irq_fn() dereferences the freed IRQ domain.
> 
> Register irq_domain_remove() via devm_add_action_or_reset() immediately
> after irq_domain_create_tree() and drop qcom_ipcc_remove() so devres
> tears down the IRQ, mailbox controller, and IRQ domain in strict reverse
> order.
> 
> Fixes: fa74a0257f45 ("mailbox: Add support for Qualcomm IPCC")
> Closes: https://sashiko.dev/#/bug/linux-f9f9c7a3-ce00-42b7-9a78-843c2f3712eb
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
