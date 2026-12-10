Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905259;
	b=TGAeWAphlEVFZs8n2+KtUVnWUd2pS7xxAiAE6QtKt74erjJcJ80b3OLzvkbB1DtlOosG
	 mBpkmBZ+w9LreMZ4XrAR6cCL1NcFN3+6cbOd1o7pPQWMsa9HTHXKo68x2eJyljKO3gBg6
	 s9sO7onXf0OVVz70S3zTfArc0bH+6WqzLRYkz5KOZc7FVxGJ3NuakvXGhGKGC6BQTOHl1
	 dGa90wFiuE7E5o8rWRJxxdusolt8fYE683BbAD64RPISAMtXTCsZDMKBGvhNK7IbvWtsV
	 y9AeZQ9SRr/KqH+LB0ZLbjh9fkwJq63SBYdcpcNG6s8ReP7rF+87vdRyrxQml5nKS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
	b=d6a29CUE1NobDoTHV6OrpkNQIZDlvEh62695h0yZX77OSpoF7R5rMZuKqBfVLOrmbAXl
	 H3ujNd5Ms2oL3OPW2dozDtBJw7oZezPLKHHCpwzTeE48cx7yBQBdh+XMCtmrUU0QcywtK
	 JIr0uGABmDS+cG8Z13KKKqbsTaD5c2MMmc2/6scoLTnqZGcqgvfvYgiAqPQYNabw5GDZb
	 LBkmdLmJ6n/0y/bf2psfK0zt0B50KAXGptVuTVfzFI36DHCfA1kq6rJ+Zu2m1152DqimP
	 JLKD5Z47ZuMCtycnVXiVoBDsgXt8hasLrJyl8ANiDQSTv2YJPR/qBi8JVcGLGrTC2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcH8s6je;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="N/a/gSK5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBEA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcH8s6je;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/a/gSK5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OC4W3749396
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=; b=CcH8s6jeBw9I42Nq
	5tkXSpyJZf4rYizGczuvHVyxeg91kvLE4TOf4z9STrfgdMqloq1NM79ByOI4qU3r
	8JetVkxjqcEOoLmr/P2PJ5ZezdEWOwNHaKPjFtVolVwrTZU7TLnPcZYy0XbHPBnS
	QMG8iSp/H2IXGlmVJc451l8HsJCRjsfOoeGe63m609kxjRTB+QuVQhNG3ztcvzU7
	xiEyZqlhsK4OVprPebSpERVJe5HXAQaAFYdjEW/4Jz+BoJrg95GAW6LI0w0pEBEO
	0v3kqA7zRupCqWWsc2TPKOXyXcSZnezcXMTacETXZIV8t7j6l2UDyMZcklbbkRT2
	ZUtoVQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnph32k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:20:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a39a014daso25615485a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905257; x=1797510057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=N/a/gSK5uJ5hCWuK69MJBVM1jXPbNJLr0dTVoQdHVKlpkNowrYJAw7qFtfL1+3wSyP
         gejA24DoxwSH+83eTzvp7huJEMLdXB7EMuwmd23PC5eJWCM9hVBp2NCnZuhGJrySuYsG
         Lf0kzSwxXfLZ4UHMsTViIXu1y0OxX+nSBWo40UYcvs6NY8XWT8lyiRnwIgZpmX29QZCT
         Miyn3OLFVcSwkyJomr2YemDsUNSjgiSgsnqrDk86yLpD4iiL6Lam5DAKpX1SDiR5rYX4
         V4y3drA8GAca6Cv/qI/Gd04/uKIe4EZRZEh6+XU75J3ZgjI6rVMjj5/UyHKZyTH4B8pv
         V33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905257; x=1797510057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzRwi+dFP169DB/fi7uhm1rlbbXR4WGNkHPaxTV7Kks=;
        b=aD8NdKz6FG+WgDjFE428SpMzZPQlkoQYTI1HXrAiKsiponIYJH8nfTBSZ4Id9qVnGa
         SIfBDdJYR2t30rSP6cfvSBOEkqD0I9Y/d9oj9MaF0zCWskGn9xIExZft/aTHy0Nb0E70
         nZGHMm+gbWnUFXz9keKm/w8l3mxk7CHHy+ruLeUSjTUHoVNj5OdYPSzyxGgAPdbDcVjQ
         T2dXw9CWa4irMMUsn21mshgQ/G9XinAnvH42S+CDBqEfyEQdKQ/S3s5jO+caq+dN5zQO
         W46qJI2hQ0WvgCl99Lh/5NARNzYrKiR91Sewfw02xajLungizi+WaQrPSzi89e+eN6ff
         1hfQ==
X-Forwarded-Encrypted: i=1; AL+hErE/PJlwzWEYFgN2bBHOpQBpLoCaiv2C5RsKawBNZ9KakBMFI4yoQYMcF0TTqgE9dYzkJ+Os64QfxS2rH6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vNWfsbz4wUZUMGR++Gizvz5SLZ7bCf/JGq6NfHxbpGJMEtJfO
	aosdcEbUUUVbL5g93/W3++OUhyGjAy597nzzHBWQ1m7fB/sTSy99APwvh6HkIR0lSXO4MCeSBJn
	RGlH816fBNGzF7hdw6Etx9uhYDzRO1gvuwMejmBf8uyjbL+sDRHrehJ7gPloifyNE0Ps0Blr0I+
	k=
X-Gm-Gg: AZFdTZd3lY6jPGFRJxelGrcwbQHBz7PrCGki7wZ/ZFsVLAxmzlj0dJHkesTGOGV9rXD
	yqJf74x12HWzxCqNAzlydl+eHufriPqOplO8n5rSWAmRjdMaiLfnwJRa2Dc+4sgT1A1UUGi1tPB
	JnVFitu07z/zpvgSmpetMFhRofIHmIBKNAPpZcJoTqU03uokAQ2j7Yvff3A7W+3JiXlLwHm3OGw
	lLErMuakedu2bW7Cua1ijghxcJ9s1Ep2UHdAKBtvrZTljVB+g/l8KNrOtdG7fqW3VX+e5uOsnU3
	rOkjlEPm1HJV69Fu1ghB8Rz8yAQ8mIB3uELrQlbS4ayQKhWCs2NptxGoCB+k5aMbd7YkohPnOCt
	Ckz7WDoVhqrAjSAD5g/SG7d/noYBd/ctdWvMulhhKbNQ405HrWoBKY1SMTqW8R3KVLsGtuMI=
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950706585a.5.1796905257254;
        Thu, 10 Dec 2026 04:20:57 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr950701285a.5.1796905256681;
        Thu, 10 Dec 2026 04:20:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66676123sm1695640a12.35.2026.12.10.04.20.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:20:55 -0800 (PST)
Message-ID: <411644b6-e085-4daa-8b2b-e8c8bf40bcaf@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:20:53 +0100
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
Subject: Re: [PATCH v4 10/14] thunderbolt: Make nhi->ops optional
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-11-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXyEliYy9huI5T
 XDKQuRfXJTGjZz8Kb6gdptRmfLwL8Kf1Zt9mwo4JkdL1133aSNzJ9/A8GKRosoeTfDj8ALySY59
 /q+73Q2H4t2UxeNmWvr3s5p0kvUixnkDV7TwDNXRt2arf2WqkZoh7RFb+/MZGLHIfakspExt+DY
 N6VEQRIevVmsqOMZGO3zi0Q5NBpmdWzxqzWCopHy9D/7oSI6TgmRjV90khf+rhQQ5XOeqIWAF/H
 RYy856Z7Lk+FEZfKnhZ5s0odjUBvEQjCQVch8z6AD1JUOrdi9E6nBN2jLfTTPjvQ9jMBLg2tbht
 lXDIFbOzus4yHhlaj3pjGarqfJ+W/IBBLnrSTzbw+oIvxF+nnYZvGJDl7iguuwkp+LWCokDbDSI
 vLb2C/9pd7fAcqHNb6hssSiQTkFytxxOp9KSk8fzpyeinJc3DT+nfntPt6KqAZokVJg5t6flEQD
 kFaqTytl2Q24aftc4nA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX85AGiml0vPOu
 wT7A1AmsBQo3OO64dvpqir+gFZNVvvUrtSViH3Nl147g+f1n0BCRZbnktjMKJcQ8a4z+WpKmPOP
 mpqpfthK6mkkOlUA5iQ/6/MHt3xlCfg=
X-Proofpoint-ORIG-GUID: b76xroVSkHUoAdZpa5BdzBrQdn7WBiud
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a9929 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=I__mV1GmW9er5O8e6C8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: b76xroVSkHUoAdZpa5BdzBrQdn7WBiud
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Commit dd60fb487e55 ("thunderbolt: Require nhi->ops be valid")
> previously added a mandatory sanity-check in tb_nhi_probe() because
> ops->init_interrupts() was required for all drivers.
> 
> Now that non-MSI-X interrupt handling has been internalized into
> the NHI core, simple platform NHI drivers that use native software
> Connection Manager may not need to supply any custom callbacks,
> leaving nhi->ops as NULL. So make struct tb_nhi_ops optional again.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
