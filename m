Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058099;
	b=BcntF7McPanT4CJdzB16OLXa9cViDS07J7LUJ0CA/g4AJGIEE7gNwBoPq3FwKBMRpWbx
	 UFkbzzUNJMXxiuMT6qaNGfD1U29gBVZtvcbAIae6kCEqwqzizCLGr83WgEiZ6eWKwPmqm
	 tHUwxcsOs7R5mAj1xDeEU1QwjfFOfikwh1EHIFZ5g5Er7nD9LYEOsKtUtSGYbvKp6hpZi
	 2C0O7gfKn11RTEI84+C7SeHKKO6myDEvfcpa31gvYNtr6ndyuPc8QnbOf4HpbEfOHnSEh
	 340/Au2TyDSGejG+qJfM/tyLbQw0l3YnvYsoqARrEO2G6km5++3gTcJfrXte6v+JDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=;
	b=myokNEKH1owCSkPHiaknuYobvECkOVaBez4HHtABqwE8rU8eEa6loftKqdSyTZE/ERdb
	 CD+8mjvP9o44v2qBzchcPTRHaOlXu2FylgGUtsrtQAZAcc0UwGeOool4HDEKTRKwm7yry
	 A+QZaflOeh6I0E5co12Kjd6Qdqt5wp4slenrht4yjS8myT60Vi0ie9rGLkRQwDaGb+Sli
	 iAOe4/qbpuDAap0GMIvdC1/yw8JiWkV/Uid45EStYmQC99uz7ZJKcHCwORBq6pxcP6jFo
	 Zw+ky3KhC/DaJC8Z2OYO+H6Wu10yK+ADmJQvrOjX13q6G/UM/bQwFJ9EQmnc2uuhorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6ojbH9Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S+DtVznT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F201B606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F201B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6ojbH9Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S+DtVznT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58an72602837
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=; b=j6ojbH9YUOHyO3c4
	c/AkIp0QB9yA/L1a0uJGzaEEhe0wsUvtPX7SsKbzao+E5P9KqiBifxXO0gVY9zGP
	F6XVRODbFhKc66JqaEKTZTPjRHDyZr2Vw7FmDcfl1kNS977R4+GUjhbr9efD6rUv
	HVkTbs5Mb5la3k4wg3mhI5dR/m+ZYeJN3AyLhBRoHGW2o/sHK2WkPG9CYiWp/bUP
	x+GLUFm3xv8zDZe+/M9yKdmX8z6zqZaQsx8J5YoPmpeYaYNiEuEmReZPClqzX3P0
	hLJxxHakIpOaJkRGGbuVjxGF3pUzYMrvpVZUi32cCj2tQ3mrsuwUSOYiiDW6aIX1
	G1Ml4A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt05w3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:48:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso2759129eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797058096; x=1797662896; darn=vger.kernel.org;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=;
        b=S+DtVznTdBxrxencf+gVV/qmBKQWuW4fTX/qRIoz9ldvBGufVrAcKeSJ9FKAXJgLOY
         2h2HbbkpBv792JmPtTyBNdsJ1zSQsThcKt3FXieR6IUSH4FEHddMA8I8utFq9ra4zx3N
         pn+UmfKTeHRhywqnSmnZt902+vu0xTRi/2oVK7tSPqgpvTFP3APDr0yT7wDWurxeAO5h
         RIIpBxQKCS1+lONUibRPHT1h+VLJg5Ha5e6ir5wCERTADWWSTOLzFWghvYKTeqjF+FZX
         NOtUpfqHwP7BIQFFsqJGVhLZT8dHyBdW+Fr+q14AHXzJtqrftlmqe90ksXgjI8sazLS0
         twdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797058096; x=1797662896;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KT4xZhxC3fHg9icRvjN8EsbOGFsrWoznPEazLS8Hu+g=;
        b=HVljnGFY8AluqhKTEYcQ110mjS/gX7Z2+zfFrjffNF8hZQas0/U6tHNhVf1gIKcuAx
         ULks9kcHYGLaPQfwPsjDty78mdmkaKrxAo8hwWpDOIQUFFEIjYoKQCZNzhq8+MuXFIbg
         g5Gafxx1BLofgKahImABOOjGOaczNEYg7trf9qbwF2ecIH+HKG2BGdFs9YIC6umfK1WP
         0OHU4KE5qpHVvC6VfBAKpbWM48mbxaloGeryFU6W4lkFC6JS0BaAxbzldzIWpEDH7Mw/
         9UypvrW/kIG+3hiBdh9b7YZgQI7tVj8jeK69t6S0JQEA98dfHcN1+5CAoBEoqEpZEeU2
         vZqg==
X-Forwarded-Encrypted: i=1; AL+hErFMIUgRMfky+dG+9agCqq5WrlAQsIciwSllf3HT23+oz4qrltvAYdHGyGHR7q0oeGnLaRyBNFjjTBdSKwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8byGzLnlIGGXhugv/rWabaNOwVnvjECVeUwFLaIJhpMmqshGN
	TcviscmtgCkdbUsUGA1TLx048xW/3aAYCH4Gwg9I3QI8wZeOvyVuS/z/udjtD+XYFTxRIVH+GjQ
	0Vox2irhJ52XhuAnlvGNrUaRChFW11o/eLfIve3MsZYw11chg3k0BnJCwN9IIIsH4T24=
X-Gm-Gg: AZFdTZfX9KyxkjF2Ul0n2HDNQ1mo49hNrP5xp4TYG0QW2MpUrlnRGDMkOUSHMzf5nOS
	LFLDq44KCF/79nSNVL4S/loSt30eEW9xNu37mAC5YSpGCHD+9V52gqCTBneUp22ZsbSLH49VWd1
	Z1PF9vyF9TuricWnDp64crBvq4Dfltpk/ob40OKHTKK1Nm2VrJ9YG49cYG5kdSFV9OPp3O75aMr
	RDSCbzVRYlBZrXQcN82Ap9I/eOnsWWg8FoJq0EwdGifJdu1AoXOokAqfqkkgOzUSKYH8R37psVc
	aT0JNMBUdFLNlun12jFJu8qn2Sp4QJvr7Xl03a0iVyqXKXpWCJSljutY8YbnAskPuS4xO9WfzqD
	HsGHG/TBI2kluKspIVS9WuUqYstjIzLUAdIW/FdJMXRqaecgEZzUF+Pnsqr7QZX9tR+NgBKLIAU
	7HQaH9E8ty
X-Received: by 2002:a05:7301:7bc4:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389f63b157dmr1002436eec.28.1797058096358;
        Fri, 11 Dec 2026 22:48:16 -0800 (PST)
X-Received: by 2002:a05:7301:7bc4:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389f63b157dmr1002406eec.28.1797058095718;
        Fri, 11 Dec 2026 22:48:15 -0800 (PST)
Received: from QCOMk1gASIiYhG ([2607:3640:24:54c0:6d87:735f:e5c:cae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm3643389eec.11.2026.12.11.22.48.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 11 Dec 2026 22:48:15 -0800 (PST)
From: <subash.a.kasiviswanathan@oss.qualcomm.com>
To: <netdev-bot+sinfo@kernel.org>
Cc: <sean.tranchetti@oss.qualcomm.com>, <andrew+netdev@lunn.ch>,
        <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <horms@kernel.org>,
        <willemb@google.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com> <179705745664.3307.12556074402269185082@kernel.org>
In-Reply-To: <179705745664.3307.12556074402269185082@kernel.org>
Subject: RE: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling during format changes
Date: Fri, 11 Dec 2026 23:48:14 -0700
Message-ID: <000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQFZu7p3DCBC2Gyv1Q8fICZG0eplMgKlZBmhuEtmStA=
Content-Language: en-us
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1cee32 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8 a=1XWaLZrsAAAA:8
 a=CG_4ueNEfuzfKVZALy4A:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNiBTYWx0ZWRfX1Vbdu9q45wwu
 WKZAnSDK0MV3mi3Y49J+iNm3Lv+HSgljo04JW31ySb67RiT0UnjEr4MupmaQwfLPR6wYj1ACc0L
 rlVycWulTQ33wlIOKlH2capCSD1PQW40uRv1caI7D+urJlf1dqLKZB74YX/N6He8+bKHb1+z81r
 yN382skw44n0dhEvOOCTlFv3A7yFku9v3hCHG7tSAYmvBtYJPs4ffvuuatySbOK4wyT69xfMEWo
 4PZURT3FWoj9G/wLsg5tRUGa/VVuVBYp/06/Fuq5QpDpl6TxNuMFUd4YpV3IGC7VRkl/evYIZSL
 JZaMqe/laEOBtghUViHfZm3BJJCDZSAYia82i0fyjAIolkBYwN6qiFifl/kSMhbtiDabdh7aHvF
 ZwN7RuBMGNMg8t6lapH8om665nW1Gtd4Nq/Qykbh2yDCgClhWj/vVaAU4KyqdIRF/RGbmKJHRts
 QYMyGZU8vd13J+RQeDA==
X-Proofpoint-GUID: MIiaTL8ps7hEB12csR07cTAnsUIToID7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNiBTYWx0ZWRfX9VoZr93yVqwP
 7PlYP3Sr47YC1DfpFpaHikeuAzfGwFtaQrWRPCvDdy9uazFhcKj2+U8/8eecSeXSGvBJd1V6kBQ
 UxKj88VUXwj5kee+8OuK9TAq/xYDCLs=
X-Proofpoint-ORIG-GUID: MIiaTL8ps7hEB12csR07cTAnsUIToID7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120026

> -----Original Message-----
> From: netdev-bot+sinfo@kernel.org <netdev-bot+sinfo@kernel.org>
> Sent: Friday, December 11, 2026 11:38 PM
> To: Subash Abhinov Kasiviswanathan
> <subash.a.kasiviswanathan@oss.qualcomm.com>
> Cc: sean.tranchetti@oss.qualcomm.com; andrew+netdev@lunn.ch;
> davem@davemloft.net; edumazet@kernel.org; kuba@kernel.org;
> pabeni@redhat.com; netdev@vger.kernel.org; =
linux-kernel@vger.kernel.org;
> horms@kernel.org; willemb@google.com
> Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
> handling during format changes
>=20
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its =
commit
> messages seem to be missing some information:
>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel =
messages.
>=20
> Please do not repost the series just to address the above. Instead, =
reply to this
> email with the missing information, so that reviewers can take it into =
account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include the
> relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think that =
is the
> case please reply and explain.

The cover letter has this information already. Pasting the first two =
lines below for reference -

"This patch series addresses the code review comments raised by Sashiko
as part of the rmnet coalescing series. Changes were tested on QEMU only
and not on real hardware."

