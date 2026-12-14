Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284107;
	b=BbvSq+Fio/g4FpPqIfwYjqP/49RMU7tAh9U5XB/w49g9g5D+OdvvDcY/uSAQTd6upvVl
	 Zik3m5nGvFlFAxIdoteI7kteKI0Huf9BEO0CttVXofvq4zPQE8R93iCjCn4t4LD+r9T+R
	 5MtFOMl4tTYb+PUElnix3tEDSbWvS86uvRUqGYcpzt7MPAqv4+e19+Ydy7Ezgy7qbK02B
	 ekpLVCIH31WBSsuMURPGafYScxEZYK6mZIj2O4X9m08WyaP2ZjOUsA9/cA5W1Cqx6KqkG
	 5M9InXQ0KsYbW+Eh+nev4uau+9rLtWB1e1FEO/QhJ9vOAfX9JfUIbmVI7n8kp3IsTxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
	b=iAXsUPor0FM+IAwGo2SUf+BE5ABP9+xdhn9VD/o5YYsfoHGsMSnaLpOcoseTAzieAApE
	 bbpRq0oLR3EFlCk9qFUbNazo8HP4Yg0/U8HDSGMBPpWOueCvODyB3oLCRfI640idzruUN
	 7tl2sBp1lqfMWuxqHuBWtR5hDfJOPVaMxbG1HajyEorBBWglinvN3L/7vO1MyMfPuOl+/
	 zsH8bk5i4PdKo+7PN7Jp13mzHtUZ8XJIRj+/Yv6YxP1crOBcR5mR/2xaXcCe9gPDgJ7dn
	 jqtsiq2UBMM2dLuXQJZJ5zo7pg/lhTv/QCU2Z9ft1UXFZ+nRlWCJQExee1UqPvFpXpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkTc7C6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66236606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66236606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkTc7C6g
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so2817065e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:35:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284105; cv=none;
        d=google.com; s=arc-20260327;
        b=oerEtDZ3vraKX3O7oqS4IJiVqLwTu/Kh0bPwwOJFsYYRnAf25VpggJ3ax1uudlmsIK
         7fq/e9nu7FpZJIp/PolWtUDgDm6/xclYQUYMe8X98y3KVz0I4MwQGvoNcsRW9HN/kF0W
         s6TgMResOZFhHCC/0Q26JbWjrG4b2C5wfwHjyKJkDK54ZLEr9h316nbKZ3Rmct+quDk+
         peyRppbHnFZhKQ+Qpg/eD+M7m7kaCbPOuBzhoOWGYZGNXSb5y9jx4GqAUvCGcn346nTq
         EsF2PR0dfhrpW88KaxvLbvstswyk51hMwAHFjT5ghTeIBnlj64hMc8GjAItSaNTWShyz
         DaJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        fh=JF74FnDsT8vd1io2+oa2wTCosO+GEtquUIap+6Yj3J4=;
        b=pDKbr2C25cbN9dKYti9o5B3kqdk4G1/HFKltpRz7JWmHnXp89Ww5hNAbNHJLhvzm9r
         VVPojDqwpq4CI4h6faz/u/dWq+IjwbPjZrrAvd7d0mcVe6ts62I39VM3BeIS410qO8Pk
         FiVtgV87e1C+8bOQsW7JH0Ej9HPBrGnhO0iOlGNzWNs9zXuVUAR1KDS7lSsnpspE2Cv6
         8DOp1MCSoNeT1U4LBSZxNQtccwOtkS0BcggLmKW1WSNxSvmdseSyW3RDDn/PpbQieV/a
         hm4m4NavkSMMph1oDqiRhSERmRijbEP6wjq0Sw5tFy88wzU4Teu4v9KJXFOeN0IKbc2m
         ZpRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284105; x=1797888905; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        b=IkTc7C6gMWor/Mac224bqRBRArHAhwRyESIacanR0dYXG8GyVf1zqJT0yOBiydQIO+
         w3EMx+hpfnPw047sqpzOnHjAYrYUbv3arkavhgFH9dPQiadhalpbXbYsARPvmBIxO6Ki
         Hw3j3Mtn9zcuLqc9VgvcuX+gV4NFBKRBWZv4cEmaa4CUxbhDr7g9/a9oBkIphc176/2D
         gHCPwC/LXvrQrhukMQauOG0B7fAAsip9E6wjhaU8gW9AgjfiaSksN1x1l3oL9/zfhMSe
         OYXPfrr4kCzGU7ZknKF/QIg3BLlnJfhHwICdSM7+hrJ+Pcgh1xd3j5dkWs3RPng0BVHw
         +NpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284105; x=1797888905;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OKM56Kk3pXX+QDeh/YRmn1LxoNh86pVro0rzPztgpcE=;
        b=kbjD4devoc01Bkv1X0bg0ieEgPLxLGnZO1ZDrDBg0dGtmFY9ir7jrTzJ1dddpDgu/L
         K4omcFMjJLDbLfOIPqFInXM4X1en07F0X85hzrHX1HzaYNlCKm+il6ZZRe24rdUxktkZ
         04n7wbApfsLZwD4X7UoZP2c4zxCbecurwy2klpW7o95Hd6pkYrlEbmnM6LFZwTDCe4NS
         Ylb10A9meOkTUgH1G+gx58j7P1xvBlc+kjv3Rd9Qk8/Wf3XWoKXzrcgr4oMsIJ22qn/v
         RGgXKpU7IU8DHKfbFn/VF+8eqz2Rqq4o9uYdnSBCy6eU4Bq1Zgbl6WjfKL3NSJV32yu/
         nBfA==
X-Forwarded-Encrypted: i=1; AL+hErFQnBrL57z95oqyDGl/ArRvr91cCN4WtoIHTzmxZXTR/JX5EVTEf62x/ZSPTihLqsw1AgUPOnWGEKrC7Rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXb4EERrQKKAVqSH1gnYJ3UwJXq26AFSc+uqqNNJtTrObB3ADm
	AVUPeSncmZPqiQdVCfKK0kxBs8QcLO/TrOIP7+ZJuB2tMQ/i71aWXn2RnECCHDhDJagc8wnLyfh
	EbE4N5CYshxuZTUDehI56sD50HHI7rL5SbxMajIs=
X-Gm-Gg: AZFdTZeSt0ns5+Lpq3Uzoo0J9oiCk6ZuXVK9mp/fNmxeszXVnDjBybYS3p+05X8sKrE
	2RBE/gYzSaShf7YHf4eUk5hp6POQnPq9n466a2Fzr7P/9OCpbfr8w5Bt9Hzxpc3TaSfUrb72kCu
	pZUmPVAf8tJkmXuNGKltE5/YlAqtBfm6aW4whPfs9VMY2OQOcOAnJBPPH/lg5kJVcesNCdLtzyA
	l237NFw/Xwi9TUpVaXIjCGRDAbqf6AU0TvYKZZXhmvgi8QjPg+TyvSZ5ITgJt0vDxJ1+dTHq38D
	PzhUFEwZDCRe00CO1K/dVwWt6HvAbWATspZd918s5TzgfjpCDDBEtxlJOt/xhI9JZ4t2p6SGMnM
	w9cDkF/HU+B4SXN8phCYdFkzo//tOdnzNZjF8anNnBu5vC/Jd/L6X4osdT37joKqILlX/18KW6d
	FGI97KsuwLIthutNsdCRBmxHCIdepfzp4N1jcREQ==
X-Received: by 2002:a05:6512:10c2:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c518360518mr1870446e87.7.1797284105305; Mon, 14 Dec 2026
 13:35:05 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 13:35:04 -0800
In-Reply-To: <179681961046.3148.11333336067239410138@kernel.org>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-1-07c845ffa369@gmail.com> <179681961046.3148.11333336067239410138@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 13:35:04 -0800
X-Gm-Features: Aa3M54rxtLF_O_Q1QmXr_YGBfpSIWL5PwiKDtVzAcEC3y7QT_LIlreFIKGFecoQ
Message-ID: <CAPcTEm-kaHo+5pd3Qjacjoe7AfNJqHh7pHhj1rJ-Q61RJF4vVg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/3] net: ipa: set DDR max_reads_beats to 120 for
 IPA v4.1
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, elder@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:33:30PM +0000, netdev-bot+sashiko@kernel.org wrote:
> In ipa_hardware_config_qsb() in drivers/net/ipa/ipa_main.c, the QMB 0
> fields are encoded into val first. The qsb_count > 1 branch then
> overwrites val with a plain assignment:
> ...
> To fix what the commit message describes, does that assignment in
> ipa_main.c also need to change to |=?

Good catch. In ipa_hardware_config_qsb(), commit 62b9c009a862 ("net: ipa:
define some more IPA register fields") replaced '|=' with '=' when
encoding GEN_QMB_1_MAX_READS, overwriting both GEN_QMB_0_MAX_READS and
GEN_QMB_0_MAX_READS_BEATS to 0 whenever data->qsb_count > 1.

I will send a v2 that fixes ipa_hardware_config_qsb() first and splits
the intentional IPA_RSRC_GROUP_SRC_UNUSED_2 HPS_DMARS change out of
patch 2/3 into its own commit.

pw-bot: cr
