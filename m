Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633256;
	b=UA76VAZKc+fu3v4WIYxs4rHWUXrcsEjTWnsSX2T9CsAiuEBHdxraiomnFS4ovuQJQYb5
	 BVmeOLGD5XoGjA7fSpaXnl1kTQfjEegOJRodNPyN8X3LG+wpr0AjKe5zFPjE50c3PAcuK
	 Ilqa7bss0p+l28X1C5ezCYiSETXRz+Fu22iV9wzHLR4AQFB9EhbnX9h+P1Xo4BfOOkSMt
	 EfvNiyG2rJyFhYstFrTkkeQo9aMcX7LRJzzxCn1KVhbr59J3h8MekRxX9mgkLQYVDRvKT
	 egIaRgIyfag38KpZ9Do+agDaX3HQiA14ZPIt6jr9EXjeVvkXhbDvas2MA2J0rjMqydg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
	b=wE7vtMyteF4EmeYEkEXiNLFXyF6hqYYcbmcmloBy0GL7UQO93wrqwDkkqMBUbyoviBo/
	 u80LtwRB2W3J3wZKX03kLGtYrH/+xm3/uVBZBXscinsGXw7hW5FYbKqiz0kt6uJV54s9c
	 +MDbmdSN9bd5wVuD2Jrdexxt0aQn4wd7GUMAIhX0rWqwtgG7qal2d2qaBPiu7Y1He0BdT
	 W3ofCWaDGecvR151jFwvl1S00MlHcZMdM1Arlzm5ivAysXhoMDIVMXuthp5XjkuxrZVei
	 0QKow3B4HtOPDbChzWAKKzkdgskb6Zr8h08UMeuJCZCmivRRIiOwRGs6xuqAT0HaK/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am59Ms+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dtgkCb48;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5661E606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5661E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=am59Ms+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dtgkCb48
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jufW2933041
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=; b=am59Ms+qxmv5/44N
	9qVOF2gFhuAjDFnBr84WRb5Lp3u4CKWXOZIddVQjTTefLJZRaYhXH77OUPwz+ozd
	L8DrkIaxsRQn+wlJ8sOZRgWuwb+x0J9/sj9oAUaIDCbClc1de7sjVJyVFN67QW1L
	KkUOLmDelw9idZ67uA2GWRjqG3r5sXXtKi8y2P9ZqWZxS6sGoENBwMiGVLlcm2Mw
	DNNGg71Ny224ruz/kb2DyXZ/YvE0MuVo9UrN0n5KjdVYXisqYOKvGhzmIFACrR31
	qhngj3X7qokamxrwl0cuSd/uc9jtbkZMFM6I1XlKZY5wBrxfz0N4f/ZanvBoFLe1
	IEwqIQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6np2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:47:35 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b35b88aa94so45718747b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:47:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633255; cv=none;
        d=google.com; s=arc-20260327;
        b=N3Zm9HEBcpeXh3oI7n5Jo1NPNGaAXSA6lu2rLA1aZu/JnVjX8B8dk9gXWzYvjKoelN
         3NG6Qid2852eBq7EcnoMNEXQ8cizodYBnqxlU+nGe8a7RuB5NMs0YZzVyFdvkVl5wqID
         6rokBoyEDPEXzqC+MYpMP00BjSRCNxS/P+gQzsk1zeuVDMsGd5NKnUAIZgpDECHLJMJM
         plR8deym7CKVqr8j6zMKGyneKMY1NoZfdNDFF9L40CWrTJjtrTpiArf7hpyxIbwG5lcj
         WdiAMcy3PsgCWcWPu02IJan1NaqmGpMYxMYRw0uddvCKHKjTlEByZbjHzDuv6YppSYCN
         5S6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
        fh=0emirKFrX+NXq0/+0S4m8D8sVdxiEXCOdOHMVw0Vdko=;
        b=r8EZDqmwWyja8ne1QNABpck63QQJt4FAQxCmjvyj9VN8NC2A2svTR1lUOZ/J1U3yie
         IYYO781OZa5HUrs1K1l3IkVPDkEYV9JQegK0kj85mnZb4ebnZjY3H+QIsa2Bi+sbfLO8
         ujlCf2G8btHUoUiagLjfks5hh+9HtZhHNVQxuUlB8DXVFTFuHsaGF02mgl4Gm6tnHo/5
         ZFi1qKgqx3TI4TXe99+AkXi6XngWdcgbsHfOXL7mUGNTQO5oMIGSj2uyTrklRbrmRvLI
         gZgbBb7VGuD10a9y9f8XauRM3xTN4RyPfmgdCHZjgtykJx1dDEntenipJuySxX4CD+VJ
         Ozfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796633255; x=1797238055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
        b=dtgkCb48dI9QpD/QWw3Fn69JcF0BGXpC9Tnd6Uk2mYCUUWmRa/6RjldzuF69rvGl3/
         QRzS48ZiQUZuf0qlJpwBirMlQk5PLj58KSHxAyHvTPlLepCADzzoScNgSXSWT3t3gqe3
         hApPHLXepNfBhrOZQ3bYBzNAuSOKmaC74WoTcq6AZRPHC2i/U3cOVhHVzIXvBA9Kjcup
         tQdRWpHLOgu25GBTPRdciqo5XyaZqadYOfxlm8VF86MQTUUBA423Fa8RPDydx3p67Snl
         eIBAP2xbEcacrLhiSMMbwYYNguVkwzsMvyYuxoyK7Dfr/mdJ51xUMu7cFcQ8vNoUWKZd
         4OXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633255; x=1797238055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2DC1wM9UIOf4RFzz5vHyLuXm3/KfSv39IHcVs656us=;
        b=1l3VIiTpQwdfPUkTbEPLJrlHZ5xUjn95mC1Fxb5VVtDxgVQ/QI6A4XxPcVteZl45YI
         6mCFdg0qVcQwVjQUT6UQqaA6p4hjzkpwJkq2yvEjQvVNjhAx27A1AvUfL2X3ecBbRC01
         KEUR6OALqjNZJowsIi8nlgp3U1YvD414nB7TKP3lXM/sU4/syDH1odbWGVgoJREW2hDV
         JJoozvEhJgxEV0vdyv1wi9WC+auJrreuX57FeHHtIh6v9tZ65Wvt7UAZb1ZZgA6y/vCv
         efr/Ott0dxENDmYeyHpIxJ2WaKW+dtJ2tindh7ttlTcxgDxs+dRKZqsTF2rHdDHTGhAb
         5sgw==
X-Forwarded-Encrypted: i=1; AL+hErETD7kvTrGCBozN/fZW2aqDL5oakyGDBGFtoQqss9VAJ2AI7tiVQORdZ4xkCb3u7NcMZ6r86gnayahPYbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG51ABlVPIJOpN6ojzI9CUI2LBZXi5z8n7IJzgTGJsaBjr5rORd
	luo73BQp09iDTXq1noL/bFJ8SWmoiOAKn5wgoY9S14YTMhR/zEjQkJSllmTykZrHiKobE+S9aRL
	o7pAeUvnH4kRI8OPF1hTGw/ZbykedlH4FzHInYcfcbAhWa5TQhlak4iwFuw1AB7vQyAeda1E3OY
	VIwFuVDhsW6GXyrypO+Nar+6o2YJ8HLT7IHfAbOSfPMw==
X-Gm-Gg: AZFdTZew+PbUoqQGEofAHVFesQjSfyC6UPiaDokC1/qs8mVJttn40cjErSJuuDIWX5J
	RmuWY6aOCUkO8qroRzS4upMjwBcRRYINgdl59TyUz7RjgB+qNwzGcuiASoksnSX8aqOD8rnI1vp
	N5JI/XlQF/alrIRfPRN71f5W5Ti/TY373TVWiGCx5s/8PoxKkPkUnu3ZwGHw==
X-Received: by 2002:a05:690e:d82:b0:67d:ba39:f91f with SMTP id 956f58d0204a3-67f6f174322mr3600303d50.50.1796633254556;
        Mon, 07 Dec 2026 00:47:34 -0800 (PST)
X-Received: by 2002:a05:690e:d82:b0:67d:ba39:f91f with SMTP id
 956f58d0204a3-67f6f174322mr3600292d50.50.1796633254136; Mon, 07 Dec 2026
 00:47:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-1-13c12a99383f@oss.qualcomm.com>
 <ff0c4b91-9f49-4531-96e3-f032c9ea850f@kernel.org> <CAPTcHHQ41PZfM2J=zegZc6yDNqRX1KPhLKVzWHDncw6LxWhZvA@mail.gmail.com>
 <48af74e3-f8f0-411c-8e3a-f5311f5edb78@kernel.org>
In-Reply-To: <48af74e3-f8f0-411c-8e3a-f5311f5edb78@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:47:22 +0800
X-Gm-Features: Aa3M54qO3d5Jcg1BT4QiK1qW7XAi_QioCvATkn0UpZ_3_H3yBCear-Jjvnh-9bQ
Message-ID: <CAPTcHHTZuohQEzNDBuqzzonb4=bCXv6pm2EQL5EM_EdhU6ORgQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX2DTj9wGrZMMO
 3vwQRZG8iaz2rGkcMsRdaQCzB0xy5bXET35rCGJwiuRfbf2u3ozltjfAvt0ZpZMq8fUli8g0Agk
 vPQ/Dmys0ClgoMEy/oDRDrg7fAhc/vA=
X-Proofpoint-ORIG-GUID: hVmYMHN4atf5NDeU0Z73wAh3rwCTNfC7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXwHt7BCMpMpv5
 9JPBfFhaBYXtIx5nCu8a2NYVHSEUJMn+XybS5e9r23WXFZ5q7BIlcV6PLO2I18gEgbD3vXQ6yDK
 6tm6HF+O3NTyrCRaNjZsgvJZHiI7qwoDsFWzHyFzFDBXsaTUzRBffxXYMh+VqBchieivNoUfC9H
 nLXZ1vO8CGicTCwKQFTcvyhSDocxbImk6jkf1zGdXQSXY94YW4EnvRnxI5C53H2iZnvG2Sw6pYS
 ognIj1Iiq8hIr0YRyNNlZEKAKWs9nURjkaoYMuxsGnn5gNh/BpK1n5wZdX+17nmgpZzNbFBxMyI
 z0BcQt/D5DrasR8IXBCuNvVYIOPT9UfEb+pI7vYdPP8UJPp4ICRxHLhLUVqAxueVjPw/3K8kD4W
 yVxeWuvbt+bRwczeVzlA/8IoMUnoAQvEEIiBx4KxBAzjQ2Eyfkubb1aWcPIHNaszc42A5d2dH6u
 8A1no6elqaad4tB0Sfw==
X-Proofpoint-GUID: hVmYMHN4atf5NDeU0Z73wAh3rwCTNfC7
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1672a7 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=9iTlTw3RrOgM5r0X9nsA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070024

On Mon, Dec 7, 2026 at 3:51=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 07/12/2026 08:45, Hongmei Xu wrote:
> > You are right. In v5, nvmem-layout.yaml was missing
> >   - $ref: qcom,efuse-eth-mac.yaml
> > in its oneOf list. With select: false and no explicit $ref from
> > nvmem-layout.yaml, the schema was never selected by dt-validate and
> > the example was not actually exercised.
> >
> > This these will be fixed in the revised series: nvmem-layout.yaml now
> > includes - $ref: qcom,efuse-eth-mac.yaml in its oneOf, following the
> > same pattern as fixed-layout.yaml and the other layout schemas. With
> > that in place, dt_binding_check now passes cleanly.
>
> That's LLM output you pasted. Sorry, no time for such patches.
>
> Best regards,
> Krzysztof

Sorry, this is my fault, no excuse. I actually don't know we need to
run the dt-binding check for changes to dt-bindings. But now I know
it. I was focusing on feature valiation and every details that may
violate upstream requirements when raising patches, but don't know
should run shema check before. Can I expect for a second chance?

Best Regards,
Hongmei Xu
