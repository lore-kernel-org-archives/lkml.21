Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662890;
	b=ByPHz8kMBeZl3wkqzEkUUxRWyuEmDgxJcQIcNGaofUoo85MJwJw0yO96NABFjiAN0pCt
	 jJgB8+EInb59YIc83+xjyWhflrLpIh6Z6/U4n2NjSjMA8Pv4K4OBAf/UR6PX276kY3dDQ
	 k1NTbv5BU4t64rbBmXMWXpxJ7Ca8TPo5ko7q4LXry+IHWjQ53Y8sdR3Jzl1ne/Zn1mSDG
	 dUS0rBKQzVopL9pLy9q8SqYH78XZcOAeSOAj20876hcMFs2ujLlrTjURPSNjBHkS45Ly0
	 zYxVuE+21pdLmKtPT7Lvyr57+nBZBuutikPGFn4yCOnflT/VuDWuvMb/yMSOYy4e6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
	b=1YN5RvqFL9K694dyD2N9pYXmFIAoReJuYr4gFX18681euPDk+NsMTvnDuEllIWbNMOvt
	 mq8EFsrzClwPWBqEcyYTb/9zdLj74JFJGRjAVGH2RBLtdC/X96FKXpD+F2hwzz+BJaA16
	 pHQhC0Usfz6P27fMsLWr5i7sF+dUtofDFcxm2mw5Chg2UPu36xLEnk7kEohk2vBMhV56U
	 hQLywb/5YJMGXxBWPK1BwBldKDF5wxCbWkRaXdJQGcWq96cNLemdPXmm91GaEVnq9ynhB
	 69ZtkbF6yEhgpDtwsOpGZItp+3039Ehr4oHJiGNoXYOR3FaZGoZSZAoi0jj1TLZnCsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdExAU2B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD34606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD34606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cdExAU2B
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVWku3695182
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 17:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=; b=eeVj77JRzJB9318L
	bcDFzKEid0misgdeLlTc/MsVhB/X0loLj880xSSVAQD+CpjuLGe9GfGpIvqCj85u
	ECsSEtcIgKzn3Sxkxp90xJHbnGnYwHXMx/a6Ao5eDA5mqJDU9JfQYCqjRS8d1vLG
	N52wbmrIMG1UnO3dagEsjuzSayGgCnl4dB5MR5I/zm6ASy2cGRfoLVvM6CUMgB9Z
	0DcYtSq850Bf022e/s6yiu+DtSd4aNOEMhPOHm0RVYHbpi5H4yL2KXj/ZMgyaVkX
	5Pv39bqu3NKJQchz5C/l8uScXy3NwxiKToHCSNkT9Ep7uaibRLk2W8aXMA65+w+F
	OpOwqQ==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau9sut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:01:27 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57c59d5865eso758553b6e.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662887; x=1797267687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=cdExAU2BgXHPzz+wLde6ZByjwXQ4nRcbH0L4Jzni572yf+KSTbsek5egtzuPKJVPDT
         JupS4lw3lvbb6Ro2fAWMW47NzC8nznZDp2LuMtzEltXwfThUCmSkSPiVmJx/xY0BcxeI
         FAU/NtPtjy0u/VZCf9ygwskEQFI7iM1MQMYDH/728KkfkNTyVtNG+NEB5bNr6BB05+5p
         HXXDhF1AkiIaMvg5PxnEIZGTDvfw7HvS2O8N9K2jORdLoq3n4XoNu16jmuvO95aJJCjd
         C6Fe5FVaB70S2TeQV4uWRDbrxksmkiYpzLAkQBGeeqj65iYNBRYhcrtLgEpp4HLaqOHb
         R5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662887; x=1797267687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=YQYEmUSTuZ3ABNgBBA1YF9YNzAAj3yYr4lPfDNnVouUiTpHGOR2BCx7v4rj+xgt6qN
         h3IEUKwB+BupmSbGwsUC+BHOBxmVOy9N5VTf8OaBDY3LbB4Jsk5n0A/seRya2h62xR/D
         lOKNoe2dzaZZBmOWVyJagkBjOT+o4zrpisQ0LiBSs8V45xsEQkakZ455+r5O4MryouED
         FSkr5MOLAmWKrfZizekg90iDFk7k2NYoMQvywK0TU/uxZBRMW/o68m+bsz1N2CDpMSwU
         fhQPZLcCs/FVhgkXbKSkGU20XP7RhEU1VVFOWI0vHcF/LugKA2JyMuZGKWni32fQr6js
         akPA==
X-Forwarded-Encrypted: i=1; AL+hErHNJim7/P+NAG4cH0rD76KRfHIWF6oS3VyNq3udg47Bx79d9wDNxKYkP5I9VgIkQ7hMBnWmbxU2Mx/wMK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FDsPnmrxWtnhfROc1E5mhIW0ogdiOTzXqWDbkd0vyQkVk97AH
	SMO3A2s2l3Zdej8LL9U68Odk+D9VPaYto+G2qp70hitFNNn6DTawZXGuLiTs3xHfYpNdcu4lqjp
	LFq63YW72mffE23M0fvG9blZ6TZQJcfNLG3SA8sanqH+AqjIhdI1zrNsPqA8Nk4VPif4=
X-Gm-Gg: AZFdTZeYYFnoXctWIHCG6XiyvTHjudHcKwq/XIyn6Vh2PFQvKeb0Pw+ZS0fzVathBuy
	r438gc2DCqzKyyXDObnUfRkJnuwxryCoff4h8L0RVuxwenhY5Yu46R7RauvkSBMDKN9iVZVMVNV
	dRv3h1y0vGBbuAXJ2o6AluBz3hzVke/olxTxpS1Eg1RAq485/uLGj4iTrkaw8KhJ9hr4JnYqIc6
	8PzwtvpIGdB5f45xoYowN8AtDHlZO+IRd36KJY6VOt8tWvCP1rkVpLRKG0wVBuFgGRTFZ3lxodf
	p2CPIOjBXRHCC3D7brKWdmoswEkJtiheG8YGs9+3+g6//x9GnKSUgJ97UxUvjRjiD3ljhlGBn1f
	7wg79KYytggKpVJJfhEDes9PbDlrFWJC7wsxWgZQxBEErpMUHaibaXifpB7MggYPS8aoSDQ==
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191508b6e.4.1796662886809;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191389b6e.4.1796662886081;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4a07sm2982516a12.1.2026.12.07.09.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:01:24 -0800 (PST)
Message-ID: <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:01:18 +0100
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
Subject: Re: [PATCH RFC DNM 08/15] thunderbolt: nhi: Add pre_switch_suspend
 hook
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
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
 <20261201074132.GS953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074132.GS953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX41i3vtysPVQW
 9Gz+GiYflVtAbnYuQvBby5qfyQUSS3pkYxopDD3kmgOdewE0u3cRsX/C+DZzy9f+o9GycB31YiK
 mDWi5iJIY/wtPBzPsJC2NYmABtnO8dI=
X-Proofpoint-ORIG-GUID: Jnw1bCaD7AHh45wmSB3DGn3Ko9iDGMJM
X-Proofpoint-GUID: Jnw1bCaD7AHh45wmSB3DGn3Ko9iDGMJM
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16e667 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=huGu2ohtBsDwyC7offUA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX5bjQ5vuprZrk
 z3r0SKBkXHZ7CuKHQKFn0xWjVKLVXJgycRIDzIrcK58gbOHPYPg+nnbgCmYa6WgSY+n9xOyjCd+
 nKcO8ZsrR/9KsKs7S3A9mIF3rHkGfT2m+jrVf1vGoSI2GsEiaL3Pd8pgH8uQjjc0gAF8bnCaf8A
 1MdeOaYz5gi+B9aFWD2B6do2rSi1eNJxdYs4MXMOAM1i7EJrP8qAvvaMbUs1oWIl+gKn2x77tbi
 /Kpq0m+jX4r0m2lxddWKzxDYZ2o5aCYl4boFArNz0VND1HJeoy9SRmpg2UJ7CI0V9RexokL6h6s
 JkERjap8Ud8ydYCJpFNS1KDp8FPlbeejSkbdcdLon5OyRYXZ7rH31X4CL8EsP7LazT/4ILxcWcs
 JVbOgU1qu1e0moLA6V0DbFhMujljYX0n6acXPyYqYWqIb7p6MNzvv1auzQxGb898Gxn5qLdHnmJ
 K1PmTaXzR1dIzCGoaJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057

On 12/1/26 8:41 AM, Mika Westerberg wrote:
> On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
>> The Qualcomm router firmware requires a three-way handshake during its
>> suspend routines as the OS writes the SLP bit to a connected device.
>>
>> Add a hook right beforehand to allow synchronizing right as it happens.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>>  drivers/thunderbolt/nhi.h    | 2 ++
>>  drivers/thunderbolt/switch.c | 4 ++++
>>  2 files changed, 6 insertions(+)
>>
>> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
>> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
>> --- a/drivers/thunderbolt/nhi.h
>> +++ b/drivers/thunderbolt/nhi.h
>> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
>>   * @release_ring_irq: NHI specific interrupt release hook
>>   * @is_present: Whether the device is currently present on the parent bus
>>   * @init_interrupts: NHI specific interrupt initialization hook
>> + * @post_switch_suspend: NHI specific hook to call before suspending a switch
> 
> pre?

Yeah ofc

> Also the tb_nhi_ops starts to look like a collection of random hooks. I
> would really like there to be some logic in it rather that let's put there
> everything.

I think that's what every 'ops' struct trends toward, in general.
In this case it's vaguely "a set of function pointers that the
NHI driver can provide" and I think it doesn't diverge much as
compared to other function tables across "<protocol name>
controller driver" in the kernel

[...]

>> --- a/drivers/thunderbolt/switch.c
>> +++ b/drivers/thunderbolt/switch.c
>> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
>>   */
>>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
>>  {
>> +	struct tb_nhi *nhi = sw->tb->nhi;
> 
> USB4 side should not call into the NHI like this.

This was my immediate idea for how to synchronize this. There's
already a couple other functions (nvm_authenticate(),
tb_switch_add_dma_port()) that do it for the exact same reason,
to get the ops pointer and perform some NHI-specific action
immediately preceding/following some event

Konrad
