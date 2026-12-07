Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680938;
	b=GbllLbI0RysyCA+NsMI8H6Kbuu4Y3EVBICaCx3EDOEvoSB1ej9p3q7/F1ds2l/5o/oUC
	 XiriKawFF/ZJ9WR/qPA4VwtKoNuD27xya50jmLrgS0OiIym72GE4iFxoLmB69jBDaH6dp
	 Lo+MkglqZoX0agVyD/DQy4kTWYz4U2CJyY2oYfCFhI3sxO9B1EY4DuqyEkl2Z/FdsCsYm
	 tbMXlgVzeG10JCV6QAwhsjpnVHxET8T1+B2koRys2JW8M2lAU/g06e4RYucjQ4q6xlmDI
	 EAOxejZPL1F8pMGEPvxN0jlclnv3+X4HNEg9A0rh8wphRagkiz4PFs6JbQoyTSros0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
	b=zqGdfAafTCxvEz7T/Fy6BO23TPojCO7Oghq7DJ9L+oMENpSqJJkfP/2WMoZLwBUamnrq
	 Pe8x1s5oKbYxLvII7pbAy+j7bx39s2Oj42GVP6ci5dt163QPfyd9jQ/8JkVZ0AXzSzEPS
	 Q6uXirQjmqwtlB+5QWT9MW5EGlVwnwp1LFcjV8UdKNkFvgxxLNB97exl3kS8NnUATbu1G
	 ko7aK6AsLZQsR3oWjlV3Q+xenfQtwv9jFk2GiF1CIGkFGK9bOo7wzYTO6etb5rtameo5V
	 xikGIrLTtUQZkJm5kXzFF0K2HBqH0+rcx5EVqfJ7Wx0khMkiYWzbrqFEJCOF4RjsxIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9979B606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9979B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVjNj2374514
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 14:02:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ZT4EQiIdGiM
	Wn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=; b=EMd+lKvRZVm17UFfQvxRg1/W9kn
	/joItHbLq7r1YN9SoIRN0GMjs5arbetIHPf1TC1TYkG/IcjY/VJJp5ggLzArSLpq
	sYOIXQ1wlipB9zU3udd6sOieFVQDl1nMcNOaleaLM9/4ylmd6SBg2ogum85M2maC
	Wz/CmhuTkyvuQwWE/527UyJCWlPmlUMfEzsghOt87eAnMj+2BWjoe3FcayAKxyzn
	ilVkW6yQi+aHhMlzBrQfiAwF/1Q3eynt49VxzcWKNY+SkW47tbfkOWiqxLDE+Z5d
	UNfDmiAVrW7hR7lYDdZmmZCw9jFCWf7ij/As00oUUgLU3GsHEK3ByDD3+uA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jcjskv50g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so3260507a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680936; cv=none;
        d=google.com; s=arc-20260327;
        b=EhFbJSE5lRU2uW76b0OJXp3nnQCi2+P/io4JUaxaXvz2k8KiESFZc7Nd4eUju8eBF1
         kzheLUQgbzUj9PMmpf8EXIp0dzgjPbEXkO0072ivgpwTEP7a7slJKAJVd2Au3u2T0YyV
         VDOiRvXJuVe9rDB62+mOE0ZbGwfrwIMXTafJMnabLCtojVF6GcHq43WoMKy4xtAhCHhk
         snA9EunjPbJ8a6LtDOR8z6WE0DTikj12FpH+dZW3wKJGmqNFZTR8Bv8tP+T9d3486ojR
         aRyDZFGFB9rtaWQi4ETBxVskd+34oSoJe1yArrmBC8r1w8GjlA1m04VFpiCTY7jEbuj3
         fuwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        fh=HL4Kvj9q+NulNO0rBwlp0XS7EZoHr5gDgzeIPERqA9E=;
        b=PZLaLdWajAtoRKPs3vfELUzx274Xkj6qqNRHgc9nTemXHcklTcVBhV49B50vYjDa9w
         DbhrCr4ojnUnLl9topyuGV38i5MfVXP/QscAp81IKnTiCS/xyeeKh8v/tbY4SvjUToZ0
         T+OBgEFCj3QfBsy077TCMxEfa/n2ZmZe95OXV64/JXVU9Hmhbgos4cW2d+BmiuOOShsT
         nsndjdYzH8zNtqmUX84sI/nxkwlVJUje7u1SOF/l30nOt6psxZPy7NQbp6fPZKRLBrCe
         1G7cqFlyHfsVV/fSjDH5jUiKu2TH0nsB27snOwbO47UULAULhqtFLoCZXdoU1c2E2lwZ
         UxBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680936; x=1797285736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        b=byvGq/i0dINP56eHwTKtze4pnk10NpwIVfkg0RfTWwquB7c3YYNHrQFA2p4CIxPbdK
         dK0wjdoaJMs9sL5hE+XQbDHrbOQb71o7a0jTCnJTA2ryyqbToQ5jC4GIQsKLYx8GZa3i
         Wul71VTAxeNSfiIRiXZNzz/dD2YuiV0AhHWgVxkvTYcYPfUairq5Mwcrk8tOcVBRKXnd
         2sbWHksGxqzSrIro2dZcEFk82OsOhXKZ0UwIuU77TnkWlG8walJ1A69k0D7Y+SOdAjj2
         O+SBoh4Ne/Me8SAeBpKZ4o02OtpNBb776o07O3w5d/z5l7ljrAkKPVEHmmrpRC/yBQLc
         ywRw==
X-Forwarded-Encrypted: i=1; AL+hErEV+vtdlVjsB1DqZ7U4rHbM0ttFTTqcKvBoSSdZ64Onu1d6/CMCwwC+4CAdahjtDgd04MqG3IECRZapdA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUnhxzyR7brPz5nero+YRTOy2TUl4tSL+vaKNxw84UGUZf+OAJ
	9BpuIxtAXcraipaV8GjRDH8cxackOQzN3MlSpqlyYA7wzRsK2W/l7k/+Sm14lISTodrWjwaoWf8
	Ecg/U8Q6qP2PBMSUSIxHGMOYSrNG9vn/m/arqliIVycIpCvcrdtvuaOy6W4O4i7vAek1TuSQ15e
	clzWt0YuBvreyfXJg/L/t5m45QbSTU8gJMXMRqhLg=
X-Gm-Gg: AZFdTZfi8Iq/rtEb14alfzaY0WRlL+AFtcS5Vt6c5qUzHJ8CI6JKD43gNe71lZwfYVw
	XHqd4sxMTdZ4IL5UVuRcc7qNxh5NTJ9gr5yLmln2JR1ntPRjrLOAxf4jJYNeydqK18bPVZqCjo4
	5b8rcV2gNyU2gGrBg0f4rAilTQmkq+WPd3epi9Q5kLnJ2mT/BYyQ6/ePCNBX2QOF3em4g0/pvI2
	vNpOyrNcAID1mBbEM9gXYXXmoxGxNN++2/Ig37mzKbGotbybBI=
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr9733547a91.59.1796680935949;
        Mon, 07 Dec 2026 14:02:15 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3b5e064b515mr9733503a91.59.1796680935375; Mon, 07 Dec 2026
 14:02:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-13-toddfreed@meta.com> <179591023298.3135.1979599296882627953@kernel.org>
In-Reply-To: <179591023298.3135.1979599296882627953@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:02:04 -0800
X-Gm-Features: Aa3M54pL0_x4mokwdpjgRX-mpXKU9sNEVf5PEFml3x6kkPaoBFRQN4zp9z2x6xs
Message-ID: <CADh2yMzPvRT6BTAs1PbRwMExXujPZU1jLVf=C9UGeuL55JEBkA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 12/12] Documentation: networking: psp:
 document socket-less associations
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=HqPjiETS c=1 sm=1 tr=0 ts=6b172ce8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=cNNLaiVbheLQIbeXvW4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX30w9/LxaWYnN
 bEo716ekuCzrrZWMSzYJw3TamIKOJIiEOeF5VAfxscc+GMtmXgcdaTHkAObNx/+M9fwH8biSqID
 X1G8vMIbJrq3HIBRa09Ki+y5G9UD/a0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX0hcqqBHyGxeo
 3bLsB4aHpozRWggOnL0uLGxlFrubgAgGBZiwY2jNiTivsbb/3xsUXRuLY3aubDeClCFzi+3eymK
 /8xU18oDXGt8E1vbcy+6OZt3Aq/epvfiMWTJeyX5WQTRr8a1OZzEBsLons++s6FcLaSxlxKPVTR
 ZUKUB8C4npIDIysMnaAur8jjJei/iLfQd9vBkN3mSpk7fbxXx9SejV/zBRSfVTzvra/t9Pivc8M
 CO6qxYuAGw576+BIqQJ5SjGgICADWFH064IPi+fiKrqGM7wL5Nl81J+FqtUfn5FfQANTzBGRzOD
 MYeOzdXiEtUVI1BGq1fo/qEnDBkUm0b8D/KFOrlitjN+5qi1KzHAP2jeruxtIs2ut8fOJy3bnkT
 hN9wpiUm423r3e/VKlcDBTCVQguYKKtdM8EGrmK17QnjwwecyIRD4nR+QBcyb2zrEobDtHniXsp
 dfNkK95XIVfI1Nk+EJw==
X-Proofpoint-GUID: UmuB2PXA0LV28cp1zBO9XpbdU_Or2nc6
X-Proofpoint-ORIG-GUID: UmuB2PXA0LV28cp1zBO9XpbdU_Or2nc6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
>
> This text says a stale decap rule can match another owner's traffic, and it
> leaves the cleanup to userspace. Is that isolation model safe when the SPI
> space is shared with rx-assoc, which does not need privilege?
> ...
> So the following can happen before the rule owner has handled
> key-rotate-ntf:
>
>   admin:            rx-spi-alloc -> SPI X, installs psp decap rule for X
>   any CAP_NET_ADMIN holder over the device:
>                     key-rotate, key-rotate
>   other process (possibly other netns, no privilege):
>                     rx-assoc -> SPI X
>   its peer:         sends PSP traffic to SPI X
>   stale rule:       strips SKB_EXT_PSP and skb->decrypted
>
> Once the victim socket has a Tx key, would __psp_sk_rx_policy_check() drop
> those stripped packets with SKB_DROP_REASON_PSP_INPUT and blackhole the
> connection?
>
> If the stale rule also redirects or forwards, could the victim's decrypted
> plaintext end up somewhere else?

Yes, if userspace leaves the decap rule in place across two rotations.
Note that key-rotate is an admin command, so this scenario is triggered
by actions of the privileged user, not the unprivileged rx-assoc that follows.

> Could the kernel tie a decap match to a key generation, or keep
> socket-less SPIs from colliding with rx-assoc SPIs? Either would avoid
> depending on userspace reacting to key-rotate-ntf in time.

v1 had rx-spi-alloc create Rx association objects, so that the kernel
could act on key rotations. Previous discussions of this approach,

With Daniel,
https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

With Bjorn,
https://lore.kernel.org/netdev/87qzg0olzj.fsf@all.your.base.are.belong.to.us

v4's psp.rst spells out the key rotation and SPI allocation more clearly,
including the expectations of userspace for timely removal of decap rules.

-Todd
