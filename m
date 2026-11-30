Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027853;
	b=i0NUC7aDSTS/9FMQCCmiJqCeXrOKl71C1lerK79frL4PJoqk/ZKSUhotpsB4mjIqd67o
	 fjYdYK/INTqZR9jVDQQ8hTA7pk/zpbla0/3Wdok/+1R7Q5eBsUpn2OLoQX7V3e+YCvpJL
	 oucRcG2wQY9xvqBxgZIsSNeNh2TRw+SHFrNDswFg1I14cvEEXkD2TThpdFemlSi60MYl/
	 Mn08VUuwghgzWcHx1gT00uDTBZf8G7b+22LPteWrGJOJ49Rn8MjCt9QY3ssSPpRykPEYN
	 Iw86bzUB1PzRSR+rDgNnluVmYeEZ0s2TN8VSfBoOlwNCYkZJNKblR6GyLY1Rho+zeFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
	b=M5M06BhOEmZoCyozki5O3ZlOzTLqZze02vQ19nR3DrVvsAXwtlXIax4jvUir5cfdWHYG
	 RfDSRYZeVpXw4A037CR55Y5dujUAvtHuK6JY9ywD0LkiBMv4NwJg0+ZcCrAvrvpfyaTyu
	 OhMsVFv24fDFDCDdokCaAvmU5denRwm5QFzKIiC5/fiilafTrEzB+4huhRbb6ocgHd5T4
	 dnnEeqRaT7BOc3Tv8X0J6oB0g8y6LYEZXcDOuuBnGStQfS51wrX4QsY1axvXZtIIrt4f5
	 HCZb5PneiW2yyV+MrOfWqxZjkdxdy3r1IW6YelPb2EbBHyxVV2f+r8p2/++hPhwtxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zzVXl5tI;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F99E606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F99E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zzVXl5tI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so96181455e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027852; x=1796632652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=zzVXl5tIdLLqdpGw1/984aKb1Qs5ucCckKwDiTZI+pDec6LmhHdhLkiRUm5rZhzrZO
         3bNEqDDYYEtIob+7IKOX3PS5Vyapdvgq5bXblwL3emLozhyIf6/fxAMuBUkcJvezrsFL
         lRaZsZl0YHCOjqmIeLLReH6OK5Tftgu8pxqKkxywsBsyRG/etjUxWn4QNYJGIESojzJd
         oohJURjmkLFSpVUyD0BVbBp1wLxYJfvmMxB8ruRUt8+S3/Hzpmk3M5YmeDOyVNBtwC3F
         c1i8Yfhgxy5/BlS/nrDgA3R31SbilM4AiJp1UsYTK8rjfNg6dfNpJoubntz8HvNH2FO0
         zatQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027852; x=1796632652;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=tzLRxB9lhRzLdTelABj8YJCUi+nnPbhG4E/eWyKgWn/W+9W7tSBBSezD0I2X3iSRf1
         5V+wesyhn4B8SU0HuL5sYsqSl2M4mhPpFRG5hGcmxQ1XT5zULpKGT+2MMIAQqkbhxkTZ
         FrtQSeGb5TutPuAHSoO2yk+spZF2dOWBwFbV0X4be/tJt25fzvBiBB9kW2QZBx0kMBEt
         KN1Dnwawn5Lu7jQjXFiQoQZVKmoHEI23dfvCLZWsQw4IyARjrOhWVM8Ef+KS2gDVoMhA
         4ta8h7DcXr5omj0RqYG9cmD92ZT2a1yp2Lqo8/eJ9g/JinHB3rXMefGjAZ6xFhDL4RJK
         U51g==
X-Forwarded-Encrypted: i=1; AL+hErHRSvBkpd7RRaFxw6ReV84oRUJkoqEGI5tCOMKZypmkkovdiGKycoe29yAruj9ENHz5gPlMga1NctJ0Zho=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iflRh4UGV+DziNuzAcX0JWYAjv+pYGswYvV46wYVSu5bSfcWh
	IMZPPp8wbM5wWi/vyVaHOdtUAMeyWmm3QC/zOPxgSQrmC37qwHktqe39cS5dSFZRgV+EXjwGDcD
	3Uz8Es8Q=
X-Gm-Gg: AZFdTZdQhkvLFdyVQ/AOvJ9B5mIP3WWFjV0nrzrkO+X7hJNWzo4cCrUVRNyB+FD6zp8
	cjWhG0ekY2jeGNbZ8G8c9tsV31uHAiJZ4XjUzBLG+P9TjZl12hEpJWojulzlicydbzGrQ3Utf+0
	XE2bpVX6jXSIMGWcAOG4+7X6Vkb6VMIhNCO2ckzJI3LSbHdwGj50bYWm8UOf/e27YAhUAfr26Ov
	33Q1aUl8gjS1OR5vnS590koX+5rraSUnQxE4wvgoBgFZcDTvgG9QCM3rwJlImZAl95KJuMBfQTL
	UHe1Rz7roBlY4/1ZAKH/vuRVKqyAfAKUw9kZEJ4o7RzbQgYdH4Kp4m9VFIPgMuKhBgtYGdasx+R
	SuPOxfhnRKXYz6kPLxCs4ga+fEHLHuCF1rtK3KFWPzi0XkB9bVMfHoUkEmDOEelHIzoiQDmI3Rn
	P8pk4NMwarrNqo/rQ5qW9QaGlZX+dSZiSIq1kiDOYfOf45IR9HJQC1e/eNfna3Oa+jz6nNXAO85
	T6/DX599U+A/a6LwUhcSA3wB6Rgnq7k3O2Wyr6uHOncuUgw9dnEuIQOFJRYt2hqTPA/H8v39kNi
	ZzP8yL/L1pVGOONGFqQ06MDgxhwAowuAupFIESCzA+t1byAhMw==
X-Received: by 2002:a05:600c:64c9:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bb88938dbemr643353085e9.29.1796027851660;
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
References: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
Subject: Re: [PATCH RESEND] arm64: dts: amlogic: a4: fix pinctrl node
Message-Id: <179602785105.1116420.7950218215010422992.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 23 Nov 2026 08:24:53 +0000, Xianwei Zhao wrote:
> Fix incorrect pinctrl device reference when adding GPIO to pinctrl device.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: a4: fix pinctrl node
      https://git.kernel.org/amlogic/c/07b8e17a918f477b7c0bfead5a34ad84352c6608

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

