Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720131;
	b=1ArI8zEGng4i+JDBn4B8Kb0lob3YhEM1AmsDDfllvYr04rrUkG3qlYnZ6aY99guulmP6
	 XQzIn8xaznsrUj5IAVQ2SRShLOOXLpm5s3YKf6547wIQwVUKwv/ih4hYthnLSqeDTqs1V
	 X6bn6k29ep1OidELnXhhNAoXTMHbzsrrTB7GDLndi6KzrX5+ObcaC0hIAISw5FvRBdQSR
	 wA3DgTDdXD5+gCOdNjgps0yhrTdFMzBcP8CXp8ULEOIMlSb/XmApvjlcR/3BCjmuvLzC7
	 OI7XFQr7sRLuMOPx7yia8tMpLcbiM3pQysn4BnRvn688hVD//3MuILe744QFr8iyf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=CNgFhuDLYZ6Vwmwb/LMLxhx33mV7H5j/M1+XgClzWwVFPUDXk8TJ6PfrT5KeYaaMsFw2
	 y+gS8S5mBFUW6h4326/kc7PClqMVMV+srxTXcNG7shN+EKfQ6tyofbOGMib83NvW0RjyD
	 H6BKJLhXlnUH9jxwvwjlHM5nkKIKBH8C0nv5F/9lCWIiS/YtrgQOp4YR7NVEqmFGmfIvB
	 D6uejdmHJ2cX3vIX3Kiv7vcIGa1yPjsjt2xQoG1krg3sfPjzx0Zz4jqObwIHd6nu93vJq
	 A6bk6caLVA8Qkd670YB7uldblPSIQ+c2vdbavxgjNoXqkMW+ph1zFlsS2tHqCM2LYeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9AF606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9AF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso7682460eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=atVlypaUXtGDuDz+R/XKEmIDgmq+yfLdmylrclRUikkeJggJLCe+XXoN1flCcdU3nX
         Jbmy8KBlAKXOzln/iNws7iZb49A33zLSPOgOdmG9DT3tQfUligtsBWonN+FH+TIha65N
         AXHrZNJ8/JPE+34MrS1s4OWx3+pg8Sk9smsLD+lSY9pNJMgUKEsedBgeyyMMj/xxr5bC
         3b55cJnKnE8LUMlPrOsmg9KsXjM40KtpmDAfGX+upQuwKD2sPuSUi3322lKkmxC2QBbk
         4m9vuEaJeZNs/DUAARxk7S6RRuB8logOEkgKVGkzi8YdxQrcSsrs3Ia9hJXYf3znJJ07
         tUfw==
X-Forwarded-Encrypted: i=1; AL+hErG9tcFBRbn4WmHvvuWMbi2hPMnWuGj9fAFIh0O3QyBQyiEjhwMRmnWjLSZK9gamA3T/Q89f8RSv2D7rlLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uES5lXynx0UKd/6tGjp72fg3suoeTObttasdDhVD3buVZFoKPU9
	OMMmTiEssa6OmlsF7K+LLfOCtDcnBXJNoLmX5xnU1N3PIODB8oS3rxY=
X-Gm-Gg: AZFdTZcChOL/Yv4trBC//EW3L6nn/v23LXHAHNjrziF3FhU47vQEexT5O4en0Fga8w0
	in0aFdnKih/sqc/RuEbkqEcxLLH/5IV3ViO3yMDSZIeXch8AoIsPyZkDFapKSFHdBEoQwd5StsZ
	0X/NNH6+uCdaYMREgrr4pEj0qSrhLrGWS4j8PDgdTS/ORmOORQ1srMtlljW2HYXRTilEaNlErxL
	XMdTgaot2rfIkCk0OgMVrxXZ1/ekZEWEsHeK8j3Q+9idgBqmsa/mCbnXwIyAf1/fEd0HHoWNW3x
	GSRPYlafKCufdZahMWIRdP/LSzWdCKUjs6Wc+fHqbRkzKc0OvYIM7PYGZQK7HkORYNzibRdtet2
	Xg7+hqkShLCsrOs8rGiK5h0rUXmC3X/pc53y94D8gPjYqJT5xIBsHUrDeUBtdf8MgJbT4mo4ylG
	PVQf77n9pFBP0xAYlO/nH61uA7nlGlwrEiVLVcS7BiDfWkauZkLMXPPQHGSxVzVJeg6XVt/5lHv
	EfF5glVRAxoHdIjOI0CF3bA3Lvp9qGn86zFcRE5GdOzuP7ncnzwI0yJcKdUH4jl8682LLF4E8Ha
	P+Q+OenkOMPm+wTk6pQen1ee7FXF57gm07EyZQwGlKyc0n0SsOgvNDJ+O5aPeMG5qw==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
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
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
