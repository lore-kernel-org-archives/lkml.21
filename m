Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=jNQO8yhfVBahpRhIsjMRlO8AW4BIEHDqK/U/Jb5/7Co8EONxLkSn11lP0Am7P45YgDGf
	 6u8DFHO5nPxe5EB8DUrEhkg2XgV+UV3HaAzC8hs2Y8RnhLDsyEgFXuEiQgwS3LEtM8TOJ
	 QDKKrTyMbrvX5zFV1uw5MBmf8XDy3n5O2InsdIOdPBQtwtnpSZG9V1ZFx2eSU9FxdYwDi
	 Jwu4RCaELjeimB56YqDuYJDQe56pEZ3D9JtlI2tI+8d0no5o6z9YZPHzUpV0PjRr3il4W
	 aj/iei7iR2tckZ6hDdR6mml5Bt8A8yEtBfykciqE5PjxpQNZnU5Oa/MKns2YRH+N9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=NPv2SSTsPw+tifGtzNDgGMnEa+j1AdlBqPyLZok919XbJxgEiLXyHIyl0PoctcIExNBD
	 6QBb8EprkoMQkSvoyMHyMEz7VkwY//7hqMy018C8PjZuN9z7xQxepHTq4AUyHZeSqZUQZ
	 ZVNqGBDFqSI2OxI1w87RPsjJoaB1AqDJVM2M68aFy66C0SD/pOkZvUOLpMbe0DE5ZM0ck
	 6/xHujPHfjOUbMH4Q81Kt2eMAVNPeJiHT+a30Z9OHBBSI+X8zZQJ6uDWKiiNxPDx1eE8t
	 ClD2MHJW9iArZH3g9YapZubfqEXDMwgRKCTwInzghWcSgHQkH3kVShlI8yL5FMUa0hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FA3606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FA3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so1927575eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=lfVbmSkrmdrmH0DXvPbG6Nt+GxrsWTltfvZEJ+uJCCArYyc9vGv5O5Vh6Vtuq6UCJs
         LKfR0MIxulKg6/34QrikfgKEg4OWDnUdJNDHIHN0N8e0fLO1hEYp3nNHr9WHVXhoAbrE
         ETvzcAv/DTzxPr6RqFsUZbxhhbkoZUoy79tQzCwL397hj9A/iNAUinkjOyCj33STGN/b
         sQtA7ywRj6pAruopGDQap1LsvlLD7kTiZS1z6eEQnrlruYUNMLqWdRpv2ZU3dwR7eAZi
         OFX8xX8MydUeDmduZ6fWO47YcT1RhyITjsAazKWluq+YJwJJEiR5dYjJqUMG3olKqytt
         WzRw==
X-Forwarded-Encrypted: i=1; AL+hErGYn5Srh1OHgWrvNzECw60gG4yFxY3rbazXRrqY3XcmipHLD1duFKeUV0M8dTyI5jUt4t2Kd7EcnKxKJII=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPw68y8dqF8wVZvcDta9WPUmd+3L1Bs5QVTWBzsUSFnSIj00G2
	b4JXBuISO45X4EBR1UkSwHWgl1I5tLlFBkgxkwOz4iFtZV/UjrNyMxc=
X-Gm-Gg: AZFdTZdMUQ7xb2XGLaCqsg8eyqGZySavpJXRrYxbm8v1F7tFzVPZKAQBqp+XpPrXcnG
	y25DgPwSbarDWodFcodG0u+y/We/NCuyl+sh0TU75aexGnhllFzTZ1jL9N0SOEdMlozmTX8BcsO
	JRfBrB78ugMcUnEk0dUl1BxTBt/CUJJhUaZ+TsadiGSFuXMSETScE4ADyOurKS2EkI9wvJfJLDi
	794+ByCXyy82GuChNeTCmJLIdr7e/o/8ODwB8jmnlNuslWaBlM0aciV3gjOX08McwkdQotn0L5l
	idkl3EjZRAepsj+TCFJnvBKe4qFd7eWAHbKWdGPHvElcDskeeW8DT5v7lA2i7w9GO2TkHjtEfaB
	M+E04nIL4ptlG7UOeUrT4e1XTPQo+qZofNx/XaqUO9dRRh/skjBdrXOBlhv/GaWwqnosYQk7aSM
	+gch5QJhOaXCg125b/4FDCI2lzH3UYrnBxT+8CkSZ2ne6ka3YpB+Z3sXZbNaw0pR6Frmj5kviOK
	/g8QPYhdDFY420YYV1wNAV99vDTqvAldl41nBHImHsZAve7SY1QC2XF55aAnE9QGtdUCqIu4QTZ
	j1+bbGmgGAltq2HKhayF0pT6kSlzNLqxXWr4Bvm4Tw/2KmgIq/q1pE8nZS9LvA==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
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
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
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
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
