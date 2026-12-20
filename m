Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782941;
	b=w2DHiEeNp/LRCUUpcrhKcf8l2GM9OKam8KrnnGWzBozH7fs5RCl16Ux64TpMJcZcWdAc
	 mk2LjjYD22IhJvHO/hqzww8tKUODDOe5WwCqlKXwKtmb7+MLLQzngwsdKLRIax85+TT6S
	 4ZWLJz8u0ODBIpUjbqym0kUSrzY4vo+LCzbdrGep4YgFa5CrW2EbNsZxSIcF+zZrT833W
	 srZhPjD7uNqJcv1RU6rOQofM8RUpmGdISRHf1YQ2LDPe4oTitbgOj68mCiqDYvChk4GjY
	 0zXoDNm9bYyKJ0iTzhn6NmFfPdngdI9JeQH4PTHpzz5dHGF4p0UsUfhSOEncBh61sPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
	b=EflQ1ww3xiy+zydm8hoKXIN6sy3oK58N3ZEzEcrkRJmVnVFLknPUl7E/kv0k9ke0myMT
	 ErSH/x7xomcNhhymaWpBZtWCqzPXVCeXJLSEJw7qwgXAJzCkBmF8GaaxiRAUeKmHRxa+R
	 4qhOl7fblyY8y3MEW0UunMVJAU1dQ7hONZrMwtygiaL5I+sTf4OUGs09tkxwg9vuapAFc
	 BP+0Z0OqUC4hF7+ik8TMDVHjbvUtTRIc9CYlNthmpGOLAXwQs7typloS2v/I3xX5/MXTB
	 rcq91cAJ5BgK6JhYGjBcU1lGIp9TcXKD6NtrVjeH6nRAuYWokhCUQkmMUQ5jGcYl1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20310606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20310606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glkzrTF8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efdad4c962so12700f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782939; x=1798387739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=glkzrTF8hQjHRf8Z0wNOGC+oudgS/9rSH+VgaZbMFdgaJrEh+TNOhRvWlKJhJ7ggn9
         tBkBwRN7En9fd7Cr4VQKwyOraUhoYwbiHe7cvy0KoiZbZmRTaXWdTTHU6BNKVzbnKR1l
         sFdX7ypzrJYLBFlHU6sEoqMyRNw++ZIfJOfr+cfpO2kzMrJKQL/qgGQ5j6Heq8ZbCTKV
         x2ue0HI0AcZs2JEgydD3Wt/v7LkC2bINw2WuVUIY0Iu0ESD6/0qO+y0rwJhaP5pqO4YK
         bDuuit1Di/Wb63/+vFKPiOfeZLQeP6WzT68WmH4d9XTT+LU+gdXkxK44zQ1m7AvbJUJ1
         uMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782939; x=1798387739;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8jLSCV4sg4oAyZMvKO/ECmTFRVgJYHcpHMVzRmRAOk=;
        b=gqJYKAaJVCkrwviMVcg2TUsvlmiX/H1BfniP8CpvqHn7KXmSaekr4XVKQ0lWeRdscy
         8FkNsfZcMjXjJKQGRONTPSzEAuFJtyVezmOEzNpAG+xoj22OtwHkIEBK7HeqoaS3rlcC
         iijnW8gr34LVLSx904d4U9JjT7C+Z7hjNMdwluwNlKwCSjHlGEY0I/mio1iZE0t59HEB
         emTn8seAR+dGf8vnF7u1/H4FDh3dblMndWZC6kiz/hVLNdLAN+gqCYHkG5Vd0/9zufEB
         mgtYAiKAhQg6ugkhHHkvClNmN1W2RDcovvGtDJB8RMPG+c1szHzHxAnYPMumzrMcIcS0
         VYgw==
X-Forwarded-Encrypted: i=1; AL+hErEsklINDwg/lKQhnRivvZGBv0BwyGt+qoeVgPxlAVk8Df8F98MTx95oSjBFY/rbhl0BWMlgKf4qrNjB42g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsvzS2XdAs9BLRaPX1+RI4pPbeuQ8JRjcsS3NLHfugNNWMp8Zg
	GGw58TS5cYrVlc+k+CM+if9hYXFljhAs9CiEHB1KUWCwTZNus0iwomUW
X-Gm-Gg: AZFdTZc6hmVvVDDamAOWv9PxQy7e30SCVym8Gq7W+HDCS/S4VQoNq5AgwWcMuUcVF2k
	c7Na4qT4jsGz/ia/uYcT4q5JWDuC9+62kGYXGj5H3F4ScH6m15xlQ3yvzV2SIXxCvgw2X4O+u8U
	RShK7YSji7wlT/JnS2cAxN/3JM/Sd6dRu0LXrDwJReEwdaIW0rmZkST6f0L6skbLMouLP94jvKN
	1rawR9O8O7kGHzvUiSzmVMxUBzRusl6xbz0A4hCGa5FfGLdprc+lonWbVWZFXpVCcIM9/bc6oEA
	gaMp3I9CtENI9tAuHGI8yl5uFkld/vTHh3D+ZFauX8LnquLhSGhZ6zZcwy+q4sxphrox9BTn7+1
	XUgG3wrMo1CIbP5GXYX9+GE5J8nlHV3V2ukuniPYBcSyh3WjA1rrBwQl8b/fdneBwP5lJiMmKjr
	8uv0lvMLWcLmvpUXzfRANjJhJckgEuY8hZj6RJDYYhDXuRlksakdNgMHiErYHnUQYyiRDl1KAHT
	SKptUOO7ZyY7bU363OMNdJtp/J5L1BwN6z4y2ShAKs2XZk6/dR86JfB7rhSFqOgvvf0RJJn60Sg
	tI6OHDDZWAUicheXn51TaxOJ0Sxkkn60p56ByPYNrE+t4FrpUNy1SxaMtVxVnuIcjUyogTrTLfD
	ZG96b6VU5gv+vgu18PyZxx1iMEHzwxZ/NBnOl
X-Received: by 2002:a05:6000:454a:b0:4ef:d91d:153e with SMTP id ffacd0b85a97d-4efd91d171bmr643452f8f.6.1797782939017;
        Sun, 20 Dec 2026 08:08:59 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm11048861f8f.48.2026.12.20.08.08.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:08:58 -0800 (PST)
Message-ID: <a0435d6b-ac33-44b7-bb39-93cce8bf983c@gmail.com>
Date: Sun, 20 Dec 2026 18:08:56 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] clk: qcom: Add Camano GCC, RPMh clocks and TCSR
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): gcc-camano, clk-rpmh and the
TCSR clock controller probe; UFS (300 MHz AXI), USB 2.0 and the four
remoteprocs run from these clocks, and the UFS and USB GDSCs switch on.
Suspend to RAM and resume work.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
