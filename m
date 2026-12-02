Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796173710;
	b=4AFnlfAvXYQH0Z6T3w1VzG0u/FwUcoetjBk8Dac2ynpL0EyHd4JgIu52zd1fvGZYBaQN
	 XWJ3kJFUYbrUdy8w2wNjZ2Sgst/x6l9br32+GO9XGGqOfpU9/QRxE3kHPC1s2VSHVCL/M
	 5hwmzkpyJkFZUo7W2yyvbKASAoepREOgTriatcPk3ZND8cuOzDRRRht2kTifim7+c8GLw
	 alB4hRVvA9hQOjL31JG8/w63TkFMaNjNehg+wasCRiHpUup9rI7WanOlwU9ZwKchPKDCj
	 e6zTiiws57xhm6SDYozTfyjsydn7Ut95HdkymRek+++5EHJ/3rBGZLEYi6pUpTSpSNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
	b=ov74b7XVNWBECakZCpW4S//DEj0EEJ5xKcqD1dW0XpwVGH5WCFiYecm+P8NIW5uljSwZ
	 qA+3noNzCuf6qTPBMQQCe5kOe9eVMdBZgJtZXrCYtGsov7lxd7S2TV/WKRpsKz8/wVjhM
	 bkqcRprwapcyiwiTYoQvznGcAQJHBxzsiH0QmPT8u9Tv0vRoqHx1RuOqHUBSu9iZTtF71
	 D2idMsMB4E1WKFtNenYlJqxEhXOxjbpdXahMA2TxTV6PQ1wjUCY2S4ZS/ekzoOyj+3TtA
	 RbLYinoPeBMurYanZ1fgBCQl72T+fvYBWdThTQgS5vtS2OtHjepAUu6GwVNdoRsqcWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0oXKeVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D731606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D731606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X0oXKeVh
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso8539060e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:08:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796173709; cv=none;
        d=google.com; s=arc-20260327;
        b=rwyciU61PE9e3kr635+UvgLR7CqhV2VxuV1Jn5q9QMH4OYXSaayrOlACPa+I1UOcYt
         BsNvNlGQDhhE3oOf20cKohZD6HpCaf9b+auppfw49jC0L/lbVgrdSw31ClluWqTmnYKS
         cSBV0jPD152KBFDa5jUPhUwhOPkBexIVGEcAsbZxe9Kny267FlHcEC/tBRGUtXCFWM+w
         hpmyUeAT8AP4mlxjE6fgrdJJ1IdCdsIjYEW14wxhABWV69GRnditw/r0mJXBQa9qziCr
         EGdCmYPzSkwuqb0lvAgaZrbmTpEHE9gpwUuwKNXxrKd0uRzzgmud+lfI+8DTzcwGdecB
         vUwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        fh=252/5X07o+Ze1NW9HRssi5IgWYbPY1D7GycOxNzvglo=;
        b=KHMyJ4lcdCCy2zGeyocDnEXL9WiwXSzj3ubJtSAv9qu3IsPM5tlsPgyKXM/S/RbYGx
         Li7JxIkqHW0aTUfumj8IQJvvCihnff7ngi9DTg8BJGF/pGThiicGKCPV9QltqXFyo9lU
         jp4ANZJlh+9Vk77BmZxkpNivDox4KgPvOddOdJrCf4/kiLTzj0w2s+BrITwPvL9SFs/C
         G7RGeHHlLmGJzLLEAMwZqqgy8XUw2i+XZc7V2KhL2g6ZqxwCm8L5xXzBhnRXT3ElM0R7
         yTzpUdrEei2L25oWcxHDHM1tMhLKGXLZtWhQi0C3XGqMiHhJPXPbU2UfAQ43KlEQzJZt
         t3/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796173709; x=1796778509; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        b=X0oXKeVhaKkH5Zay55apYMRsSTWMByqIRx8YOsldYKrhgKDj9mGnBqpkFgBtPbkrHp
         no5WIXjzOiWzf4PGWxU7s7XYuI3O/Bst0MDh3pMJUSjsxnQyzkY/QXnYmGjlUXOVdklJ
         LJ99FLM1wg64QxJ929kP/rXPAul0gZbA8gm2x6g34wTmsoPLQoLXa/vTebNH2oXlHkMJ
         SKiyUnMzJRZCU8ESBT8oaiwJs/NV3LFZPvdKjc2TNj0s8gsJLGkVU1Hf1W6mT+TkbHUr
         mRi6rZmc8m3uuV8OV4R6ndFojgMiIo7/oaInukBl+Qawg7ey/jXHqF9Y3trs3fF5U1RL
         z52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173709; x=1796778509;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84fS81NL2lZR00js5NQjuJkhGytBgbOxQSDORLwZXE0=;
        b=uP7vsGiLDX/CTpM0b6lLjrvlhzOLHGtCjIT9u+s6txH1nImY2Q99ICSMHt57vRc/gn
         wCYjkMUR5o2sCVKDHYpQlynmLEx0cTGWIUhdwJbArN4mMmISaMQ8hNjh6WKtSBfhNDGI
         h4CBimF5ItFJUxvNYfPRJnYZq1NUnOPG6F2wU8YwJtfH8q+lap5KcWLBCIOUZdGbWcB/
         vPz+b8qkiffhwKo5DmQ/u/IU5cTKuTisBs5sjn/JRuRy7hrpwTZU33qRrSEhxhfwHw3V
         93r+cBuOdo+S973p6vgQSsgcLPMqGR570XMYZf9iGgtcrMh/Am/aFq/Z8VJbRJy0dULR
         QqDg==
X-Forwarded-Encrypted: i=1; AL+hErGA7lmIgcIslbJiIxeiqGr4PD2VdwcS7rKxjUAs9VpA06MHRlPTXGbeYxgCeqGkX33NKjURScedrGhHHKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VTY6EAKuQrnAPmmHNhPjKMZ8afFdTXDIuismYXrqKFIWLgMg0
	NjZBbT+hN6z43rAb1scZvzJOyjxuEV4z1OSGI6dy/D+TUOiX6OjpQLTQY8DzidjCOy5Zwgg2Aba
	yAklh3YKoY4vz/RI0qdc3ZUrFyCJORplA6FO2qdKO
X-Gm-Gg: AZFdTZeS06sJerB2CvYUJn7ebiCfOVVjF5iAM+HKwesXf4wFhZwtjZorwlgeOgsSl8s
	Nvn4szHAI+ic9XW+3ccBCv9zN+DevxZoJcGR18rfIm8oQ+f8mQMEbgxl1n5LEsO8mU+Q9INcNi8
	3nmEOllYA5obftP2MoYjo1gtF5mPCJCjRVx33c1jLI4LurOV5q56PhGyvJP5PNtUIUFdEBdgK1h
	UkeU4CuPC2Xn51m77DjBtlxaZGNb02Y1w51+bneZaONzeemvsYE7Epg5tYmLAZs1hWAcqDYghci
	Ld18m7Dtj/ORK8sFRYjECCNJ9RmSQT7KNpc5RzD8Vbz1FwlUvDe6K3S19K8as8mKZHzfEVMrvY3
	MQK1bkLQ5/plrwyzowAvT7MP98tDFSiFjFRWgTBbaCJPoF7l0JZ7koVL5x6Jd7lnRV7iUv50xr8
	NBKi4P+091rbCz
X-Received: by 2002:a05:6512:3b08:b0:5c1:b29a:1ba3 with SMTP id
 2adb3069b0e04-5c1bc7d5ce5mr15401686e87.29.1796173708287; Tue, 01 Dec 2026
 17:08:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com>
 <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
In-Reply-To: <CANRwn3S9GxR_qqtjsPHkTkypqwuw5NtD3M80aBN8g1ku0ex=0w@mail.gmail.com>
From: Siarhei Vishniakou <svv@google.com>
Date: Tue, 1 Dec 2026 17:08:12 -0800
X-Gm-Features: Aa3M54oNc8hwt7LJ0w_jH9DKfPo31acsSgvtdweM9ZbZ_P_NUL6-XY0IfPp97RU
Message-ID: <CAKF84v2wFtMh_rDDkXWnoMhRGm4pqXwM98yaTndo9mHgNwph2Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
To: Jason Gerecke <killertofu@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Probably nit-picking but It might make sense to explicitly state that
> the physical ranges [0, 360) and [-180, 180) only apply for hardware
> without a restricted angular range to better dovetail with the next
> statement.
>

Thanks Jason! I agree that the wording is currently vague (and
borderline contradictory).
I will revise the docs to make it clear how a device that doesn't
support the full 360-degree range is supposed to declare this in the
driver.

For now, I'm thinking something along the following lines:
If you support the full range:
    - Resolution is optional
    - Set min/max to match the full revolution, and calculate
resolution appropriately (or set to 0).
    - Rotating past max wraps back to min.
If you only support a portion of the range:
    - Resolution is required
    - Set min / max to the supported range and also specify the resolution.

I will send out a v3 with the corrected docs after Peter has provided
feedback to reduce the churn.
