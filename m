Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662451;
	b=1/NBThcKE6Q6lNuD6UAl8nkuggB786bPSed25WxDAbB2nvetHc586lvo59ygQ+uAER7D
	 bgqp7+AZLXndaoawyqmdAwhJjAXDfdGSe0CzGEuab3b4lIkj4D6+339WvoFq52n6sFoPg
	 CU+ky4i2hR7r8DtmKwI+NOaDGot+YznZlqcQlNhKHT2Pr3lwARNIMLG295sj6DldPYrwW
	 fzDJnNy1y3vRmy0+IQVgcR699cpj3HGZOxXnDN13PoSU5yB38X4ClqW3GAzuE4WiiTet8
	 E6/j70NqejQE6NXu5pzvfVTuMkFniuZ5eBTq3IvAIcyEaL+lcfJoSa9p1gGLrGcFA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
	b=GxxRZ5AQLEhuoZj3jb/EkQea5LyqMY00pSYrMH8NZiyuIW5PKzvgOFRXireEZEXPUqxx
	 gSnDipVZEHd+BvXCjjfhq00MHB5KMkdVgOdiX/hewdXRb2s3deSdnDRss3TatDY9uYnUA
	 tokjDpYW8fNtKVXOnF7ybY4bc9xUu1LkLj0E3VYAsAMPDypPnwxsCZkfv2mPcEYn3FRsQ
	 kjg3wnwh+SCbqBL3tXmUhXB9G+rkCr0k9DOAHGYnSeA+Kc6w7VJXWU6nJZkP7DvzhYWiM
	 w8QzuhYQ9CrftUbbCpOzhXffrddfi+j2pCb/o1D8zCgN2l9VJFd6Yr5wqvU+YUllaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DCC606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DCC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVatV3645660
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 16:54:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=; b=ATcxor9lwJGwZK9J
	2nxzcyv+dP7beJkZ4gF2Zz98Nu/g9vYL8Dh9AgkEW9yt7393XBGk/CrvZsbo4ZDZ
	UujqqL/AsF3Trr8w2x7qdNHVDHXrm8876Une3I5hZZoK+l7ezdp7c58kHTSVe7xk
	oRn/Wm59Rgz5uj1WrcmeYCyLo+GOWR6o4wTbIG0OMof8wt78DKswb4qFKQ2/4Lbn
	f34kD18nBzLRT7q5FNDyHyCtgRi1dAL7cY3R3RFtTzir6oYshDZq+MtSlitRjqS1
	S0IJSisY9/zSVumS4xnE/MNwS3CR5AXi8F+SDck6WS/K0BAPwcLjYKTJxdY1Bxl9
	YVipTw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41d2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:54:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so8350541cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662448; x=1797267248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=gAy6RAYrSUyq1BPhCaqegSAgSttD8/KQlXUTzBcDnwS6wRww1jHpNOJBbt4zpwGvl6
         KIkHN30xPhUiQzXJtWRoIt4pbLaFwWIa+GjNyW+kdXpKwKspHyMWaj0Xwa3DXUcdjTqR
         IYOrHSwQuwF3bD8ZaZBfK9dMg9HvoB+ea5/SfnOX3GbD+RjyaYnMSTCP3Eu+q5/TIdQH
         c6P67VM7B6ny5aOGVSys3Bhqu6KZ74lmJNIEk07avE0gMQGasAk7JILc2jja4NYGadcP
         Qao5oubgLncTbDANnuWt88WkaTSAEsmqnK5SSsvWtpCVzuiUeAK0+tacboPXPBn/mpsy
         us6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662448; x=1797267248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=q1knPsfITXwTJXVUNdV/21QUArMN6ssS4V2IuwUxtxLLD91+AXk/Ppz6vfvOKg+P5S
         +HgsKsDgpZ2ZKrhTwEVNMRwaceZjRCYGhZptRsmbpU4tNcpDOUq2ByaDImdPTumt0sCA
         Pqj9OVRvV1EkUTTtfTz1Wr/57QkoI5MqVqJKiV0jFH9PaRDoJcajC61cLTiy42DZAEoh
         NdsGbr18T2uu4/iqQ/XjnpCuz3+6UWGoI4d+Jpt0O4i4kvF1byuTdx5Fu8zzBUfzlcW3
         FlemhNFMOgvfJVygKJ03qDiaRxrKDD7ZeIRaOH1RpzLvhLmjKiUyAcDr+/N+i2aPUonE
         YRSA==
X-Forwarded-Encrypted: i=1; AL+hErE1/AtzNNScbxMXDHUm+qYBEg/2QRmAkPzAfvvvEkDh5DSIMTNi/UIVmw2Sl7xl10bDVTHyOVl0p4Ju7uk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aNMzk0ZZB4wfZITbaAt7StKezPWU2qK4Rj0FR7WuX+1v+BBpc
	j868bVSdn+S4wwERSuEH22VF3uSBxok2SwHM5eg6YSXoBMQrvcbYJrLCbfeoEvPMsXb6+2G3Bac
	2LDGVw5m/cGYAOmOL7kGRA/CkiQ7VUup7lqxH8gZTEvvL1yz/e1vrxCqIkjWVsY0tE/I=
X-Gm-Gg: AZFdTZeUTgmDlKv9b+CeATat2CcoCacshIgeC/4MgvvJspsKf4Eua2YCLlnS6A8wsK/
	HvASG2klHID72mnBI8PTxApTjb+bghdqT8NfeMp/IgsZSmQko1qdzwnIHsDFVF4mC/TbcV0P7Qy
	A0BVantC2Isgs0kgRYy7nhVPuM6YdMll4xAU9LNCna1XPYUa3nL7zDmU7pyaZRguxzsPAu3Z7HK
	gZfFPRBXWByKDxY2lSk8ItsjKQTf67aCrKtK/VZf5s8dqhtinmcXTvJwsfjXVmY8NnU49hQHJbb
	CEwDEVsUc8AsAyC6KtiImT9Hk0FGfTXZGaNC/JTlDZ2tEaCm8bt7s8Vm74BC0q36Zl9GENst6sF
	JRNIXPt0syF0mgilI3NDsBGA+oEbgl3GUoBCGtIXFtzajc0rFyu8x6Vuh15iltphj5c2xCA==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96206101cf.3.1796662448148;
        Mon, 07 Dec 2026 08:54:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205721cf.3.1796662447680;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm387456466b.57.2026.12.07.08.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <f2da193f-4dbc-4c22-964e-7855349537a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:54:03 +0100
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
Subject: Re: [PATCH RFC DNM 09/15] thunderbolt: nhi: Resume the domain if the
 NHI suspend op fails
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-9-a9b45c69cd38@oss.qualcomm.com>
 <20261201074451.GT953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074451.GT953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kZv34RTxy_2jPkOQWbyqJUpehDneHYSi
X-Proofpoint-GUID: kZv34RTxy_2jPkOQWbyqJUpehDneHYSi
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16e4b2 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=zsFhGrHt0Tu_1ruGWhUA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX3LA3EJZHR9r1
 nbbm2IXuRoWVlZisMa9pQ+5uNrD775hqo6GDZGk6BVz6SUwNz53BumMg+ccCpaSg4mEV5EHUb9z
 cR08UN438zRRB5OC2cvnHW97V1yCQKw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX0ZXRMTggWbcX
 jNvwd7h7VJrgFBWzcnHKIn5EwfvKcejXE2qyuajf1Eg2oAdiFB/pjVq4/hcofwN5YfJUNSbdZj1
 PhXhTD0e3hQhrWAB3ppfpK6i8Qd1f1/8NLkUnyOrGVDUnfmUZFf4+UoYS3bIRvtp8oJRsnyrbBg
 nW9siH85g9otWNK4P84lKizOb3jdF/cuH8ndaa2Z4XHntQh7WdjIM9R5GbcATDJY84pkpGu6yVY
 SPTC7SbMSfESqrLyId88jMb8eH5p8L6ijSWiHdFXBUP0zvisAwn8RW9GJciznmierzhgbfthtgi
 jXW9QEttDFvgpGqikHqWTGeMlFkzrUEO7iBamDcGD/9r7ELbrmkpbQwHODbWQDWwtSIHBMKU81w
 oeZSwrsUmawnCK5bjUatzSzdM57bFhB+pjKPeddz8hEO9Koll9lQK5IxaQVgy/ZYvnhsJuUPT4E
 xsDvJA7r3GAvbcNFUNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070057

On 12/1/26 8:44 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:38PM +0100, Konrad Dybcio wrote:
>> nhi_suspend_noirq() and nhi_runtime_suspend() suspend the domain first
>> and then call the NHI specific suspend op. If that op fails, the error
>> is returned with the domain still suspended. The control channel is
>> stopped and the switches are marked as suspended, but the PM core
> 
> routers
> 
> Note once the domain sleep is started, there is no way going back until it
> enters sleep.
> 
>> treats the device as active: it does not call resume_noirq for a device
>> whose suspend_noirq failed, nor runtime_resume after a failed
>> runtime_suspend. Nothing ever resumes the domain. Hotplug and config
>> space accesses stop working, and the next runtime suspend attempt
>> suspends an already suspended domain.
>>
>> This happens on Qualcomm USB4 routers whenever the router firmware does
>> not acknowledge the sleep request in time. The op then returns -EBUSY
>> with the router still up.
> 
> Is there a reason why the firmware does not ack it in time?

Mostly PEBKAC. I think we can drop it.

Konrad
