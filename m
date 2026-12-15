Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363650;
	b=WKUDC7DEYuQOvmetbHsQuPQ0loJu9Ft9/y1+ptUG/QuZBtHhpBbaKKw8OwFHPIAZ+jMT
	 fn8+6Yedb1HrwSthYRbwZgE9uQWu99DZiemEq4CjcPPgNkLHsWoi8/wrOy3DgELw+npmR
	 Z8pJlPrVjv/UeY04J9gMVKxJ68gB9MJCpDBAdO4hzo0oLBOjervEiIIszMWXWU4QKyOlf
	 n2yBHwlnMVXu5bGT7xiyQalgZNLoAIjjLp1mqGGFNLcLpgogy+v0H69A1XwlXRuBTail5
	 rBoVlqbSjsd8LpEtXF/eLKdinA/+GQL810T3q75h4e64ciX3zNBCMifNsT0EKyhDarQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
	b=vQw4zjrKG4bLPevyd/F/MA8/GsarovddGBeHD0MLgrbpe+uhmswZeZwCRjEhB/QXXPAw
	 lv25cRC+9v7Qjn+WER2eT1HQ4g63MvGdKzass8pIXcrbO/6vpbkSLSPrkQyaQ/UBDppxt
	 XCvAV74TLaf3EYH3qurg9cH884B0ceQ8pOIJLW9cWbcCGdCsQKL4NB70Mv4cVcCp3uDqW
	 uxd5s7F+6c7uqyAxpU3RwRx4Zn3ePeBlTndxwVRTB9TMGf2/UhOK6QItJ7+w3KyxiizpO
	 F3izVe7GhhFH3Df+VuTphDCUsNpnYKakn2YA482d5ww3TOxDDihpXDH6os1TNLOvOyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=eAmBKobg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492B8606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492B8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=eAmBKobg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so790254f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797363648; x=1797968448; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
        b=eAmBKobg8gwWuHOWKjgJrsE39nq6/3k23uq/FJqdmeDVnara5SxnXlV/tJ3rkRCYM4
         cSNwKG7kDU3Ze0Aw/mZ8BJskN+UoZTee09fmSgWmEAGmzQf+jPHgDIzFdJ9x0CnH1Ltx
         MpneEQDjklxoTpemY/XNkxTMVe/DudUfOgqAc3Z/VPmNvMSGoTGHwlW2R05rdW8shYUO
         W71iidKyln88dEq9m1NU4hx7oQxr1RodjWA/OuJOnmwqcbCJRJn9Yfm/UhTVVG7iksJ9
         FmiwQT8bhVqCSwXO4zhesXFb2WrcAau2skpJYgmml8pyQRTxX5JRR56uTgsoAWEQPkua
         JbWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363648; x=1797968448;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHzAdaGPqbgUDahTRWp3thl8CuSWDwEN9hRBIhuDiy0=;
        b=UlvvYL/qvTt06QQT9ibKK1CzXhhWYaJdcbCmYY7EJ6uHVjoLi+ItnJkSmGzYy+HJ0h
         DpiaQOnlJmQI2f1YkV6XVhmJwY0ek2cy2ztKaXDl1cyU0wLRVQTQS25q0ZfFFp4PNPCB
         sCk5WtZMEgGr/h3V7X7epPelSKxkbdH1UEM+c3GCpSo5Ds1eHso/x7NBzNO/ROabb4V5
         N3/T01wwXWVRBr9MTX+Z8N6bfb3VX43UjHymIGIBz6qSxmXeS4OvlfDGcqot1Gw+H63X
         Ub8L8T4vNkAEQda+if247RaI8cqyf6EV5UAwoua85G/viU7jA1IfDFy/Un0VrZiYyYXj
         hwRg==
X-Forwarded-Encrypted: i=1; AL+hErEosSjtodiufhijkSeAj3Vg9dp2Plhy0QOpBrTsPvxXuCif+3nJPgXq2N2LjK+i47/O/cwJhRY68IKOCzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvtEwMiXyFbvBcWxz1OVIQU6lQ3vypTx1D/QkbkUJKYBTKJ5YZ
	y3xbIiUCnq2rJ7PaNgB9fCa12jS1Og3SWS5P0Ac38BPuaX1eNxLWSkeOFqo8PGYhrw==
X-Gm-Gg: AZFdTZcPnzesD6V18t5HRva8faxQynb4X+0tQ+V0402ZgcPyCPnS0l42hH5VuqyKaB7
	b/ipfCJh8Krn9qbJyJHFqzyVo1I/qMBFjXuADt7db92Mzpv5drzicxg/dWoZw2PfKHjTH0Pk2Bb
	ZsG2RsU9/oyscuTGHrFubFhj76j19iwoec+sa9UYU5rHJcQwYWzyrd2Da+rzJMB7+F0jVLuk3Nq
	jsbk5AwH501r0HoFhf/eJrcwJevB2/0sKEY2OlIfH0F/YQh9t3anpfdyF2t3gV1/gf6yo+ryoZp
	fvlqEOZnhgnec9IMB0V6MAHKWmApMN1m5/Iwe8JLF746Y4k22W6PbYm7gw3fwisaUtrqtJPlz4A
	Xw+P5eRsp0HB3GnIL1REOCCi6Ce0wkpx42pob/694mV4jTjUrq+WbKWS4EOrTldAoXhCAPrCHjq
	7MzyzyJY2IShJYIhXyWcyj6oyASmsrT11WltvQE8trA2zXen4OxiHoxEHBkBQypzFdtB/i8yXAC
	JZ2LlwRAURDMWyCr76YEokghbUbx3FNPKH5DHiGwMhJtOubVcprgWcP9ZrLe6WMH9MEtMXBn+dZ
	+LDFZL0/IeV/UKNsBi7zUJJiVjlSHY3I0HUiDg==
X-Received: by 2002:a5d:59c5:0:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4ea5d18a771mr529112f8f.27.1797363647785;
        Tue, 15 Dec 2026 11:40:47 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm449352f8f.43.2026.12.15.11.40.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:40:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:40:45 +0100
Message-Id: <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>, "Conor Dooley" <conor@kernel.org>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
In-Reply-To: <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>

On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
>> > +  use-ncsi:
>>=20
>> Missing a vendor prefix.
>
> The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
> BMC chipsets using the faraday MAC.
>
> It should probably be made generic within the DT bindings, added to
> ethernet-controller.yaml.

About that, should I move it up to the ethernet-controller.yaml as a part
of this series? My initial thought after the bot mentioned it was to do
that as a separate one (which then also adjust ftgmac100 bindings).

Best,
Michal
