Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550383;
	b=YzaUkuUdu5qRzljAolN6o08hAMoPdsXYAZu3M7eGZnjBN78rC+tV6lWj8A/E4llnSSfd
	 4LiLUBiA8JxLs2y3R9anPjnC+2e858l9Ni5oWFeDq/wfoX8PB8zrBBKXwdsG+ZryJ5lq5
	 3WlpVB/EDwVaJUNcWhyi9CUiBzMHPq5fbtIxWiGr71oumoGAK6zi2FeTC1WWMuuv3XMYT
	 tLsOBjfmWUENQpHapWr5FSdTpUhYNWFy5/2892HkBTE1DBEO5r26++qAXdyZiwflsSsz5
	 zQBifmQ/1eonLCDwDZGyLSPsCbzOcmci8Ap1eITa2xsVwZTVyK4w16BOCxqCjMdxq4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
	b=RNsX6sHHw4NccSk+ttaQ4CrOB3Wg46grT3nO9UMFZwCyhyxXUYbLC+PT7uoXnJl+dDNg
	 dl5BDfO3CcMh/C4qAHefwS6qkTG3oPR3+Xhqo1yUYVHRDrxRer0i5LrP61IjtLwuo9umn
	 YPL++wcHd8Dqq6cKO+gAQvjGnd1C/WdbO/+aJFisNcxszkWoTg6aunkZAi1IO6CPX2rHZ
	 Hfc62YNRQhNe5XX5aduFg60oHZCsC+tk3cqqN/JoUCxzO0MLqxuRoJxF7H4sDdxTJB5Of
	 d9ptfxOeBgVvPemP2u7/MOXlEuj2SHqecxWYrPWoBsdablcRjMcztv0rkAqbTUJfiUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PuJBz7O9;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082C1606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PuJBz7O9
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5a81651150so39456066b.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550381; x=1799155181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
        b=PuJBz7O9xgCvru5WHdpo+hoJm0VlDFxdrYtem9tuspMBppZi43Ph3JerdWqqCuDIlD
         Q9Ydv2SyR/4F5OVe5yB9dSot8UO/ENMo64WTRTeI19ldJq9Mno7Q9GLGZNPTvrAn98m7
         P+Co50JZXyUXU6OLvLeAL/Esdun4kMVrWuDgbE2jIl+zmg+oN9dUguAd6GgrWPJRNykG
         gZ4vXG1EqhNGbvHQAK5XTfc1dAe2LB8g05unXBfO/P9qgRF5ZMQPN/G4zzhUnooPU3x1
         4A93tuPKb8rGYNnB7h1Y1Dq9237pP9uBuhCzSfuW3F9sHSrgunHqgy4XF65ypzU2iGbO
         nVWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550381; x=1799155181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+0BWOfqM6e8KIf8miJkK170UKHSrAvqAb+E3r7XUas=;
        b=a1niMibY0KWg7tLBZ2L16kPZRVnEnkwok414A65TPmT97tZpNZ4HTTENoBjQYcZDjp
         omJ+XXHkKXyfa2Tu3rrpDkq3m742Sst7cvqoHarXGYDhG1UOJAnumWphAkZT9dS+tMLb
         6aO6fG/fteydThRUk8r59ilpaR7FrpeK5nCvOClsYjXv3tsiiphlKKNhXk3eWvhPh5+e
         ybw3zW4xiFNlgD1ELz9n/+Uy14BEtkEZ+NOkZEtvrc5Q/WG+Hd+HFUAPoIoUyDo1Y4xD
         0lVg+J2l0lPkdapfbFozDLhtENNgv/UZ+gsiAP7doq+BoCsGDurghKXKLT19VepjAcFl
         NJwQ==
X-Forwarded-Encrypted: i=1; AL+hErECOYI5XZhr0CDO2203eaAXSWJqQBfZP3F/302NbbvY5Jqbd51xUxzpK0KFUJfpkcKkD5hvSUyLpUSQdoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM+6kP6JjiaujbeAIA0J/tDTQLK4n2qbgZBDFohRJs6PY8xBMH
	d7O6BZRuqp6O/Pl9Cmxruq9FFYwJE/fzRnxXVAEOOS1xL8m3wWk+cb/afVP7NBC6wQ==
X-Gm-Gg: AZFdTZctiJVeHhbERPPwn+9rK/FV8tLgHN63zGZ1iQG8x2fPk+DWhSljfOMHaekJMXp
	bCodUoUzchrDrUGKMmBE+h5zXEGx0KJ3AZD3+Rjdpk0fiU0q/7TvTWpHYIVetvvpY5vyhJT13rV
	TG1/YrKGnlFOUgSv9z5FKNuARS1bTZsJInSGhjzMuePk1Ccpjb0wj/QGKFF3yBOvmxLWEogzxhe
	70Sp5pJ50w6H0xH9rG+vagKtZsq9r5nQlW0PeS7/pkIHd4BX+/tQe7mLbNEJ35cJJ1xa0mmulJt
	zjYIgKUpYTLn7SK/QiS6eqo/jEeAMRp8h+e8B3/y9n8J/+HTDfidJYgz0PKwi8XIbxqHZlYqLUL
	JgfGI5u8GqcN+CMPhdomVhxfN7UmNlb6ksMlXJf3lR/j97Ic4nZyNL0KbFgM4kg+LWHByZtC/X8
	b4wGQoc3xHGA2j5Ynbiy6Gj0S0uRs6crnw1QsDn6mCF7lGFDFVlHBs/k/Zpfxl5KN4eUzyqHdSq
	6NZD00UYd96iCAP3koF3lj0MA//VRk7X/D5J5UH1pF/VQn6CRZkFlh8pD44y/ipBF2aIZaqiPH5
	piV7Up313LPBQNdOyB5U4fojqSrYpYXE3AFtM0U1XDvCtiFZdr70u6wtFSDioNVjuhUy3sqEsn3
	GoTXI4Su7kWPBx74H/Vhw3y8bOxyz3Ng5HG4I3hkUwjEEKc0/uHEt2OUhi9y/Nhk8NUfWLxKc5k
	R6jYHoMkhw8UqWwbG4XLjei9JCkSCEPFlM71EOJ5j3WAfaXlhnZXewI+46rpu0v9DrTXR133JEF
	w6pKwoeRLN7faYM1TvD4w9CxBzGH5XNBIud9ibwjpvM6zPmmAeBx0EB1a3/hsmi8u9cN17fKun/
	/U0rpYhr0EMcWyOuXS+TNUr+DAmI3ccRhEShynNSilXpFZaZT/7cNhPdv7FD1J33
X-Received: by 2002:a17:907:1611:b0:c59:9a63:a192 with SMTP id a640c23a62f3a-c59ea5e34edmr1269576366b.4.1798550381132;
        Tue, 29 Dec 2026 05:19:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm868157066b.57.2026.12.29.05.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	jacek.anaszewski@gmail.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Date: Tue, 29 Dec 2026 14:19:38 +0100
Message-ID: <20261229131938.6731-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229-cooperative-competent-ibis-f03c09@quoll>
References: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de> <20261229-accomplished-wine-clam-dc368c@quoll> <20261229-cooperative-competent-ibis-f03c09@quoll>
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
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:51:34 +0100, Krzysztof Kozlowski wrote:
> That's a generic name, so where is it documented (in which common
> schema)?

In none, only in leds-lp55xx.yaml for the single LEDs.

On Tue, 29 Dec 2026 09:52:58 +0100, Krzysztof Kozlowski wrote:
> Where is any user of that? We do not add bindings where there are no
> users.

There is none in mainline. I drop this patch, please ignore it.

Julius
