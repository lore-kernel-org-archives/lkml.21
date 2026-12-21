Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890133;
	b=hDpqR1sZA4XAMJo2TQGm6Hpzl1DLc8rAC3ZZyrPGJev71R9Pb0dq/G8oVC9hpW3qk4u5
	 RFucTHpmkoEyALUfbxYCKZspqqrVXVA7b8rczJhzVW3rWLjvkXPUmt+i2GcJ0ORWEzBOO
	 LY/mH6qchas1Xz3+wkFkQYX/VIBFBt6Xhvq7umKsPHUB5GxovQr+Og1w7RFnoU3dHHu29
	 q4CjQF9/MM0ls2DpCpcc4sKr5kfz00TqnZENDG53vR8c28GQvwNjn3gT/q2MYcg8EgytB
	 mjgNS+ICuWMNGYpWp26/k+2yvZ/CpufuSlnBMDfldmwWgHz9HKcqfApj1/RafjNU+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
	b=W8oJMDbHd7uPYSo7DHDd2DVW8q2smA7U850MuoXTTUIllwYpucH8gB2M2zLQ+Hw6iMKX
	 pC3Ifkem7sMKByaaJZCUmszhEO91ecToMMdpWpvYkPxyjDlWXm51Gv4toukHkV/ubA2ia
	 L4VBYolQyAnvZEfFPGfieAn9cisfE9VMCk9yqHD0qPuxu1cxK7n7gPbGyN2WguA40BC2g
	 C3DyWOrbSrtoKRKth6nPHrSBKvzS+AUbpE9CLf8tu+Mi5ca9N4UXnf0Qk8zQoo4RrJL0O
	 GTNIXQ6gW0sRWJSva2JlQLh8LZlGpmfpAKz9jhnxdeVk6JEcWNT597E9i8JgqsqC0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZyJNDBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXiz0v8l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45877606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45877606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZyJNDBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXiz0v8l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLLEB5D1666323
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=; b=VZyJNDBQSownPYco
	YdlVZqvd8TC5BwJ2VexKgWeXMlPnvpv8jORG7iMLPLEFmXPfa276C2f066QXSOll
	BI/cxkeBsQF/NkPXFaX+ILcW2rgFjE9WoEet+ZcmAIvviKmmf//nLiWIVSOT75Z0
	+5uK8HFB8SEWSnlGnfIATDifXGF+OUWrOqIIahbEnSvM+eC2uPaOFWKgCt0sim49
	qm+k8dREUjsq0w9lKHHBqU5s6Ndc/z1mLIwlUEJ+XN5aUvKI3oz5C4VJaEwiCAF9
	RotujHUcA/r42/1V5IYPYwMLkWOYIkOB44NOM9N6Vu6UWEUsjzu7b8hJaAT6c9PW
	wlhcSA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug83e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:55:32 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b74e885da7so3114447b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797890131; x=1798494931; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
        b=CXiz0v8le+iTLJ6AHK2xRT/hmoS7fvWeW+QWIT8nXlN/AOziHfjP6Q//3el0/OCFn5
         DblVDGGBmHk+gcjBYVZqHaHnrbN/QnWc26MBxlFuG3lblvdP0QaSuhABrtp0dFy+Rsbx
         uJQrXczVVAyFEC1vKdmyeP/up4OpOg4PTfghYjBMGMxAEwMQwzF9jEvEMLQ9JhxApck7
         CjO3bgAa3bGT/wPPuiMHULnHMFWMGl+kzm6c6VmgaiYNLv7spq4H9WkGuqzquruNkDx6
         MQCPaSPMw27z3QeK+3TwrTs63+yi0bGHZc1urpaogcdMAJ/o+7ZM9aHvw0WudrdbDRYA
         wUgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890131; x=1798494931;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
        b=cVYHGACRzcxqipQpq3WxMuHobfl2ySckXHiZHmilWqzolEJWzAYKhtkfb8VDaN959P
         kNGoAfTHPU9OC2eTP39WQJ52Svca1uGEtlVXN2Rhu7pvLE5IR2nlOOtrQBsX4Qd3dk1N
         HuM+RPoXDkF86428lotfJe99YWj2LP8qepbLcBeZLxEfd5lm1JvyrBB/BviV1Y99iBO8
         Mxvhxnz6p3JVwhVhd0w8H3snhKdOiTYJBZMr8x5/wbzSPJFN5+SN3/WWZ1gft69GWMTn
         U/tRbu0eI4E6mb8e5VU2F9LPiyo2VlmUmF+NSCTgrbSd5ZLXQ5MoRtRYk0l9JZ+CC1qB
         vCkw==
X-Forwarded-Encrypted: i=1; AL+hErEyD3qS9BT1qJsAncuTpXLSfho9KRe5tuClf5xorWfnXbTMtUOA2wLiY3sNc9jTOVc3GI8m3b59gCowwf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+d+S/vMRqeQzED0a8JHW7u8oh9bAXT7GMgAlgB3W11E7PCVXA
	xPwBeM6KtO5bfx0hOi7YzdY/UVDCinuYzaquccdjliCSC0TgE8rKrpVbD3pvZca75leecGRMAsy
	IasFlnQPCQSyFYMGIkky+5qM/sRBRhwYpPtwqZgl5p9F4PDoYFvNorbEbKSpAQ21raUE=
X-Gm-Gg: AZFdTZeREL0omTijnHDo8hKkQ6VX7x9VNuDkQ4ne+hMdw9dWuVvmF7vqvRrwUhwOXSn
	CnGw8Jmb3jxUi6agCb7yLBDIBp561lIqHnJFiQOSdXxCvYk7W4aWMXBywfQ06ZauR6G64ctF0kv
	uGkxm/IpUuno95VhN3DFgPdMjwC7ugyf7EtnyAo+XFB2ko+C7NIgGbVFv5nnwTF1ce8PTwYswUH
	SPJvvjOUWOMBW+tFO+3EpKtJgvnpkK1zZApciB7DSI/jrby7upWdlSMXzUMBba9o0f7hpvGY2KJ
	s+cx0t7cQNFaKBcHT+wH0Z65H7r47Mxn8dvsvcLQ/QJ/WSneg1MXO2FjQLwGjiTxZ83AKDhcGj2
	1treZn7T5gmPMaWxNPAaCxwr5US+rNOm0/OjkR4kvNLutd9+0XypblAYl47f3tD+5F9YL0Wq/EA
	/GPFa0uA20J0wbkCBSrjo0OKXnuqR6diu+l1YE8Qiu/NrodGOpq+Slu6A=
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id 956f58d0204a3-6820eb5de78mr29570d50.78.1797890131383;
        Mon, 21 Dec 2026 13:55:31 -0800 (PST)
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id 956f58d0204a3-6820eb5de78mr29554d50.78.1797890130865;
        Mon, 21 Dec 2026 13:55:30 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm2792788d50.21.2026.12.21.13.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:55:30 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
In-Reply-To: <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 21:55:29 -0000
Message-ID: <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: YttlWvJvec9UgLtsmtCAWUvjL2bLYIPx
X-Proofpoint-ORIG-GUID: YttlWvJvec9UgLtsmtCAWUvjL2bLYIPx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX9NCfvHdZOe1f
 Qs7ZHgsL/+NxDiXLgEBlSDYofJboWRDvId6nytcuPwgKxIFuKldz0xVlfNEAaEuf1SYE5fZGRIF
 A5J0NjAbWpb8HDMjq5ay6p3QSlbmKw4=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b29a054 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6jbKIeu7AAAA:8 a=_zQL6v7Nr3NmgDZf9GUA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX+bpjTRDLKNcg
 u9KmsTEidW7TPUzeMFleKtxyD7RcuOly/6unVxtS6e5Pww47hFwC7Zuew280paLk0w6ZuJqzPeo
 jJwwHfRb0tQOvp6DYgygXw3MMu5RtzLOC+mTtOnjscwX0bFauhj/9ODA3ZfsJluTAEQnt+6rNvf
 AYBsjrfxJ5mRbI9ApFRKcQhmR6fnCzN/2YV1AiO/gc8QKuuE60dpoVJl1Vb60dFHXR0swYXlALM
 QQCTPkeyG88/rTtO+Rdec39eTdK6/jCtmdS0yW67WaFxdxLaMtr38wSitEJv4maltp+S03Pnrmk
 fyvkr3qDe+SMmJuvwrZWnt5Obs2uznTfklgjh+UQRFYnhkkpRP/7gGv/b8WDTIN9p6UhJ/07UDS
 J8MLlSo/7PJNwB6+c4xCLIXkBLegXPo0ZmOXtRjHssZ+LiIx6mYviRz2zK+qbfmtiGEwSxDwrGI
 EZqS4bc8GJtJ1A9BI9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054

On Mon, Dec 21, 2026 at 05:25:46PM +0530, Nihal Kumar Gupta wrote:
> I will move the sensor node under &i2c9 and also keep CCI use as an
> overlay path, similar to Kaanapali.

Sounds good, thanks.

> We did not hit the strong-pull issue in our testing. Could you share how
> you reproduced it?

It's just a stock Hawi MTP with the sensor on i2c9 at 1 MHz. It probes
and reads the chip ID fine, then the long register writes at stream on
start failing and s5kjn5 gives up on the init table [1]. With the
pinctrl patch and bias-pull-up = <2200> the same setup streams [2].

Were you running i2c9 at 1 MHz too, or was that on the CCI rework?

> w.r.t. MCLK2, this will be handled as part of the QUP i2c9 patch.
> The issue is that CAM_BIST_MCLK_CC only votes MMCX/MX today, but it also
> needs the CAMCC/TITAN_TOP vote, similar to Maili.

Great, that's what worked here as well. I'm happy to test the next
version on the MTP.

Tyler

[1] https://lava.infra.foundries.io/scheduler/job/731485#L2043
[2] https://lava.infra.foundries.io/scheduler/job/731486#L2069
