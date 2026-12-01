Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160964;
	b=F2XqWEDXgto2/jCt5nVxlqX253B6AL3sA0ic2fshDrNnVErBYhP3fXzXDgDgEnbhJ4y5
	 EUK/t9FPPlPgqWD8+CIyCFnmyhfVCQxhhP4U74cA8cbu1vjmwl/+l5915iNeDenmfS7kh
	 44o7ujMg+E9FCEQ6ffuqGZwJ2IQL6moTOd4iNkB1s5l07BBIB4s5nQfEjFmwxKKblH/2+
	 U9YC96QfOMPy7MqUIY+DjS64cP1iVvlvoa44EMdKFkLsaPOAjx+HNEmeXtq8YgcUoH+c9
	 OfN8ayJx6UgqQz+zpoPp6PSV6na3ycYk08+J3D92UZTC0wsaZ2bA7ThFZoEPwMi2nxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
	b=sRzplj9ritHRobrYuAUmOmn044821wlkX/IM3NvGDm4/iPC0lFdTK3KGcs92pX3rNJ18
	 QJPMY5IQjsZOSNBRY+3QO4r/YgNYy3Qx4G6ocGQTAXYK06q724NMoY27ThbuuVS2Uoksd
	 cOKXVAIbk5TO0k3EJwt41dPxqCJ1G7bepfCk13xeWckeovc8TTO6MIwiCI9iXxlKRyt7N
	 m1xyevQivIPKGgsbOqjwQqYSWZDCkmESVGVeS8M44C+UeFVgsgNv+bTTZP/beXNUHyaWq
	 KMUijq5tCG7HbfhfyHl5zjoJwWUfiwGC9DEd0MyWIiRKcJr0Y/FV0SdDSbToJRjF8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8qCtlns;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB834606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB834606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8qCtlns
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4b8587b395aso6863006fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160963; x=1796765763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=D8qCtlnsK6ggC3081EcRDep6inoDipH+1EgsBdunBw11rkcTpLa3IKkptYwIoHN2IT
         A/J6krLRd30ydZzBuCSw4BEw8QUVWGnWlDQTgW5dZmpPpQAuItEkcGGFzgWIsBRXrRre
         Jee3aB57/uNnro31gEruh54iUotztQUVTbzNvY+siGHRD+SfJyA1fpHDYn2elMeG+n2k
         tT1k/T73Pns0j+8qVeGPpydB0nc0s8EbETNjg56IykK+xZFCwZdRPlFV7hk33rs7yJay
         res7AUMNywm19J2VZO9d3PUM5kGxiWP0g2Z6y5HKqzkUsgBh5kdalClyCniaEFGy3weq
         3E1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160963; x=1796765763;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/EZuEQKTpB/UnUbxegUcltOgtdCMMVYeW/NwOUZgSA=;
        b=wiDMM8orAD5Jyix9PMH4cTLrCp9IP+EKO3Jby5sZ5Awgt9W6pNRAQGhY6Gq1b8mgue
         +EV/uYtrc2ZBpW3kPy/phXgGIBfPICNNhnyH+UJY4SIq0FYDQmYMNcUK09rVwXoSVnKe
         LLd+bVv/RWJRUBvrAIF2Gik9/IlJBoU8yTQxXOElr058L2GH5Fe4xJpFtQbIBjd1VYjY
         mLJ4wcknCve8BAmGk08eOhczsjosOyhYqZXVupkBET0hkC0STPk6Zmm3QWAPq6dU7l7m
         YtSUWOrla7VTYllH8wF4V4vNUJeFGyipYMD/rWUuSmON8dL+bn6bPpBIF6LP50wU4Cwm
         FyWg==
X-Forwarded-Encrypted: i=1; AL+hErHtGS5ZNXvFzsQfVvPhSPKO1gzZvVHQVyKBdyuZsLMYDeriVk12IHgQ1rTrem/WpTGAqfgn3cYHy6/51fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8maOIFEeoxsdB9bnb99Ia4dRmGCYqB/uPKYFovKD21eJGHnLZX
	A6jlRV6XYV7AXqwEtlGl43yZ3BBZJ1xnxuOoiYuXrRNrkybTMMiENZMs
X-Gm-Gg: AZFdTZcG/O+aaOhymbZYCwBP22ZkNZAc6w4emlVljAlSKqG/tQNEwTdo0WF0R/ib8/Y
	So3sR9qAjlHQZ4wS4emjoYdvvsU4zrr+ww5dR2WHNx41v5sqWp2jCOV6ryOJbLV3GHE3Y1n5Oaa
	trHJHmARGJtRr8lTgzRZomaae2y9WzeBMCle1JeHzmD0HECMkylWWSFWoEh2RuYDPl+8jUnmRFQ
	eGqK4nN7HapYBvLjoaF9bruhlWuV7pRD1DR/EgETO8BCRWUHywpMwu5jQjq46lnZvawkdXCES2L
	yJvxxWaDrFpMMa1kyLs+UeNSEa6Zo6zfMjcOpGZluVX1QZvFBsJRpusI9tGmoNsmuGsIN+sRoUV
	rMI3lbpYRz25eBWkMhwbgWmWBQ72OPX8WaNodK8Zt69hwZxskGJykkxogPcsQUP48yFccmouh27
	q+dBBjXG0GZQxYCgHqbKNLn0+SdtUmv4iKJLLUNvjv3ZBWeSWM4G5hFjWHqC3mWttvxWUiL7kcs
	K2N1I1M5OMwCm3RtdeswpiG68TW/bR8nzhkCrweaQFMsQKo+QW0mAs5WXG6aV9dORV16volvYMJ
	RSLXiylH+3hti8HGbxy/1EKFsfad1fZ65aRmPA1h73cYQydqvxlIyW++E6lVdltFYlJPpeo1FwL
	pdCjq
X-Received: by 2002:a05:6870:6784:b0:491:8db3:58bf with SMTP id 586e51a60fabf-4bc7d669954mr33297800fac.8.1796160963025;
        Tue, 01 Dec 2026 13:36:03 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5edc52aasm35468258fac.4.2026.12.01.13.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:36:02 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Tue,  1 Dec 2026 16:35:59 -0500
Message-ID: <20261201-a733-dt-v6-09-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-5@gmail.com> <1jik1ild9n.fsf@starbuckisacylon.baylibre.com> <4c9ea902-24fd-4065-82b7-41d6df43b082@arm.com> <20261127-a733-dt-v6-04-reply@gmail.com> <38206aa3-128a-4a96-b44c-88de8efaff93@arm.com>
Content-Type: text/plain; charset="us-ascii"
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

> While you are at it, can you also adjust the LPDDR5 VDD2L voltage
> range, to match what we discussed on the A7S board?
> So ELDO1 should range from 0.87V to 1.12V, to accommodate the possible
> LPDDR5 VDD2L range.

Yes, v7 sets the A7A ELDO1 (vdd2l) range to 0.87 V - 1.12 V in 5/5,
matching the A7S.

Enzo
