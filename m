Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028779;
	b=NSA+8wQPQNMgoDSOi47uOvD3fxXNyT9epd3Z5k0MnGJIRXmldHqqFyyvC3zTkrBpTZAZ
	 ko7+v/O60hVJ/P63QbJpAQJWFLUm2EuysqlTlSVkgv3qQy0UHgmJtFofL6QtFc+d9g7U7
	 q2nZu2AJlLcdU35uJxGyNBBlrRArLr5FKnr8AMZykx/Zuej3QYWlGIiBOmP29Nq0KmlwA
	 TMmFnF1DPoG5zZH9TJ3I/S9eLRBQoJpV21/lP8x1BwrU0PUzQ19WiR8nLdvDaVyycRwng
	 FndXQ2P8ZKycdehGOSeay8vjQU6daEMWIDliUjUGOF/NecbAhlCwuMGQfNB5BSVKM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=t3p8Gy/81+XNNrI6I3IuT9lYeBV8n5Qs4EEBBZax7C8FA1wLGfxznaey0E3gJuLeRNS4
	 e/9UixZd3LKZ4+UwcYfsmXwzvZm90WyDTv9+mjNVZj9RQ5ElQyKQG0ZGOEdSuEQRM+aam
	 x3rHQk6cnh76bIEAgfohRuBZzep27eXN/+MtXjNuJmZAoG5uf2gJ6zXnUGBL/ixPRqelh
	 X/B3ymJDwYTowGb2/v+io3kCAHmSG4akEG/t9mejSXHu7GVbEYisYzsvEi03/TkEl54wg
	 ppeotMUbc+LAM+B4AEHFi7bV9VtItpePTqc8Fr2PdrFkO2bgf+6/ekTTFn/dOkaiFlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvD93+D9;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85694606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85694606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvD93+D9
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso13770347eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028779; x=1796633579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=AvD93+D9RCRwLpEoMejLpFu6aNZN/ssnijPXZNByRVlGvLmCuR4g6ABgVr+9j/F7Iv
         M5rH61VZzklsjTvUzS1BjT5GgAZark3xRyFKCyZuofpFIiitqxDBavozxhsq0iChY6WG
         TZ8+hbo7oRTbhbRcMoigS8TCc4/wTy0V8/0RxV+q2K/AD/qSX5QvhowKu2ni4SGlc1hS
         6/2Vp6FXEsvHhZE8cqy7zYa5pfiBLmd7bloimkdlyv+3irBksLYOzpR5PpJ+WWNHdUmU
         vZjoLe+nO1odFOZh2LfYvxmEDoQCsdeKCETtN+0Km/9PjYZAMX9KaGFj+JnUj6y9dZKP
         VibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028779; x=1796633579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=JSVRRDmXs/64gJns/2vuCR23wA7IqaIhnLrvqvRuI3TCcyCYO+u982Ng8peX+1NL2C
         CIzawz0LqbaKCA4eMIfTIoY9tkKDH0aEkz/pQxfPAnowwUw009BweOcHKjblv52/SE1I
         8KonGpqG9wKLxzkyrcLxuHTxsoZGQ3x+rQKtAg02ZrwOwvCB+DceN47yrxf/VQN7gjvg
         hVRvvAIyi9X51i+gZrP2F+AOOfL9uMDpMIz46zgeuEN40rkSIpsNy7ZN4afnj/+VjJjl
         JYJk9FHB8A8ca3c/ECRX7GjR2WkEnFKV78zobE2GjHcGL5PwEOB0i409gcH3nBuSaGMN
         9GEw==
X-Forwarded-Encrypted: i=1; AL+hErGDJ8YMjtlJ/Qn6q4cfub67PTM9c09u/7vRpLwp3q0eHFWNFsyKmr3UpwAa3yh385J/wrnGqLVC0exJM0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dHsCFuJqnCIAuEZy0zMJtzQdWbBw0QjJV2wKQdm0bDOGJJwIu
	XY5PFHtdPKhVWtMH3RHtfSwtvsy0ssvPfwJQbbVSIAp8FO6n+sSaPd9uPNYoboA=
X-Gm-Gg: AZFdTZcBhGSCQrhMn1niL0w91ARCOnzeNuW6DNUEAQEtWCq9c9Vk4d4XclQofrlcY9d
	vADomC8nRWtOPIX1EHhaYgAdzcj/c3Go6ZlDhHVqBSV6+e760RWdfDkSpQCx3/eDryPTDOvGeZG
	F15ejNmk046iKbISnwHMFFJVnpZzPw5HpZrv3yvh4eaxtV0EWwv4RYWJC18KBxyzwERAANNKiSW
	GNMzrgcNbNDj3A5oKHGmk8eZWZee5xP7yGmjZWwcApdfeTppPtLzcvHc7Q3JCxWyQ/xuP2aXMCk
	7VRHyE2w8/bDSungFul53TWb290XwaFtub36iGqFNhpuzf8Lr+x/qiUnyTH4vjb30axcOral0T0
	5BZNgoJN3oWzlqtLejFWaLL/p8gm1WpXcJ7VjS5uN28rgdzI7jL93TIc9voCZpe92m2Z/Xkne26
	UoPOW7r1DJP3VcYqTvvDPVjf6LKdfpX0rLhIRIibmN5vDaWAcxjDW0WVW0UcM7gC7CMZ0Snqk65
	xB6xBieWTefA6vn0wtCIXDCzxRSQjFClL+7QFC4z2jz6aKFli/gvJ6pN5ORPtW4vUAmDBfDVIA+
	5zWRcvLs0dx1z/N4qaoBKdXv1uX4oYB4sgn3qGfBDQNUEYyLmCwZZq3I7v/cHf+g
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-386fbc1a083mr5697241eec.33.1796028778596;
        Mon, 30 Nov 2026 00:52:58 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm58093977eec.17.2026.11.30.00.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:52:58 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rafael@kernel.org,
	sidemantoine@gmail.com
Subject: Re: [PATCH v3] ACPI: processor: Use Apple-specific methods for P/C-states
Date: Mon, 30 Nov 2026 03:52:51 -0500
Message-ID: <20261130085251.1268-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121215841.1286-1-atharvatiwarilinuxdev@gmail.com>
References: <20261121215841.1286-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva
