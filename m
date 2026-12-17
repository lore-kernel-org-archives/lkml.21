Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549606;
	b=YRTidIfChrxVUWnOIQOSq+YgURE95EYkLAl2v5jkH/u19rgWT5gm3dpUtn/NgK1iZavC
	 wlZbd01gvdrvW5oBscyYNUFcwWMObgm7t1wylb8FV9O5wXwSVYm/+pozMDACoXRwOJdg5
	 itk1GeQ8E8kA9MW5ZAh7Lb6Wdhm9F9fvRRkSJipHCvZD4tXy69UGt3g6V0IrKKf5V1XCC
	 i6mpVdMB+v5Svjg8wv+zU9MgMXnH+erpc5GK5BXcdP0ixVVI6ixwhS2zTuhcd2yRLz2gj
	 cgCbVvbW+q8qekyeogSIkWl+ljOoazvwtsKWIHtg64nmgn3awfcp5wXXy6o7Yo+f7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
	b=mSkM82RyktiMM6E04kVlO9XTFx/hP5n3wYyqm2t5so/mxsEcEPiLQEUuU0WNqYUwtgbz
	 h2DLP1UbDTK2AE2PD603y/XWvCp628hDLCTlapRTUhU60RCziuq1pG23ZRO/97fqFgRQZ
	 qhGGFBwfdua1foU+NFkKQzwgRmSQjCyflYxK3PaMhvI7RjZjcJJ5Fp8dRsTuDW36tkfHi
	 3dDaxIggCeYttAbwgeesAra3cj6OYJAXiAT9JbTEklRI8PWYlN6bZQST71ZjQeuXr1Dk6
	 +WYlSmqVosBy2K2hz1ehRa9j5v4KgFzBGpfS/C9a92xoO7DFwZBxLS4YBUT/tVP4yGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="jbJD/Fy3";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED54A606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED54A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jbJD/Fy3
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so620182b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549605; x=1798154405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=jbJD/Fy3R6y1As+Zgf/lyWQbemrHZ4jDXtIPG64rjISckUgS0HzPw9tkcRUfEkSuHe
         YWmTdbdFCekWQCD8EjCOo2k3ngQrgCTMY8lNY5T92MOer5Ica0hDXnE7QhJii2Eckbyd
         zkptEuyOOFm9fUSnrcxClzfGzLEAOhclcBSFhTnJ+HlNMfKOWuq9aS5/z58YluQFuGEm
         HjPmV05MeO9rmmfmgXo2ki5At3DOssK3MuqfTCpdVK6S0v1WtU4SPF0Z5nK5daU4AnHG
         4o9XFgIL/AhPWM8loVRP4j8f/yRLTuhkgftyJAlDvgmKPQ+cnqomVwAFeSSwq1Igun5+
         6UOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549605; x=1798154405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1bwJCfLNy6u+Q3NAuKQog2E+M/vWGqQOQy5cxTlxcs=;
        b=PosRXBSB/87kzPIfZfWzZ7rmq/u7srqndoDic7F0r2M/9tdCYgqqTuveofwxRWOUyM
         D1zJJbY9g+GnYlpoBpvAl8KroCAt8wKvMhqK8cwwmGZbgk9wxV84BiQSaeJHoyPQkS/w
         D+atr7WT3/mJz62hE7tTaQDSdWircmumypYoSP1oLlPDHhyZ7k+LQYju1P0f8ZA8LFIW
         WGg7KgQKRf8omoMBayf/r1NwoL2eIbccV13L16ks38V2Oh5zfU1EnzkGs+8say50Ilbl
         jP5Y2Pt9C5GeplubYqaxX6mfClg0HxLicGIPyxbqC7/uIWMcNZAA7KJ5ffDBOzib0nCk
         4Y8Q==
X-Forwarded-Encrypted: i=1; AL+hErF44Z8dcGUSuWqi8keE2xtlwIOJ2segBVe2eNtonc6aY6Iy7nO4wPmQvCW0UOLFUw7ODLhdj9xpMq+uX54=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtDK1h5JaLKJjt6fRTA6caTqS5vYOhXSgLPeAKqNAon9U9MtU6
	gKeaKPmvexXWEUZQ0NiHoMlCSM+fhDTi5TPRclbqb4BBcMCJmx7wbT33hC8E5/nlv2Y=
X-Gm-Gg: AZFdTZeubYrcsIvU0BisCRWQ1CZBJnYquSXk3jycqQUjwpmKcuL8imUeVG5sE5t0pHE
	2lBpag4ipfClHMRZmoH9xOFpK6z2+nsKwNzv34SSEjoJz452Ql0Vj9LABCtu3J/k2dFQ2WTmKhM
	CRsqAOPXy8+Sl+oehOqHB90RAzKyzOj+NlOWx6DoHwyrAUA/McMrup1qIQ9I4R9EArwNoEUctrq
	zJnhWZmJr5YQ9WDDSZWzhNjiWN8y3/ZmtvnBOaiUj6fFlK7hPLfzzOfahUR5OpgzyJo3UOYMWny
	QwHbOOJGN8do4hEmPMzB3saKtOb/EUSjGK0MuAlTOMStndyuDzBXChvls/fxdSLTWjSnf65w/gl
	D5SFER3QTTuf+cWKJlwOIcgY9Z36dtoQ/Vi96U4GBLEW7N8X/BF36KkpJa0xQtAhRcAfUXaM2A/
	Gfn8YO8QQrl7b6V90QcQNP5NFom22GTM/Z6IgoCjfsRFURxPpNp1HMxiAn19vRg0ESpBi7ySW1p
	MA2yaGtwfop8LSl190SFKwsjJ4AeSjdUjvSwGHNe1XJ+SapB664wTyXo5wKPZBmiVee//c9kMAe
	ITy4Pre68mu5Xm3rl7rX7RSlBOK/gMbLp8Qtg5VRZ8ZlTM/tN6srQeHkhqE6tUktwk2YqyVGsNr
	YTkfknpfpnOHgv+Rk+iV93tX8YIhQvZDxOZUtIHBgfO5aVnUmK64mqghe
X-Received: by 2002:a05:6a00:9083:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f210f03326mr2854313b3a.52.1797549605177;
        Thu, 17 Dec 2026 15:20:05 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f9csm9573332b3a.31.2026.12.17.15.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Corey Minyard <corey@minyard.net>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Thu, 17 Dec 2026 23:20:04 +0000
Message-ID: <20261217232004.2324746-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261213005230.3679794-1-william@wkennington.com>
References: <20261213005230.3679794-1-william@wkennington.com>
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

Hi Avi, Tomer, and Tali,

Gentle ping on this resend in case you have an NPCM7xx or NPCM8xx board
handy to review or test it (upstream npcm8xx doesn't have the lpc_kcs
node yet, though the same sizing applies downstream).

Thanks,
William
