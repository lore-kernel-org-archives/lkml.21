Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902094;
	b=Z9Tjv+qnSdmDkrRJrK0PEFPAYK1eg1tdX9NSBp1JG+jqkhgraZDoQIftRQ6wkYQtgYWi
	 tOGOhoZxwdE7bWEBu3frtgioTg7qLAaMeqddPmsrMJVsmqFE7SRex0R+xrF17Ddxl0U3L
	 ix9tpLqLGOGXmPNaelCF3XGkIQo0kaljbSq7HwNdaCKh9mNCWUji7HoAXedusVf7+ozrW
	 jMzosz7iZ+Au/JPGLqGEmKMeRZMC+3JCSYpEigkXyFNwuSN7Z49tCyhd/ixTfCs2Slc93
	 sjhB+ypmbNjcov1sAhZaK79bZkB1qcEaMc3w3ADZzKmOqIF5GvxLLXjSfllA9uZV6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=;
	b=2WLGnnuRoJ1jTHf6O+Y2PNffbjIm3huXNuyqXUTHI4U3WlD8BSUp6hhZZTAUjjICyxY/
	 1dqVJ/1LXqroEcobCIokd0JGtAa63ETPa/WVXoxnuew4GwG/L1jBK8yRwHISMn3gSwYJC
	 7Zo4c6onOEL8RQicbmEtnoFQ2x2CulrsYRRsmT1WTFe/kli4lMivYUxKhX3kq26IgutgG
	 VA29TZLwNUR9xfC4U49pX25568DG1wFhMHwqdhKc805RGbzSA6CTJjO7PoX4Y2RefWiCV
	 t09AO0FZv6M5L6X77TuSRQxvtRCA/JoikL1ad7jnLITpuoNfjwpR/rvp0VGCIOqODuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EobLODYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WahPO3Hg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76110606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76110606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EobLODYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WahPO3Hg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6Ag1o2749118
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=; b=EobLODYXiaiy1xs5
	xOkxQQfvDU8iHCRwxfONwjBxDJioOplGhA2niSUWQLC7lBW1Aa8bFle6QfaQPzba
	JG4TXswilPS8tRcf5jlgewxHplpOIxon9KTZeCUv7XfN61cyLD0mxOyU8T/456ue
	Ws/fcelIpv5+tNgYucFjejCnkuM7T5mvAejNOe7KAeTgcybUMCT0KQt0SXgApLBp
	WWuXIUSofK0G0lANHRdMzTIRIXWqGga51g7/hE2+TF68QzuWGsP7AOkBibRNpkf7
	fNmEdtdru+nOWYkFwa68cTTS65GKEUSRqwLUHUJ6Ue+wJ/kHzL2Yn/UlBmT6mMTh
	NmV9iw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbxx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so3104331cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902091; x=1797506891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=;
        b=WahPO3Hg4gcjz8dPeuVrqWjb73RcTxYKlKDpPH+/DyAMfrsKka5NJuCTLmXhdYYLOy
         iHMFxhtzwbVCGWsX2IRvb2RodaLSe2+g3zknpxXaViP720FRXGphQET7A+hYVFkTVfCu
         f45Tsk7NariybTroUoIkmWd4GSzEbhborEapQImt7+I0Nav5Q03nhstPBx80h+UXdCC4
         VyT3qkpU09TSosXFgVv+biDSCIfmMELXzqVtS202q/gHlpXIsr5xxptc5bPOTbwqaHod
         rFxpWlOdP1fqiIj3VZgKe5tNDtkSy+SQr+ens+qOXOr0HQC++kakbQ4Jf/VR27PC8m0E
         Hw+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902091; x=1797506891;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i702wbKn9a1KmL355kphdtQYsJj2KE6rplBv02vFTAw=;
        b=04UsGjbfxcmY5VhfEEbFfiD56P5pCDHYQ4sy8EYjFalPGxpEcqegGcBvNoelUt5SGL
         usVDxBJYtb4hytcClsj6dkOJOtzMtbFNegDzDCn/pdzWpW/ksjmxVW/GcRuVb8Hznn0A
         Xv97eueRAInH+qfrA6MAaoV7uGVdQZzIHE93+KiPBeo6FWKQRf38LUrxsRuLyB2OW8fW
         aZa1ZYDXjzEOQEk6SnYHTACPFwI9DEAO82mtfGk4rBTSSQx19bt3wlh8Vt0DqHKiDv16
         SoDyGbTmdAaZN/QGDTxJljfQ7Wjpi07mdj/tUmb/QieCQN+I1VznrTSecr2/8JTsDEBC
         P6FQ==
X-Forwarded-Encrypted: i=1; AL+hErF5hHZlpw9FaZ8sRSxtz5Y/YOjCIND/slceRhJ0xM6/qLghhC2f6cULmTlNESesld7bXqXaJSSaMJLAg4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V1x6nvQ/9+gSNA3SFA51fInxjjXrkC0idlRUB8KV7+FOfQGSn
	MT1orrEQW/7KeNX31pdYmx14Le+jZBQq6WZww8EY7CAZuJYlCzuty7T4XemfSAp1baTsoYSX76u
	punRcWJiccDwvlkUfCVGzRybEwWGFIQyCxT3YG7kkrmrD3MUdtJUUQ9/FmY8PpP0l0Yc=
X-Gm-Gg: AZFdTZdU7m7/JHRz3ksADaJXa5A8fQ3MkE0WnzoZ1vS2oBypy7NugW7RRt2Ej3gh4QP
	DtlSI/3Ls2bZyHlOzIPOeV1P5rgdcfa0hbutkST6k2g42sTLw2bnDxoCaoRbG8471Rlj+cZs1HY
	BcVrrOOaBl2wR+6mt4PrviTnCLR1MV7hmv51gmnfKnkQKHgRWbj/CFSiYjndhwcMuXXgZXdtoo0
	qmu8ZbPHOum5yfDKUVoGMaZHiAFv63IjfiwVC0aU1wshoTI1t+NXc8LUVHbR/HQC2KSMWpuvbfC
	DzSz/QW+cvpW4JKXNcWAoasQsB4B/5PqODaRIGlNyYlA5rh3rmhpyxGG+UBp9/YDYwrtSXc55Pu
	gNZ/Fr2ne9l8Y0v+TE22k7cIbxaU+WjzUEfAr5zeWYAKBfk7mI46ug+8Yb2DzJpXaXmRMB8c=
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr59156331cf.4.1796902091479;
        Thu, 10 Dec 2026 03:28:11 -0800 (PST)
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr59156111cf.4.1796902090995;
        Thu, 10 Dec 2026 03:28:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70d5sm176800066b.23.2026.12.10.03.28.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:28:10 -0800 (PST)
Message-ID: <04d8ffc7-8fea-4897-9f2d-fdf61b5ee998@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:28:08 +0100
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
Subject: Re: [PATCH v2 1/2] clk: send abort notifications when a parent change
 is vetoed
To: James Hilliard <james.hilliard1@gmail.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
 <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-1-5f2e80614941@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXzP4OcJOwYB3H
 tGv2HcLVlyTcgR9zvLhahF1Vcv1Tg8Sej13/Jh3iypzkwlcdZxt5KuZO4SQGDZNeHy3Vwfs1u1g
 6VZqVIaQRD5EqIX/yauv4EbBB6naG+0=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a8ccc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=wI8X8pGnlX3JfDpDBf8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 78TQieUmF7eDWvenzQfAbD_KoUsDCeO9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX6SUo0PE03sls
 3GXXTCKneIjQikCr/FopQMhx4hoo0pQf4p2Qx5hr+Ay3hFH9RWl8LMlAXNDe4cnjZ1O0tDqsFYS
 qPx3GERDwMibnMpfOTwwvF+ChJM3raE6Xocy9XiodrpnAKdLLrvCeYoKfjIWJGgjNd2aiSOrKg0
 Xrj9V++7sQMAGMSekkRZvlvN5mtyz1gqjxd3I1HkvfUylzJTOfuepiZ1KxdKrEXmm88bGM+UlsX
 r9JnG06mVYFSBNyk3t6reOMVTMShZrNe45sUgJa6K59j1678KUPMTTdx0fFvBHzE/W2fPu2melm
 XY9miNQbji+GHfEvA9l7c55a2UUlbUdDwisToxrK1XMOg8zLj5YYhTYsokt3q3xvud5y9GKqNzJ
 L0I4c5AYRSTjsgrR6R1zEfr7peBBh+zhsYMIt69IXtT7hCM9a6AZQMQJzI5aKIDYaDZ8mk8snEU
 mramiC1eWgDoMU72qOw==
X-Proofpoint-ORIG-GUID: 78TQieUmF7eDWvenzQfAbD_KoUsDCeO9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

On 12/10/26 11:42 AM, James Hilliard wrote:
> When a PRE_RATE_CHANGE notifier rejects a new parent,
> clk_core_set_parent_nolock() returns without sending
> ABORT_RATE_CHANGE. Notifiers that accepted the change before the veto
> are never told that it was cancelled, so their preparations stay in
> place. For example, the Tegra PMC notifier keeps powergates_lock held,
> and the xilinx_uartps notifier leaves the UART transmitter and receiver
> disabled. The caller also receives the positive notifier return value
> instead of a negative errno.
> 
> __clk_speculate_rates() also stops walking the subtree at the first
> veto, so the notifiers it has not reached yet never see
> PRE_RATE_CHANGE. Sending ABORT_RATE_CHANGE to the whole subtree would
> reach them without a matching PRE_RATE_CHANGE.
> 
> Notify the whole subtree before checking for a veto, as
> clk_core_set_rate_nolock() does for a rate change. After a veto, walk
> the subtree again with ABORT_RATE_CHANGE and the same old and new
> rates, then return -EBUSY. Every notifier told about the change can
> then undo its preparations. No rate is recalculated, so the cached and
> requested rates are left unchanged.
> 
> Fixes: b2476490ef11 ("clk: introduce the common clock framework")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Sashiko has a number of concerns regarding both patches

Konrad
