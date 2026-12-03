Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286198;
	b=oK7iwjalor7fGwSMhJW6nizPopP1fzuvuwn2jbuRgBcq7IBYmvtCm0aRajIwtnu2eBO/
	 yidHmpOKudtwBQtHM3j5D5wpY/FMjUJswlwuTSm9yfx3gURQN+3s+NiVq6ZxklfabWwJl
	 z6qAVR0ZH8jvzwopFyIt2wQfqvVDxRrYBbfDPcsmv7zjyyVfpxB/lq+NM5Ajbu2RpQ8C2
	 Cp7FgYpDvh7PzpJNWAePz5Cp/786StHr/b6oZ9ZSjET0bD/eEGkmrKEbdRyI1DHM2HYud
	 1d8uw5Qr7HOaqbIYxLymCtvWjMV2Qgvvr5CQso3+dnyf/9dyI6NER8lFAiI0+FKp9SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
	b=xdAaju7k/rj7x10DySXo6rq3AQV/cxBC9kTK8EaCxX4fdHE0UYfTgFrxLpVNs9oaavQZ
	 0q9zUgpbdFQxHopqvRYrIHwNjAxcWL34kEB1rVZGE9Qo8j7bXoyVPZl3m8DDvrDNb3wfn
	 hsRP+93u/6tRiNncOVqph4j8z23F0YVjdDdTEy2RztIyutUYVNJLtedrzuPKIBasti1FP
	 4m0U1HQ/AuxKYPBdNVocdJvm4/UUWPaqOJqnmqmmzkyFwM0xqO+u/jkJ5uRhDbiZKTyKb
	 4BCLCYVqwjcwQf1yPodMVmf1PMTgFWDH8UhmXKavOYIODZxlSMVzplulDxXPjc0nAUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQldcZBn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7710C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7710C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQldcZBn
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55ade1de0b4so156447491cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286197; cv=none;
        d=google.com; s=arc-20260327;
        b=kYdRkV1lvN2w3GwLIB207m7F5/tQ6wDFP2aqdlOpMEAq6C4JluVxVxPWRNY5wabGcl
         s0DOTufTykOArqYy/vyB2d9c5k8ulDUlb2dwI2aEm/VVjeEiGFZLa4DKMuOmOIFvo+Q/
         wQOKsEGKFvRAi25f65gYJ3Jje1/vVkbQnKdMppY4JabyO0Ilf3VGm/q2Me8Iet0M6Pgt
         UTZlJXCihM3oEuHDBEHO68G9dEih1GF4HZg22CNvPwrKUW2XbfNeqLXmoNnWkEufjRQc
         GQQd3sNXRC4TA4f9XhQGd1gS3vEJmIQ6o3hmFKAS5Lo8gcOMdqzhBPG6BpPgJcDZP8J4
         dpDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        fh=PlMBLWV0E93o5aAgC3Q1XGs5ASJ3xrCBGIq4CrMXzzI=;
        b=bEebOLhdmYoVcKmQALGzbWOltXOAd51fBPfSGzmBGTJfao18nbOPyKi9NSzhDqQIWi
         A+smezKhaMTLyBuQs/KpvbJetoqjNf0HUptHiepl3axhkefr+6TcaK68vKmQx+0NhGwo
         KbZbRr9zxwOgpCTd53BZnYS6k8v3ZR7soX1ZzbaXPMSGcA7s4aNMweywRdjow3NAZLtO
         UEwYnlsXv5DxInp0GyHj29QJ8xBfWiBBSd0pLQYm32SRONoxwfhTP5oWikg13dMEcVQJ
         r8MJPhcKXGOeLEDJhr6rCDRHiHr/InuI+ZV/tqF9rpDSjzHiYCaxa0rFiywtCX7ZHacZ
         1bZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796286197; x=1796890997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        b=JQldcZBnfHl5YLwTf/uFU+Bdbc0s2fP+l06zZg6e3nyLwBG3gkeN55VDxuZ6hdXAcp
         y2F7fn0yRjuWN1ebPoSrPmtPLG1MRd+k4KpGNHVb3i3qS3dvd0cR7MlurmAV8AQnUgjq
         fr2Buu7IfnTj/er1hCN1X6rkugquvHayghj9mUB9YLwZKknol9JeSmKyx+o7j5oW4h5O
         UM9SUmm+fChCunSVDlf/0WRbEKHk8djovAnoSXHJwjqby81JClrKANHnHGc4bQPYCGvz
         1Jn/LBS9Q/OvhfbtC+qWYmNxhgohha6pMay/GHV7w2cx/Vmxd/XDsuakoWO+JISBAnlO
         6Gjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286197; x=1796890997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UuY2/ro2bXgpEopk5eBB+Y8qAjZOFAgBvoXk+7GhUvk=;
        b=FVbv6iKXpZuJ6UZwiZ5Js0n9qzKZtlKXzYL+g8/SeyGcLpDP2Nslmvejzgb+fhWin3
         2JEgS8QrM0iPV6DZPaOgKfUoUiVR1UmGeJuDoD68nsTJiznnHxJXEaYjcPe8Jj0cdc4G
         Z9Seq1cgy4LM4qEMs6gJXa84dCf/QvLVSmGo7QSB1TJmljWz6oHqcMoevfnE9zn3nFIO
         P4OgCxoLo24nF5snOR/Yx/GJXDdDnxfB7/lBAyaKGJHZg8Y3Qz0hrKbkCZZAjVlEp6VW
         9pCZ2+AKfDPuRRnK9QYpLdeEQtpax0gpZzUyA/4SNUqVGMA+mXJtzptT8/i4gwPUUbF/
         IzLg==
X-Forwarded-Encrypted: i=1; AL+hErGFN8h0IY/odNiVzZQzfoRuFPutTGu47ka4wa4s5r8VNIrL73AVMPCaKoQOEJalZlqYKeYjnUPtNutfPmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z94pfVoIT5wUyeYtNjXrlgqI3XCYfuOMBuG0rlwQqQav1fiQGrG
	/6qBs2xuCvSwtMWuwpuJvJyZysHH+fPVgYdpYZFDTn6PiLImkMUvXmkeNpPJEWKF7N0lRUjB7Az
	IZ/V9gobSkdMw7clQ2By1CCVZKkO61os=
X-Gm-Gg: AZFdTZdjXIvJ9jZZEGLe4D8+ypZICRYBG1eEFmy112zoIUwy0YXCBStHJuzUKzPM4TQ
	pSvNEY2RQkGAF9YgfjQDPa+0KWTOqpOW5Rgo75uan4O3xQ2IxmNoG6ri6vb+BCsbVygQImCKo/D
	PwS2yUOsSLosJifOtTjf/Cz07mLZJLgSkkHxZEjcG9STaDWt1UsK3xzf7IQGm56pjNRXfV5Zsqi
	Rhv1D7IIyc5NoPGAY1Y9waYWL8BpBiabjIGYrJqXl27umt2APhqWMPdTuQ18ZO2gomu2nlAEtyZ
	aKt7sRUGR4nMTPUBP2elK17CXlvLlkmBwxkOVMFKRJFmUvP14I/lQl2jFqRtxUqH3nQ5vsXkDYT
	rCoGx3+Z7egI8fFGtsAidIbp+SG6bSXwJ7f0JLFyFl6sKwpU5WHOxlKMyUbzAq2dVwxHRQTs=
X-Received: by 2002:a05:622a:60e:b0:53f:8b6e:5380 with SMTP id
 d75a77b69052e-55d76b25d99mr810480121cf.62.1796286197257; Thu, 03 Dec 2026
 00:23:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
In-Reply-To: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 3 Dec 2026 08:23:06 +0000
X-Gm-Features: Aa3M54o2V63SEMnKiMdtXLAldsbk27qIMJik_c7irJ4R_FFqC3ycMlFUvh0fiEY
Message-ID: <CADT+UeCvnDtDdDjv6_PVDGVkgfByhLTgFRDAKa7OOD89M1TyUA@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Enable RZ/G3L SDHI
To: Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi All,

On Tue, Nov 24, 2026 at 4:57=E2=80=AFPM Biju Das <biju.das.au@gmail.com> wr=
ote:
>
> This patch series enable eMMC on SDHI0 and SDHI1 on SDHI2
>
> This patch series is depend upon [1]
> [1] https://lore.kernel.org/all/20261104-usb_rzg3l-v8-0-ab109c4bd108@bp.r=
enesas.com/
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> Changes in v3:
> - Fixed syntax error in sdhi1 #else branch.
> - Added generic node name vqmmc-sd0-pvdd for GPIO regulator.
> - Retained the tag as the change is trivial.
> - Link to v2: https://lore.kernel.org/r/20261123-sdhi_rzg3l-v2-0-bad3a635=
8849@bp.renesas.com
>
> Changes in v2:
> - Disabled sdhi1 when RZ_BOOT_MODE3 is 0, so its pinctrl and regulators
>   are not left enabled.
> - Fixed the typo RZG2L_PORT_PINMUX -> RZG3L_PORT_PINMUX.
> - Added a comment about the SD power signal.
> - Collected tags.
> - Link to v1: https://lore.kernel.org/r/20261112-sdhi_rzg3l-v1-0-ca30b209=
615d@bp.renesas.com
>
> ---
> Biju Das (3):
>       arm64: dts: renesas: r9a08g046: Add SDHI nodes for RZ/G3L SoC and S=
DHI1 pincontrol on SMARC EVK
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on SDHI0
>       arm64: dts: renesas: rzg3l-smarc-som: Enable SDHI2
>
>  arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  73 ++++++-
>  arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 104 ++++++++++
>  arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   | 231 +++++++++++++++=
++++++
>  3 files changed, 407 insertions(+), 1 deletion(-)
> ---
> base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> change-id: 20261112-sdhi_rzg3l-e0c7dbf7cfdd
>
> Best regards,
> --
> Biju Das <biju.das.jz@bp.renesas.com>
>

Gentle ping.

Cheers,
Biju
