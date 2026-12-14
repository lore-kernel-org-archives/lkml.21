Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247123;
	b=5L9Is4E0HnZWKwKpcKS+/d5PlR+/ZiikZzCqjv1GZUyB4ERDkq6tNnvLRHGmv4UaBZo8
	 8HMr/piSHPbQWiDpZmplB/+Q+z3vd45Ca2qCI6TsniR3QLMLTG43guTWWZoYg1+AFEMKz
	 vpFZfE/G9Xp6jA4CBcYGB5EYfewYZXlaKioXrXAbIClploY6c/z6sOtmLCtvRKUIKitUX
	 RMAiunzmbn65dH9pPVYHb6wQyhqrjZ6KdjEHGZwhltbFh64kNyGI4JKsIVy0eIOX6VRer
	 ml21JvPpS81tOKZ/3JXzAACTXHGTmvJOol9B9vv/wBp+hnlPoBJ+ad6koy2UxJTRJdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
	b=Bqr15ZMizyl+TtY4f2Kv7A4MIWIczyhK2l5GMDgrSy0FLwYcz+X9IGLlfmZ8H+FEspnB
	 5AL2vqSVVnk28pGrWBntiLc2V8hFS31PujHH4Ku5sR7MU8ZlOUZ/lxF6C2sDQPGtHKRJ6
	 JyZkfBFS+FNGWtLGdPKeylg1fLzF4LGkkSFjExNsruXhRMqrwyhD6g1Z9Xe9uz2fJuFw9
	 yLS4pK49gh8Kz7BQrOhBPeMXZvCuKVKbMWA4B+w2cm1iWKrR+72mpH6hmS4yaU0nMYhoQ
	 rg6sWLLRjZVHx/n9KUDxtnvzLLOHK5tCtxaJ5XStSc6/6stdVYoixG1rTWZ6tzupOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmBoy7CV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrGgY4nh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B8960A383F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B8960A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmBoy7CV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrGgY4nh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLoJ3307677
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=; b=SmBoy7CVyZTxMShi
	dDoqCescBq5weD7oaXy+NG/V1u7fuiSQQtWQVki35xWpGCr6GvtqtV3gfp4Q45om
	WJFn1+4ik08ruNwlvfPn7apLpeXMAB59s7ohyLZC4gQVyWA4je/m66cS/z/Wl38t
	dMpLhK1H7bJGYkwdF3mQ6CpBVLgQKnq0hLB4pJ5Zhh6zQa46BiOrZHATUCFuzu7k
	1iaYAqLlezYzsugkNlxfmN9qs4KpTQRDYVRPzgM0Jl9nYpzouy73s8F0zluNZoVa
	4ZcqAVjiuzi6JQporpQTuLse5A5TwYsVNvPZQMwLTuum3vXjA6GxK0Q0pq3ngxCH
	vCqEww==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98j2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:42 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so458515241.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247122; x=1797851922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
        b=IrGgY4nhvOhuOeVTFtQ6ljrEW0ykTZ5QZea+s8vbQf6MKaHHrQIrougMKw0TBbWrBm
         3FBSMRaDZQ7Rv+m/xnARAGDjTf2D+6wZGYs7OK63rXgxDu6FbblOfKc6AbJ9wHEp9HF/
         /j3s2hLpBWZ343Ka9zlImY0qJoWTwd18vfund9oXJlcZDveFWY7GalmZS9L+hPLbOvnw
         WwH+7RTA3rBLkL41kCX9LRirP/sJVvCFE4u8USq3oclF8VTPduWQ9B+xfBXDE3cBbNvH
         e4D/Vlq7rGqqPgAtIeyuLtvUHuC/bze9mQq73/jJSZLpUVQ/fEDSd6v9AsrojDhNgEMJ
         W2OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247122; x=1797851922;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/rSZIj1LOSUOtzsqQ8jOdwKA9UL3emzTRihfzgDmf0=;
        b=CPFkq0b4UJMU9rnUllNC9rJBTMpFAk1UTwA70FpyXct4p4o+7dJNjmbrzOC7Nz8AuO
         jsf+PuYSDgYcY6wIQmTuhA2CbVJc4/DnIntdAZzCWsrNkgcTKI6E2oymNAqQtk5Mten6
         /GfPOLlebSJoYfT2uiUpzDDrYv7YvqxS9dxrVfeaLxl2M/tJC3WdaB0kmZolP04OCwQ3
         U4sMyvvtQ2Y21r5+dhZifTiRkKovpgN+EoBXT63cLuBF2NDI9urbmeZPjWxh8HFj0Djf
         2h1hnquo2hjRYzXJQZ/98fy7hElBJ1dlkKE6dcydg7M7dOjdAtR6jZ17kofwcX3Zs5ek
         ezaQ==
X-Forwarded-Encrypted: i=1; AL+hErFDbDUHLSCeAEZGcenKcJkSc43f3dT0IzBbve9P4E/91/DhoZptrT08svDW9D5oiFvFCaRK2Vzc7osN97g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG50l2EaZOutLIZP+XOuQgI4pI2pG1GnIyfy6OWV5sYo/fQm/57
	L5bQNTvtGaBmlcByjVqHXveGB+Br1h9OYJ8udl316gTJO6F7aw4hpOG+gh67Z6F6XwWkBIlf+U8
	83SX2fcg0caqsAOoyIfc9u+lgGshG6OkJyLMl0874yZQ8/v3bxWjSYypbZsAK3K5PTqM=
X-Gm-Gg: AZFdTZeK/S90sLwiEMosPVcNfdFhQSXc3aoTDDt1LMjSoqx/PhGBvEdZAaZxnQOPPgr
	wMnTJ60UveDHS7ajOwXubc6cU0bTr8XZICvteM4ZX5Fw4tJtdMct+EaR3DQTPSZk2V9RxoUJwNJ
	jM2T0TZSg4z3sCU1XTmHmERJDbGxsocEdqNjxcnaVVG6HjMNV2gnH8/ORneA0OHh8BGP7Hncvqc
	nISrjtPe1DxwFV2lANiJjaLWy5lQuS8jeFEbQnl2DDSwiuYrXEc1b1EUvPtaATGU1RtwbaC5yEb
	z4jbTomErc3smEeVVBZ3Qyb9X7oUkLtCEN7QOa5A18s1IW3oS2cp7NjS1RyG3Jxrck6+X98yLkE
	aLv642XcnOc/5g5YlNfQfnQA8GcQBa9/GL5IuE2EAfMevLTeMCm5nn57aAvED2KUQwHbfmE/LLG
	hO1ZeLgk6b
X-Received: by 2002:a05:6102:5094:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db88cef6b9mr3034120137.18.1797247121397;
        Mon, 14 Dec 2026 03:18:41 -0800 (PST)
X-Received: by 2002:a05:6102:5094:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7db88cef6b9mr3034104137.18.1797247120729;
        Mon, 14 Dec 2026 03:18:40 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:40 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Avi Weiss <thnkslprpt@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] spmi: mtk-pmif: retain controllers for removal
Date: Mon, 14 Dec 2026 13:18:22 +0200
Message-ID: <179724681408.601956.17172843923612753260.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261028094847.764747-2-thnkslprpt@gmail.com>
References: <20261028094847.764747-2-thnkslprpt@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd092 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=vSNd-Fa7lg0QEwYS95cA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 8RdqN7HebdSAh-A_5Kr6P6e-t3MQqrnh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX5otiax7pTdso
 EIVLVdy1a+GLOBsbkG09vrJ6j/vKn1f2wzoo4jvrkHKZePhYu5AVtv83NyQC1litHC+3+tdCtji
 68SqnFjL6/Rpf0gSj7ok/DPkUbO34sfHSCBNX+KpGHUPQ5SteIoPOqcfZ0AORZxG4bXNFsahaxJ
 rPvOzXmX+Dy7MOkx4SeCH2LzVaoeCe7Piv/W+hjKCznEWm0xI4t6JsUmEgJkmsaly7Y5fJBSwfp
 FnbH/NCam4ynPWy8rzcoBOQuVTpGl3XLA4h74ldgLRAljl8RzdaUwWPEm3cR9DUsWwjqtQSssC5
 LeX4jGWuR8cm+mxTq+ta1aqc9OfJckG1aPGl2pn/mSPvQWrbbFobQ/nDNzkh3dJMzjch+bqLLat
 jz/BUhMnnq+Ht4JIrK2iYE493zyUK86KG1DsWB99fUIc5/ms20g5pELocI36I6X5v1fNwc5qZps
 6bKM7I9WDgI1w+Ks5ow==
X-Proofpoint-ORIG-GUID: 8RdqN7HebdSAh-A_5Kr6P6e-t3MQqrnh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX8qBHXMZltnLW
 u/I6Icx+aDPq0IPi5OF/JvHhBa8u7HWG15rxqDBhmMLhXkO4ySHUA7dh3HDLjYTdJyCrK4J2anT
 Sg586G4rvhM1UdSf6+uvwJ3QyXFEXRQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Wed, 28 Oct 2026 11:48:48 +0200, Avi Weiss wrote:
> mtk_spmi_bus_probe() stores each controller in its private pmif_bus
> rather than the parent arb->bus[] entry passed by the caller.
> mtk_spmi_remove() checks the parent entries, so it skips registered
> controllers and their IRQ and clock cleanup.
> 
> Record successfully initialized controllers in the parent array and
> recover their private bus data when removing them.
> 
> [...]

Applied, thanks!

[1/1] spmi: mtk-pmif: retain controllers for removal
      commit: 8deec6eadd7b166943673d301e1c99da5898dfd3

Best regards,
-- 

Abel

