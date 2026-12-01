Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162609;
	b=ZsRNZUzWExudjxf4nrmrpcMxKfJA7eQlIL4gKCRbxhS1RdEC0VYRaNh9Etyv0juJh5oq
	 pJLhSLt5NrOTBuulVOzQX78Ztr9X7it7AylZG/GkpJhpmJUZ/UBQhY8Ydbf0SstJf4hvs
	 UKnyB5xc0mAML6WCk6r70ecoI9TJGfWbM3ZpTnkj4KRJr4pEB4LmcL3z2vyRDWnAsh09l
	 ELxFeHosWkbS73zgo0iS8mzWrMBOKTGl3HLPQ/fsrnHvZcMYwKy+Ylcm4OqjiJHItkvwe
	 OuUTtxXz616vKLal5a3V10FVsaQ0jQxYKNo78zPcDK7zn4GSlGWVVdD0cHX0435VZAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
	b=XfPRzYkiLOa+mJkr1KkxdR5GiPg0WBRelYzB18VWIwZeQKb1dNJNtbfzIynqOcxznfzy
	 /4R3TYMrNOEm+DR2P/uzq0BJLdiCpGl/XbnoCllyQfCDGN1KXHlSV9vJmifAdaCpPBUn/
	 zqScZMEH8FmAW5htCPNxiMrCniJmMw5vo2mqWQ5QMEeUmvO6Oksxz05bPFAMdC0NK+E22
	 cpqrjIvLru309WIMQDrtWohGWHK7yhDE0DzCYH6nKvmf6Fz2TRMy/ZjYwTKELlY/4zjto
	 4bk+iFcOdOsDuZI0x0lHyf/qdh5dzSa5Sq0Hg+/f+Cx+SXEFz0x3frsdWIW40tDTYxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2DYUX13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBCA606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBCA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2DYUX13
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-14394530ec6so8044183c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162608; cv=none;
        d=google.com; s=arc-20260327;
        b=eLgRZalkE9SvkXrURavjtZ3d7ldTOXuNlgF7zmBl+dlJ/gMfRNTuQz9WG2Rv5Xobor
         dUbMgouW6vXc9YtikxPibs3qW3zJiaJ/qVoFMH9FIzTShvdyK9bby8ua1f762OixsJan
         yM2vr+NfibZrUi67mM05f5i1+1YqSh11fB7lttSdks6jBNWZtORs9qKsCWWFQiht9Bfn
         ad5aCWji/H+xEYHX4fAenFtyPWdtbbUaJRSeoHD4K2aVZmP70jCfC+Q7aEfGgsEFyie7
         /Yqp5AQk17CIMy+E1c9rbHBgujP/149Q9xqtslID4Xzy47j1cQ0vhtXfELRu1+nTtvMa
         dKhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        fh=8DK6u0jg1G3aq14G32YcnoYIQOcfxUi9MIWeRCAz89Q=;
        b=nxhJ/URmUQ7CoJ6xAsDeN8wZ+4aAVeIJDBOtW0K+IXFe5+q6qj5wvFqvUYG6u6Hnnp
         GlaoQ9KCspcVbjyM+tuoDB3Td5/Tia52MnSI4hCoRajXd2M1B2wAuAIbDHt12/rZ/kSV
         ntu91vFIivTZ70I0+dLXuQLQUE+IRUa/JxEvpSevwnckDkupjFj2KleuGg2aCL3Cf+bw
         x4kxSpdhRRJ0g1gTMObWN9q4yvdl3m/pKoFQ7KLhWTIkLRYDV2zUvoV3tAQ5Es6zAeFZ
         yglasohh9OG7bIdVUWy3cpR1rYeqipBPJv44Epw9VRxkfYhbl5e1mCYcK/D3+zudHRqZ
         ii7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162608; x=1796767408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=N2DYUX13i5X92nERsjRx/7XDkw7Umbp2Z9wsb42+v41Jcu94uVImbgfMAV3LHmZpSr
         hEsdUXa0GhGX8fo1nRfk2Arrq3/tdt/Lvhs+AYyKcTkZh83lTDOi4L0/yoOuEajD2dHk
         drAnWPG3UbpzfuEsKKPhjCodGK02/OrFlkLpHGExzjxeyWRdc/ictAaoYeD2UA6OU++B
         GrjVWmbii/dMfLT86Wh/UXFJLuT2WZZ6DeRzLWFZuQ7Dkc15ucl7pSh4zr/61VeKu3Uo
         U85ysGbvUWjmqnTQC8W6FCm3xYuNYzY8+J/qMHYx24+Bo0D2LT895/DtWnwHHfu3Vc6e
         y5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162608; x=1796767408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=gBx0NuheN/l2/IpAD2CX2tv0/f0mJOdD0AVm7yCDRrR3N4WyicV4Q169tl8MfoS5+c
         juAtmZ/zu9xFXN/kE/4GuJcvioiM9SU/0zADIutsSW9SmdDKv3sbfL7wHy5XeaY68KAk
         z5yKKGSrH4xDhizVASbD5rXPa9R+Jh2JHNp4UVrK7lKgoHU3ZFlHuvXIXRcRo3QMbHID
         z5lGtAWMmHL2S4OPUkKuG5cDVRlKsARX2HYOAqurZ1y98AYlrLftbjBdl93xGtcWLTd8
         EpvpH1spSAMwSp4gRbmxBsR+kvr+5IPUGsLaltOgcu1sBnHy2jJJWT3w/YjCGyTjEcPM
         UV0g==
X-Forwarded-Encrypted: i=1; AL+hErGWMMRdAKZh95JoiK8yWMWNnqAxbkm2WJf+G1fpn4Dx83DxeQWcMf8edMeTTqgH4GUbf+cEf6Xa9FUmCgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vY2PwtxkNrPtr9op7MyDjAm1tVT0IUncnl9PTe6zJU1evOnYL
	auYa4aho7MgdjFZXSCI+2Gnsg9VKJ8Sf1Op6EjCeZmSYTUVX7lsqT7qjLEUOlPusNVey1pdnafs
	/eoU7VhcGu8Xt1jP2efkParQrdIIK1Ns=
X-Gm-Gg: AZFdTZem5dWsqV/bio2/OzF00wd4rnNGfyZf+UpHt9epZnCDjEsuCrQ1mbFhv1qMcp2
	0Ms1xs2r1j2ssg1KF3Q+GegLFToRCGzQ7dhUWASfDKooei4wQD1uYIxWU3IkZvx2FCMtRAGUtI0
	Js1Sm4ObcdFf1BXNJxcp6gYZkpa7Any+eyfdno5tTiVKKG9TLKs0KZ+rkbJV2lFtWSvuL/cg/2Z
	skpF5F0hTzVurB0ZMiQDvHCzVe6BbaYU2lMuCCMNk9UBMX0ToasTCRDia+C1eGJL5te03DeqVRy
	ff6fDBFh3rpkdaaxv4ywlSfpAzXij9LhiMfX4TQ74LjQjHnowUaX4zafAEBLkP1BqCwD2Tz92Nn
	F0ce/kAI9i1JjwzTz+XlJPeriOgciiAgenQoyPt6y9tC19L401bYiufaMuQ==
X-Received: by 2002:a05:701a:cccb:10b0:179:a1d0:be39 with SMTP id
 a92af1059eb24-1b56b709cfbmr30060755c88.29.1796162607908; Tue, 01 Dec 2026
 14:03:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <20261127-legion-lighting-rfc-v3-2-15c55d9f15b7@gmail.com>
 <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe> <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
In-Reply-To: <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 19:03:16 -0300
X-Gm-Features: Aa3M54pcuijPWfGpFeYww9FXCxL090PFaHvT-kE5wO7EpjdMbsraVtjQI09Fm4I
Message-ID: <CAPKD0HeYwJm2g6Ofh-4VnKLqFm15V4v-fjf0QmBs6rn-KaVofg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] HID: lenovo-legion: Add keyboard backlight driver
 for Legion Gen 10
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Cemin <dcemin@nvidia.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, Aaron Erhardt <aer@tuxedocomputers.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, the v4 link above is wrong. The right one is:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com

Ciro
