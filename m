Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010675;
	b=WPlC/OI5dsMmR2S0jYKubLUVDq9bI/zhP4q6zDUp8Riy2da+o1n2vGj3zWLouxmnmXja
	 H5/iiW+zKo/kLqr3dECK6wp7ENc3Po3Hc+2a9y4DgXqkVk68AZTJVFMnR0pmGvq8Q4yci
	 8kAUUFaaLUUMGYGnSW3+IjIL0TMOECFuK6fhWstZ4G4PZkzuOTF44GCBXWEdoRT8IyeZH
	 eNg+Vy0rocwLKW6LaP6YGQtG+opeaKcBy72maOBK1HEPs9+mln33k0qrn+/eUaU5DHIMD
	 RCKsMGbeXBGVoli2YmzdSSiq6UFD0iQHOu9JaEGRgy8dqi3vKdVoxb+p2ChsGQEKdbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
	b=U5lf6vAv6+h/BuLf0U9zlwWRU0FOeGeEe2hLUtKB0k/IqZ121na6HuQ0EY42HL7BT0Wm
	 nUi2lI56GIIQMrdUfQME+ZiY/qDgqOkY/CpUzc7feYWNrPhJI02j2ZNo4tupewFHMLJxR
	 UUg6YcRuGbg62VFwDkj3FsZp7jOmWvJKkeIXmBuHahwRqCiBsp4GTohrBdGpvQVToo6Ze
	 78AhLBhx01ZJuhclgpH9mNZ39ydBiWY8x14sxGAZyfyOj2GGBDIJQ1/nKtTQHjyvmwIIy
	 Yjaks0U7z99qTM1P5w2bpvfhJiM64PBVWozUuuyLY0KjEPtriX87FyCrX/hifVoBAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QiKf2jzk;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BBD606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BBD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QiKf2jzk
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdece95eca4so468611a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797010674; x=1797615474; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=QiKf2jzkGSdTRwCSx2uwOtDxOWOXi4jFvE+Hv2erQZsfla26csIddNxztwZWhEKfmB
         N9bMhTeq+69UO8G95PqcFpWbl7+84wx4+6BzLmML3XKkDXRXs73q20mqujuHjUXaK9Ra
         2CSEyEphMaFh6L2SKjDNTnfY6KkcqLdwJRecRH6282osqLoxzV93pJoqXvo0RFgfrKzX
         VkunbL7hYvFi0oQYZvNmkn2SWORU/R7Q3XftP7a6bquU73nTLMWOH2wyDs0AuDrla/Fb
         Bn7nr2XZcCtt0B0JsXO6LygfU1YG9jBl1GJriCB9sS1mbJYEWRgIkMTFjh8vC3lCA6I5
         fPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010674; x=1797615474;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bMVlH+/aX2n5dTqP61reRo0SP2AAHj16MIJKHS13gs=;
        b=EbvbTzbnrLFfEpCCi4KVG+a2O5TOOY1VJ7YtFP7KCYwnelJjo03IlZB1QAbOrpgVIR
         lj+PhtbE59TTIcupH8FEM91pXV3eqSjjy2W+gJpp2WPV0M4sAFp680YxVVke6Qk5Cnva
         pwbL7sm1VsbcNc6jTO5c7T7j/Z/XH+5kWusgiTLxSELsa5jMaTdJU4B7YqTEasFqi9qE
         zq5G5UN4soxstmE+flcgNPhYMSOys4sSn0D1Kns5QIgXKjlwYaa3VdcuEIVw9W+sL0ZY
         Up22nowXPbCOHrzFNAtNBbdWFM3STVbtgGZpdJQREYuEONvpb36r8JGPlvcd0L9thdJ0
         D6Tg==
X-Forwarded-Encrypted: i=1; AL+hErE3p48iaEhr+oinR0KD//wjX7AMVzJvo8ogGydeo/pfoU6I3nLb3SrtghVnCquX1zkNQQtnjObmJu8Wv6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWkA33dzb+aIoJdB9LzdTnfXQ/+bB2OMHFLGRuQ5aoRpO+4tCD
	Czkbk4EH8WaIocade6dzDeiqcm1L/kbWJiMnucJJYKdQoTz5RPoQpWjp3BbkV0YZwfA=
X-Gm-Gg: AZFdTZeW+5hXJ12zjHONl9JLwQ/4v1ZOXIUr/dg1EFYWFbyrb8KqxeGvDa1eCn0LAaE
	2YBPIWIlDQGN0yu6mrPrWAi/DASkMkVOAuhcqgVuxLrwH1Or6vpdGjnfwOPjcXL61DBpWI9FziS
	0oKCs9h25r+dOEnohajTDsRLW9YjOI1oV0loof+1ph/HUcYL2rXbTEih2MxkM+v7AZtdNNgODIj
	bpOLdOhxws8k3VcRAcIAMbpVrhnBXb9UlpNZkSGN+BkzoRn29Qg2x/3HojJbhk8k9Spq36WrtfC
	sIITvjqt8DwYRC4nsPIBA6kJRz6UFUeu4VZWon3v7hkVenTH9FpNKtpaCtS66lI+YBfJ3qxSjVB
	SSMLQW7XFebGMzB8hf5oAr8SAtxnGllDdnk93iaHC7oMFst02RvciKNJiT/w0K+D72gj513PJ2+
	fZ/zGHTGv6lDTyWz0RNWvGEBx6tEfJwhCEEOOggMFePyXAmcx1di6n+2C279/3OIFulyjWuMtGV
	q0302Umbo0VEfX641igAgz9BSQvOkMUi7YyASyxRG6BqQpkvYSXSR4rQwsh9pffSe7We6kuVz6F
	Ec1noNfCRYH6ws7w14WJDcRFuvQ2ULB8kV67qf27bGKiMMw=
X-Received: by 2002:a17:90b:4fce:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8ba6e274dmr2479637a91.22.1797010673630;
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bf5542b7sm4625166a91.17.2026.12.11.09.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:37:53 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Jiayu Du <duge1256@gmail.com>,
	srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 09:37:52 -0800
Message-ID: <7h7bhfn2fj.fsf@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Sun, 29 Nov 2026, Jiayu Du <duge1256@gmail.com> wrote:
> This series adds read-only NVMEM access to bank 0 and bank 7 of the
> SpacemiT K3 eFuse controller. These banks contain temperature calibration
> parameters and other configuration data.

Tested on a K3 Pico-ITX on top of riscv for-next (v7.4-rc4-26).  Unlike
Iker's early unit, both banks on this board have data (16 nonzero bytes),
the other banks read back as zeroes, and the contents are identical across
re-reads and an unbind/rebind.  

Tested-by: Kevin Hilman <khilman@baylibre.com> # K3 Pico-ITX

Kevin
