Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185461;
	b=clWz/jf3OpJ2wQCuIyCRvLo6mBQIvdZEKZs0JbXVjXgOJPXcoBZa/x9wZLo7E2e4bCYI
	 fmBqJZjcDbluSPJSBPwrOLh9gTl07T+7H49KcVp59KlGtV9bZ0nj23yXW6BmF7N0t9U3X
	 677G0xJwlJACOPwmpsskm6z+4kMX/gYe1Aw7FygWml/HXFnOYhvERjR5GX1HwkA62M0z4
	 EwIrK4DLSbNCi0jRvYnJSDWjDJIBwqRbJPImkxgy3K5U0UTydN+6gk82XpZ/7inMvT3aS
	 8M96fV5CRrokdHyJ3i+kGX1p6fkqQH3he4YxnyPIZY2K5VmaAYgBjeA0eETCNt4StcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
	b=ejGVxx98UfQfjJyPqtGfM5qCuKZfWuHj4smtWAhKC3sqR2iVOrDkWJr/Tj7qCIUJL0mn
	 QcMpNkaAb4FGqH+y9VW+hvNZu01JeMu49iaGeXPtWrgJI1OvfJa8s35Au9l744IowREK9
	 ai8/OQLTVS2sdGnDUOYtcHOWC8pBtyd4xLXPE0S/INA9aarkC3wjOtn5J/TaO8A3/Q5My
	 yrI2n0x2RHO/MtdRLWI9MjadY8Qd5Ss9Vd86EsMEUNGk4mx2G9JKRXXOUWsYzcEs6HwxP
	 slWbMjvhIfMrsZbHO0RxzQshSZIJIiv7dXcIajz4L4Lrl7iUYz61dbCswp2cysAykrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciHFNKSu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203DC606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciHFNKSu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so2002621f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185459; x=1797790259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
        b=ciHFNKSuQ9GKmoLdSuvRAXuU2HGjMgtZHR4eSb7rVCHST7D/wuvX9qyNRJdKD4y1dw
         3NSsRUVRvzNwZSPmsd3IS7wBKd7EMsIjv5M4VitaR82ZTWzHbtJSScjcRm45oB5BTpnq
         dW52vvZrGfCkhv4GEvBiRqKd2ghwPL/aSZoWYzalX6dPna1xhigVL33k1B0G0dvh0gvo
         L6u21QI5BA70+hgBOu743dKQ01FtsffdQe7K6oeHhYdClF1VUUp0siwF903+YqLZUEci
         5XyP7VSD0Xa9XrpDHVn8T2zPo8ExwqYW2RW9JvPov98qIal3K0p57HhgwTsTVQGIE1Aa
         nItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185459; x=1797790259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
        b=sZE7T48zujJxmnLzXf9+KWMpzIsIFhSa3gr0L4YqR8r7pXjU17hrkMPFOH3mC+fTMz
         9mxTBp6H+W24RrsdxELv+BfgdN+zaOvHPMoOJgIJKx2DW8F6WuO4x5UkLlXBqWKHIvwx
         jBtTfN72+WvVQqcKfRhoStC+ufzKq4gDPPPGWcPwJEpCTYZ48sAcsT4m6uhVrtw/JZEv
         d0O7Ey3DgUPyr4s7yeVK9eIkNaDBjzylNLUNpOVcsTIJqEzZX6a79rRJ+63cerickm5s
         cAiA/PE3+yQdmkXpHGvjTxZRbvQpFqqV34KNBrIdyHXRY9nfCkIsLgBmuteETjzlJpYO
         Ojdg==
X-Forwarded-Encrypted: i=1; AL+hErFRHToVT2FOucLlmgCaBLLnCOIb+ml20Xk83u7P8jNEe+WZP3hsTpO7Tk3ifVfP5d+isWvtvDPOTBTV1v8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjrC3EK3najW14YsvFdmDAel5aZpcdeYmAHev2eR31Qp5AZBxE
	j9GxkgbSXiYitMWbAC4kWEmJQHdO96sXkxt3x5AF91zrUWCPzT+vBKfY
X-Gm-Gg: AZFdTZej+uHRm1WjD5/57k8OPYgDAWIJ907B5K0xAJTAA7VDK3TKPE5EhIevwkx+sNw
	I+fb1mfPE97APsYe2HLijKMAIVGQNZPf8WrSIrxdivEOqasI7vBJ4gU1KNN9Lji0XNeXe5BnY4w
	b6Uv2ar7A6bgcbsO2RhE+Ts6L1pOOTj2kniFpeOXihE/9JQQ4U9bKqz66RXKVBgWuwAqXomj1uX
	hyzfLxuHbLC045pvQQYAjRJFqG4+H9faPU8S6PNEYrF3w1kyXOQoF7ahKZMzzCoQ8FumbzDm9yn
	XzSNcKJm+V03YRmVSqnbV4PqxQkHzCHvXYNq8sgvU1885LdnSjrS1lksx9PcEK72pUmQP4mrAYN
	l/KysxExj9lEZKBzERZwIBfcl4+aR8TW3aJ9xCBWqlFwpgW6Jq7wk+HzmxMoEQ9tKfN737V+8XM
	4CvZVlg31TMZzRhkJ2zBlnZNfUJ6awU13wiTFlGHd6Ha+yQh8RDB6pW7S1Una1VaucE8VAGn4dI
	zC3LmQOGHdJLirMW1ZlAagMyPXtTtbxx7rfoCc9IgGwgcto5GoPsYLg44aq5sCp3SHRCrFJxP1D
	p6tNCmZ6dE0N6mwjO9lf20q6txYBYrwcASQPLCRYOYXJXd8T3tE8FnWzAERPl4fXRSZF4Y+r6lq
	eSBtfi3shF/7lK1SI5W18ed7PsD3M0Y27R/FRvCYZ29R8xDNmuSaw7C2ZPsQdLA==
X-Received: by 2002:a5d:5d01:0:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4e55a7d97bdmr7698372f8f.40.1797185459364;
        Sun, 13 Dec 2026 10:10:59 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm4941684f8f.5.2026.12.13.10.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:10:58 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	platform-driver-x86@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Sun, 13 Dec 2026 19:10:57 +0100
Message-ID: <20261213181057.652243-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rong,

I tested the full series on my Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW)
against 7.3.6 (with three small changes for 7.4 APIs), and compile-tested
it with W=1 on review-ilpo-next.

This laptop has no LENOVO_FAN_TEST_DATA and its fan SetFeatureValue() is
a no-op, so I couldn't test the constraint checks in 2/6 or whether pwmX
writes change the actual fan speed.

What worked on 82XW:
- gpu_nv_cpu_boost is exposed (current 0, default 0, min 0, max 20).
- With default parameters, relax_fan_constraint=1 alone, or
  expose_all_fans=1 alone: fan{1,2}_div (100) and fan{1,2}_input (2200 RPM)
  are exposed read-only; fanX_target, pwmX, and pwmX_enable stay hidden.
- With expose_all_fans=1 relax_fan_constraint=1: fan{1,2}_target,
  pwm{1,2} (21 at 2200 RPM), and pwm{1,2}_enable (2) appear; out-of-range
  writes return -EINVAL, and writing pwm1_enable=2 succeeds.
- Sysfs unbind and bind work without issues.

Thanks,
Vladyslav
