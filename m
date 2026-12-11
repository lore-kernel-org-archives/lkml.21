Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990040;
	b=ikC5u7y4HOivMfMjKL0Sshby8nIKqpS5C8adhBVBWAVvReGr3G9PciDslf2z0sPPCHCL
	 kHTBvu+1Rkh7dwoeXpNDC8b9AoRJ956e97yvNlH803zRUToU9iyBqUwFgtkxBcvwVbKgf
	 lL66nPLGDALCKdBfPCzyyo4XCW15Z5+5lGKfnLAlSf5rr9FdCAk+Gwdv3z6LvKkmaKZ5n
	 OvUbz2Ebft+BzSyiEgIgZBG2LwLExUT+CWZGXyHI6OfzXvv34isHiZyUbkM/llyfUNGLu
	 8hJOFbLJ1i4FRmK/bI6PYncSkM5tnOnbJQQtClvHjC+bT5UXYH5vJ4M/iLe+voajHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
	b=Q+xYPke3uDFxMVH8ixYsRD5C50Nn2flf0cvgPXdm1c/rKF7wKT/hWE5NYtVEsrh0AZwt
	 ifOevEUFBqU2hJAWdxbu6MDfWhafvFVj9kigbxKOGi8oEdKeLGl+d1ouigTevWRYhHIas
	 D+yuZxiZcifR2nKZImcRZAzCsoPX2kP25Zq7VGYnOeG0x0THQ21bjP5dK3l5kh0f8KsR6
	 ykuGgPOgBVBPFNmJbaysBLXghTTspB4U224TOInLhTWJDDc4K6hUwvY7ty7Iv0lzrnitE
	 ZZpm75O4bN5Wq8iYM3npPu/ku1XU0bCmpwbBoyg52Rb8NWAkfUF6wdsYXwXJ/6fZLwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D802D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D802D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCbN2380337
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=; b=cnEUpQ4p/CEfn8wc
	OR11rQcRG0prVeRI0Gh1JD2+mlTs+MEFAACVlS+XNq4WCWB+76mF9Qz3J78mwL8Q
	uUYrmQr50Yy9QBnNYZXsRbx0qdnb7siLb4lpCALToN9s55ZmG2HQSLezRX4CF6vH
	3Z21H99xH1IiG+24CvGqRCTOqv54xj8gHLNe3WnG08dkKcbWV4vQmcq4LJIKTWaX
	umG8UJ/arPIx3kRp8xiDq0ZN/emxbsYB0tKYLT8Ri3ubGDg8biDY8/lao5FpKZ+p
	NkwLLvG4qbDs/8cmkKwFH42+Ak0exdCCw9oqJGpfQETLDQjV0herIkHvtHeCRqRg
	ed2xxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba8bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so1871541cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990038; x=1797594838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=N1CjChRwGgBJpML5mgWmgRRoR5aCNZAfE6P3MBm/3j/b018GPaU/2KDmmlL5gB/mxr
         eFFIXhid8Us6Y/8xlPHuok0lHVu4uoqUt0zdT5bxIk3/Dc/YbfokWuZG2KVcsDMoUUxc
         /qYzle73jLoAF+zBD6gKZcp3C+afrDoW4FLg1mAAO6ZxZ+dCn7KhFSFEGJJoCU78gUc7
         a/J5lEaxXlgqoD48WzApwL19VYwiqnyFq9CJGbaLAryqDqmj4JKb/1yx03WXI0R6IaZ9
         PaULp9piSI4k20dSDt1Ioz1/r62ZogXWcIziSiZqfv0SgVJe9HgIw7HbU9eDb/Vr+XUg
         KBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990038; x=1797594838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=MRhMCboG79JpcWDatYR0jtEHODvhvqOMbq/bd/gHuz+WJZ9bwFOQqENFh80y0npTEP
         HjTpKAIl3eCJ1nIcHDaBdi5j6nUw2Sxvupi1BIFRgvSwv19yCNQrPtGPzyASy/eLD3xR
         ck4+Q6QrUI2YlvZwVma7D+ZKaX8WXwwDYFSJ3Ek5tGfWOD4PpxjNH6D2Y/sJSZiTrHDi
         ZDVEfGiZzjGBK6WXxRIjjsPeSGzRA9Io3JFqXBMvleb4/jNxUSanyrVAJjh/YDDcnfPH
         G7c6UoG/Nv/GiIX6/e1/adFCSvq8H6y2O5JTw5bGjq3Oh/KvQvsF3M7RDL6XRsdQbw0/
         IxWQ==
X-Forwarded-Encrypted: i=1; AL+hErGpc7yeWOsBsxMf+3VHZVbWRk5Li6HmSl9OaGiAld6rYYFMfsHXpUDE0GiZ832EW8iMuzr1CbCYA6+WxrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NeXaMRML9kv23c6f0XeisqGUnx6t/1emJD1F/SXNG9xUuMvzr
	ud5H3n2vQtc4awDrAXZtxgL0Bm6UMDrhqTu3yTBP17QZ2auOeFmWnxRkAaVOZky02SjlQ8sctt3
	SCx3qv0YZwFaPQ6NAG4AR3ZgUBNtAOBukDNcaOsnEb3PgIxUpZG26pqkjRoN3OlPGZCw=
X-Gm-Gg: AZFdTZeZyFMuROLNr81HBYLr4rXDU/Hngn6vur+fNrIcPutNXGdf7x6xkPO6qZnI1I8
	sXv1/P2jraDSXVto/teqXWzpTbkRw94IOAlYqqJCftqZ9OlX0EQRPcFyWNCjBFfHbjOGDYHDBaf
	9sM2fwZGMKj81xhSvzqBjbq48rdm1q8fYNo9BVpsjjQtXLJL4WbdEjk44+cONrWS87Beup8PMvG
	C8h6fIFC/uimfPY73+Uf+SO9HhLIy7GUpkidTtR/tHTeLrlMxSF+lF9IPpY8Hka4/mKWNbh7RV7
	RbqLsB+PDKvNZBQvRHcCfXCQggB6SKtPaMCHDtSL5vAxtwlQ0nD3o29s8u32CZjRqv/IKXFRUtk
	M5LApQXnn8jsWmILU6ml89cPJgOk7eDbysO1BQCuh9XfR2B1T7O0Y987EIi4LGCcWDEO/o90=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376581cf.5.1796990038080;
        Fri, 11 Dec 2026 03:53:58 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376131cf.5.1796990037490;
        Fri, 11 Dec 2026 03:53:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm71609266b.81.2026.12.11.03.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:56 -0800 (PST)
Message-ID: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:53 +0100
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
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX/jkaFb0PlqN+
 exKbRvkSTjCD/z4a5AfXU7XZTZiXtLvi2EDCWtCCSmmc9hyulujQ1/JQEws796hg8VhamwzQjqu
 3DNonY+vABnBYLwHT412M0tHvAnyKyU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX8bB5LKjd80e6
 tmKTU4C2CZt4XuK+qSxKzbGQS1VQkeF9I8/krskuHh6MuCNNla3uPfCNfp/p4igW4jHXE6incro
 eOD6fe+KV/w4Pnsz4GSU0lgIzFWRZQqMwjSAZCgh8S0WolJf+xWvNkpdD8SIglqG6JqhqNfmlZF
 kB+A0cj5Z0weE1gvQZ3euxKxfVV/9pjMPnZGQMqy1JgQFe5zso74UaqM8PeCS+31jmK5Njd/MNm
 CiY1jP2U1rrtPKbY6QEcPxZY8oxD3HIgJWNyjULMwfJvtEcQHzeD904Nkd2ZxdOSlAgHeLrmuNj
 0q1iGuZSXuTv+Cpz1RNzmz7p6ikEsYqR6WrcQCD53RL6oHKkxJtyL+0VM8XEIrrpnCuigMq+DUo
 twjWmzElmeCgGTXPTvvIqtWhKokikt9W6kJIVPLJ2E4W/Gr1F94SsSano1BDYzHI6rnogL154Kv
 KxtAS/KGELcaZho3HcQ==
X-Proofpoint-ORIG-GUID: MA-FpRUTHkb-bNgeHR8d8jqfC3W6yAIV
X-Proofpoint-GUID: MA-FpRUTHkb-bNgeHR8d8jqfC3W6yAIV
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1be457 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=3WJdT_42VTS1f28lB-UA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
> Mode (FM) that can generate waveforms with more frequency points than
> the standard LPG PWM mode. The trade-off is that the duty cycle can
> only be fixed at 50%. Add the FM support and try to use it when the
> PWM channel is requested to set a duty cycle to exactly 50%.

Sashiko warns about issues that CONFIG_PWM_DEBUG may surface

Konrad
