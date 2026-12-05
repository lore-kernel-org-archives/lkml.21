Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796493023;
	b=xt5WZCMpojfjW3CG52Xe0HPQdkBvgrZX2aGGETADcVs+h5Yyq1ucUMpmko4cfpGEEDwU
	 VktSz/YbqaFzWeC8JHr4TrAgHULQPY0dIBvA0GUHQ6pTtHyc0KaiLoqG5EWAS/cwt8Akw
	 w7ZLPNVFoxQ+42qllPbr79HbHaoU+oImzxPklVipg/LizP8rjXSbBCAbv1ygXpvOv1o9M
	 X6Af3NsvIYmjrjTwvzTicIYd5RMVGlMUkpAVV2Iv3wvcvddZ3dBPfEGMSWAeS+lhsJ8oT
	 DvZd82JeF2qrErlx5SczWYcnEghb2sDHeeMsd5pWUDVDUGpknm0HINKn38Ig1lETVuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
	b=LHLqf2aohOcymbnR4DnxOHKpIw4niJi+tAyzbmfWa01gWCLUNXtmxUZWGclzDFuaaIKA
	 7OmgX0YbKU1ZFS4poUauFSodmniBlAIM+UH/uTiTCtuew12L+AKCS4TEttLrWL2joh8kA
	 cyKw+Kigmco5sHofovUVcuz3kAntBb3NmjKl2crClp79NpgxOy7KnZZ+wPo3qj8m3+ioG
	 53/HtvFix45ZhU0akvvOne9y8xW3Jg8/n2pF3ZXJ+jjcilzvbnbODLvBX2JETIfTtd9yj
	 q3fMe7/rbRObMbcPBKmwwmtkIGF+vbBWmkvEles+RkRTF3dMggPmiLaQhOyzwg1E6+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFmDG21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66920606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66920606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIFmDG21
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48ed188ee81so1043751fac.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:50:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796493022; cv=none;
        d=google.com; s=arc-20260327;
        b=B8rGAZFapcYjdl6bQhthKbBhhjlQgRu3X/mufG6VBUY9Q6SrhbpUuZuRnPi3DpxFgd
         5ENvNINJOO39nW8s0BB5UFWV2ShkDiJsJ3+rFKszTUwFlOg2NkkRG5ZaI12d4c5Wm0QO
         sqZAnSxKwKHjsWfpPfJ0RLhZrkbq7+tXLDi9Gh0MSuyz97NnXHBKb06CyWEZSwbUylRk
         rKwfQdxkT8D0IzZ6zhada3RF6qzi/O+T+UYCI6qZZdIAfDulMLZfEhVg9mnDKpm6DJ8p
         gIDbdFRDnRS6VphjacaIgZrDzlDKGTqvioDz1f3Es+CsoV0vAwmuIcs5g6hzxECdcEpM
         UsRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        fh=B//3Mq3eXNqCdl4rON0dhesII1RjBUN+PR9dptpB9jM=;
        b=noaaP+rfos5UhcV9gVBsLYMIs6Gd5PQ5jUDIQZiZZamejlfBGQty46HNnX9024AHM1
         Thw/I70hF1G8DG/Ur9GNsOdohBVvYm4O73laPChEDGi1gOnQZDizmLfWUW00Ro8ux/9i
         1QBzEWHuQ0+yhwUCMKLtj4yI0s1jRiz0pjEDXCG9ZW009douJ9IyDFidWtIM5OqQcY8B
         zIFn2bmlYq6I85Pmz824DZYiJjkhSfzbHyujgZiiLxSTsVUvrRYNvog1SvWKwQ6z7L/L
         wjL8vJi4mCL6QLALOAYwoiRzOSV2/lguiY6geU+Rf0YQRcYpmejuA9vfQYayAMUOgv2g
         CpbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493022; x=1797097822; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=VIFmDG21PNiXurKJEMn+A9tMec7w90idm9LMnYan5V0lfsUS/7LwemIlq6/qSx6oiL
         TFCkWBT3rG/Jd9sS66B2uJFGphkBjJz1i9G6ei3JnCmRXkGzdIHRf3ITL8WmZgTNEzfa
         RiBO6TFgXkaDtr0NEFZkOgQXUBIarJh5PkYYsFkVaTZJMBoJf800NnK7h/xjyrGQJj8+
         wSu0d8WkAPol/YVgMb3io57Kl/uabHIF2iwCsj+OAARKtN98SRNTSUNE0cu0Uu41lAzl
         n1zAf22YuE841iAbwiIjOHYGc9kmtBdOr+uhm59LfWKbhgZrIagTkiq/KSN3okk56YpS
         YVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493022; x=1797097822;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vUapsRfYSi9bpcYrKmNeTv8DBmONHm0HB30zvngEX4=;
        b=kkTFlIxj3FTpUzmFnezJQCjV37InXrmmoMbryBWAsT2aSZSyz4Bv7+M6TsKkfSzJk0
         BCwC0SCt8ibgIS0WQGg2UYRVlDV2n0sTfF8aZvQoiZX9qc/XpMNE6jwCRKJxz68N5Mza
         45+8rNNMDIjX4NyuZCHWqclaKW4guLokAKLpVMEquDNpK0blE8vFzlrG25iRjhcH09uv
         PAbkNuiSo1hBv3rmSJNiD/nDwn582nnZawq5q02XfYq9fi+RcJ1ZIOU//aSPugtwi+yD
         WT4W9byrZZR+6/D4Gy9DUlaVDTY3V74CDOGuT3dEGVp0kX0cEX9pVJZljRAOtlnXPwmk
         4udg==
X-Forwarded-Encrypted: i=1; AL+hErExLrNS1FHMuRj0Z1xxSj1k1XAM2k+tGY62vtwF3BtYNhcpGoMp4yuP8S+CN1qKBySY49MlD+1cFUb6pMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy3qT0p107QwI/dLEkpupAEJ77Ux8ihv/rN3QQqfo4O66JQDqO
	OpMmRlK0Jstqbl6YkBWXrRssmaem5FUAmUN65wdIMS6rGzSJRiMkoOZaXrPmhG77GL6nPpq09H0
	10XMONBH8Y+FBmDhaqHT4+cnEXpxAPAQ=
X-Gm-Gg: AZFdTZcp4JhUhX4oix7lR2p/HqkNWaAhntjwFp5YyLPuD9Sn6NXl3JscQUvJAMzuUam
	qQ0U1ddZ3WgMYFlDuJfN2eqOUtMR179a9LVrnQP6RleFychKRqKrM+krkLVjoChYmKkzm1qBXuC
	DLULN7bmDs+rdL/NZt5jWZfLra77cvlQhoLcWEKpAV6P65nP+JwcldUsV5z4vYXs6eOuZ0EEzWr
	kaPchgwt/NwJonT3AlAZXPfQhyxgX3nsK0dFNITE/nCP41AyPQMJ1OcEgcm6DIKVwQ0fg/6XFYs
	kZFxnJc+dISwhD7NSYDAzP3ahQ3wEkGLPkRoKfsCXSiENRq+iIIt6/V+sGgvwdbuN4J728yyiJN
	eJ+nuOdfuXrz4R40Y5QR72A7/1EehV/8cWXnwCRK2hBMtZ4RExmOrCMS62PBPTc9lpP9g6lpx21
	LEf2nhRPSEANqv0RZFp1mL/Swd5TWvHJM=
X-Received: by 2002:a05:6870:2f0b:b0:475:e2e9:4f55 with SMTP id
 586e51a60fabf-4e3d6608462mr5076824fac.35.1796493022393; Sat, 05 Dec 2026
 09:50:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172152.3142989-1-hjf3108@gmail.com> <179649173545.3305.17875935913926139200@kernel.org>
In-Reply-To: <179649173545.3305.17875935913926139200@kernel.org>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 01:49:44 +0800
X-Gm-Features: Aa3M54pB2BYr7vmtbB8baJoJkTWsds9DQJDCrWgye1vOdvfW94gBEOoReYcISyA
Message-ID: <CABOQOSWBFS-gZSFbm0v4CD3k8+sSh=-mYjat+_N_ORWakfvKqg@mail.gmail.com>
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for RT3883 and related SoCs
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 01:28, <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
Only the first commit is a fix, and is obtained from the github link.
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
Other patches do not seem to affect existing chip support, only the
new RT3883 added here.
