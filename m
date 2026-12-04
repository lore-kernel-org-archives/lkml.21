Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399293;
	b=dOzemWxF1iH04yzje69C3sC5/NIFW5AoG8oM/13jPTHtO38gLcaK7WpAvkoCpgt+C35i
	 h2nK99iU5Z+GOXm55vXofltMv2Y9coZFFB8lUkbQjWf1zUMLI6dBz2gyOQwKbu05ZpuBe
	 CcN1uwqs0tmCuRxgOoGVcTZ/ot76wLah66LMsRpYFdPYzY1s5CKBHWQvj0Yd8HHqZAa2R
	 +o9YT4+Xag7Nx/1sUYrlHaILBZioJtv2oRZVb9NUUTfHNVUR+bkAgBXBqpmvmZSuMNHw3
	 AzBZ4oSJkDjp3M1rtmdo2cW7Kwo9w2xuYv3Mk91ff/sCb0m+Y8y/p+G565qWRJPIbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
	b=d6cj/MJcvBF2I1MT02Q5bfaWYElLa5pUYEKorzfTdyBM2O9E2fWBMwOoRXCjw9VU5DO0
	 +0u3Ip9qvzeLUyxdmD0rHY05M3HkiG4f/O4KvWzU4Cu/JMwb1E86erw97D/r9IEoDvAJa
	 g0TzAUGXFGSSDbFwusJbYH1Nn0wN3kkipikg3xTNZEqvMCNdutkp2ggmcmkb8rahLYA6G
	 iC9qhOo/HCegVdqgAPZWcaJikqPRj/H9PEfYpjbHjWTauDZ+ZO1HnQqNwyjk9hRNwwmad
	 2FQUc/r5N7ZdqU7I9nLrUI64FTCmNTE2rfVk+EwMZSPYpC+SznJQdUhXAou6zPLE9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBW1sA3R;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A098606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A098606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dBW1sA3R
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1596206eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=dBW1sA3R2g3xgf/uODBE/ymvfUPLJ5uBRoaIsignVkK14FvxwcowHol8fF1L+dxf+Z
         IOiy8COjJoqvHFpUmfnvuvhhMkTKosGeXMv5CJhjnikdtuSvRKcQz3L4IFoARB1oIBmi
         fFrv7dyH0LxjKuyQVCYrbcWGtu4MhorpSQHZJ8ny+FKoCm9yjcTpOqrmCHbvcE3l7P3E
         FFz9TP67BiPu/4FfgLBLpmPdFwsPYmumvOaJF1ldk+W6kRAlOQewdBj+vZkBjWz4o/RS
         jSJfNfuf7cYbOp9WJ1bd/2Hfu3amOmjyuQuRrSozdqlWQVv3Fr9bRm6Px4wZQ3by8WLV
         r9Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=KDAGvFW1lYmo8/AdiBxZLHNEbz+Cad4Dq+sAqO6IijLgMgGXUez4Sn5tcZ3fNites5
         fjUjYr59MOKkWIxofrDqUd+5mcFWYsL6U1EAWOQnbKK9jKue90hcWGtdNIqFVcR5MJbj
         A5UD+y5aYK9Fn7PlxVKQ74iBudwoGkJqbwAE8C32qONKz/rVV3uW9s26jLUJcFC5Ki7u
         8AlV8CJGScbAirsvkdInoANjfpiKaYUi8BMvqX/40jzGtIlzUezunZBQdECd8RQmczCW
         TImyG3o00xfWLidAJe6brZRZWLEzS1KSiBrBjjWVMSmJbDbHY6fiNhSdwQAvyR9AKwIi
         7fAw==
X-Forwarded-Encrypted: i=1; AL+hErGDUYH3CQ8FwvzdkJAi8I7K8KaRosIxo8jo8HMJUX8QTFFWzYHdwlmzUJIO5GXso7g14pAPC+q4/f67AMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKr69IjLEnj0sH4worr0wWjS/6q7VOTw5jnuMuceI1BFxTdes6
	jz1DmnYxLW/nyAJ40h9BrZcUUNZYT7K3R94745gV01ncFl4bJMXRByTOMq5VVqfZKS2RsQee5hd
	ohGrp8qoMDlSoB0Z0h2SViWP3kw==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran
