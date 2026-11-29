Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929674;
	b=DJR9VP0UMfVIsBpWrzSq5XylAYZ7ru9BP1/ofkBt3DPP3T6IE4cvqFrYn/4V9eDJMQ3w
	 qVmkIYX7JE+n3lYf0SMuQDsICNbjBcd7EW2br1rbcanCzwlVklxfNgWWM/F0d5cCfqRRI
	 kT+7HulX/FldzFWk56ZUtIsccJnsutnWyor7pyGAqXU4Io6DWVtIUf3T+7mWhHQ3EJ4bL
	 TDWKeYFJy4vgGSYJfHqvBaYb3jqeG4Iu19ESwjhIFqPX3UU1/eYw2Ubh41hSdpo5auPFi
	 RqkMbFGSOQ7ttaBsST3tdJw25RcedVbYCFK9sMOOxXsU+2HS8f31UN58oAgQ+JodXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
	b=ylKvHogt5dOMKSZTTcSe2rx/cRgBZkcTFpFGGM5Kq8BiPAb/UeVdbdI4iC03e5yL09PV
	 i562KncqcLHpN4x9QCEzpjnblepsy8MFySRHKe5gcWpHIOvMr+M/2eteZFb1BAerYO+L+
	 PCKiEyzr1/USNz5xnCrQ0wtbplCVwUCp0m9liPZz3JDK9ELgDWe7LTGoFt7xsoeupgU4d
	 uIWI6PLaMSbTGVxUUbu2E/1O2HYE5HA+fENMtkHJrZLTXG+vL3lFYM9J/Vgr9Fx+78dni
	 yZUf+x1A/YZe9eRBmGCnKqNcvxrQOKsH1r7JcDuErPDT9E8o4P+o+2Cj5hFPK5U5K5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FibQnQEk;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC559606A330
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC559606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FibQnQEk
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db23d8892so9828654d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929673; x=1796534473; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
        b=FibQnQEkNEonUi65mrYY8qRucGC8zP+2oI20MOtNlBklBOSeh8IeaTW2HS746jbG24
         MkBlsHNK9JeZ+sM0rZ7Bkzso7jHN07UGADrv0sW0b19mrnDOu46hoBPkMwz/a/ImdEFv
         t2+ItWOdISxnySSARHGcqGYvwreVaJuuSLdVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929673; x=1796534473;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuNPLna514MnNfWgIFPRzLfVh4jUy8r2ecqNbLBJ4VY=;
        b=upef5Xbk93UZ6xlsQR0lXZUWQIK/1Cr52MS+eKP0KxI88WKydF6JRPHTUeg2goeIDk
         fOCpN3Fjqqd+pbTPn5EoV12GAEad6NH+APMY5zlJHMlFShirAaD5iYc4JuatkS+QsKEU
         ooY49wDXn5umjk/yGsofp27ArVblUX4f+ZGlfnOexnnTLs9i5B2RoCCw7JmbCK83HFK9
         ENvnIIWBRsl02TKOr1keFutc5nZ8MTmUhrUHw0HYJ4liTsVT/bYKe0W8ucksy69kVzqU
         V5+aZ+BgORnx8aMjVMyF9HqNV6lejHwWVX8RKfyoxxQPRwtuGBN1m+9VGgSMkSaXyRuC
         Iy0Q==
X-Forwarded-Encrypted: i=1; AL+hErGbCI9LWJr3ATER2SU4npj1ICp7Fqsnkh/CZRxdJQU9DXjRGmb8zoYkHmvoVbzN6nSVJ0kmWCRrAYXq3Hs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Pn/JnViiNIAiuOXkHUaqYfHNn0wXhgVszIkgywTh2dKG2YbtJ
	QNAJzVioQIBEXwIwt/ijJSYGcNTO/58FoRib1WuTtlM6qgliXB6I8tR4Bf8P2eF3re0=
X-Gm-Gg: AZFdTZeKjHGWPcVIxzsgR0PJosuwcfTCsBlqaolM+Z2XibLOJh6xbI2obl7dcuIDrjM
	4llUWaq9C0pwX61XlGXYWXIIlQsYgMXxXTGy1fj/Ep2w4auMcKMSHitEIDjxO1IHTGLoI+Nggff
	gaUHcQ0lMsWIRSZqN58axbUBxZ1Dd7TQh5ZbGSwtzMGbRBLibjcaSGbg///ULz1iW8rlGDUBY3W
	4ZBZEfWV+ZLznplOIBMvks89tNaPgcpLapez1Xur3v4Sd+hJjCe9TSz8wlN7szH9p9gapVArjV/
	LROS4BQS30k6xjyMH2pqUzC8yR8kxhtzrENL5LOaP0zz/n9392/VzO9HE95lJej6m/yC3rQWYRC
	GIdkpJS/Pu0MyC6TPHYDLqJNkoBNcfIuHQXPA6XapnsD3Z/X71Zm1BCkohHgkQw9kUyZ/1DS/pm
	WXupHmFfqaxSrnxPFotUEl4d7nfFVK0VSMRmtYSU2MQjtZh6ilHjyPeclZlrgU8GSEMe0H9zcCx
	n+0Ss8OAeMJN7AuHkDFVj/3UoeCt7bMjA6ZNH0vHeymhifalGKdUjMMfLrrV20VwlqTk+Br/VaC
	C95+E16FXe4YzlCWdqyqwAhJR1QvX+H2v7PMQwl+gEcnY4lR7LbHqEfNhlKuKa1EySA7kps2XCW
	M025uYXhKMD0pS31iavOZV64jnuXOl7WzZs9DkNx6tUNCDizfJ/MO4DokxFFAL3nlIvtUHeTSCx
	9BP9BZzW3WkZzadiIVyGdwIWKBzauPbIpCaTOuqOJNuIPyyH3tFsVJa40zxNka48+4VI04P0bUG
	xkceVKz5s/zuv9H73fX2s8=
X-Received: by 2002:a05:690e:810:20b0:67d:b995:a5b9 with SMTP id 956f58d0204a3-67df442229cmr8870772d50.49.1795929673056;
        Sat, 28 Nov 2026 21:21:13 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13546379d50.2.2026.11.28.21.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:11 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:09 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: Marco Elver <elver@google.com>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <avdbfEfQHpF9Ez-e@thinkstation>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
	<avdQEBP70kK8W7d0@thinkstation> <avdbfEfQHpF9Ez-e@thinkstation>
Message-ID: <awu2RTwwB194e532@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Harry,

Harry Yoo writes:
>> I'd rather mirror hardened_usercopy= instead of mitigations=off.
>>
>> slab_hardening=on (turn on all slab hardening features)
>> slab_hardening=off (turn off all slab hardening features)
>> (Otherwise it is determined by CONFIG_*.)
>
>Should have been CONFIG_*_DEFAULT_ON.

Sure, I'd like v4 to take "on" and "off" for the buckets and partitions,
with one SLAB_HARDENING_DEFAULT_ON for the default, like
HARDENED_USERCOPY_DEFAULT_ON.

>> I hope we don't reach this point, but more fine-grained control should
>> be achivable if it is indeed required.

Marco's list syntax also gives us [no]buckets and [no]partition without
any extra parameters, so v4 will have them too. The buckets only cost
about 1 MiB by your numbers and the partitions about 18 MiB, so a
memory-conscious host can keep the buckets with slab_hardening=nopartition.

Thanks!

Chris
