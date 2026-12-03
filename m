Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311871;
	b=ZuaV7MVM2JDxiBv9ZXg+55yTi/mVj9gF755Bbcm4/vmbBPdSX4jYHm+fcnujjMZE93mz
	 ILM82Ed6ngNXWYs+Kdqj6PLTHxLzhTFGi5DMdNek3HKtYvb/9K4iKYEG4+WVkcp6+aekB
	 WVb9LpmBLyF+B4/+PP2ZjGgN8frrUO85VuH35Ezc93Im4w9R2zkXwdZaZ6xzyVrqkNuc4
	 mUu3fiL1ZPygBgjJhCkerTUf0m8eDGFZ16BYEipp3II3b0SZJJjcEnU2uOAjVj197e6xF
	 epxJ9GyrqLRN9ZUFILSnRifw8C8pYDS1ZJ9ykSmav1sgQvdHl+fdXl09tz3RnjDK71g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
	b=kT+kYhpX8s6P6bmtDF93WLcw8D1BmL2buAIMZLvi0/PMgorSl4rwdTQRCcwG99WK6/OQ
	 VdTkYgLALIQTscN0ixfI3Wuc+Yrj1g2utwTp7GjtInQvYeliNaheG5/gYvU7YpdDG1gFr
	 xhIMCB4XtIGHrjYmnmjmPA5bapo8xBldZYyMILDpy3dMaazGvg3onr4lOHuRRqM87J/zs
	 A2nfkS2tuI9k9AnAXJ5lke0Vw7TpXPi/jnGg+Vb2Bhc9ZI4spcAd9NXwGTmbURaAD34z5
	 hEvF1ZznpLPaoYifqY2pBZHExP9X0j2s6QaEdTeNohw/BrGDQkM8N3UqvH2QAbgIw0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P002e9+s;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420FE606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 420FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=P002e9+s
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso135929365e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311869; x=1796916669; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=P002e9+seK3kKdXpY/d35W6oXYu96F31zz3HnKwhfXgEW/AbNkj4S1pkRr9UydjTct
         F/bEgn5rdP8EKut6DDm4QSr8bys2Bnn/a/t3Uu0Ll3j5C1FE+9yQuN83dx1IxptQkeCq
         KVp+WNSP15c08y7k6QaGcMPldSfB0yUorXG0aE3uwhEkrO1DfNOO/o5uaMWEX+TxUQ3k
         9cUZasvrLG8qsb5ypSI7O1/AgQOf+ZP8sPUA9UIyX3B7l/jiu1kYN43Wa0VjUoNOGJKT
         9iHWbJARWTEYKFNJnoElAEJr8Wdo+wCXPGy+ZDK1PysSoMGvYY32AWKhnWiCLtWeByL4
         A3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311869; x=1796916669;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=pLLylnv8ee0+LAIX51uRsA7WMAMptJif/cZ+zQ0EFsD6hWCwdo+9T0FLcxWcDG/Mv9
         cBkUdBNaTPeukm17IP38pg69objc+d96/semiJseKLk9z2l6ZOSYPQrOY6tPmtl9xrAl
         n510uLUUEN8iOEMt+ZyIp7xC2FbJMWBbozGnXN+yk03iHki0JrCf6q5c6YaHhaM++X/N
         DEDQ0r7uY1Gr9XwdwblCC1qa4WimEf6W6HyT3UvEIR05Dy06CeyxJIWNQSxumaiKRTem
         DZpoq2KJ3yAFHWB+BpOIalzB9bqRE+InrN6lrHRfkbwDzEb7Qu/4hJq6PLZ4WsmTfdO7
         z5VA==
X-Forwarded-Encrypted: i=1; AL+hErFQT3wzO6xPDphu00ECKMQ3QLYAiP3KVwo5t3Q3oAXWP3rBXYks66mjTys6CWJ/CA9Gu8DSB++Eq0e5kVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jCiOKhn31KKe5w1pJJFOJRLiOCCtIZ83ts4xQmsDCDMWiQp1x
	6iqqoZ0quuXdLj3KJR3+kk63wYk6GFtEKhnvEKutHfUR4S2dFWWBQ8s6lZaA/1nUGic=
X-Gm-Gg: AZFdTZceMV/hH/5AkjpiuyGjKK+3oNy7drK13sHkT9abyRddaBDZUI8cbzNJtgeawST
	prIffNIfB/u/56ohmMTi36OUSa+oa0yQ3hmeCpQ3UFdJDMfVNr+iTPDsIzcKadsEPR+5NOSl5SQ
	M3HX6DPdbXIFwWplQ2SYYyLoMJt+DUs5Z2egIWMK/LbQKzmbwOq3h4n1+vrmOjpveMIpRdCzPx9
	Y3Q8FX3GC0cz4q8wjnpP5tu8k3gNZhbY+q8ujfB4APlxiAlCnfqTOQqgWRQSayOeTQQ3DdQLuVL
	7hiMDxflbWopuhmmPBL//KldfWcR8r0WUFwZdSDa/tGXe4O6LqnsbDbAkUuMf28RH8JblK68oNe
	bWw6V37gKBW8ObglibMQaQgaWI9LA0rhe2MHU8aIGn9JM2Qh0o/Vk+vwSK/ZJXLZUwsHjU6teXF
	zIExr5jb08NY1njzGB3Wzr7gTIf1IshnJzYNmx1KbHZOtxCiVeCMpzttN5DQWC+iZ2/RsT4dwSe
	bdzE0Oy7ogyTXBo6A6XtNk3XPUpxtyEeht8npZQd5NY8vX4ji5q21ZP1p2NT8Dz4TXGNsGDdnMx
	nLea0/XJoodbeLdxq/WU1KrqFPUc/KNhvFYCJMo3Q7bbfiMGqnMkeHb5On1vz61sxrKgMg==
X-Received: by 2002:a05:600c:4689:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbd8f021b1mr96518265e9.26.1796311868581;
        Thu, 03 Dec 2026 07:31:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm91009205e9.14.2026.12.03.07.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:07 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186462.3767986.11395022103142864090.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1281; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4pQBtQyrL4Ien+n4DVVIisDdPXpMKyLpo8BuATMSa0U=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9VqZGxWVafj16G2/OOdUZMqVUr2JLrHCPhm7qh
 j06G490lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCJKbxn+yn7kmytZ2/Cw25lJ
 sLC4vHL7h0sbdu5d8IBl4+JHt1v2yDP8r814ceKz2iQtq+qeA7IsqQdW7d4VcKnhUqhu5q/1P/d
 z8QMA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> When a divider register reads zero, divider_recalc_rate() currently
> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
> the parent rate.
> 
> This behaviour assumes a zero divisor acts as a pass-through, which
> does not apply to all hardware. Some dividers, for example PLL
> pre-dividers on Amlogic SoCs, come out of reset with a zero value
> that does not produce a usable clock. Returning the parent rate
> hides this fault behind an incorrect, plausible value.
> 
> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
> reporting the parent rate, so it cannot represent this hardware
> behaviour.
> 
> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
> is invalid. When this flag is set, recalc_rate() returns 0, making
> the faulty state visible to the clock framework rather than hiding it
> as a pass-through.
> 
> Return -EINVAL when the decoded divisor is zero in
> divider_ro_determine_rate, rather than dividing by zero or reporting
> a rate which does not exist.
>

Suggested-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

Brian, could you let us know what you think about this ?

-- 
Jerome

