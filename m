Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305836;
	b=USGqKEYiiqxK3st12ygXE1pcgIMV+fzvZHTjWCnQjHeYHeIK2e2EqcY/uX98GV+ikMST
	 jouUJjqpl3yz/h26lXK3Cb7/MHSCbjNmlIRMjpC9EdsSuZmNoUExnAUmBq/3V3mlHFzJB
	 3gMYlT1cmJOnyVC/HC/PEmyfyIocOU3o9h6SnkwFLXf4zxXool7XB3vFgrAU9fEte/X7+
	 DF5vHcy35b41ydlbhZIB+JevQgccEflSrpk+ZCP6ud4A/aH4s4ZI2Jd+ijKih/7hk1/7J
	 xOOx9MPHaXfao0Y3HFWDDnxeVeho4BP0CeMrrLaHJxNHQv/bM8boyBDc694+wcnihEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=agAGisU+o9HFiG4wxf+w6B3/0lro14k5/dRIw8h0jhY=;
	b=wSrbf68sFD/UrRNNO1IQhALF/L+FSPQTABJx/6HCR6XoS2OHeEru4ZvJLUr52dtEjVgc
	 3GzhtKmX9N1F32CIILCymTrr6jVFlo7sed+NKMB03LqMsz41chRWI3pY1IJG8E//jBD1Y
	 pieXnJZIxi0WlCInqlz0jkd6IfxT+/Gc0AJCB96D72ptOr/kX613/E+7WO6zdu6Brgt3R
	 nX/IHvl47cpqtSFuaDtYczDVXb+zWC8XoVrTTHgYOaqNlER6rGscAvDQVHSuqKOpJOsDV
	 +h5mq5zhI4PVEQ5HFWdb0CLZz0ZO14KTIQSN9Z3Z6whY5jUCOtBIEpqqgE9pYgIH95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxfbZjp0;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A724606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A724606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxfbZjp0
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2382745a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305836; x=1798910636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=agAGisU+o9HFiG4wxf+w6B3/0lro14k5/dRIw8h0jhY=;
        b=xxfbZjp0fRgFOWvBZ1T4rBiYbtCGZI83Yd3BF+OGJGhZq8L+7nxSPtPkviBX1+u1/0
         N1UI1d1IgRZ7Zdr73oSYbg5ZMBEY4t3lOOwTN69K1NpkD4UDMT8a78eX9+ZC4BWIgt0Y
         JAgjqaeMU2S8c2kLhfxaJpgw2SfTiMoTDVebgno5j/ZyIf15/JxuZ4Wqb9O1CgnTe81/
         KpRsZctZ8b/SjAV5CHx41cWZ5TFHD+jRxQz39+zi6ZqlpTy6XVloACsh6UDybNIlRU7l
         q8wpHq91HcCYoyj8zSkRh1UyerZuaTetRceyTO+U+1xYMO5+wCXHyF7BFoRXsKLvLT0g
         Uwvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305836; x=1798910636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=agAGisU+o9HFiG4wxf+w6B3/0lro14k5/dRIw8h0jhY=;
        b=ofiKvmgJ9GVo6tqyYQBU9ataXFpPB1qC5yJSfng+Pgrva1bn3ctJMBl+1/9diZPU68
         o/54/X15XmUuLuUp52XClpwFOeKo3pIIQf+qtKJEqtyjUXBOfLnuTitGiTWapf9V4yQy
         f3fnDPHN/130tOv/3RCcrTvDclQ5J3zIf32cf6fnPUuee/8p/YLKsW4vsQulTfLhEnqJ
         44sm2cpjCwCnPtEqW9v4bDcXraT+Pdk5koQKsr0g4NGbvLFkkTY+2eX+7hlUnR38Tn8u
         LdAMU1kh+8ej5zevn7XVFD9k7jKBX/aZ0hE5k+H7eCnpxcc9Djqepw4hI2qtSW70AV5a
         W9nQ==
X-Forwarded-Encrypted: i=1; AL+hErE11nc8KI0Iw4+lz94ZkDRpSlzw2KDDbyB1h3Xuq59iaiq+U1nbHcXt6orqKt3uUltfZYmzMpAtIWe1CGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0he1bg6DLzlGatyI34ifCjEcy3FTNzqgwDzZVXkGv/k8w9Wox
	0Z8m2bH7A+ZcHR9jFcwUUpk1PE9ZBlcaRm/OWvntU4eXnSqNuCuFW+z3
X-Gm-Gg: AZFdTZcZOH9t1+RR6pM9u5yGs/QqxYRiuPMEAi4wJZZ7xIaxFktyAuE5al0oJcJAdXa
	Wr5toZwuZLJ4mpvd8nItE3GFCwpeIP6AppB9ZlOnasiU/k3MRjbNeGDAGugqLX0qeaJCFER3vA9
	ZQqqY11ub7+fitsgTvYvdJ9q0WKJbTAw+1aeWGWqDC1183F+F2bs9DppQOvqMXGDTPJWhOhEpw2
	MHsbwA3yPy5yNWK7guvC1I+ZotRCOjvdHuubiUzpjQs8OC6o+O6oDpcezetksTEid31Vvnnia8l
	8tdYXdzOj1IXt2uCoMeFAqkgbfktRU0QRBkQBofWJMNQf16R6qPYTCRu7JHmE1BOcfZnNvZdAkX
	tLm/UWDpBVe6L88uFVgRNW+xm89ZQpdRzNP9VQZdnSE4/zGlHzSE9MlbjakfOWIGbIIIh3JpSM6
	1LmZJGjfBvAbDOqCGFVKE0fmacmsLpji/V6MfyHIT4H5JBMhDduStIBmWeV54gAQepYI53vpV8/
	GPE1p3l4JZhYfQPk+ROI8LhetvKPKiJiUhqT0sGiWhA6BI2ClYU+px4cZxPI6UwaOodQcUjHH0I
	rjZIVcY7GGCi6XCSYg+3nDGhrglncDafT4oi8swdxOC3qIahMZukQoumH0Cvx/qM63xxdSM3d1L
	Y/fJOH/gmhyHD1jeBBoCg8kh88YeaZO3jJgnC5TscnhSS6eQqIQ==
X-Received: by 2002:a05:6a21:8b0a:b0:42f:b585:c6d1 with SMTP id adf61e73a8af0-430dd41a982mr13841191637.36.1798305835815;
        Sat, 26 Dec 2026 09:23:55 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm17434765a12.19.2026.12.26.09.23.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:23:55 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: derekjohn.clark@gmail.com,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hid-msi: Use str_true_false() helper
Date: Sat, 26 Dec 2026 22:53:27 +0530
Message-ID: <20261226172347.4747-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261012154537.42113-1-sinha.aryan03@gmail.com>
References: <20261012154537.42113-1-sinha.aryan03@gmail.com>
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

Hi Derek, Jiri, Benjamin,

Gentle ping on this small cleanup. By mistake I had sent the same patch again
on 16th October, please ignore that one and check this one only.

It is still applying fine on next-20261221. Derek, I saw your v5 series is
also changing this file, so if you want I can rebase it on top of that once
it is merged.

Thanks,
Aryan
