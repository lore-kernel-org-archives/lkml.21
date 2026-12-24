Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090017;
	b=X/i1C9MbiRTT6QVdlxLY6DKLb6RDtbwLqCG215PNkGXUR4kwuKQJDWbl4liSvwdh6BnY
	 iHeRBZx+e5LG2hi9NLxelO/uFzwVh1M6ldaga6GA6KpQaEJG1fda1cKG95OzU5RZn7cK8
	 Hjxe4GyHocUOy2lCv650QxDXCqO8LyAj2AvFKjrUoCbQMTgC+NpVFiL0Z2y1FJJOOlCRm
	 2qjAxpUrsm7e5AgbKEXW59+6vuTrFRqG0ZAhVGljBwY0nZVrPoqQlCXWefFlGWK5GfJSm
	 LQWxMMHrks97iGwAWgRVG2lTc76L7xucFI1miqx/cGrwCczV17zXwl4E8muyjRcHHvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
	b=BlklQ+7yhHA5wJhwRZDIv+ptgpcE8JJJVbvlusGniU9m6CEQ5UAKnuzVNkgP31WuIbN6
	 sZLwOlI4nl/P3DzG9NzzDnOQTrW5f0GPjbntyf4pATMR8+iNg1IExBt10kk+ire0DG7Jf
	 k5OAYLQ1Pr4P7SdwHjinCNmr5hRHy6Os+ssnqGd9Fh59C9QbcKHGcGKQsTRt+D4n75djq
	 OWa5Gc9qJHuXi1E/E1/fNSveQ3a9KkuXq/3YlukUPskJ2uVmQU/M2sIwRODWp6PYV/07d
	 /Dg5sTdZtgllnc0HjEK3ycW2hT6TGzD+lzrws2YwikGz9aj8KEm8Zv3He6pWrJ4ip6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2XHBtXj;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AE3606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AE3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2XHBtXj
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso5021098eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090016; x=1798694816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
        b=R2XHBtXj5QAKGFa5mp8gaC15w6Nhp8AXixK8jrPeZOfnaBQ+24v2m85Q3QVvTKLmEJ
         BdtQsuaFT1nEk3VOl/mJDXj8v6pMCN3gvbZx89c5z2ySRZXsCP2GUn0kWvNghalGsnPG
         ilaEIcHDs3gP2y2Bh0fWNUqbweoqpV2sveM1ifrQ3LE/lBjI6rWIXy9B0QpijpRTJCze
         gUSufFH8bWbzragg24BInrk2vPJAOHInWmr6qgL+NTblPa3OBDOF3uuvIJuEx59WtE8o
         Z8Kg/2ABdjSwmjGC3l0AM+L/VOGjxD952nKLN1L2TXSAwsFtloe14EnbJAJvfHcw1K51
         CaoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090016; x=1798694816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
        b=KNJN1b4ZQtPI9RPn/lx5eWfBoBlkajMxVyR4V+ozcJJtIHZ/lCXB1o/NVWSHn11af0
         ud696gxDqu1OSeL4437CfopOqj7VKDJt6ODwI8etartXlkYPexjogdyB4j0GEgItbULR
         XwMjwrmcYcqFGZdoUlhB+RN7VMFT0iMUY7CazsugtjeUm2ay86uQ6XHUdSmiptWg88lB
         m5zwK5zE+gvJ+WxlNPRbESKZgc8DDtrFTNL55Vnq+nMqfuNBN1mEdKVuD5RXNdBgsxLM
         ZKzagKd3XxF9q8NN5KIoUpLLHBkkz34QQRrA8S5IKaDXH4gBx15tN9orwyKjHVyYR6v3
         YPBg==
X-Forwarded-Encrypted: i=1; AL+hErHj6FRzPoH2jp0wI41s7FRL1ZRX5Y31u+AQs6q5gHrXwFREe7bEobvs6MmF/KykJNGJz+4HmKA5eEz1cho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr/PSSO4opCzphJZF1f0US4D/dThP0NpmpCZ+xUU7CXNTN1pc8
	NxFOvQdjCoHtGWa8i6YbIdDGRYf/+LcYwGH1u0hWfqKUSiEW4qXlx4BA
X-Gm-Gg: AZFdTZfXgKooZ+80UhN9PGvUM8e7dOfwC5UTIUmsIV7cMyL0IEpjkcb+1x7B02uD+CH
	glTDucsN3yZa6eT07bo8cGLc/Gd2JP6YnM/rPMF0lxj/s6a+mL4hgYNtebmiaeF8f8nuVTsbV+r
	GLcJ35QqtziBQ+mpqrY6pCZ9l2RdBRSwz6AYvvzR7UzIxDMk2e2RmWrd5L3upeSwYV8SCDpOzfX
	pbkRlu2pnBwYPx3gmIXqA8OHR47BA5OmwCqDrOXfqTBd1tzwQyjoiS0uIMZa5xaVJzXLLrSGxK8
	cZgWHgOSSqmi72C9Z40RIfUuUjcz5rOQDG3s31Fca68zXqZX0wYO2kT7TCR5N4YgP3dIuyXpSHA
	N1a7n3UZiB/24qwSVemxsOJlYQhqYxTIojfYFEBlL+eGmoPEyVVZr10uYSpf7EXWySa/+jyyQsl
	kBtTuL0x8UOhc6QCs2fHyiKz8AsRTdnbm5lVX/4wV3DYxxoA4okSKoUhTBRYWRXQoBY2Eu6lI3E
	Xi8n/FoTuqt6NR9/vTODIoa0RlMadi0/4/8lT4rMA154E4dFGJ7xevdvWAhkRjZZoPoDkf4Rm1z
	p5yMqZUkwYH0HtbvosgoF7ux4AElG0obLSQokd1ZjStl+HQU4iRoYIC3df2KqXWmD54CNFfpQw1
	DhbSGsG6QBqCayCk=
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr11679610eec.4.1798090016013;
        Wed, 23 Dec 2026 21:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50310071eec.26.2026.12.23.21.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:26:55 -0800 (PST)
Date: Wed, 23 Dec 2026 21:26:53 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: linux-input@vger.kernel.org, hansg@kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator
 properties at probe
Message-ID: <ayys1-Mdc1o_huii@google.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>

Hi Maurizio,

On Thu, Dec 24, 2026 at 03:23:39AM +0100, Maurizio Casciano wrote:
> YB1-X91F/L firmware enumerates both DRV2604 devices without mode,
> library or enable properties. Resolve the Cherryview GPIO provider
> for each actuator and use private properties only when firmware
> does not describe the mode.
> 
> Do this at client probe to cover late adapters and rebinding. Avoid
> modifying a live client or reprobe from the tablet driver. A missing
> GPIO provider cannot interfere with fuel gauge registration.
> 
> Sashiko identified the original registration and removal races.
> OpenAI Codex assisted with the code, tests and description.
> 
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
> This replaces the haptics portion of platform/x86 v4. The earlier
> approach needed to find and reprobe already enumerated devices.
> https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/
> 
> Both DRV2604 devices bound and registered input devices on a
> YB1-X91L running a local Linux 7.4 build. Both used the dummy
> vbat regulator. I did not test vibration or the X91F.

I would prefer not putting system level quirks in the driver and rather
contain them in the platform/board code.

Thanks.

-- 
Dmitry
