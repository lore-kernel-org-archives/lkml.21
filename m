Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299733;
	b=QrlkVqr6TYHg+rVvaQsUZOAZu3ktx3Z8Pbr9895RAdxRWQd0sSJt1+jA8NI6PbHO7Us6
	 oszyPOqfBeKznVjDkqfdtb5YdiPTLpvBAFtJUHmSp/bPKj1b5sYTbTKz4LeMYy/BXwFSv
	 8BhOszca2pPocDo0bPgcos/wzDMrkenP9xadoboyxtyDfWGldVs+b2y4ML2PoqelH0gZ/
	 DJjWiPgrxGFK75do8PRihFY40bXGu3bpJvgNt+aKdBps5vYDjiTkvM+s6EC58IElSm4yJ
	 iajt5LeGYEGNsyrsndR7PbzcovA3B7GvxjU7NeM3mXtF9W8tI2WxRMwte3W7jtAiYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
	b=pB1Qy6deOq4+nkBt36Q+nofHH0oq4cN7wax+y1cIKhf6Vq+yePpfv6LLDShrERL0sw+Y
	 0cwE2cWex/8fy2Mr/LuqcIW5cqND13gk6wIFUqMLfkUl6fzzdQkOgU+TH0sv7HFLGIzb+
	 HpwYlN7snD/52EWrWeHYYVIT/2UkaeZ0/AAVe0l5hokVxZzs7arRJ5qwk8ITQEQ1eeE0/
	 1Ejo5FEPLOjuyKtM/spoYgj0ZTBxztZoFQNxHhIBA3M6GVKTitdycOUzbHKRH4whsaW3d
	 ao9h1ogXw//5RHYjguXyIVxh3qagBVBNXX2h11SP3D+8jhgawViQ2/al0p/tDnBdmNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KpRDXgrR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B84B606A6B9
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B84B606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KpRDXgrR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGUQT192052
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=; b=GUCQER6smnjFmHPj
	uCuicqqoXFJGJXHXu+P1AyxjWPZeet9edamoUkLmt4SsbQ7j9l4UUTg0JiNQ6eA1
	X9JwktTOZa1NDiQtl9kdOaJlqFiqRUj+J9SWmmKfHhRVCcaTyQXniICOW/XMJdS/
	H3GqLeaaEfIhhXf6xhrGJtlLTu1aSBlCdCoASZzlsnV5aSfuASFCfk6N7a18VYSH
	9hYaw5AO7TOK3Msbk0guF3qRXO8o6D6J1i9toTviOd4ZZTYF3gFkLp5Fqdj1s+4l
	pHPU8+wwEuf8npijgV8Bkw2PqcHkiurSp4HbsnY4cpDMct4nEUla1azFNHgEsXam
	0OKBIg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrgs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:08:52 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so888827e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299732; x=1796904532; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=KpRDXgrRS2uxQ7mdqbj+Z8CoV3w3UvvVgMbUaQ1pPvKGZ6DYHmqGnhCbeEijJsr2me
         jR6wD+fSHEiHXQ+oYHXqoi6M5QbL4BPPrjfx3aMIHgcjTkHybGl66j1IBtjtC0maSht6
         aD6qVb2TdoMkQWZrlWZhZMiXf4Qm1LNH818B9TJeHDKOW2bpM0gDmud1zEC7hg/X7VLB
         lGLVk6wuKPUcn9A0cqRV7RFyALbw3FNBwa/8/AyYzoOmpd70MMxFIxNZzr07oIdNseKg
         PWXt+eUnEw77+9w79UapkUzEH0Z7/UmKnEd2xwMKGtlsSHrYjsyDNlbR93eVQdPgktiR
         grzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299732; x=1796904532;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=JdUnFnEY9ESzOoTRtSqctZy+zDNsteK3d+FpX75tHYSji7H4tqlDwOGCIvOhbKpRyM
         kAo5+qGlFNmm5zn9505UigAaFIjeZbog+Hkb+AKlze7kVIasXVR8QVR7/rxqu66b9S82
         uZeMoi04+thj1s0T5aeS+h13NAsHxWjdav4llGceKvV/U5ye/imHqw4OvSqgt/p6oEUF
         wefgK5BDaknuo26zj0KwDZ5ZSNENJ8/x/vWsMVCMKf8Fjbhe56xKXIehPTvP8qIhX7J8
         JJe8mXbZ9gd/49P65oAFQTK4soCMCsSgmJ2ROQj7j0Txma2Q7t6Opm94+TZcfryBGnBE
         wwqw==
X-Forwarded-Encrypted: i=1; AL+hErHerNp4iNpEl4YgJeaocgpESZVoUbHHEiGXiF6TnUapJYouS3PJyCCzY03fNGhekpCwi7KyOMOoSbWAkRI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jBX8575VfVFxMVlXr3ADTMfdSp3beXw62gafWzfAi9RGpL6fM
	jW3XfP3qiGR9RxP/4+1kERAbOBJrzeXYtgPHHZpshrC2EzuTUMzeY70IQl46csfaK5mpAeDZ9Zb
	RCOBFVFu3ppxL4eDOO5EqeAX2LPMhHzrHa/FnH4FSqG/ESNgxdWopbZcUEEipoWbdJeE=
X-Gm-Gg: AZFdTZeQJiPZxuQthjhXfpXViRSwcVxcLV1xAaOS78SlN0FfeP7jzq3q5r1avbTv+Vk
	/WzsIFkzTI5mJ+Ps6vLJwrovw9Bhr3S4PwacTsXMdIpNczr0BOFIh6jv6c/vodUlJsj1juHcNpS
	deyNazxY6D+4hMpOX64ZQMNccEXlAx5Zb+TU5LgS4vCKMCnZvq/dGkwfkrxSlhFT0N+GhkXMkIO
	4kZ6nf/3Gm1Sxu76TUG3uRLdRwc37HytszuqT+g+n0w7nzw3Ye6UV6VlWn9xgpUnLQ50/gzfesc
	w11xDMHWyOJ8lL4BMjJJG8Dsb4+9CglGClOAP8ZBa0zstU6I43UU980MQ4YT2YIE7l/DkwAb8Jq
	jlBQPZ80w0iTcr7y90S3Gt/+XjryxNn06eawY4nLvazLekonwYZWIlJGbx0VHpTyO3kPwUw==
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701574e0c.4.1796299731416;
        Thu, 03 Dec 2026 04:08:51 -0800 (PST)
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701535e0c.4.1796299730870;
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1468003866b.79.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Message-ID: <0b0cf9b3-4c6c-4b98-b62b-2c28072d8bdb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:08:46 +0100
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
Subject: Re: [PATCH RFC 05/16] pmdomain: core: Support subdomains without
 pstate propagation
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261014-topic-qc_clk_dvfs-v1-0-3041b788e9f7@oss.qualcomm.com>
 <20261014-topic-qc_clk_dvfs-v1-5-3041b788e9f7@oss.qualcomm.com>
 <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: rHLfjG9SVHCutFW3_pbJfUgVy0y-fN1V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX58AU3h7TYzPI
 bEja0X60iHCMr6KXpjg1jtVByYLKoIqvk6D1iaUJnIFp3n/8wuZNUB/0XxiaUuWyOPLn8YUyt2j
 28HBDDH6XLVsSjhimryCcfRMcT9Km7o=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115bd4 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMziP-9YtKDh5qupjgYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX4HMq0gz+KAVW
 TpVJTNVXT9QTXqB+o8EnxPoBHHRkz86nMLlMuGZC/M5K2MyzENLHauO1009kuHCI9FHLitNKeS7
 vDRmXt8UB21bPK9pcjuHeaQt7Nb6bU0gF+iIaPbBPJyNiM9Y+YkEaqPHl/GrBfSnBUYsoV36llc
 s9u/6ttDsHV8Pn3Gs+Yrkj7MvXMDG2LIQbI74MvcSyoCS4j4SSWxm3Ln89LNay5uka+VdGKQMZp
 VvgnlVf2SElDwnKVC/i3xR7pHfclFJf8hLcwPEin3Co/VBKUd6JgHJV9gMVZHFGeVoyRJmAE544
 r9Iri8rBI3luRvQYITMungSnzbb3toj0QRxRyCFi4GsAQ+tIeqY5k30e/EpWnzoqhVoyXuDW57P
 8daWXFM42SL/oevwf/Qb6rwi0leLa3GZ3PrGfvFSFOHIJypa5pXdxzPYACkjUPkXj3BL5HuX+ZY
 S3zl92yYjPf2aAZtujg==
X-Proofpoint-GUID: rHLfjG9SVHCutFW3_pbJfUgVy0y-fN1V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/12/26 3:28 PM, Ulf Hansson wrote:
> On Wed, Oct 14, 2026 at 2:21 PM Konrad Dybcio <konradybcio@kernel.org> wrote:
>>
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> A subdomain may need its parent to be powered on without requiring its
>> performance state to follow the child's. GenPD currently couples these
>> requirements, so increasing the child's performance state can also
>> raise the parent even when it only needs to remain on.
>>
>> Allow subdomain links to opt out of performance-state propagation while
>> preserving power ordering and active-child accounting.
> 
> I assume it's intentional to do this on a per subdomain link? A per
> genpd flag/bit is not going to be sufficient - or is it?

Right, we have the following topology:

--------          ----------
| PD_A |=========>| device |
--------          ----------
  |     -------------------------     ----------
  |_____| non-propagating child |===> | device |
        -------------------------     ----------

> That said, I guess we may need a corresponding DT property as well, at
> least at some point, right?

I would assume this would be handled in pmdomain provider drivers
as they carry platform specifics anyway

Konrad
