Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231692;
	b=2TyHV4m0Q1ugDvLe3iCNhu37vLbVlVwTyIGdaE9UgNjxLbD/MvW2vsRHezggFc1EIzbv
	 aHhkBTuOJ9kInu6f2Jf/qYB+UG1j1PYeO/aYmhjCLK4eAquZq/wginoYSfEfJ5mVz4rPB
	 L/uVScFfeW3WyJ2zINW0OS18PffRtYfuPX7Y26D1NUdsSq82dZd83EYwMTaC3PkywsYWq
	 mnd86c96mvzfnkvcR7q67DHP4/BdMUWrf2J5pk9xjVUsIxRG6hUBQSJ/XlAmn7d4ESkHH
	 64yQ6+PjJHLiwWT6O3vwe8Pqo4k2yj4WWpMUZlbC6NKARNwwrfgThLhWnRqf5KU4xBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
	b=W2sz0pO0r32RMbvpprm62WHMyR4EUv3TnquZ2KSZQNMcgXcFM5sarF9NGlsdgmoagVgy
	 QCBs0bnlx1jYTUgRDyh55u6NbcXZNJgEK+PmZO7LN7r5Qow+G+1j8W4cjvLRL5TEJFKIo
	 n2hngD26D18DWWIiHnA6DeQdH0cSBGrQQIC+KVfGk5UM9uz0aVuGaAZWql9GuBPyeFWCS
	 ihoIqBC08fGZW1cZkLw+X8V8vFHSKaKlr3OT09ZNZwEoTE6VEHlbixIRSEL8P/CyZh5a2
	 suCusm68X7HYo/k7ow+RJb6iWCyHDEsZistH7Nln7PvCSMMJVQHEERmTPFvfK6YaKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpRY+VJk;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C71606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C71606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpRY+VJk
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so1653917a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231691; x=1797836491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
        b=vpRY+VJkj61TEtQxH6Ko2HIs2Lizlg+bk9T+mnPuLTvXdSMWA0RIrTg2BzRI057K6/
         1Iw9KgXlKVPoRnR8QF43K+5u6p3Ar7UdjgbDf1XpIObLY2ziY6Y+teipHeH15ExZIKb7
         SoaLKBvhrn+loLM13Rwb/HO1FwUtEDKcqJ9M08dIe+Kuzx9w+TuF20dK82A1AndZXu8i
         C75bYhMF+dNGYkQQHW9Sc9W512pf/Hx+adrV3kkOOuoRxwYkzXHRbCtuyunXJcdTPDtu
         9ZjZUzx0CGjGnOZ5veB4lwwnEnJ74mZIYdP3drDtk7gILdrFiqzDp8wJA2pvGlzchOzc
         FO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231691; x=1797836491;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
        b=tA04y1jNsfZhKtqVoYyVPHBLM5rJY7eV1q7SQC0PrZpkw6pgWDHscJ82XFVyBW/s7w
         9b+1ots6Zw0tz7S/5IHDsu4ArKdkbDTVf2vKHVMF0RUypGV7veBljlNBBoK6pAx9qnAs
         l+w98NilKcV+10zs+ffPXf2E3oOyZOJ/PAr9b5O82+MpgP5cgf5sSLYRvW9C9wLCZuba
         79Q3NEdANhzauqzJnyD1vjDd3yDP+ycY6JGDma0Nce77HFas71qurt0+DVZn5Nma2w7g
         EwEC/X7sGNlZlVoiN8ypMJBhC9hcwuUtKuV+SbjZpoB+KhZUbmy0i4qSz7+Rb/CEAdHK
         GRAA==
X-Forwarded-Encrypted: i=1; AL+hErFBOHe2GksqDflgObf/5Q2sJOjk1pL4okFyf20zjYvKKi8UMjky5xBQmRrRuRcJMK+WbqoLSU4PpvH2yg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcvUZfFyKcNlYSVckuyWC2+4D9SaCaVZ8ktETt8GOxgzIZNsc0
	D5+wupJYilrHn0+rAaS5d7L+7x0QSmtNZyG+zGCSweDwcNlj6syt7PWL
X-Gm-Gg: AZFdTZcJ3vcgSvhFFQmMRxmrtgTz8xpfGz5kibSrUH4+OfnTspmU4PYILAC/4D/Bshr
	hTYWxBsPn6+TLHryuHnHGOgNQ9A3tD/8ZLQId1rsUPZ3d8nQV2yM0ZrrHHNMKssXo05F23vxC0j
	QwAuuhvUCtMaxQ1fXi8Cn+C7octNPGdEysWT30x/f5Ezknpxtzrh4olNOY3IULP5JAcq4w08IhI
	643Ij6R+vtLnoqoc62qyOMVZK6KVk2KjwsvmIwbfjzu6ZT9J/ylE5r3CqrUUQQhPbT7t2HMSiIu
	sU74P37JJCFXf5cxeGLU/oeZ+yP2eAuwj8FuZtyYaDRm+4GDlk0uxXcllOsxeTS3bNIZsVs5eW/
	LX1pYr3kGUkRUAtTg8x0P0is+uZbhE5eJX7nCs3TH7vXwxBiUgr+2zSZRpQ4IcyEiKR0txORi9g
	h/LsbMc0bebi0IOPJmzRfrgYj8bnqDGvCgM/xdNXFBrKh7a2vj8h0WVYgG/d3n3lx+N0WO4nzF+
	ry8lOPPSbwS1kQjtutiO8g85KTrW3zFP0ejkCS7mf2SdCwZfwmRkBEtYsIkIG/zI4xcqdtAdelX
	EaxHDv4DQzY2lVPW4ldSzNKwWJqLGLUc98eonVYf/wccGpKwFulpmRwjtXGcTWjCzg==
X-Received: by 2002:a05:6402:cd91:b0:6c4:cc13:7f33 with SMTP id 4fb4d7f45d1cf-6c4cc13814amr1010402a12.24.1797231690543;
        Sun, 13 Dec 2026 23:01:30 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97c4sm7467983f8f.29.2026.12.13.23.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:29 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel
Date: Mon, 14 Dec 2026 10:01:27 +0300
Message-ID: <20261214070127.1263971-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
References: <20261214-nt36525-v6-1-3f77e955d590@gmail.com> <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/14/26 02:04, Alexey Minnekhanov wrote:
> Isn't it a bit strange to drop "port" from common "required:" section,
> and leave it required only for nt36672a fammily?

It is a little awkward, agreed. The reason is backward compatibility:
the existing binding made "port" required for every panel it describes,
and I didn't want to relax that for the NT36672A-family panels already
here - that would change their schema for no reason.

The NT36525 on the XCover5 has no OF graph: it's only a child node of
the DSI host, whose binding doesn't require an output port, so it can't
carry a "port". Hence the conditional - keep "port" required for the
existing novatek,nt36672a compatibles, don't require it for the new one.

If the maintainers would rather it be uniform, the alternative is to
drop "port" from the common required: list for the whole family and lean
on panel-common / the DSI host binding, at the cost of loosening the
requirement for the existing panels. Happy to go whichever way
Krzysztof / Rob prefer.

Regards,
Adil
