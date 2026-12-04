Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413312;
	b=gE/48nprYCyZ23nynPFXNdKbqzKpwwQ3VYGpLYjQ8WFVQe6w2/aW+A5sSgRR7/LPCDJt
	 QAyVOX33kKSRxVzBstDqTP1mHmvLyOLMSMkezqH8U3D+IiFgxjTGdAVV1mA5yG4Ik3kKP
	 gU79i7dih3HBlb7F0tRcAC26dTaRXNOJV2PdBq93GAx5WFgBPrHcmGgmOXq/1sfDSqNdY
	 3SjrHejdlA7UCY4AFfuoQGpD9qy0qzAM57OA4DZuVKM70BpC+dcd7uHA65PeHz4IbKXez
	 YR438Z8KCPgBUGSj0Xl4RdybFISDfh9E1XXeh/vLOOS8BnFKU8/KZiMVOwaHjoBElvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
	b=MpXG2+z+apqZzvP4k53Jf3cLMNpVfk6gZ9bV9VzBgp/bifnJeeuzSXb65cuXSYgZ9mdX
	 BiLDa+pUmCD//QgQc2s/dWiTh8cd3Z41eBdGiY+/C7LI/+joPa/zWD62RVGs/gio9H4tR
	 ABJr56Pn0O1zlFTbf2mHCPimKxuvnXQPAc1+CzahU3CsbGix32Wso+bhP00UvwSiy8KYy
	 LWYCZVqujcoC/mStPMsnMm89QAjU8+RhPoYxTlQOJsWgBJ5NK7qlGgfuSNGbqs1Alk143
	 HX+5kKE24CeOldUgsmj3frYAkGTkwVYT2rLSHtn0Zkz3V+BxecfJG0m15N5CBhsSV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B9A606A6A9
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B9A606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so2632995eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=kWd211ZTZNhLNH01DnxYglg3TnM1/RVqNkETtu6/WxmzSnH1KJTLczs6zbQdCnrWDg
         jHKn30D2EBFdw3BLw3ztN9PewjAuhRAxZ65IZwOghBEdNSZEBupp8o2YFra6amXOppvI
         2meHyPYmYmMyF0p7yPm9s+0u0YDz/OAdFHTGPn12HURKXF/B8fqZjgzCBMqj9dZtO3dG
         AQNnaTxxdtzIAGU+8NdW21ZTelBaSL6ridBVIxRjKkssseKrQf6Mtss31Hgq/g4cmtYB
         wiI3UPDAI+CM1Fe+BDjA5QGYF5TzHc34E7vhouL5yBLd9CsWPQ5ID7kSSHUgLv6/XyFQ
         XdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=q3yRTKzgvi3uF0jV1dsAF/frD0liZRDA18u1WaNwR7NEA0r/9ZxCW5OzKpxTBMoQec
         gqBZza6k6pB//oP1kE4FYowgWv5kUzzLqFS5BoY2F9l2sU7RXDsX9UsHB46RAJ3gYqLr
         NS8XtnMhopap67dKmrac4XSBgrUyVfdM1LfJrRmcjjKvWhdQTdsiSclF/tKsbj6+yjvz
         phbWl4hBGnwTdmpdtWw5wi5lTscsPJnzEwkozL1iFAkuYHbStJzmlW0dlKtfvX1qnyP5
         3J5QDSsm3RD9nkvjCWJeMY3LJteRPrC6CMpDR6kQpDyOzKrCWcre1i56uvOMNXftxpP3
         YbfQ==
X-Forwarded-Encrypted: i=1; AL+hErEMTmSDa4AGnjjM03gHAjX+l2o+xBfXBztuXvQ7YIf1XpRLgXv3c9ztQan3ojWY/+Oh/1MRI6clrhQWoR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyj23dXyZWHnSvvXxpFi0ih8KpAYjkk0JO+2I9hOcMIPy2dFTt
	1Yj4pWf2r+UgQ9cS3f1u+BwGI65W1qe/emn7+pUFzCPxaX9EOtfNXHU=
X-Gm-Gg: AZFdTZfvrbXhN0KJOEAe7C9YuyRGLOtoq17hsDI9GaQ++d9qBskxaY9KohhPL2Y7n7t
	QQlyHRcqe+7VaRxzQB7WHzo2LujIdZVOl2DiEXT1PZsHDFs+NsjFHx/drqtl8UJjopc02k96WU1
	ROQKU6uy6dLglKZ0YLO+GUbMX//IdJVQUnBCQ+b+dNrwjvuXA+NLa/NSw9FtcR/Av4MWV2fNbC+
	51ctW8MYMspkRa/9e016i9a/4a02GYHufasPb6uf1Mhlg6O9ors/oBQClzb9AtsspPiizR6DqKp
	PNmN5qfzMhEL3ZYmMidTHZYNN5Ph7X1H2VnDIMIQP8uEx6t82vmbVaWCeaqYD4HZ+6b9Rz1sy2p
	rOvsNJnMdUuIZZhtk+DwIK9smoi2IfFSrglerNWuWLb1/hMsRx9xeqRuEHvziMZBxXFCY1/sI0E
	ZNT1xhNe7KZcoiAvdsqM8PXOzUC9cPE1KOb3a/9kwMGhYtJytzyVSH5jSThyE5SLkP6ryMwYuSS
	D8bigm1Fc5MESoOognUPJBfVhn50kzdeYm4aLBenoACw4BI/tRkt35uS72mzseK9fTLgeGEpfrE
	yGbp8KLQ/+3CwkBvXCeYzDO8QVAtAP7oSxdcoGpDJzi0qsufNgWJ2mDkyScuNA==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dev@deq.rocks,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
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

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).

