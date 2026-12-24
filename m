Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097401;
	b=2qhvRF/cDBZUlSRViSWKUDWsRPWmgwAtx3CzzfnwqBNtgeYmfxjtBJGE/YCyL/KGqrPr
	 8S8CaCMn5xaWISMbWIJu9wBapaBoY1CEdatKOBEPUcE+x4LAphSbW2v29nGKq1IzpMUXE
	 7E88RUCIUClPSXa1AStrHOemuc3IZd4ezpVDFgak2JaDRFz5DOUP5rw7johCTRdNGoq8z
	 7kSHpMDsar6LSY8WWp2+EoqHBnd2NyQQTHxguh3/3gDFG0ORSqTVPEAkPebXfZIg1aEwG
	 Iz5sr0VEFxaySBh68WjkXKA8IDF8fZf8sNjN09+3/muOrSJJlDgb9OSSSSzoey+w28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
	b=3W8LWfxYhtxh99FwnLEc4xO5nbX+eEIvN3+hDmI+ZO1ZUbxiWZxKis8VPKf21Yf2O9R7
	 bEQZpL4pj8lhDDB0SxhAGrKeDLw9rTNvaZLt5aGkFif4jz6yUPrdb4dCTOsTH8WSlNWlB
	 AhcVZsK0G+RKw4mwfSvkqi/6wpqJLSPK9N53AShvbEHh6ihWyXEYNaQsiW5/E9n/fTFrf
	 0jRXj3kk6+qbEQWffnsPBLrW0LLNSpZc+0o1AXdcElBiUo3Cu9qTo/XLy5v8PzqjVUP90
	 +32uOIT79f9+Fx/j7lY9L4Hc2rNydQekhXalgRu3yURIQ+0nt8zq/8bkZlgL2Lnyb7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PyDa+X/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cglQ10zz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F8F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PyDa+X/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cglQ10zz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SbUk274598
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:30:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=; b=PyDa+X/h8Rm0OO13
	oiMzT3QP40yFsMZIul/VKLviGh8RfAiRO9VJGr3p82GKFyBbvV277Sym1uu1VOSi
	ECeZGS6kVlmzZMLVB4sSksFdtLbjCIRIFxP39VY3j8SHxHyWhZRzluIigfCgE13R
	1RxDZpREwRm7TJlb2t3x+pZwOWRYO1YulhiYoYxErpMsRXx1lEHiWpMD8Te0Wz7G
	Qw4OZY9/sLm4MNPeRzl6j1Y0tt1JzjWafOe8+Zemh6ZUzJ/am1gWJngZw3P9YYi8
	cDe02uSBHmo46drNWty8WBuaE9XAcjQWVCPj1va+vFRAj1JKpdthIGDYC6dZ8ljV
	qLKCcQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbp34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:29:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso2315265a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097399; x=1798702199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=cglQ10zzv1VBrJdTy0PYvQZIKhBPXVjjDCl0ONkWF6gTuwdmkwuVMr8+cOx3PEZkJq
         OmCV5hhZFcH+SlxZCaQaLo1dFa9BkEQxv90i6kwkyUzfMCYOa+kFR20dqXrHSYKBnhtu
         7YL5r5KvJJjBJrEpBiFDfblimmPeazgbByBOOPusyOtHa64EaCrd7UiiiR1ePlouCkAM
         ae5d2M9iEtaMP1AchFu2jQ6cAWIjQKpstohy1wHaBmriiuaJX530n2ivOarQUL3Xlaj5
         jkFf/CKA8zQCQ5o0o05NDfdREMIIksYDRtccFJMADHlkwgK/ocoOTuFHeLojZo5gKK/W
         1+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097399; x=1798702199;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=vsyvQTiD0XF5PuQ/WhCJNH/49O5VvsKEXHI3NqpmP92AGbfInTFOqjZ0TYieQElf5w
         KGuasy4G7m0eVFNSxLW//tpXMI/cUM+vj1QValEuw8IxCBwUeiXywDVCX2T53OUQoxnJ
         h6JoC+Xxavpyep8YkpQvka6G3Dgd4rRwlBByeyvRFIXzlGSjJAhpq4Owj/eIp6KXsCs8
         M2KcS4pifj08JdUMwicI13iP6KFmDpnYVKJpsb/ycgdL10HPKIombg6fU+IKJ0HlbpAv
         GoiDrMQ/1dYYEKT5elo1v4dbct5Ui4UuwuS+eYE55ZuG/GMQ8CZQGwPar81PK4Zj787S
         TtZQ==
X-Forwarded-Encrypted: i=1; AL+hErHeYg4fZGmokGg6eEjJa6oxZbhIGZBNCjllC+acveQ8+G4na/GZHhod/1QtA/k8vLJjDIM0OMOA3Uh6aEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/H5ScLqAFLWFpoFPbjw5opYVIqcqITNPAS1EkdQlhAmnq9pDP
	O23SKCbtL3MT220iwx2LUpOKmG5eTADjnmf7CV2vV9g7hMgzqnVsP5pbCAyVAdgYNBTLTs8Tx9O
	j/n/cnusNDixWxcvct0/jiA5hQ2l2A4CzUXOKz+o1rK9rSmcQF41dMeIDo4lZ2nHmEqU=
X-Gm-Gg: AZFdTZdosQJFSXqKPY7lMgguVCJreynm5AyECMxkM2FwlNhaVk3ayVImNY7oxIMWCrK
	sSJEV+PWSgQc3REGB437zcmJ2HG6M8oAens/H7mI+Ipea7PLY1RcQ/DIQeVI5E87yfFWD7uCxJv
	IqOqoRnTp0k76uYg029BJ4eSSqdY9zIQJ/f1Eia3/3VXMsMEA7kWZQnc2SMkxqkKhnEcw1LS/WB
	wD6DIvRruYvMZAD0WOj0LipleLxXacMtpA8ZplovuyhGdO3uvmHnNAOvHlUzijROrcMh32K0Twr
	VSZEXMaUhlbcZ8/d+Zr8yupXzZoytTfigNADwcz4iz3X3dUePAjHMKw41QWK9LwHp6y0Izpz7fI
	Iap04Dnp0i8tE5N/vtGgm+2H0z7I56hh/4YWWKWUiS4gfiwUv72LoIHiYpYyHO7mzkHVA+MWrgz
	n/UhOuhhVWjitDnQ7Nlg==
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043753a91.7.1798097398524;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043739a91.7.1798097398001;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm26235788a91.15.2026.12.23.23.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:29:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <60bd539c-0d91-46e8-8ffa-a8ace7724ca9@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:59:52 +0530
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
Subject: Re: [PATCH 3/3] virtio: Add Qualcomm VirtIO transport wrapper
To: Stjepan Poljak <stjepan.poljak@gmail.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Flemin Jose <flemin.jose@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, virtualization@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-jshekhar-qcom-virtio-dcp-v1-0-7b49bda74916@oss.qualcomm.com>
 <20261126-jshekhar-qcom-virtio-dcp-v1-3-7b49bda74916@oss.qualcomm.com>
 <awmAScxDZqR8GRy5@gmail.com>
Content-Language: en-US
In-Reply-To: <awmAScxDZqR8GRy5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JRQoiaOfNOjzngzTRw7LxMWKm-Ao1KyR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX9vL6E9KIfkj6
 n6G+U8y4dUbtW0fofRjEamH/b6vofIBUDWeT5t35UNaRzYCA7fzAxoT3rI+W5M5MO3UTMfxreJx
 KcBE9PvRxDDKC6kMVXc0HGlmeze5Zpg=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cc9f7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jyuMQ4daj0X3RMKbC5EA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: JRQoiaOfNOjzngzTRw7LxMWKm-Ao1KyR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX1OZh3j+ak/5y
 JvyS1YidwdySdKEwbG+V6mnQbqUZOr7I2BFGVOiJR0S/Eh80xZG5VJ47G2+qOMieSvjHlofKnyL
 AFR7IAMNoFJLZptlBcZDfYbcOFb4LUUt1SvE7xVWpIGOCFq6D9nCn5OSZ3YUUr2LzB/FxDiXefn
 h4ZtYeoZp47cZxpGo5asC2sMWnsQSLdTOf0ZiekQZOCsOy+zn707qGnvVynwlF94g/Tzc8DHGVb
 wko27iUarpmZbWPp6Vy4qTmjy91ECXzuprwGq+jZoI2ctqFSCI7a8cXN+yTTnTV2OCkWgiVEP5b
 fuLyQFdAPVz+mjc+aOUD0SuYghKoGgFpkXXI8PqVAQx5xSMSGDG10MphtxKz5Qv6H3sj+xVA9z0
 s59qrkn+3q6qadnwst6WCIA7/tnjjptVHFELwA4VM32er+E8kuLl7boyy0E8RzAOOjHvkblk7nO
 hbBXMAtPt2hT5QzYzdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029


On 27-11-2026 18:50, Stjepan Poljak wrote:
> On Thu, Nov 26, 2026 at 11:54:01AM +0530, Jayant Shekhar wrote:
> [...]
>> +static int dcp_virtio_transport_suspend(struct device *dev)
>> +{
> [...]
>> +	ret = virtio_device_freeze(&transport->mmio.vdev);
> [...]
>> +	ret = dcp_ipcc_enable_irq_wake(&transport->ipcc);
> [...]
>> +	ret = dcp_ipcc_send_power_notify(&transport->ipcc);
> Hi Jayant,
>
> I've been trying to review this patch and got a bit confused by the
> .suspend implementation. Why is the notify needed here?
>
> The rest of the code seems to imply that a power notify means "wake DCP if
> needed" (e.g. "It wakes DCP during power transitions" in virtio_qcom_dcp_ipcc.c),
> so how does that fit into .suspend? Does firmware treat the power notify here
> differently?
>
> [...]
>> +	complete(&ipcc->power_notify_done);
>> +	if (ipcc->resp_vq)
>> +		vring_interrupt(0, ipcc->resp_vq);
> As far as I could tell from your comments, rings from IPCC (separate from
> power notify) are needed when resp queues are ready. But why if we already
> have a virtio interrupt? I kind of assumed that this is what was meant in
> .suspend when you enable IRQ wake, that we may need it to wake the host,
> but while suspended the queues are already deleted and resp_vq is NULL?
> I think this also addresses the race Sashiko reported: this seems redundant
> or I don't understand this mechanism fully...


Thanks, moved away from custom transport in v4. 
https://lore.kernel.org/all/20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com/


>
> Thanks,
> Stjepan
