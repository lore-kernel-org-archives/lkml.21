Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955789;
	b=tfXnzT3rCY5iYA9vos5/86lUSwiPydzSlKy7xOxu5gM8KkCthS6/Toke44WeaqZdCJf1
	 6VTmbWz/Y1cSSJYPd0x/C5Pkhj4MOUyeLCqcRWh9QloA9hThuIMclQUBFLEwPnIAMDKEE
	 q1cIob0bRGQtXa/bM3lD42E/lEUoaHMhtiVHH6dIpCk/R9zwKP8F78KhenY/k0NZi21C1
	 hakLo/jjVIC6xcUsyeObwwWRpQcrTpVrbF6AaIIDW9JAJ5dpeHEpBYMG7scZg3H4I9VYv
	 mXkg9TQtTLPaOokwFdF8C+bTsvqXWgFHJuAuIAPQRkpk/KYZlJpLWipcl7WgsJNSPIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
	b=0XQn0F12MvSzgf/lZQKsoMEVvqVqyJ7hCXfPabLmCcBTpguzzsOCsz3WfkUUz5fTtpbK
	 6pBTIGz+/h3L+mitB1CiOfAVJ33WVcoDne/QsSvzsYUEnikGQ+fGNeVmx46bAXVL5NB1f
	 u8TbEvrRtAvAZmCJBWATgO5uHO4i6mUHYXgSWUmw7kY3Zd07JzRnR+N+ceEnak8kFtkVt
	 56tlrnR8hApbtA7LeRqXsnL1wEJKt0R0UhuhsHQOrTRhndYbv3CM1VKb6T6OQ5LTygyKE
	 HPpYE4LXnisJhjdJNNqwnwlzdY9R6SdPVUhf9NpKNCufG1+GdqTvnH1XNi3NJKQgrUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VH4kHn/e";
	arc=fail smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE107606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE107606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VH4kHn/e
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso246596eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955788; cv=none;
        d=google.com; s=arc-20260327;
        b=GeZpmdMVyrmFhM3sVW0YDTyiGTcRV+MF6+aS8q05vBmCtHoSQ0UIQaoODqOnvaZaG9
         QcDq562IYi7dFWVMe4pMAhrKPOWcsXx7A8bgjoD7AK1nmJVL60rdGhkQB2odxlxymF7U
         PrunCdtfyrY7KeaPAuRUe5K3tjpGVAX4Shw4nYnY5I06LsVys8tL+yDQhrF/s/jLUBvp
         /Rhv69OyYMPWMH1S96i/JjbaD6AevyvYTZHcyjsTbswYrb7gjfi3ZuY3qZUIVoBe2Agc
         yyWjG86aPYkvMjS78cLqiIyeKR4AlbWl9nl3GvaRfSXCvv+OhagGnZCS0pSo3FpOTG4+
         Hkvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        fh=EVlHHDO5+AIwLmXZJ4CR7IFjc+9p1jyQdn/RdxNsEKs=;
        b=WPjsbmuMSW+Q4s3Br4NtTfxNW1kE+3v++9CWArWZz4glr1AYeDZTMunDTTUOXGYInY
         f1rCt2PoqqrLTJf7pW8xiScN4dlW3cHPf1I8NsWOq0I6ijwokbbJeaDvYFmLr44igY3i
         tE3I1vkrQ9pBMXYesfHbiorr0BBZDC2W83afCsJA8k4m7hOKNn4jSFsQYnI9wAa7mHr7
         omgVaEPwjj0l4soBFMiKdd2oARiIYHo3ukBiw6hgBrf83SZAq1x6f+sJQec7pmJbqGOA
         3BuVwbQ0a24B041Il+CXqy1hcEHBzq+zdcGV4H4wrFIs8QsZ1RuXDF546d++w4a8Uprh
         nxoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955788; x=1798560588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=VH4kHn/exWryd0dCh/iMghGHMShcWDtiZDHbTdOAZ3tT1A5nj4QuScKSCknTG9pP32
         tRACO+iSnbxkWfK72UGqn6GxalBqFtSoh3FT6AE/30disksIrqgg0Mhk90rAMZJJKyVy
         KETBiqW/Y4zNUFneEcFHuHqn8514L9Wjz4a10TcUqRcH5ogEzoIIi6S4w+ELosRKiIrQ
         jFg0KVEMe3fkz8PHvlL6j4MWZtXeJ765GGUWNZVtCLNQr0KoHDLj+bLS9R2+LYT7r9Jy
         /Z1ojWnvmkQcaRweeYOrCfaRWEHxw/QLybE3uVMMQ3FH68ViCeImi7vPTvBedKZ/hI27
         ijvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955788; x=1798560588;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=x7OOZqNGPjJ97NfK5krlY5yeF8bgj4xp3haBPLI0eCG7P/yKYTUvirJmhRebZ5uZiB
         6rICbTz/jTuMVTnpVCg3hHIKHk04z1Q5GqfT/pf4O83tlt5wsddLlBTFKoKugIzwfZeR
         HHQuuLCu32vrnUuPhDIAiHnWEeYkCKE5luUCsvRHS5hO4M92E+P/yWraWeWj+MFuT9tZ
         ag4y8QStz7dmPAzMzWyaAnyKuMLZJ6Ur8q9BXMpFbsLYd/syPbUZ17ee2SMYmxIvUN2V
         9C5i3Jq99t9KQUrcmFf+QqJouCtBu6besjEnLcPv8JrEcEmUJHO4dR/fssQhXXEdBhTy
         /sqg==
X-Forwarded-Encrypted: i=1; AL+hErHqmnyb2Gk3d2z9bsHG6DtPOzTQ5bclOsaP+oCgkRKsGQgzhR3vpv8a6da66Qq4Af3dle+ABbFK1hhTswA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6BdVAXhsw3sfeUTVkEotsPKgsj3N+uoZOdnVKgYrwq4CJVOxv
	QqT7rdNUaE2Hr6xveGJpNi8yWmEAr+MzsarJtuEYgVQ+khnNeD1g9R+alONd8iI+5bo7AbNqY28
	CrXGmOmIyHQ21rQWsQnzTsbT/A49gUsg=
X-Gm-Gg: AZFdTZcCpplJOc3Ue0kGLjDRp24JZ+qNn3VpWXxNwSzNOf5iUxkt5wd+w15YOOm/51p
	oRIfmYXHORo8bj6ZqwzSfJAuDIuon95CyxknO3AE17rctj1OI3hzZL/vn8rckATc4TvfMAKzw6Q
	BeZe8erC0eWzzKOPIAtU5jb2dXWwXNp02zM42Mr+DEfTR23d9QvRhxt0j4YpQfWRwOboDpN0gVk
	Lr8Os1qzoZvZS3yEaY6vFeaa66DCGhY90IChB4i/4CGswmbbf37GGETgdQ70tLQDtszo3pwfQko
	CMYkFBpE5ET0707klTFQ+XnX1vq2KiRWwHnWJy7KUNiw6fN/iwkXuPNkfVR7ytKo0qiSDSsx+41
	52ZRrYJVgT1tRrOvc83XRUnkCWsTyIVwtcM/ch/I4hwowz7fTVLaYAySM
X-Received: by 2002:a05:6820:2916:b0:71b:b200:2697 with SMTP id
 006d021491bc7-73ac49a28ebmr1875102eaf.24.1797955787254; Tue, 22 Dec 2026
 08:09:47 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:45 -0800
In-Reply-To: <20261221-passionate-gifted-beluga-4eeac0@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com> <20261221-passionate-gifted-beluga-4eeac0@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:45 -0800
X-Gm-Features: Aa3M54rD2SEO9EMWVMD5ZIw_xSOvFTMnUil5N9ojiehIIZlypP4Z_8A2ujzWdlI
Message-ID: <CANiBRxcKrZ0qFSCTeJdinhi5MvExDLMHxkrRSVuhEiZ3h60Myg@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should explain WHY. I think none of the existing drivers did that
> way...

On S2MPB02, both bucks and BB1 (B1CTRL1, B2CTRL1 and BB1CTRL1) use a
two-bit enable field in bits [7:6]. A nonzero value can select
external control by PWREN. Disabling the regulator clears both bits,
so reading the field at the next enable would lose that selection.
The generic enable operation with both mask bits set would force the
rail on, even when PWREN is deasserted during sleep.

That's why I save the initial nonzero setting and restore it on
enable. If the field is zero at probe, there is no previous selection
to restore, so that case uses the software-on value. One known
limitation is that unbinding and re-probing after disabling a rail
loses the cached boot mode and falls back to software-on. This is
based on the register programming model; I haven't verified the sleep
transition on hardware yet.

Best regards,
Jiang Tianyou
