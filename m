Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347838;
	b=hPBNGwb70GZ4Fd9OXVNYKfgcWsF5YHEQGT0mIafYIdn9TXEv1oi4V86RCibOFcxCKyC6
	 fH14XLNycwnu0cJ8aI6VpmByEOS7inXe1yYKwmbXruUg+wzlj3vsCNWrgOh6AuW3qSd1n
	 hLUbwRO3n9IzXvAxzcaqE0CxhRwlJ94mHIEfXiWksgEVf1SDhm9R9I62lYG2eIuOiXNsl
	 4GiyFarEnB2DmwK+zxnWin7Fv+i6fQ5xxmlJ3XOSpAbYpgJjP5r5hpv/SrPlOngkiXw5l
	 PNo4Zo+r5uFvjw8OpKzipZeTvIeBW7iEr8e33klMHm6thjp3RNvQz5XFz1ZhFDTOq5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ph/mDAj8ifS/7LHdQzd0xBeXG1Yc6PSXz//+YfAH61o=;
	b=nZovsHOUzij52OoBw2Jl6ag6UhRCv4zkCmqcYtECiQMjC1IZlTdNH5tZ2i46RUcybXdE
	 I5qCNzU2HnxKbY2Z/xgNiIe0pXU7TLfAjeAypajlVpmns5yqRD5rtS1jz1rIiXtJFa3BN
	 BSxd8nM6D8nun01LdU5aZfsaD043Of8u1V8he1mEGa3RmcMdDyPzOeW+kfz7wVGP/9oz5
	 NMRdwidRKpKqUieGW7d0Pja5qkZnjhyEihipgIV4d4N7Jqc+GfK1prW/oX8IJCyjXFBuK
	 5sInlFLUUS9KzWP0+A3xNQGnZs1WJHeLOluGo0m6lUNtadXTtKHdbwbGuAhXzJgnbxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prryPdKN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Qr/ysw97";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F799606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F799606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prryPdKN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qr/ysw97
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1A0u1238324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ph/mDAj8ifS/7LHdQzd0xBeXG1Yc6PSXz//+YfAH61o=; b=prryPdKNgT8Ne33k
	PYn+MvFXqBGR5fJDOW2mqmguqQpHuLEBMd20wlT6smoM9pwldCMnqR64i4srgicm
	VuFg2v2hKydjCeG5nHaMbJvDE9cAJnEhU+DhGjOyMHQecLUgcLuMb/S3yNIyXgz7
	A1XrAvOrSTh2mB4Iyvc0uWDF73pNk73cyfL/TjoSORT1KxbvoF+9KnVDMH1t+1T2
	LPrYWoaIBLHZ3CnxJEMu9lf5aYGVkvSY0BxrCRvqC87kI0nd9GilzBnN46Ok2ns9
	9xkKDCZ81ksxmA79EYi0a5rdK05SfhjyKJhDVd6eX8HSV9xjFnQpUPOvzePjApwr
	zcFpbw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjka7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:16 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so806979b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347835; cv=none;
        d=google.com; s=arc-20260327;
        b=QmMAvfUb0XRZ3FHaERJ+aZnX1sfOeCiRfItMbfmkAunAwOOEBKIDUXsesiXwokfOes
         muOV3QDybSEHekT82dk1cpAWqBSQjYOTGzRvRjOMrq0Rh345EiUcxu/LSMdRBnSlGMwF
         X2k+7l5Ju3HNAVdpHqXPa+AWb0mDbRVvx8TSIoe+oVFJ2HxIidB7KnDnW0dJvci4d8Ei
         fiUwXnM4gpUROU40gAfv85pYwk2gfP+XkBNy6YA9UljLzredxfjATq2iPTguoTsFZocL
         hDZhG2i3TScdrTO3WqQGMUl2Zw/YCXh8t6ecGbKMZq/XE2N1SBocpOgYUsC4YboQZ1fM
         aq2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ph/mDAj8ifS/7LHdQzd0xBeXG1Yc6PSXz//+YfAH61o=;
        fh=Z/mLGPgsLrYclWqlgKVkhDVVPpqX0b8KI7LGmS63QKo=;
        b=fgR9ja6fGKPgIkxRldiL8KjiE3AqEvNyGLbknUPlDywYE3H9z6HAyVv6qIIs2zfKvM
         ZpHHNmq0+yFBJD2thOI18HQUvcCJiPVoDouOkU378ZqHCwvdv3FtJid3LgxHi9KGYfew
         NpKBLasQwmFd/35w8msnC1oAm7JfNrGmHP29EyhurSzBzUJeQPni3DHN+0gsNodt/1Xb
         s1FHWEYHpzcZqLIoCWbG1+MOr845cnYDyXvmJPeOZ/A3xas43nx6fsx/D+vSYEEIppWB
         hGN54xWEufzrHgk8zLWeu1RVX7GJhyLWlLDuaV9tjxVUTCGtqy48oBBaj+B93OH0nRgI
         Fz7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347835; x=1797952635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ph/mDAj8ifS/7LHdQzd0xBeXG1Yc6PSXz//+YfAH61o=;
        b=Qr/ysw97380jDbnza1X4R2zYEVGBLAgkyvzkF+xZ+NnoUUY1Cpjv2ONXpTXdbU337e
         k5I9RHtDm/aM/lWsH4UqcBWdAqjBOt9xWWbZWdgn3ez9nr75Ya7mLjG2SUGJCdOXAmEa
         uI0qyt2Gh244zwvQt+ENMpNvDyk0CWf1SVnAam2lufyAswOHesXHUNAxOYREqYb3Kx/B
         fnjs5vI1VsDss1ZVtRHslrt56hIz4BPyKhDuIortc9xJ+oEUczVhtDM13efaoPKsv81f
         Rn/XP29JaTFGmfP+Yu3PEekby9XqRjsOH1GWKzYoVviYqZSVelqumPWHgM6cKdxo8bZH
         Gwxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347835; x=1797952635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ph/mDAj8ifS/7LHdQzd0xBeXG1Yc6PSXz//+YfAH61o=;
        b=15LLxiTrH4eTLOa7XtSCK1HD2rT1MFUHXz5hInPvviHHUK/VxCnbZ2ayVzrNzzL9Xe
         UcILPVo4FwKavAkE2DA3CqTn/WDv4sJiYoUOhljQtbH0aqfMDVp3ccQu8sizUcWnwPZB
         g5QMoSjpl9brY8FXeZ94mwy9AAqn3R1T+156LeLaZSSlL/4g06zYGCKlcJo18MqFMX2B
         asrUIry/ERDBuGfhNWbFedQaHB/LDAJvSn4VOJPnQwaj7Xf0osxA6dENliGgLlXLKTgY
         yW3fRmvx/+oMiha0Ra+ip2uu3YM5xYlO0B0Ilu+kIgdOEyR0jhWVTwZCUPs1g1vzVpBR
         Fs9w==
X-Forwarded-Encrypted: i=1; AL+hErG5ns+1NPL/NMdMQmVgr+0UuYrABqjhb5GbJ3KE6aLlpZap7qNj2J3OW6YYSA3ReFYYXUEeON9SvZQmLYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxS+F+5+P4LdqZpXlzyNSzxQMpVe3Ngp2VUSAI7GGz+t5qe77R
	4HLJIdU5vrlHqvkL0afeLw3hsCwMEEPD1F5e8PxrE7hk0Xf1UHMwccniyK8nn8YCcdXdKqKouYB
	UDHUtAwVo2qhyENCPd8D5M4lzQLT2VNdwD1ofVY7xyriZFV1KOhiopIwF2C4ojBScxQgIPwItMf
	jQiynYExoesoS5/8vzclK2cis5SFKrd600eQUkAeWnhQ==
X-Gm-Gg: AZFdTZdIUISsrAlGoTcpLdeVMkj+S6ahvVQQTRpq7GPrMzVUqWmqcEx7BGrgp1ng9rB
	sxYRP1D6hTSf1KsKg4GruStmwJScNAR/B7YLUSDiTwur6EaYfaL81a8/ZrhPRzZIJJNC4tKq9Dp
	oxsFH9FS5b03+E22hehZomUl1xKCoRjtNXSUbqqHTZWg0vZECOA/LvTuYUTNpJNipHLUaB
X-Received: by 2002:a17:90b:3ccf:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b8ea027877mr8487522a91.64.1797347835245;
        Tue, 15 Dec 2026 07:17:15 -0800 (PST)
X-Received: by 2002:a17:90b:3ccf:b0:3ac:97bc:4c98 with SMTP id
 98e67ed59e1d1-3b8ea027877mr8487469a91.64.1797347834695; Tue, 15 Dec 2026
 07:17:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-sd_cadence_ddr50_v3-v5-0-103e98bb8b29@altera.com>
In-Reply-To: <20261203-sd_cadence_ddr50_v3-v5-0-103e98bb8b29@altera.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:02 +0100
X-Gm-Features: Aa3M54qz_a0rhoBVsWH0zefXKnS5F5lxhBPEMlmD5BViB1tch_nVUN6s5BStbQQ
Message-ID: <CAPx+jO-_0AX6LQ8ytkXbe8YZCx7C1dN9Po8et97=xQqjQ-xJGw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mmc: sdhci-cadence: SD6HC DDR50/DDR52 read-path
 tuning and fixes
To: tze.yee.ng@altera.com
Cc: Adrian Hunter <adrian.hunter@intel.com>,
        Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: rrbtCsg1g5ivYcyBcgKKThhfRtxt1mKs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8IpC4h2ldIxT
 HlldI1KMehh1EiuF/FNFcrlMxFBbaIR1UF5VdIK2jLy/ZQ/kOAxOLXUs+TIleMWRG7cdcJXeYfq
 JUtt8OT/O79sFw200Ygf5CyvDwt0g309oQmHYmKYQmnhhGh4n2rom2VZwPmIkp0XDr6kYgMvT8i
 hLJbW4LvB5Hp/aFjQ/jk+zbmjA8idhtL/vc+zarGiReeZ4ZS5FyAtTsYJoGP3kE087LF6oOowTY
 +DYwvLTk8XcK/ZkRu7cYvyLiuP6VA30ESPxeRQw8YLcPtIGVWrs7iwnzn9QYuPcJRs4Nklo5XJl
 Gv8inA3b6znVUEV6uAWyfjW4/6S6PgA3+AVcbXFpAib5hkdEnhzpEnZJiO/yfadG7M3AuAsW9BW
 9C+FqKXCFd+9grMoQzqg68JzBRzXAJA96zMVKm3zmGjTijyBWY2UreNwp9VYogkl1MRz+l91fbn
 eF7wTftTuhcTtmKv0WA==
X-Proofpoint-ORIG-GUID: rrbtCsg1g5ivYcyBcgKKThhfRtxt1mKs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8oRt2vpP4jS1
 CXI09Xk5ZAXWYGNIXvHDOjk3cgKtIbPJFb0G+2UszT0QxIxU85perJMDaCnWKhJ0H6THYfb4zyw
 prfg6GzN2fuQ306aeJxSnL3RRYdluEk=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2159fc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=yBYpec10AAAA:8 a=QyXUC8HyAAAA:8
 a=_5eamr431ScZjl9jRjQA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=zbxmTX4fiVD2UiCe4Dha:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Fri, Dec 4, 2026 at 2:57=E2=80=AFAM <tze.yee.ng@altera.com> wrote:
>
> From: Tze Yee Ng <tze.yee.ng@altera.com>
>
> This series enables the extended-read DDR modes - SD DDR50 and eMMC
> DDR52 - on the Cadence SD6HC (SD/eMMC v6) PHY. Neither mode runs a host
> tuning sequence (CMD19/CMD21), so the read path must be centred by
> static, board/SoC-characterised PHY settings. Bringing it up on Agilex5
> also exposed PHY issues affecting the existing tuned modes.
>
>   - Patch 1: abort a failed tuning command on SD6HC. The software tuning
>     loop never aborted a command that errored, so after a CMD21 command
>     error the eMMC could stay in the Data state and time out the CMD6
>     that HS400 selection issues next; mmc_send_abort_tuning() clears it
>     (a no-op for SD). Limited to SD6HC since the path is shared with the
>     untested SD4HC.
>   - Patch 2: document two optional SD6HC read-path properties for the
>     extended-read DDR modes (SD DDR50, eMMC DDR52).
>   - Patch 3: program PHONY_DQS_TIMING, which was left 0 in all modes; in
>     extended-read mode it must be the rebar pulse width in clk_phy
>     cycles minus 1, else one DDR beat is duplicated. The width is now
>     derived from the SDCLK/sdmclk divider rather than hard-coded. The
>     same patch reads the new properties at probe and applies them in
>     DDR50 and DDR52, and makes the DQS_TIMING update clear USE_LPBK_DQS
>     before reprogramming it so the loopback/phony selection takes
>     effect.
>
> The new cdns,ddr-* properties are unused in this series; they will be
> consumed by the socfpga_agilex5_socdk and socfpga_agilex5_socdk_emmc
> device trees, submitted as a separate series.
>
> Tested on Agilex5 SoCDK: SD DDR50, eMMC DDR52 and eMMC HS400.
>
> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
> ---
> Changes in v5:
> - Patch 1: added Adrian's Acked-by.
> - Patch 1: reworded the code comment above the mmc_send_abort_tuning()
>   call to say it is restricted to SD6HC for now because it is untested
>   with SD4HC. (Adrian Hunter)
> - Patch 2: added Krzysztof's and Tanmay's Reviewed-by. The binding is
>   unchanged from v4.
> - Patch 3: moved cp_use_lpbk_dqs (bit 21) above cp_use_phony_dqs (bit 20)
>   so the PHY_DQS_TIMING fields follow the bit order. (Tanmay Kathpalia)
> - Patch 3: removed an unnecessary line wrap in the PHONY_DQS_TIMING
>   FIELD_PREP(). (Adrian Hunter)
> - Patch 3: added Tanmay's Reviewed-by and Adrian's Acked-by.

The v5 series applied for next, thanks!

Kind regards
Uffe


>
> Changes in v4:
> - Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
>   device tree) into a single driver patch, now 3/3, and moved it after
>   the binding patch. The series is now 3 patches. (Tanmay Kathpalia)
> - Patch 1: limited the abort to SD6HC (host->version >=3D SDHCI_SPEC_420)
>   because sdhci_cdns_execute_tuning() is shared with SD4HC, which has
>   not been tested; reworded the commit message accordingly. Added Tanmay'=
s
>   Reviewed-by.
> - Patch 2: dropped the cdns,ddr-phony-dqs-timing property; the phony DQS
>   timing is always derived by the driver. (Tanmay Kathpalia)
> - Patch 2: dropped Krzysztof's Reviewed-by since property set changed. Th=
e
>   two remaining properties are unchanged from v3; Krzysztof, happy to
>   carry your tag again if the reduced binding looks fine.
> - Patch 3: derive the PHONY_DQS_TIMING rebar pulse width from the
>   SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to the 6-bi=
t
>   field) instead of the hard-coded 2 clk_phy cycles, and apply it in ever=
y
>   extended-read mode instead of only DDR50/DDR52. Dropped the
>   cdns,ddr-phony-dqs-timing override. Stored ddr_read_dqs_delay as u8.
> - Patch 3: dropped Adrian's Acked-by from v3 2/4 since the patch was
>   merged and substantially reworked; Adrian, please re-review.
>
> Changes in v3:
> - Patch 1: replaced the post-tuning PHY settle (v2 1/4) with aborting
>   the failed tuning command. Added Suggested-by. (Tanmay Kathpalia)
> - Patch 2: unchanged; retains Adrian's Acked-by.
> - Patch 3: re-expressed cdns,ddr-read-dqs-delay-ps as
>   cdns,ddr-read-dqs-delay - a count of DLL delay elements (0-255, each
>   cdns,delay-element-ps wide) that maps 1:1 to the 8-bit PHY field -
>   instead of a picosecond value; added $ref uint32 and maximum: 255,
>   dropped the redundant minimum: 0, and used plain description: text.
>   (Krzysztof Kozlowski)
> - Patch 4: read cdns,ddr-read-dqs-delay directly as the delay-element
>   count and write it to the 8-bit field, dropping the v2 ps->element
>   conversion (divide by cdns,delay-element-ps) and the FIELD_MAX()
>   clamp. Hoisted the repeated DDR-mode test to a local, removed the
>   probe-time firmware-value warning, and unwrapped lines to 100 cols.
>   (Adrian Hunter, Krzysztof Kozlowski)
>
> - Link to v4: https://lore.kernel.org/all/20261119-sd_cadence_ddr50_v3-v4=
-0-95a94a0aaaf3@altera.com/
> - Link to v3: https://lore.kernel.org/all/20261106-sd_cadence_ddr50_v3-v3=
-0-cb50afece614@altera.com/
> - Link to v2: https://lore.kernel.org/all/cover.1791459448.git.tze.yee.ng=
@altera.com/
> - Link to v1: https://lore.kernel.org/all/cover.1790074790.git.tze.yee.ng=
@altera.com/
> ---
> To: Adrian Hunter <adrian.hunter@intel.com>
> To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> To: Ulf Hansson <ulfh@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> Cc: linux-mmc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: devicetree@vger.kernel.org
>
> ---
> Tze Yee Ng (3):
>       mmc: sdhci-cadence: abort failed tuning command on SD6HC
>       dt-bindings: mmc: cdns,sd6hc: add SD6HC DDR50 read-path tuning
>       mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read path
>
>  .../devicetree/bindings/mmc/cdns,sd6hc.yaml        | 19 ++++++++
>  drivers/mmc/host/sdhci-cadence-core.c              | 11 ++++-
>  drivers/mmc/host/sdhci-cadence-phy-v6.c            | 51 ++++++++++++++++=
+++++-
>  3 files changed, 79 insertions(+), 2 deletions(-)
> ---
> base-commit: 2febfc8acbf712439b6d30c99b108641d881fd75
> change-id: 20261106-sd_cadence_ddr50_v3-35f970f31364
>
> Best regards,
> --
> Tze Yee Ng <tze.yee.ng@altera.com>
>
