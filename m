Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868439;
	b=WEcRjN9rOrRSry7XYGz0P9ny0tm6T+MfKydyFcC4fzqJdgqMcPrv30r9Gpqj4e+wfV/g
	 Y0UoyiQReXokwl0b3t+Gl1rJRw/b9E/t0GHSrbEPqbCMvrArJGmzG7WsLPxDm49GEdH4z
	 i3YEH3Bo95gP9dtseoL9tAEo2qmylP5qvG2FnTl7XCaRoITOYuTGuCNeFjIoGgDo6jyy6
	 +nopPY/TIPHTpLBCP3mF1lQ3w66wl6MrTzJQd8PxEuKlVX9FQETTBfiTPCcFx18vKqEyo
	 wxngDwtPvyWsr4MV59542kznwXFFX+YWkiY4aFndgSgqLcUdL4jJzbTmwynpu4LD04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=SG93wl4mlh6gkJ4BP8hPseQuZfU/AFlLQAOpYtMRzRQ=;
	b=E/Kk+iUsHQhRShQT0uq9FxTQl1KtQ2ES2YrvlaqroQDkIhH/fYbFHPBLP4DWzwBy3GE5
	 +hrAy2Q5cRcNSXEYzf7QAcqrcQhhVEZv3OZ2/Kb5eSZ9MmC0GMlOT8qsH9AuGGL5F5v3a
	 ZoVIQhigbVSBh3taJ1RQivRZ+XlrUXKHN+S5eG7M1T+5fGHc/TylvavKJ6kcqx+1xlyu1
	 Tcq9tjknLmHl8UU+AA1K8BXOck+KTerctj24PN5wRc5p+O7hbUBk/tfuOOFAVSJV8N9Cw
	 JSJm0s4Bo3HmV0j2FFXCJgMpFjfCeyvwy6TBMhieXkQwfGWQV7UeBQQXpC1lXbYYi4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvy8o5Ln;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAC1606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 05:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvy8o5Ln
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so4242289f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 21:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798868436; x=1799473236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SG93wl4mlh6gkJ4BP8hPseQuZfU/AFlLQAOpYtMRzRQ=;
        b=yvy8o5LndCWXq8z2kq528sqO0WmkNidaZ0Vq4f/x4rshiysBPiUtbyo9RuRrruBPEU
         HN9/PrfFcLKDPZDQIpVKBW9mx8yXdKEMsHlJGnqaKvh5Vc/BOo6yJf5Eg+9OI3bDcqze
         aQ2dEpx8fcorzvFXC1MM8c42Lc51a4tC/DTXeTlCsPVYAlZseydMmGRhV8suDe2sua5v
         ZQUja4aUsaxIqRNeSpxNOGm1cKf0WrscoW92l0xuG8i+TKlqpIM6fI5d4H1i3EdxnVui
         IGSBLKte0fcsQGWgAOMAUMb3OhI9OX3J3yU9XRAi9F/oRJqSz5Bcg3AgpQ+RNc7zU71w
         ogIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798868436; x=1799473236;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SG93wl4mlh6gkJ4BP8hPseQuZfU/AFlLQAOpYtMRzRQ=;
        b=mKXwyrEjuLTlLmnL/vzOXksYkRxq1D73xoIPzzWYuvYTXckyqMexvctFNo3Qa8yiLu
         goqo4EPBrHdOiu5l3QyRjJIqW6oKGqT4AAELWMjxzJ82qqMCBzS6KrVf1Bv9OSQWKEmM
         MX27Co35VI5iu710tXw9TtfHSCi/OJS0dARpsdQqqsntjbaXdpx4N8C4hDFHNTVqJzLC
         ypejJ8YSjh5XQSWUUDscfzPGlRWjGmgPWa41f0lW4G91B3C5M9JF6B1WOhSXjPoEXZQw
         aFb/hweuU1W05AOHFNujuBt+7Lk80aZbZMYPYqVfZmsj1IGzj80HJK2VfuWf5Jz8hvwT
         sFdw==
X-Forwarded-Encrypted: i=1; AL+hErHbOtJqgGssGB6NlbaonsaWIUzkeRRT2iKrIDL2HnSjcl5fSMOv4Dg1OSJAAUCRDelJRgVeii9knNrc9ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPFeq5zCj6ntgEiCt4pmSQ1ndWJveGRp6IwSqPOHYVrdjpjqaO
	8mupQ/z/pMTpByHKt+Iwu3RM25JLJC28iPCpktMovh/+Z8J1PYwrgRqA
X-Gm-Gg: AZFdTZcXrN5kqbvgcxw700BbPK3bNQwpjKx6xQ8MfJBngDMC2haLGhgpci2ygFaZHEG
	BJ2SupS7O/cqsaxV0//92xkp5dKo/SLCWGJtK0tkook3+lFPGL8todwkxfLHT9bfDz+AwiuIysB
	hCIxiElUR9SGnKTa7fnb30jOr+2RJc6YgLP+gYPHVP5kN5h3wN6PSdOCfJzQPrh+eqU3x6rBPMa
	PeUUyayawvGQGwFIW4C7FjVeJI9zfPyveE9dDk71g2QzkbbPzic4O2CxOCoIo6c/tXveWvPhXNl
	v0GTAQCM44WdVq1gpD6HQ50i6JLLuIlz+AHOLhBYLy+8DBYE2xJwTR95an4SkqSwNG0qaF3G4bN
	DJn5HXK7sg7HqsYeeYkWw9Ipn9rCf1QeGy3R2OWc+nUVqW+jH8oTjtt1Qo4br86pWSFaqjv58PZ
	VfcNEsnA+MqGQ+tHP6lIlqL/F+BJOjcBWlUzQtJz7y70QHzxkiQSYmCzICMJis00qaaSEMlD7tj
	ZNIyRCQSOSgPZOC6zBZPkpsQ7DqrsF43iJ/LMSGixQV9hXaniuPEptfFHMr6qIQj19agGhtCeQ8
	J1Ebx2r3EvprzcDTjECn6sF8jsqqPzgZSrxLYr8Sr5W0BWIj2jj9Hvc94OlD2gn9GllcRownyFz
	qAlrEnQ==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr36491782f8f.51.1798868436375;
        Fri, 01 Jan 2027 21:40:36 -0800 (PST)
Received: from [10.227.134.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm83642868f8f.50.2027.01.01.21.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:40:35 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Sidharth Saha <ssaha2000@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
References: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
Subject: Re: [PATCH v4 0/3] drm/vkms: Add KUnit tests for packed RGB format
 conversions
Message-Id: <179886843006.28972.13337924872323212732.b4-ty@b4>
Date: Sat, 02 Jan 2027 06:40:30 +0100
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


On Wed, 30 Dec 2026 22:32:58 -0700, Sidharth Saha wrote:
> This series adds KUnit tests for the packed RGB pixel format conversions
> touched by Matheus's series "drm/vkms: support more formats and fix
> RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.
> 
> The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
> argb_u16_to_RGB565 round resulting values") was lost once before in a
> refactor. These tests are meant to keep it, and the new RGB332, BGR233
> and BGR565 conversions, from regressing.
> 
> [...]

Applied, thanks!

[1/3] drm/vkms: Add KUnit tests for packed RGB writeback conversions
      commit: 5ff62ad7544108622c7cee45e0364552426a591e
[2/3] drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversions
      commit: a1b5a33f49f6ee708333f5f254845b8e07bb4bb9
[3/3] drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversions
      commit: 623099c857fa418013d8f56a6e349d217d8892bd

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

