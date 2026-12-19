Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696377;
	b=eqf6c0g+WwqRGToJxWilbJLXE1ZDWL7jueTbU5QFe3AjT2NGH8unXm9Z+Rt89MRaAxW8
	 KhbFLMuJ+3/wqArVbj1RSfIiCmcLIdTt8bjBHHJFFrYUovJfcrqDOKp/JHQnG6FmExV83
	 NL7ZVpSAgm9cC63eWjP++0Xl3cSDPHjx/Ol7G2dHfPz5pgSgJb17Un/HWpHxVyIR2b78X
	 wFyH89cvSf//6JnAF1h5lc4BmTjwSTtB71jLw3bfYNR3uXMCPv1MQ7qEhZXrK/2DoDJzW
	 WGGblRwyLomDvWxSb//ct11oq9rJkqFBLT+J2aKWJQ9DU1iqo3wKRPhgeeP3YnAXzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
	b=Xd4CkmbRUE/KikRA+vcZBcMqe23x3uvQ20ZMbCBNwfuFFJZ079IA5xfRVlmGdtI+s6sI
	 pknVU5tclQcPdSk+lnvuzz0jOAFxhBwbFztzZnp97QhIMZ+uXTsJ5n/Zta/Ka1VIZCfP4
	 cVjQ1IAFoUz9Z7fVuiJ333Ztwb5bfJAP90tEBPgP3mrUPTphEKMqZCMM9kGmClGOO3FKI
	 RlANjgYks/+ji4plhunWXP1QkPmzjevXv6HnbpvXu/YVRjmfY4qFTPYi1a02gn58N9zOj
	 8kvQdr3ZFhAP33FtRyWebypQ3QmKKtsRBY5zOVIYKJLo13a6xPZFVSEoYyoRRDhc0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySWVvBLh;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCEE606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCEE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ySWVvBLh
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3835939c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696376; x=1798301176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=ySWVvBLhf51FgQNgQfNbkWblSmtig6KI0atmmeRFjKyXyIfFomrPzlnq9mCm9uNDRV
         6/K5wbUA+QV+WapdqbSV7tABhJ0rVfmYXhg+7q5WrX85A9d4SV46pW4F8uBFjhHSfUEd
         iuIOZ6+3hNRcwBhknwbJTg8o1AfMO3RJN1PB2kWumqkk310lyEf2e+OHzmR8FaD4pWt5
         O2GUGnQG/Y3gEKhChkaZg1s+6oRWPsN9Yxp3w4qc2L9PpEFMdP1RO3NlVG/DHwf0eZOo
         dRVHSXO1bZ+b3JHRKxgYyQa8Nfi1OZ+BNYisjXd2cU0PNByPOrCfOqIVaarmC+HFIVud
         B9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696376; x=1798301176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn5gR3sGwgD9o/lI0PR6QDzvdR+4gVooCstomEdzWdI=;
        b=k2HR/bPeET1qmcpsBpATOcnfPApew+TJqzhrp07OUD57c/QtjeYxlXHWTGpe1hu414
         dLOaZVbcuN9HYZadDPGTVkkWBr6fx4ROae5uBb81Xee0Ydi6l3xvLApTwf2CDENJ7y45
         HNr/wfFnRkkgnk0iY1LO3bJyJkGLY6MWqHtKLRaMrT+bsSKpDY0LmflLU8gpadM5gp9y
         I5qXMoiQcaqQsR48oY6e9g1HPI2/UHvhy2iLhGaoc+DcgooJ3mrtto/9TQkdtbTOK3oy
         3KXyrqxRkwnhWrf4i5iLzZ7ZyljjhuKlO4t0iX8yA6HdWY5kxGWctEsU/6zQzHMw9xAI
         gxqg==
X-Forwarded-Encrypted: i=1; AL+hErGWfde7Bnb+vpqyC5LFk3qJ1jLo9vi4mg5iZI4byGS0hIBTdRCCsBmnfwMutIrlg5RZqFtNqoOzJUC/dig=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBR2/0OJsf7AZa6msRXnv0oTvkiDlk8wNs/IRx5X3yGDmdPIi5
	nCnOTYmN1oMk+qJzgtdpxkXJyM1vMGORvnskKSBfaAIRcNtR3O4nGcn/
X-Gm-Gg: AZFdTZcG18toF4UZ0cWG9MUq7A3S9cJSOn0paLn492t15yBuogB//aSUwgINVVxj38Z
	UQ45zaF7hooqsSesZwk95K+UNBrcxMWdpLqIxZbfJ9vcfzheL4YaQPAllsoYBToqw3qBUR0AmGs
	c9DToZaK46WO7mMO1F/bKIjcwAbzgkTpsgtqnmH2Ifjt6yuuX2CjtA3R7OBl3iBev9tiWRTAOXj
	K45gItf7fBcraIcCyjEf/NKSUe/c/iLwA7fVlU0UVGcgWLdtQ7VxoaE3se4RML2kAi/0DtqHWp1
	wYaAfaPzmab8bV1izggVfZc7c03nRzul5TcfW5sY4ludl6GFDU23aXNAsRDsWAwBQvTNEzNwBl4
	oqwH8CNP28fpHHfcWIiKXDQDyWIpxlNbyNjcqf7LFUxdO/ueP+4CS0On+shKt7QKnAvehqtrB4w
	gSthsOTy+6bnGr9SV7vNzgrpm/ANGBeKVwAlL4yEkCq3ewwvMKl1eJhD5gHkyF1+M6APCo66P/p
	nvMbbp8DiOMoteZoeIlUZsfmiQCStBydP5tvCLKgmVaytoJUaMzOUjB6CWFTOvXc4qpFJbesaOk
	6S35xwkpnODcJhVOVZrC++PVsYYLtx4fCa54pjItuboYh0MImxpuHFd7dz0YWiYKVdKhHA+61GB
	LLHP1TTwcP2cTBU84W/tc
X-Received: by 2002:a05:7300:1495:b0:36c:a42d:9bc9 with SMTP id 5a478bee46e88-38a9a516990mr2840175eec.25.1797696375889;
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:15 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] mfd: rk8xx-core: keep the PMIC interrupt disabled during system suspend
Date: Sat, 19 Dec 2026 16:05:46 +0000
Message-ID: <20261219160550.2496966-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-2-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Disable the interrupt at the end of rk8xx_suspend() and re-enable it at
> the start of rk8xx_resume().

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
