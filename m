Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472463;
	b=SHEGB37q5Y6/HzOQae/uWOa52pq9ElaO+dZHaqPUZxhDh24YGQEQLs1fGF/fHkgHmB4Q
	 t7Wtufs3wXEcmC6fGxC61tffVPGFdfvtBtNviyxhwUODwL96zCmNtndVtMiE5G7LXFK52
	 iA7MXjEK5V2b9CTWIKjiViCKEy2axw8IpgTr4T+VjVX/zh9lrKfKb70wpLRX2rJGoV9hL
	 BkNNm7/VRGuLn0Vnjqulj7F5f3CFy5IYWpcONhjQYYtdTGVOItOhWVQl64tpSfW9O5+/u
	 o1UOHZT0Fi3b7xTqTmp0B/IQT0bxEYghNK20B/aoGdEQAzElPrkB/bm5ZU0/kG75uzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=;
	b=lWhy6sAf0rJ9rloYdQklDMIjxNEMbstURvrhDTko6+sOae7QPmhvfbuSAzT7EKs+vA8F
	 JEtwz7Y2gIE1v7YY6savA5mUbcVddQwwaVOy7mzRWwBVHeoyZCKFCbS99Q1E8uZDuJ3jG
	 g86TgZgPxFUtsIXbnwkjqJTyoMRtTRpQe+f8uBDFJmuk++F+towoLf6d2ydTSdhfdXLdF
	 cZvDR+t6d7CeWOMC2eXAJxBHedfEsDSSF8q6mnoi0hZIkNvxTKdu3domJEXMJTwqaWdEP
	 2Zqak6B24CgseG053hscWCy3fjvq6ul8SXIcIry2Z0qhwNDYT1wWtnIOLGz6eMfty5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bBAXyQDG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl2l9hsc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D10606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D10606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bBAXyQDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gl2l9hsc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5968Zf1028886
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 12:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=; b=bBAXyQDGt/L532zt
	yoiKusAJrycJUDMEDvWBclHDXXmXC7WqZ3NloQTxf3LRh3OvrTdBu+DE73RfozXu
	sDMU7g1iszJoz5Oocd1qFfwi1W0XOhHkJ6ggE6OoWZo1gVmHrDaNCi2FfqxmxL8c
	KkPt+T/JQX9FmsfcE5LP38KGHJubr8m3bmUa9a09/3MVuCqkgq28h6TRLFkcxtCI
	ip0Sz0miKrsQ3dhInVnokjIeH3H1cp9SY8JriA0qoKT04Ti0F945iXVopVUSEpTJ
	cVqkelf92/h/iJ+aMSxFXv85BdjJzH2tWo8tk75UwEQQhrzaBJBRXx2pWKt36XX+
	ry9nwA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtgujx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 12:07:34 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b51464f007so22812367b3.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796472454; x=1797077254; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=;
        b=gl2l9hsc+ZqiPs5FaQfaZsT0B38/kFLrZf4pr8pK11TCwfaaF/8yG/nRX4nurchpiM
         K8liC32OGG4B6OrnhnRrJZCP5hd3XltPVh4gZ1nTInB/GbmlgGJ/q+wkkWvFNxRG72iZ
         Ame6Nq2LWA2REcdDtu8f4IBdysrbGOVxJqyd/4btoE0uEYhemLfa3LGVIrkFwq6qI/gh
         f6u0J13UR1rB1kERcCqnXYWUtcUlxcp7c6bE/yI+5vq6RnpvC05446MCYPc6vByoyD1Q
         xu8cujshqP6aRZLD2lo+O202BoWIOA82cQKWcRnMHxz8KHA9iEIWqBwlq9T/eBCzF5w9
         lCPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472454; x=1797077254;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=;
        b=fI/A+xrGqNp+IAIVpWC7SPPfP4Gpe0xzY2jAj3gsZpdZMQB/FNEEAP3mgkL8ReKHLx
         ccfpxWSuXyZeU8aOoXAz4LbYySWOUjs8ux+SyOl+gf9y0UC+nFN+RxQhM1/RcQemd7Af
         ASTtx3qWBBzo1St8d81EK1W278g+BRR2+4R8F6MxOx5ZDYmkcV1ADuoxm0OQNlXaeBYz
         sFJ0RH6ILxe1u+CEthLtboo5dWVirvBPo1+TITvTooCGUzDw384OCIZ/lkvP1UhCesAY
         NcMyWo5he2n8mVLPNLQEins3GRl1YxE2/PTeZBiJC3Be6xhty8GZlz8uvysSSflDIB/N
         6zOg==
X-Forwarded-Encrypted: i=1; AL+hErGol4EycFAp/ZoiRHYY3IRAPC6WcnMql4H2vygjZyI8NJt1YepjVaXv6sO6IcFgNoKYXRQjIjCJOeGlGLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNKzaRF63f1SAak23Czcj/5sXYxP+Uuc4yYCQLSTtNEcMbWR9Z
	kYg2XqirW6Hi/Nzk9vFGCJxRCkGgRaqo/wABQMaYFudTbpgBdZT12eGRmpkDvAvmv4kMkAEtyfL
	WwDonAAgKP9D7r4Jc84BoFyj6REk2+5Ifczpl+bav1waCyefYMU08Z2GztBhBng+pXG0=
X-Gm-Gg: AZFdTZeIrjP1o97zhlTuT5ylCNVO8+3Kt0orhUwVhCTBKUhYHKzV4kmtSIulNCNJejI
	g0nRBxbMGUgoh7AsXLX2/mFbPUI8eFzK7Hu+vkxHb6rM6OppPs6gePClUVlRHs7hhb0Wk/3OUYX
	p19LUl8UPOg1WBS2IFslONzcXPf/qKVNxApc2Q4efqFeyMTMrc+7NNiSe5hHIlni/FTRl780iSe
	6w98T5PA1wOdwdfM3kjbiGf4UToJZ2FBujucRydILDjKFDzsclu5itvILGu0JWishqSVdq5IItP
	JPdFCIBHGeALFJrFfvYsAHLOkX0FcZHQwURag4Rn11nhuxLS9+vxujWPrO4Yf0YcQVA73gqDk8f
	Rz/OM5+B9N0g013+I+SLQwfNx3L78n9gTyAtT2yHBiexLKDYi5SYbcvEtk9E4M6oqVCCKpGEagd
	g1crVGi+8x4Q==
X-Received: by 2002:a05:690e:128c:b0:67d:b117:d20b with SMTP id 956f58d0204a3-67f6a4088c3mr2063881d50.16.1796472453906;
        Sat, 05 Dec 2026 04:07:33 -0800 (PST)
X-Received: by 2002:a05:690e:128c:b0:67d:b117:d20b with SMTP id 956f58d0204a3-67f6a4088c3mr2063859d50.16.1796472453345;
        Sat, 05 Dec 2026 04:07:33 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm2165593d50.14.2026.12.05.04.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:07:32 -0800 (PST)
Date: Sat, 05 Dec 2026 07:07:24 -0500
Message-ID: <b7d84209803965f9c300ac14f501da48.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
        Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>,
        Deepak Gupta <debug@rivosinc.com>,
        Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        Conor Dooley <conor@kernel.org>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>, kvm-riscv@lists.infradead.org,
        kernel@oss.qualcomm.com
Subject:
 Re: [PATCH] riscv: cfi: parse riscv_nousercfi before riscv_fill_hwcap()
In-Reply-To: <DMYLY5JOE18Z.2CQQGB4INJ4RH@oss.qualcomm.com>
References:
 <20261108-nousercfi-early-param-v1-1-ea22d3a60683@oss.qualcomm.com>
 <DMYLY5JOE18Z.2CQQGB4INJ4RH@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfX/5/j4/cShij/
 b49oZnX+5zJoh3qNMfbdcKtUKt6CRd84US1/hazlYX4uWG53mLR/d3mRFKbUnrKCRHY/N8CQsRF
 6wwGsHLLmcqQW8EyPMmpuw5OlG2Ln++r+UVeOKRj5oQd+DQTMApgO7RQndd4sK26YFZ6X2VSaJp
 d+MGpNFimoKzFvtbGVnexgYQZL1RrT3F+8M4+RPg9/aTENvMWiUtu2t3tq8L5uAp2F7DB/rAOIE
 INxo6iGVTqwztdcRWRmIzQpZEDIiKQIERh8LfxfY7D8FGT8oYVmdskm5Cj+c4H/5XdNhSKbmhPW
 id355/xp02KdUiZRAk4STFJ2U39lVXc88cYH72uPeyYec6Hs9bz/IcddCKe/gIsTz6G3l2gHETf
 gvBbwjzbNIqSz3H4WyruHmJhM6yLqPS7/XeFMqgc3yCzoVdJXC4ZJaRXRYl8UlYo7Oy+6AA/81b
 ZqGWadj20ml53f90pWA==
X-Proofpoint-GUID: S6ikg-aTve37_SK5Td-qG7Y3zIDGBDEs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfX7vHlrZSeTwAg
 qdHSXAvwtsX5Ui1hItgJLNtogpq9wAqE3dfXSyJiDeXHaorjEJbex1TkV9wTKQmEjEz/nnQDAQo
 a+QkFbhQEorsZmkl5vKavI1whi5pN8o=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b13fe86 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=LDcyo4_c80dZv4EJVywA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: S6ikg-aTve37_SK5Td-qG7Y3zIDGBDEs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050048

On Wed, 18 Nov 2026 21:09:53 +0100, Radim Krcmar wrote:
> 2026-11-08T04:42:01-05:00, Guodong Xu <guodong.xu@oss.qualcomm.com>:
> > ISA bitmaps don't honour riscv_nousercfi because the ISA bitmaps are
> > composed during setup_arch(), while riscv_nousercfi is a __setup()
> > parameter, and those are parsed from start_kernel() after setup_arch()
> > has returned.
> >
> > As a consequence, the riscv_nousercfi test in riscv_cfilp_validate() and
> > riscv_cfiss_validate() always sees zero, and Zicfilp and Zicfiss stay in
> > the ISA bitmaps even when user CFI is disabled on the kernel command
> > line.
>
> (I thought that was the intention.)
>
> riscv_nousercfi definintely should disable the hwprobe reporting of
> those features (my series did that), and prevent their enablement in
> user-mode.

Thanks for the review, Radim. Yes, that's what I expect too. And it
is also what kernel-parameters.txt says the option does ("Disable
user CFI ABI to userspace even if cpu extension are available"), I
mean the user-mode part.

> Why disable Zicfilp and Zicfiss in the ISA bitmaps by setting nousercfi,
> though?  Aren't the validate functions just misusing riscv_nousercfi
> instead of defining a clear detection mechanism?

Then the kernel part, as you pointed out, the real issue seems to be the
misuse of a user-mode facing variable in the kernel facing ISA bitmaps.
So my next question is whether a new variable is needed (I tend to say
yes) to record what hardware and SBI firmware support.

In the current code riscv_nousercfi has "firmware refused shadow stack"
(in head.S) merged with "kernel cmdline asked for user CFI off". I think
this is a confusing design.

It also leads to a bug actually. When the FWFT SHADOW_STACK call fails on
a secondary hart, head.S stores the bcfi value to riscv_nousercfi (by
then, the kernel cmdline parsing is already finished) and overwrites
whatever the command line had set:

	beqz a0, 1f
	la a1, riscv_nousercfi
	li a0, CMDLINE_DISABLE_RISCV_USERCFI_BCFI
	REG_S a0, (a1)		/* a plain store, not an OR */

With riscv_nousercfi=all or riscv_nousercfi=fcfi the fcfi bit is
lost, so landing pads stay available to user space although the
user asked to disable them. I see this under QEMU with 4 harts and
an OpenSBI that refuses FWFT SHADOW_STACK: the boot log says
"landing pad status : disabled", but prctl(PR_GET_CFI) and
prctl(PR_SET_CFI) with PR_CFI_ENABLE both succeed.

Two more things about the current code.

1) head.S, on the boot hart and on secondary harts, only asks for and
checks bcfi (SBI_FWFT_SHADOW_STACK). It does not do the same for
fcfi (SBI_FWFT_LANDING_PAD). I can't tell if that is by design or an
omission, so I only point it out and would like to hear opinions.

2) The riscv_nousercfi test in riscv_cfilp_validate():

	if (!IS_ENABLED(CONFIG_RISCV_USER_CFI) ||
	    (riscv_nousercfi & CMDLINE_DISABLE_RISCV_USERCFI_FCFI))
		return -EINVAL;

is dead code, based on the reason I mentioned in my v1 commit
message: the command line is parsed after the validation has run,
and nothing else sets the fcfi bit.

> I think the ISA bitmaps should consider whether Linux has the
> extensions, which with standard SBI means a successfuly executed FWFT
> set/get.
>
> Linux can then use the ISA bitmap to decide whether to use CFI for
> kernel code, allow it in KVM guests, report it as available hardware
> feature, or allow it in user mode.
>
> nousercfi seems like it should only restrict use of CFI in user mode.
>
> Thanks.

In v2 I plan to add a separate flag for the result of the FWFT call in
head.S (such as 'riscv_fwft_shstk_failed', the name is open), checked in
riscv_cfiss_validate(), and to keep riscv_nousercfi for user mode
only. It also fixes the secondary hart overwrite bug above.

With that, the ISA bitmap validation does not read riscv_nousercfi
any more, so KVM does not depend on riscv_nousercfi in any way.

Radim, Anup, Paul, Deepak, what do you think?

NOTE: today all the code discussed above is wrapped by
CONFIG_RISCV_USER_CFI. With that set to n, the ISA bitmap never has
Zicfilp or Zicfiss, so KVM guests cannot use them either.

Guodong
