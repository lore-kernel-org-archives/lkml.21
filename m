Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311873;
	b=5Ofzye7aqrbUDnU9pqGFCl/JRYNS5HvqcRT6Uxj7EDtG/d47TP9jHuE+3c6iH6f1SxLt
	 rzKDd5vRqrtYe1LosuyBFNzhF5QaW+RJDtFordEkeDaF8kD/1edQAMHl8nQVTjAFpyiY7
	 dnh0kSY52uODZjHk0N1lzgkmm6GD81lM1KqTZNJ59pH/IsNy4qrGn2rJsy+2laYoc+NFp
	 A2l7TFdJIhaaC9kaJiVblPuLcmeOrBQgBGT4mbzSsa+IvZoJdUp2qJe2fRRc5lXUUmk4S
	 I5cgR7E6O01rOtDNEseFKNoItOa2DOBRVOxgyNHrUpMHBRlRvJNxUd2iqoJ4J5w+6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
	b=V5A+OdFEc0E/Fm0olgttoIeyw3AtVBHf0qiHlvz1g1QElTeJYb4K3qLfAFTpHnsyJhVp
	 2zIHZ+YW7amwjSZiFAFRGwAcGbCzPpCB4mazQWdHl7hRGK5CT18yj901PACRwY2NPBlyv
	 xosFJIWfKUxZf8fF7C+hn5XVMFxdIl1ZhYo4FYyMGAGb+8ii5PPpWSx8TuNYQwGpA5ws3
	 znQccXUKeeKQ0XZaFu4SG5X+cC9YB5EUwvJ/c9oHGuMg+fW9B6sKb4Ynk0xFhOj3vEA3Q
	 oSx+ivg4Q5c7p5OicVb3kUT/uQddP7RxtJpFj82dK8HXUHffpRXLusDnXpZO9rbG4mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzMVR2e4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D056606A68F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D056606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzMVR2e4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so80989635e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311872; x=1796916672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=mzMVR2e4KMjsUW3i7Agpv5pOVnbZHLPaxAzL5+2oBiWWOfnG4tZL3oBYGKeScpIecg
         iT/czkoN+FnPCgGOaLNyfZGIU1GMXqEa1me6YReWkdZziPbude8wUT++1xcOU7z0jNXi
         33axytTSilbblhqEml0zL2fxfZJKuPeXFak+DtJhmtXKyRReZft11mrmW0j1xX7sf6Lg
         mUoWZLVoes6GzOoQY3sj+2te50E7uZtJCmgl4KOZmxFjOuy1zxQIPWRPeBCFvMoDr0jD
         7cwmtFATvDMuf7or0vP+5dTR7f0w12HtUSekgCtY63W7+RkFtewWw25U45nJMYC/g/pZ
         a6aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311872; x=1796916672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=lJE/ZuPAb34OanY4jPoojoBsNIicM13R73BdvmfNUGd3JGSoSmSSbHwnMy8NOGPvdD
         NU+Z0gzQXkFK58cSKBwNZL9AqcntWWvciLO/8nQeBx0Jvb3RNyQXfMNf3/1TDJHm6qxo
         q8QMruMQcJ1xPDou8yIqrZGRiyw20qIdTcGBb4vtjxxip86dEVVVf3/zI4ordyv5nB7D
         S21VJ68+rn5HL6lDYuDF/eErYmmfZkekQbbcGMp+uQyi+mr8hGKVWTvr3xa4LzqAlKA6
         G1R7yDO1m6NSRhZwRzCGmGpKccdTRiknPKvoZzkHHQD8ZTeV7F5pBkTCYjaCSTImH2AA
         piDQ==
X-Forwarded-Encrypted: i=1; AL+hErHnRMubdxDQCxt6G7WICnY4pVsr5FkBxEXNta+vNhSmHu84sqVae3vQK3LD1u+9T7YMLK/bMPamxOfYnyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PaJW8cFWKcTZ7JhnuKDbB0U0OZkEVIJ1ohuE7Nn4epzDexwKx
	U4EO5FIh/Kjakt+/oEWc8U1QhZlPfLY464KYlVAbiguAwT++azEOMw/2p+r2njqazEU=
X-Gm-Gg: AZFdTZeSDM7L+hQqR9udHFVZMprWCDHLNUlIGdeuWVguspl7z3IX+y9aLThWrHvZ+ix
	6m0zSXiF09OfZd6DJUkhAyVWkZf93L9QwcJPvD4lWVhEECQf4pq9leQKucncSABhURUuwL8CRGb
	kzaFzojHMY03mUkD0IU6VzKHA4wMrthyIWKFrrERJ0jAH0uV3KLuUsGpxiFNOZlcUcHXSl8YGPS
	8qCxpQiXEVBt53/b9KTIaH4aN8GUw3BWWS7e77DfP8jVFU0+gPx0isutrkjjBB0tr5iGpbmJr6w
	ZtdD/NRIEoGkjk2mVgljCfs7tO5k361p5jwKAM20DEfrCjt+NwvgxqxcqKMtsL8O4JFfeS2XVUZ
	XyOJ/mi91sBifrMzlveSdxV7U9Lu+QsHLNhKuKKCxfsdXPBP+OESOxtDQ2dPiVVrGSoTg54r5vK
	WllHKKUCyXXEQBNqZQ516iDnWS/hhTYzqy2Rhv73Z49PSE922/8uYwQHrKOuW0hwtYGZMPKUk4i
	66mgLr9cWqcLrUa9zIprW0H+3YCFiJvlPS0sxbZ67sT7LHisILkODZAU667ApI0cBK2m44QTPzY
	ZZg1l01uMMwnm/YHVuSBl/0Uwr/KnqZXu1mGpEuaZsNfgcN9
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr868273675e9.34.1796311871517;
        Thu, 03 Dec 2026 07:31:11 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm745762755e9.0.2026.12.03.07.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL
 pre-divider as a divider clock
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
In-Reply-To: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.11732721321555681254.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=361; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3qHT/ipBE3Ok6avOj031aSo5KfzY8JvUgmaRJP8g+k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VayvEF/FI5NiA7ojlsQrmZpEbWnO19g/o3uz9NeF
 E0tvJzQUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImUtDAyrI3V5BGXUZnzw63+
 5KwPzGVp9fbGL1ZuWvzawuhUjqtNA8Mfrkdzrfb8bbt7RuLm1Nc/3aWMrh96UrVuM6939N0ioSe
 CDAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On Tue, 01 Dec 2026 16:56:18 +0800, Jian Hu <jian.hu@amlogic.com> wrote:
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

