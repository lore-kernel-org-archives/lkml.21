Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231685;
	b=MfvhebgzlCpmAUQ5vI4vE+fuDpFGGrC/UPZCfkSh4kIIbwf7CrvA45Q+fZMZ+4mNrCo4
	 6qw8OYjIfTAPL9k8Q9Tj+mz9O9j7fUiPzJC8wFVoBSVjILZF/PyuvkoEiWrCmApuwz90N
	 xKXOUtNlntNHNHAbBTnO/4pt5eeYrCf+UkkRbwvgjp6s22EitTFyZFnU4YcYEJZ3VNxYR
	 MCTpzjR9rS6qiNV94dQ5KFpq/Nng7BokiQ5XgQ15Oho5UTPOEQMBGUDQBVLoM3PpTpaKq
	 gvyY3i8/OyA+y/nnSiVt0ZSEdQ70ndBt7p4tRYZRwy3FhHEow27q39mezsKMdFUa/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
	b=Cl1u6jLhUbmbq5J7efKF/DvKvTVBd/gXpU35ZyVfYejGm7qnCzZ59hnvWmF/iU44mvhO
	 6La1ZwXG9vNZysYx2VDLNQ40vGxmoczzw1rbiH8oM7hLNiZEoufpzMB0lQLIVO5x4B/Wv
	 s7aswt5x10PVsdj19GYdStNLutXgfR9yFblMcfLJ3MPhQVsf9eR0ulws8XEjGk9/gSyZV
	 6C9+6h9lycu9zllGO6VJRx9b7vV/LKfU9/fY6WbLdpSLDPW7z8XO9ENCT1jrGl5NFM88N
	 nYKX9v53e8voTSLlTSex2ozB3XKoTZYvcT1B01dL5sHRE5BpY1UzTYHylQ7nX/jV4JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09CA606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so2269637e87.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231683; x=1797836483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=yRbS26avSM3da2U7GM7seZACs9KKROvYagNp7tW5vgtDSN9JhoifzEtUG8RgXO9XdX
         YBUYqPzNe0NJvjsWi7xUAuYlxr9QGFIETB+TpAjFS5qLF6QJ8BUZJssyZAtVphhFPvhB
         pgHLGmG77lUJvMmh3i5VnRq7Wc2XkK8Zr7wPnZjzG20UKpXPedOSjSPQ1nm7KjV3w4jh
         XC19+MsqqE8MBgLTXMMVwLjFkdTYLB7AGNi2gmRnHYokqKEc6H4FaakEczY2AcikY1Wp
         6bIEitvqZXpU7OWD3z+81Xb1oXSQlL6xl4I2EwcsqUh9xx1YdkFaIITFMkwOmX2zPdtq
         CZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231683; x=1797836483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=jSLS/V0zzz4/iAe4SlMmqUgbbY6puf0VZf4GvC2XfduGQdXNtoH+Ct/3fTiKHsavXO
         dIBzRvDc40Rusa4aZ1p5w8r6/F43dwMN/NMZ8SlIvLNaqtJaQOz3Zo/fiEIz4M/IJLH6
         PoPS+/3zN6y/sIrNINRqPPv6Wcif5uIV9YDFPaVWczOLyVfrRbFkB94Jcb4KW67ZHDaR
         amN7gVWWaYs+Hpwk5DicUpfeO1lSTQmt/zTNweL/u0EUxPkFbn6evucEXsP2+nZtM8xA
         45Z6na2/W1M9g/pn+qusr/Pm03jtY2MoSs2MkmCCTcqzPdCqNgn4NgMi4NNajyyGpa8Q
         GPQA==
X-Forwarded-Encrypted: i=1; AL+hErH259YwYKGsdWI5lJAvAbzoJQXvYIcmxMfS5Tg4W9kLdtq/0hiAmoDgzgbsojLOA4PfzSdcAha595YmsGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbBCZ7d9WcibrBOBedAjICir59+pJ4Ux+QmZOxX4DoHwxfPg6Z
	FMEk3lEaWo/G65jshkiRzYQW2dOm2oIWDKp133J8wVDhasEI4UiLtqkE
X-Gm-Gg: AZFdTZfsln72ntdTcDsBW3sGOxqNcA5b08mGQ8zjznROGjzmnjtqM3tZcpWSwXM/NEA
	5Dqsdt0DttaA+MDqq5OxyE3hgALlletTcTPtwsp3yutPjvvssOePvK+cVVytyTFcdyVk5dlUJax
	K0LzJLBFNbSR5+I1IngyAerJR7vRskXczBKg9wLRwJyGjfhCwwnpjb5RNivLb3u5ksuweDAUoLW
	rFbaFyGokmzMUA20GQoSM3gJirZ4IEwKVzUGm+yrDwMR1sTKhcekKiHXLioa2F2qn9RKZj/+kb+
	3lvlymCMRbkAopXEkGcfBPo3rg1XX0K3RqU2GtVgwmWqnXGD15Q5HJmxI7TziIg8lXFgMzNHElN
	IiEtiMuLxvfD/Dh2f/Rx9KXd+uLBcz6fZQMFfCbFYJ1rBlvxQ5nbJQxN1yO0excVyawinLq25sk
	0ENIb3U1zkySPgm90kPfsiUGlCL7Jze6kjJV3fGXqopAi3fVGz9LZYf645/dX808+Oydbv0Jo6q
	wDI74o4KJN3HzcC0MOFOBbugH0w1zOpcztC5vIB+9GAdXKyDl7AAzAx5k/ormcpqlBS5biGFh09
	p8TTMzFPYF8xuTWXezuOCaVMyoJnYhjQ1ARc/5VTEamhqgPFGcbfTZAgJlCWO4gMvQ==
X-Received: by 2002:ac2:568c:0:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c516081528mr1346951e87.14.1797231682639;
        Sun, 13 Dec 2026 23:01:22 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm8309179f8f.51.2026.12.13.23.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:01:19 +0300
Message-ID: <20261214070119.1263046-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213234732.41342c2a@jic23-hlaptop>
References: <20261213234732.41342c2a@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:47:32 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> I'm curious, why no support for control of the thresholds?

No strong reason beyond keeping the first version minimal. The threshold
and the two hysteresis values are read once at probe from the vendor
setup table (B_PROXCTL3..8) and exposed read-only through
read_event_value(), so userspace can at least see the trip points.

They are writable registers and in the same scale as in_proximity0_raw
(both are the 16-bit CDC value), so adding write_event_value() to set
the rising threshold and the hysteresis is straightforward. I held off
only because there's no datasheet, so I can't state a validated range to
clamp to. If unclamped is acceptable (userspace can already write
nonsense to plenty of event-value knobs), I'll add write support in v6.

Thanks,
Adil
