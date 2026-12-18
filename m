Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605187;
	b=2S90pW/bf7G6B2Z4fyBwgF+QADqGIYOxIJ4ukXOaOFkdRM71tT0zhKFSJW3PDfmI8yfN
	 OQKXrmPRwDqJWJFWUUN/HtWbXRpsGqkoCT5DL1umxH1CEwavNNtSKWX5hri27TjVOyt3x
	 7/syVJP7cyr1KgrxVC/Gt6T8sZrwJ5fgYrcT3DIq2JaB1uz+/RTfzp+uQOeUzBFmcGOJ7
	 n4sWLkzdJqDGjv5lKGxAn18R6dUwAsuzoJpKkdPrD27Ej9dAfe3QN+uR9BGv0FchUprL9
	 Ml8kAACTFNPICdYl7gPTP+cxndQvkwhMnrRhplj9gIGXCi1OVrG22BWGLpaDJelVbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
	b=yv2JU7LOwQ5LVD+gEgCxokiowN5D7CJ8HNYRc5LbOj1e6L9LjYQFRGwNUlOZek2UWlqh
	 MVaq2K0S5q9ofFfB+RF+0so7N63v8PEs6Obp875OOffyMG07IcmXQ9UyJl0b3CowSxEWj
	 LnUUVMtSZRTSGaWsqZyNhmsuELIvjb/l54nfzX4jJV2M6yew6FuRUqnh1TfQIZQt1V8Ey
	 6755nBAE3g3lY9q5auLIuX7SY5+faEAvTMYaY2E1uOrpWU+gcykyqlZnwg/Kri6eGtAHP
	 UQAPQ475rftyHSenCisBXN+Nlj1++e8FjWolklhGw7wBselP83QYRC2oM79iX0dy02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109E8606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109E8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc5mO4130252
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=; b=HVkxQEXMJMadIM0W
	N5PUsnwZETiElkqcxU04yzAlvPH1n8qiZw29N2A3wPm70rseGWsq08g4qjMUxAM8
	CZ/ipgzBwAlDn9h0xdpZAQ3hrq1hOHZGJ6SHPhtz6tJ9nPOQYpPiTQC0KbSF0JgV
	dDAAz4FgkD8YE3r1erbYKqi3w4hhSBR/fBop42OBJL4H/CVQDx99m7I89/xtu3v+
	Em02PQj7mHBBIdbXlBmpt0BVkwPenQD8raFo/dDVA1bUcGTBkDi5oeOlAo1v+QTC
	lApPsl8CkIU4DbSxy5UcEu2S67QIHJkbXfIHSdBtbJ5ruqihHVeHbKO6t1XmYR4h
	D/D8mQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9xsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so47522137.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797605185; x=1798209985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=gMe0+ylvxI2U6gN03MmS4WAkStfLbzC3pk/RxETQ6UvAB5Z0kmSJi82y0mmdlylBku
         gy+70348lRJRr8wvan3PqpSqJPuxj/XAPJdZn7HJ044XuOid+woukP7hjq5/d1qnzZOD
         lynoBmzeyCesCBM8GEx1EGlVGOE0VlXaMhmAeRjb/mOD+TlZcSP9591PJbwqevjCkeKc
         sDCamIFASxglYYGyB1iIzyR6soaTeyxMs5OQ5t1XIKDrM3jpPVyjp/8r4muciPo8u9k6
         09Y5NW/yIQ8yYA3/HoSlgT054CKJuptvYcwOldin7i4B9cJhW5rgfrMZFKJAvSQGf3C3
         jMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605185; x=1798209985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=MzcUkzQ/gDQDL9OpdXzMnfPiahCZYqWmfq0QKfhEiWq59ays4FQAUYqg/NR3EouA+Y
         3rsaehzYHJDARJQz6wHEsETg0IOGlTbVtI9So50GISugDoGTRgdRoyh1ceC402FoFnfZ
         mh/akSCPZJ4BlqjLSfP9jn6RIgh5Iy07NBl22yHpS9Mhcn65pIapOQRKFFWFa12V1Kb6
         /V9sFuKSe26vRIA6VxmCHIfJsRB17XPR5VGd/m1NwZaNM9IS1vdMyiBYgmFO9bLuRson
         XfsOwYFHhdlu4c3lt/n6yPbCbmVSyPdYiE0G2G7fIyiILsefHFZhmLLlwJ20nZbHTeWf
         Da5w==
X-Forwarded-Encrypted: i=1; AL+hErFgtsUQsFgah0CQ2g3k/9jePMPrmSjUgB2KbHlkSdvkUo1QrBK2YA+nkVMHpVjm7vQbjCnj48bEq0FgePo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUcYDNWBN/WvAKSLEBWyFf9+GVtbzZYJrVSpZIPsOPk5GOoDM9
	3VE4xfHN6ZRODY+hGN8c4FSNopewDu6mD9yIvfeHDBx7MHhZkoehBe4m30TkrlPm9epkhvWj0rm
	du7rCe6OoFOuQYofqAQEmYj0jeHH+4rHe4FjdtGUkD5sMdwpp7+TO1VC/ITpjdjJ8Hnw=
X-Gm-Gg: AZFdTZeNtXwk7yA9PxfTLNitWcjwb14MD0JagVYQPkmrIrCT6BrWugO6vLEXARIGNZX
	L7JQ2gUdDfzKCiA+mjTzzcPxOSD9SBkeMMDx6m2Jp5sBODVfRRXOYQ2IXAyg7dspXQNOW4wa+ta
	lmRQxCx5dT8U8wO1Z1X8HL0ygaswKro4CMIsHKO9+NhRaWhen8K8UhHKMwKUHxnafZZuKtnN2lo
	kxZP1qxM5DLdVcQxpRDiXMXZWvCaZE50hG2f/gBMCuSoOzgWnBd57VfcAN7NZwzUCoUgWbSWc1y
	o33YyGtoRZ/dVgq7JyX6ATTfbqfP+fdK++TeK2K6jQZJ1x7XEu3988f/5OasoCFAidRqxypk6Nw
	rrJBUO2aADl+xTGttC1gtg1U2eo3CZZIWkxEJZkWn9zo7urcWOzhXwG4Lo0TLB2UbL5BXh+n/0H
	MjY2TT/Q==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978839e0c.0.1797605185047;
        Fri, 18 Dec 2026 06:46:25 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978772e0c.0.1797605184513;
        Fri, 18 Dec 2026 06:46:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm271541466b.6.2026.12.18.06.46.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:46:23 -0800 (PST)
Message-ID: <060c55de-344f-4adf-b58a-67004f57e4fe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:46:18 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder
 node
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck
 <linux@roeck-us.net>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-watchdog@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        =?UTF-8?Q?S=C3=B8ren_Andersen?= <san@skov.dk>,
        Guenter Roeck <groeck@chromium.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
 <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX3vTamXr6xrFN
 daJjzE7h/8Gz4B8mv/wsxlhqSxJcwX/U8xija+l5H3d3zFXYpywE0T+3v4/2KosArHn9oDX1pi+
 IVe8KjGHgi3TbMOQuv5Y+QfRLUriHWKpzV1QMC4VuL0SVN4uIOLoQARx/51zbJUoUlJ6x9WaJPe
 0nAkV0g4ntiEfwlUEJfvT0bVR4gTnOzmWoXK1Ju2Kq550UjdIlxIiX/e95S7VXZ7xOcRMYlEBHg
 E1Mb+HJ7zMfeIFo7zwFmLsOOxozKVwH9uKl1yZ8XA2QyqBrJ4gdaaAMniJuf2w5OamQquO6fikN
 jWeVm/plQD+Vfo+7w8TLcHF12IDOTiPS5aw/5MbBYN/sj2pd3BL5FAVlUfBpAKznqQ/cyycWRWk
 be+iTaNq5wiA82fY1bdtlKeosXHzojvPLMbEoZCS/sQPj8TP0HoTBiutOVmHZizkc8Zsqq2dVU7
 KpYnrbw+D/5DFocbSZQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b254742 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Edih3973kiYwO-0ptdgA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: ewMdPubaYcwn6aF7sLsPMdKVcC3DWdAT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX3xW1kyl7S78p
 2t6HXRlMup5x589o/H4sUsS65mLdasS+4fFmi8ZhRvtMHeB2gjNUc6ta0i7B/TG/ANJ8YEe2KfN
 h8wftlkDkoU+xtetl9UQj3MYs5g2KDQ=
X-Proofpoint-GUID: ewMdPubaYcwn6aF7sLsPMdKVcC3DWdAT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180058

On 12/14/26 10:21 AM, Faruque Ansari wrote:
> The PSCRR NVMEM recorder needs a persistent storage cell to save the
> power state change reason before shutdown or reset. Without a described
> NVMEM cell, the recorder has no platform storage where it can preserve
> that reason for the next boot.
> 
> Add a pscrr-nvmem layout under the PMIC SDAM and describe a one-byte
> cell at offset 0x49. The recorder uses the lower six bits of this cell
> to persist the power state change reason across resets.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
