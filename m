Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647752;
	b=al1FxXRtGV/+mh0OispnMadLr+9dRE4M1onaedZLRyXlEKECiJaRRuz7YHR9mzrGyOvL
	 QeleaQBLXezmXqX7+1SJjS37c99MrqddZDo7AO9ll0m/qFiBqFZXp5xZmaZ0sqgTNnHQE
	 1DhXNMlNjv4E+iwxoNLZs5RPNFlId2LL3CmHsfJToJRt+6NZpX6/jYNN1vMXi3/AEw6C4
	 4hkY+rpLLp0qvo6rCQ08bSHED+Hjg2LGXi2zSAGvBNCTDEbOAVFxJ/Hx2xK3hRAJ6VPzK
	 lMQeOAM22pHtlbnXnJmfoDSFqjC8xuABh5n4G411rm7atQ0Ta2NedmD2X5EyL/8Tvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:Cc:To:From:References:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=;
	b=0T+VpBlWj+drXQFyFOck2Oyln11mZ7so7fGZa0xOMC1/iS1mblkjbrnDFsLhfZTff0Ak
	 ugN27cx3sN6ulNPECu/FxiW0RqnBTxA5VS7P5Sid1TZ3iXM3W1BjY7Fnmt+V6DA4Kpeao
	 pMmbQpw0toT5VULgl9Vhn6uQPZvDInRZFmYoOlelMdi2bGcvTKgj5eflTbnBABcasywiS
	 k7/No4/plZbX9YX8apW2SnsJ3chm0+tyPLa0+n9lWXOdWtf+RscKN/8/BMw8O/A8hlTVp
	 9jtm0Wqc7S4ah/NpVphX4eNkWRcCdAXeuql+NO/m7DbWjjaRF7FMAI3QYVk64f4wdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=feyIYD5L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HmGC4O3/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378CC606B29B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 378CC606B29B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=feyIYD5L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmGC4O3/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7So840441
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=; b=feyIYD5LSgxjqPVJ
	Af645AUQ+ibrOkUPXwN3z9GPB4XsKfbD/G5mxgAq0CABhKOdFjAyUoO531auEOGf
	LVkazPkT0BVsV138ME7YTmqQUdHRM3XiCcD8oSiDn/Ta9Hu+kssbfuWoc4M8TYBd
	WhuVlJzMbOSkVAQVWNGz8G9qBVmXyWJDPaNtdV2HHnzI3fzM4aFzEtuFZA3WrU7O
	NOksBTrpSp1PMVcQT+NImJa0YDinDyX3Rap3fp9G5OSa+KOnKlsSiGhNwaslyutz
	B/99VWAuwbzq7gfuymv7k69blEr/mKLIEyGjaWpGMZC4/4CmB4IjtEMciIV6/wWA
	FZabvQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hmst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:49:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so584136241.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647750; x=1797252550; darn=vger.kernel.org;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=;
        b=HmGC4O3/71fRUGkTK7rg4LQmUMWy5b2IcyyL0/oSH726PGToyIZfayAkRadZs0UbWh
         5MzDxJ00JhiNI87PYNKw4pH5R8dLjhiVrSQ/lbmVZtk0/7jpt0do1a76H8dqKmqn8rej
         3zYqYLcAzr+aIKaKGzqaFcUSemX8/HzcJLNs2E+L8+tXJUBWAxVc+MxC3joikKAqouDR
         1sY5lJeJc87g2NWGBX2IfLDS5FeUtBPCaweqI3gL0OfVI84aCOsyqpbLKc1iAqICr6is
         8OL1DAFWwOckO1Ap5MgQUcWdRp+hyy4OzdR9tUeAHcXmgxb3egpo9Mk6r8Wje3RPqL1Z
         v5Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647750; x=1797252550;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ILVCSKxUoSwnHB2PwSP4jFBF9NzVYU3behjOvi3Uh8=;
        b=iLrpZCUlfs7Np99/ruigRGmj0ZAxtSGZc5LJZgp3jBYQlMmLzeo46EtYFdHs6VFu++
         aNtk1qlVZ4OuPhDF8sOPfFrvJQcTNA45EqGs/F2Ld2Eu28ANcIhQozLJZWWqHzIV21+C
         V9/1rEvHEziURkp4/0FRFyMvrd16lCTVMBkWx8C+KpVE0fEAFc2OsAJeuPPkHKNBmtTt
         bV6iCcTiTZRUQKhHAh47YiGFYN+8XD7g4Yjxs7q0z9GL9PhcL8y2jNWVtCLQqIH0NMYc
         e0huJo2MGuQc59UUTK5b08m7YzOCzaQ+i8jLgk+N4teDsUzOQnjMd8XA761Fo67LXClx
         yUug==
X-Forwarded-Encrypted: i=1; AL+hErGFqF4BLRo+j1ZaBlRYGarVdALpoi6c8HzCqZJ8nHtub42YhB8nl4KU8Nxp2NK36jpQLUCyyn02hU7c2fc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKc22zu40GIfveDll88a662VrGXXMevIhsiNDbKPDlpSWLuST8
	bZe+pzSXIxTQ9XMnx2x9TkgHsDlP+rwoc/IxKG0QobO0aM2dmssj+L2apwSRp4puQ84NwF+wuJO
	hg8Hp5PEqaoYTFtnLuxFdeWRPHj9OIUy0YflH8mMFldn2o5iTzhyiBh1d3gNkst2SfV4=
X-Gm-Gg: AZFdTZfnaROBtmgusxklAY/2PnPyhXUDcFUxw7WTwJ+b/jgHDq8Rt8E+kjzGPyd7J91
	bsJVpgWDRyRPlCYAqb5WJ7+C3ZntCxiloxqOIT3nBkCXrPVUxQ5kAO9alyVVWd1FUTDagybzM+O
	wiCcCVo0v8lljvGbaH3OwH/CzeB3YbE1qLRM/CsRdX5uXnE60ooR8GQT9vwCuk/Dw7GpXnxbyPG
	OlhE+JHMaBYrSwRAgSIteTrHdq2pku985xo0668QmPyFW9uj7Uxyp952/Hv7jEFfHKGFLRKT1Z1
	ULhE2IREY+7Gaj/Ra+ufBLJKmbSFSDjUs41LpGnT9XUeyf2frrfI584uRVhkiWH6lCosr6miQ14
	/thww51DHUWmxYfyelqfBaTY13+MQANPVweWXm2lIeTLMEGzdbaWf9lUw4H/3ivwj5+0ytsBy8v
	wr89lQ1MeUQOI=
X-Received: by 2002:a05:6102:2c0b:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7daec764953mr8310598137.11.1796647749916;
        Mon, 07 Dec 2026 04:49:09 -0800 (PST)
X-Received: by 2002:a05:6102:2c0b:b0:7c1:8aa5:36d6 with SMTP id ada2fe7eead31-7daec764953mr8310567137.11.1796647749202;
        Mon, 07 Dec 2026 04:49:09 -0800 (PST)
Received: from localhost (ip-86-49-245-11.bb.vodafone.cz. [86.49.245.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm22006898f8f.17.2026.12.07.04.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:49:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:49:07 +0100
Message-Id: <DNEIH0RMRI09.1YC69TENK29C4@oss.qualcomm.com>
Subject: Re: [PATCH] riscv: cfi: parse riscv_nousercfi before
 riscv_fill_hwcap()
Cc: "Jonathan Corbet" <corbet@lwn.net>,
        "Shuah Khan"
 <skhan@linuxfoundation.org>,
        "Randy Dunlap" <rdunlap@infradead.org>,
        "Palmer Dabbelt" <palmer@dabbelt.com>,
        "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
        <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>, "Conor
 Dooley" <conor@kernel.org>,
        "Charlie Jenkins"
 <thecharlesjenkins@gmail.com>,
        "Andy Chiu" <tchiu@tenstorrent.com>, <kvm-riscv@lists.infradead.org>,
        <kernel@oss.qualcomm.com>,
        "linux-riscv"
 <linux-riscv-bounces@lists.infradead.org>
To: "Guodong Xu" <guodong.xu@oss.qualcomm.com>,
        "Anup Patel"
 <anup@brainfault.org>, "Paul Walmsley" <pjw@kernel.org>,
        "Deepak Gupta"
 <debug@rivosinc.com>,
        "Heinrich Schuchardt"
 <heinrich.schuchardt@canonical.com>
From: =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?=
 <radim.krcmar@oss.qualcomm.com>
References: <20261108-nousercfi-early-param-v1-1-ea22d3a60683@oss.qualcomm.com> <DMYLY5JOE18Z.2CQQGB4INJ4RH@oss.qualcomm.com> <b7d84209803965f9c300ac14f501da48.guodong.xu@oss.qualcomm.com>
In-Reply-To: <b7d84209803965f9c300ac14f501da48.guodong.xu@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX5SBsK7Mlr3/1
 xMKshlesOShqrC5MJFDdykunx/tKhAiwGceT71eOCVey2S7KrTLeMuor4jpd4GbY9bT8HTINtek
 1b6aEpdxPn2cJopiyhu7xEkElm36ZRvVxXn+I344kjv7D+B3Spej7zFxQzbjmoy1jo0l6cRWluS
 k/8SuBkMgaYyP1Z7zxYrY0Mw5+HtoGPxxHvI2E+SrAQYIocj/xeDfiO8MUjsHieKWGHtwQ7lU9V
 uMb/WY0dQ1QTU0Vyq51yAu2II7BqESNGmAysXmNohVoH1zKev5i+f7cvigfA8oWJ1kYGgGuC74y
 oSBybgC+CcsebHVd8ZDrxE5AGtQEi73kwkrskGfCahXpIkMV52RzNh0nUK3rhpviWDRyayMWGeO
 O26cUUQg0IpGmyjuuibMhoD2GGCORA0Fzhq0rvdssyJg0rWHESuIGYtHU0U3glgQcJVfZTezC9E
 6dYedSwmvWkLZErw8Bw==
X-Proofpoint-ORIG-GUID: RlA_8rf-75B2w-Thh6sCVaKMU-M0_Mxj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX8kexmf9mZFC/
 /bE1ETWL5RvcTePhhKEV7wqYP88tI9SugCtsPJ/ZNVcmNaVuW3hRkuVpsLou0Uluf4/+cGM1pDZ
 6vdc4duTTJOYBvdlSgJnyK7DX7mokv8=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16ab46 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=4CXLxsOAgPM/krjtHEZQyA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=NT-gCQsORwejCQQjPxMA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: RlA_8rf-75B2w-Thh6sCVaKMU-M0_Mxj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

2026-12-05T07:07:24-05:00, Guodong Xu <guodong.xu@oss.qualcomm.com>:
> On Wed, 18 Nov 2026 21:09:53 +0100, Radim Krcmar wrote:
>> 2026-11-08T04:42:01-05:00, Guodong Xu <guodong.xu@oss.qualcomm.com>:
>> > ISA bitmaps don't honour riscv_nousercfi because the ISA bitmaps are
>> > composed during setup_arch(), while riscv_nousercfi is a __setup()
>> > parameter, and those are parsed from start_kernel() after setup_arch()
>> > has returned.
>> >
>> > As a consequence, the riscv_nousercfi test in riscv_cfilp_validate() a=
nd
>> > riscv_cfiss_validate() always sees zero, and Zicfilp and Zicfiss stay =
in
>> > the ISA bitmaps even when user CFI is disabled on the kernel command
>> > line.
>>
>> (I thought that was the intention.)
>>
>> riscv_nousercfi definintely should disable the hwprobe reporting of
>> those features (my series did that), and prevent their enablement in
>> user-mode.
>
> Thanks for the review, Radim. Yes, that's what I expect too. And it
> is also what kernel-parameters.txt says the option does ("Disable
> user CFI ABI to userspace even if cpu extension are available"), I
> mean the user-mode part.
>
>> Why disable Zicfilp and Zicfiss in the ISA bitmaps by setting nousercfi,
>> though?  Aren't the validate functions just misusing riscv_nousercfi
>> instead of defining a clear detection mechanism?
>
> Then the kernel part, as you pointed out, the real issue seems to be the
> misuse of a user-mode facing variable in the kernel facing ISA bitmaps.
> So my next question is whether a new variable is needed (I tend to say
> yes) to record what hardware and SBI firmware support.
>
> In the current code riscv_nousercfi has "firmware refused shadow stack"
> (in head.S) merged with "kernel cmdline asked for user CFI off". I think
> this is a confusing design.
>
> It also leads to a bug actually. When the FWFT SHADOW_STACK call fails on
> a secondary hart, head.S stores the bcfi value to riscv_nousercfi (by
> then, the kernel cmdline parsing is already finished) and overwrites
> whatever the command line had set:
>
> 	beqz a0, 1f
> 	la a1, riscv_nousercfi
> 	li a0, CMDLINE_DISABLE_RISCV_USERCFI_BCFI
> 	REG_S a0, (a1)		/* a plain store, not an OR */
>
> With riscv_nousercfi=3Dall or riscv_nousercfi=3Dfcfi the fcfi bit is
> lost, so landing pads stay available to user space although the
> user asked to disable them. I see this under QEMU with 4 harts and
> an OpenSBI that refuses FWFT SHADOW_STACK: the boot log says
> "landing pad status : disabled", but prctl(PR_GET_CFI) and
> prctl(PR_SET_CFI) with PR_CFI_ENABLE both succeed.
>
> Two more things about the current code.
>
> 1) head.S, on the boot hart and on secondary harts, only asks for and
> checks bcfi (SBI_FWFT_SHADOW_STACK). It does not do the same for
> fcfi (SBI_FWFT_LANDING_PAD). I can't tell if that is by design or an
> omission, so I only point it out and would like to hear opinions.

Landing pads in U can be used independently of their state in S.

(Shadow stack in U requires shadow stack in S, which is why we bothered
 to turn it on without making further use of it in S.)

> 2) The riscv_nousercfi test in riscv_cfilp_validate():
>
> 	if (!IS_ENABLED(CONFIG_RISCV_USER_CFI) ||
> 	    (riscv_nousercfi & CMDLINE_DISABLE_RISCV_USERCFI_FCFI))
> 		return -EINVAL;
>
> is dead code, based on the reason I mentioned in my v1 commit
> message: the command line is parsed after the validation has run,
> and nothing else sets the fcfi bit.

Yes.  This one was confusing me too.

It will be a fun ISA bitmap design once we fail FWFT for kernel, but
still want to keep landing pads for userspace.

>> I think the ISA bitmaps should consider whether Linux has the
>> extensions, which with standard SBI means a successfuly executed FWFT
>> set/get.
>>
>> Linux can then use the ISA bitmap to decide whether to use CFI for
>> kernel code, allow it in KVM guests, report it as available hardware
>> feature, or allow it in user mode.
>>
>> nousercfi seems like it should only restrict use of CFI in user mode.
>>
>> Thanks.
>
> In v2 I plan to add a separate flag for the result of the FWFT call in
> head.S (such as 'riscv_fwft_shstk_failed', the name is open), checked in
> riscv_cfiss_validate(), and to keep riscv_nousercfi for user mode
> only. It also fixes the secondary hart overwrite bug above.
>
> With that, the ISA bitmap validation does not read riscv_nousercfi
> any more, so KVM does not depend on riscv_nousercfi in any way.
>
> Radim, Anup, Paul, Deepak, what do you think?

Sounds good to me.

Thanks.
