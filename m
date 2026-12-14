Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241762;
	b=wr+wopS44GdaCZ//ltD5oI6+PhL55e+EzK0wCn1v65HxZTG+/RECqnUjxftdjAWreSMH
	 8JWTrOW4xKxapf1HenrXEaO4HVvpcD2JLvp1h5rnUSwY3cmUVFVpc7fSrYd7ddo4ryRqG
	 k2KXVLpMXDhEf1a7IR3nCgZSmBWtlQVbXWtcX9Faz14mtlemTv886lrjMDGqrPS6QUWlh
	 aIfjN+CNdH7y43VhxC4MSvZ83gyiDZUt85vBuk+14ebPyqtQtDg1xrf0psxZk+kM9OLv1
	 gvPhTJBzKVfTUSi8FkEneKH6hk9YIA/v5JKDJuK3uHaqDzP+Qyfq6XvpExQjAydqqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
	b=LFrnKsN45khWDVVS5fIPJ7U9/6Vp4qnEOod8zCvZN6dnocDpSbufQW60AjTLQcd61fl2
	 /GIwGuJ4i47VkLuEMJel2LWVCEEtrByEgu6jTzGtZWNCM5rP2C+Qzc6TcO8+z90DmoWQQ
	 8QE62ZDEmSYs7a6O19MMbj8DAtHsNyhYWFkIMu4oeVJIzWl16TVldu1N4kSxdvrWLyQ4s
	 iZsq+GNI8Q7Hsa63Fe4SB3tq7Eh8lDi7EJB1BEnu9yvZOcFm1qkvRS8mLMAjo/Zxfivft
	 ivWEoRcxU7d1GwIarQzMotSvtUej0tXrFcdm1r5uiLUxl1c3RyWoug9Nh9PmFZmhPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ku/m8Ldy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F44606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F44606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ku/m8Ldy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oWvm3893345
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=; b=dFtDydtuXdrNthNO
	3ny9W6Hm4uZ9JdP7yjlr5/pc2ZUBnrwXZknUCu5GH7xA2g4C7f9zbx+EJVNaGTYV
	fKKwJU+FjpvtuAORZMuo20S6ZXPUkgLlZPaUhWxtavM3lQZKENHQrPKHVG+7tqgV
	ySNRYSsSNP94UO0kpS5f8oQK0JDNW/fEwjPuNLOPowk+z/3eu1uruS+7igpmZ0nl
	PxqNBb+518mnleoRzsxkezHyCXDaES69P0MDCyCkVDLRUXec7mbRqn0xFDvjwKiA
	DgR91aHUJna9jeKHiuyJ0qArt57exi3iUVJSPl1GAKTd71vDk9lHYz6NwOYPh+yK
	2nX3Sg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g839-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:49:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9682091cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241760; x=1797846560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=Ku/m8Ldyn7Z/vyGq+eUv5kXYOfBQLzGPiMLJJLoWyDLQa7xZnnuzeOrJm86R3hqhkg
         7A3+ggJVIOnCUHaCAVRxHu4pefzJOTrbsm88xl/Lcdz+iPj/46LciE6EsfecWH7f1PWz
         WRu9rTM7fFgwaVdmzFlp2V2CO7gJTJagvTIcyWC3Yqf/Lg4pMmP3NavPGhdfXJC0/Ui2
         pCf4Y9yOr2uuBzRqJDVUa5aPGsboMlqOGFzBCbO2wxfejGVECtgqnOLbwYrAmGdmp9MC
         8PlGVEL/rjSNM76rgCeE8tlSm4+70mMF1EY1FmQ+b4tggME35GDlIZEXODDXlxftklyw
         rGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241760; x=1797846560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=Lk/69HjaeppN+wLtJVMDz0RcHZfgvgWZFeM4esYaeEEEdlQQLkf3Hh8F0C32DHHqof
         wJug3Dw2gWZTdfJKRPjjnqwFW5K2Xi4vrQhlMcsA7LslortNLpWhqSVXO37c1C8r52hJ
         3cZI2Gcd++jCot5Okdl2lKL6HZ0Fpi1+oO6O38KEjX91cE+AwhkcRdcX8/0qM9Rtg9f/
         xi91MkM7ksxhDic5pB/Cxc7xdiExMPxtO55/WvDQfybesQbQQy+XQRLVnmp4gp5frrFR
         etcO95lW9k3vl+b9Vq2M/r4/Nx+ladPVauHkaF2cH4OQfjHpDPGTGS85YK/cmIj6RIOQ
         +adQ==
X-Forwarded-Encrypted: i=1; AL+hErFoEONJSQgMl5VInQHAXw3n3rzA9y1WdSpYPa0Cetk0N9mZ1uFbS1uIy5ffJl9gngkd3igtsbpa7IzjF3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z982ffJUIdqOBAg69NBmeENReWwK7kiU/cQOa4oIGiXwBOfgxiY
	V0x1q29aiVttdsBF6mejcMKiDML2KnzOGoKQ/2LJpN0l0fd1OB4KkrCrT6Y7AX7S9364yCuG/u2
	poV9g+w3XNMYwve3eXXH29wf+zDc+JLJppLwqciZupQSR4tLhnYri0S+m76KeUd7qkncokq3RP6
	Y=
X-Gm-Gg: AZFdTZeEs2XUPiIE6g3Q8pfM3FY01znxnBeU0ryjeY8N6GvwBzw3ztp9wwdphxr0SlF
	DYBVVtOJj3K74/h9uI2YVDHEj8NFAH/deWvHrBT2L8M46+TskSWt50GA8z5u6eX+MvdgFyTg6fJ
	/FlQCGNnZrqFd68Degar93Yu7C7Tf+MUJ6dHRCluSleKfjr+RQ0f/nwzuDiUT2weHnjKKxGkMd2
	RP+0+KHQ2Q4RNO0QkUgglMRsONtZonPnAXtzDjR27ig8DxoCj+OudIcvE9J9w6kBNse4EDFTKbP
	4Iq1Qnq/Si5cO9Uid9dL5kuIeITfFecWW+esWw1bu58m2h8ugxoSZHtr1maJDiEnNPkjLnv+1LB
	C2tlJttSf6gbYK0P9WtQ1AmONqmKVFbpzSyg5k4JmIc5I8AtT78oyJW4AgOECnGITXybL5z0=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200761cf.2.1797241759589;
        Mon, 14 Dec 2026 01:49:19 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200371cf.2.1797241758992;
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm155746966b.50.2026.12.14.01.49.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Message-ID: <c677c545-663a-4d57-a353-e0bd7b7d4f90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:49:15 +0100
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
Subject: Re: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbba0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RGYMJifS2nHHJXhC3rMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: gmoldM4uGswEn4t1z-J9k9CmtcWMv96s
X-Proofpoint-GUID: gmoldM4uGswEn4t1z-J9k9CmtcWMv96s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX2jhbdodvb2Uc
 mGDpLsjaW6tUXaUGAaZa+PVClzjP4+EeaT6SgGwtPJSu3srBnbAzKvia5wb0TuQAfCIUtQtapFt
 ulkF9aNo+sL0y04zwtnWcosshT4bMA6pt3uoqom1Y8Dp9frg3QTUIErMbdQWAEqEUR00jEqyert
 QwbSFj8/nAI085/1M6eqmqhz2LMuIzONiWsMReObzoKaM/jjmhZlO/MQ7aYAm6pFLUBPq4W3Hag
 3zrOa9SF561kZRJJnjcwrfNA22m1M+19yIQvyxNMQB3Z8N8X2uTjcGg0QWy4PVgzXZ0XQKX178Q
 zhEeXqzVAxC9CTDZpYoRY37cUFihyz7k/Pml7VAcB9bGZ2Dix4Gl0kDsWgfZn3E/I7Gu1VstQWU
 eQdkP2f9r8pg35jk0y/K3jxVTLj/+cHx7lr0iRjpe9GAsV8mjZXlZXeGarW6WP3tdusbJSeV4EC
 8GfKQm05BOw1tqhtXUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX9L6JPiZ5htFd
 DUVQGfmmsiwaaEqwg9rn5356Ok594sdco7VeXHn+/xfyieHeeFVXC/GeRz4hMa4vBbaRGhc0OmQ
 6ouhvTQjYI0pw7QhY0SovtYhI79IMn8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
> 
>   Bluetooth: hci0: command 0xfc00 tx timeout
>   Bluetooth: hci0: Reading QCA version information failed (-110)
> 
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
> 
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
> 
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
> 
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
> 
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
