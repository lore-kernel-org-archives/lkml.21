Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068586;
	b=jLjFI4fdPjfERegWyVTA77fNEv+bhRKu9z+kP3FywnYUlYQ9l0ZVvOo0MvabIG6v9LA/
	 hBWRDw1ZUgajr/1CwHSYpEwwsodiJySEus/+NDNSZH28yEXfyW9kh7WThT7WKPyNZ+G8M
	 rZI0Quc+9bTpgvk5PLsYWRu3KB4JhkrulG2IDAsFMHkUQns5V2XprxU+rTkKALHQR0e3F
	 crAkzlCrQ/g+JkgiINn2sjdquEjXyYyY+0xduj8toXA+40BFcByY3mwF95etCmHAkkm4i
	 gYUWNsJ21L5ra1i44woFR0nsUrjM3hiZi/6VWXbsem3u0iPGa3G7geCCEfgh1q8D+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HaniF7ZmpuaRNAFl50BqX4suRB+PTmvwc1JFmcginTI=;
	b=OULkVlT2Uxp6HslGjwL/r0L4vu4pm4xWXlehgmY+NOjNkem3wlm/070iQRD/iMdEKEk+
	 ug/Yy62Le7dCc53QjnHwIHNZAgMjyfTIBrn1ZMMjaDUw1+iD13GVWNl6b1dLEMSYmzEfS
	 ozVWpJLIBDocrZ8L4JSiUOrZQrEOR5PHkgflA8Z2MO0cahLpOd0cJYzopBKA/9w2HF4UO
	 +qbfA5QQos/Sfbzu8zCSQ5M+bgMV+kOLYRXztTcY7qCjKC1BUCVJtUvQocGFQrPhyAeTU
	 aFwa1GtIiB39Zh9hfG53iA8I2Gzc82k0xeOwdtzVFMaAjzCdhkMpotVzjABIE2/k51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY5uY4nP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318A0606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY5uY4nP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so18856195eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068585; x=1796673385; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HaniF7ZmpuaRNAFl50BqX4suRB+PTmvwc1JFmcginTI=;
        b=KY5uY4nP59Yx8J3LOb0L/zAbWiKa65xl1HGbcCNc8JXRc/MxGwlZhibuaLp53NOv3X
         fsfnVyA8wrXdeHZyo5dX316xM5V7N9O6HPhgakModmxJSUVByjbxdyQSZDBMGu03NDrm
         fRf0AtaQ6Rc5GhUm2w+bEfS0D4yYFi9SGN3xQD1rh/R37680/OvCZORbVBos/2kYOZu9
         7GCpfrDSx7/phKpHdkCf6UToxdboYVDtYFKJOVzCTsr1K2e/ivKLIQqVe7aIW18P3nV6
         VRe652tNgs6X8OpSRMuWMsOUdR0swd+Enh37m2rIUI+tK61bgS8YBKpRz2h3R0lvEw7w
         tcZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068585; x=1796673385;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaniF7ZmpuaRNAFl50BqX4suRB+PTmvwc1JFmcginTI=;
        b=Atj7QGXOdTKfsUWjhJl2ZaI/RT5CxWIL0eqKrd7JintDZ0I/bzfqF3tjxvvL98JcNG
         j4cVgYSOclUWkS2dSE2OusUzGrBh0EFnfsuczBXdks8a8PylD718d3/RqgRE5qM2HfTA
         aRssbZbTO2gAQffmSMwFfQb7KFl3vKKJMq3w/c9rlZKCCp1C5rkiCX9NOL29ycL+7vwT
         dP5ZxuKHK8MTZOWgsAMKDuiJNqbZ1ZEriegkV5Yn2kxjfFnyLMgZX2pJrf+aIi9m4yvQ
         sYqXE5UrI31IyTPOFfA4vuCPyXbZwzc/rJDs0hjhUtsrKX279DosRdirZCTD5BCeb1y9
         D8mA==
X-Forwarded-Encrypted: i=1; AL+hErGLLDEnFLpFVpe426Dpa7SzdP5UTWFBRpH/nwGm70WLQ3Em3K/Q55c5md9iQFsCGu84PeD6qlZqSiGxaXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b+P8wHhOib2IRGVMAwOfJPNBgc0Adwh10OgZ3BO64WPs0t2V7
	Szp25QNp/QsrSoL7QnSmMiKIESEi0H7HcQs+XH6cGhOq0VQZUfJpBeH2
X-Gm-Gg: AZFdTZfU4GdszBZbkEPj9YiLNNw3L+zXm430peTbI0H8gzKnOUwojdGR5lQgc7H33K9
	1wPqTKsKMEEaXhDaXtqc4miyAUTTt7GWDtYSPZQzgKg+XW/cOEFVeIgMNjebMh+JvlcOAgapQ+q
	OYAndtRgRdAyDyqtMD6Hb13n+sUSXVBe7oLslQofJ8WnRLepX9DMnp8fo8gwoZyxF4nzGua8b1F
	Lk8ehGCZa855X2L13GkFD0hZlpeamo4ZnZz+MGDdOzfio7hE37SoWViyt2cDVaB1vgBNlBmeHrb
	yb6VV4RqQTbc1FdFgx71Ne92upyploAivhVFkLsc9QyFO2Oubd4BklTtoH0lGUalY9uGjJqGXPS
	5uQK26m8+VXHrajAr0iNw6tZ7SRILQFr1A4QXKYhhiBZaZZem97vQw9W9lNn5Qbn1a+N3hQ2FJB
	OYmRAWkzM1C0Uxh589sDjS8VHeEbXKpdUET+4S09mzjY5JALaeR3U4t1n+TJUrhsGczzxR7WRCN
	qUdIriIfMSm78HwBbQuZ3DSCkWUTcd1BlO9oeA/gjzN80p/4vvF+xsZH6I8mQfuXtFynQB6WnTi
	p+hrgMj7sRLxq9F1DR5CJavsKdWqaRHVdJCnH5iAKDhaP6+MCN9OjQjG2Fh7fQI90ZtZnwlSf+/
	tbYO//oSzBVUE/nKvDzTv9bU84OM=
X-Received: by 2002:a05:7301:4718:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-3857025806bmr35319805eec.26.1796068585072;
        Mon, 30 Nov 2026 11:56:25 -0800 (PST)
Received: from smalls.localdomain (ip-198-145-71-161.az.bambroadband.net. [198.145.71.161])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm62800371eec.17.2026.11.30.11.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:56:24 -0800 (PST)
From: Hunter Laux <hunterlaux@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>
Cc: "H. Nikolaus Schaller" <hns@goldelico.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Paul Burton <paulburton@kernel.org>, Pengpeng Hou <pengpeng@iscas.ac.cn>,
 Takashi Iwai <tiwai@suse.de>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
 David Heidelberg <david@ixit.cz>, Paul Boddie <paul@boddie.org.uk>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Danilo Krummrich <dakr@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org, letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 8/8] MIPS: Ingenic: Expand Kconfig by MACH_JZ4730
Date: Mon, 30 Nov 2026 12:56:24 -0700
Message-ID: <179606858453.2075982.13438930379264622106@gmail.com>
In-Reply-To: <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
References: <cover.1795886445.git.hns@goldelico.com>
 <fb77b09fe64aab86a81aa139e3dfe30d955cc07f.1795886445.git.hns@goldelico.com>
 <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Paul, Nikolaus,

> I guess you'll have to do benchmarks. I think _CACHE_CACHABLE_WA
> should always be better.

Store throughput to a 64 KiB vmap, MB/s:

                                   X1600   X2600
  CCA 1 _CACHE_CACHABLE_WA          1245    1598
  CCA 7 _CACHE_UNCACHED_ACCELERATED 1245     102
  CCA 2 _CACHE_UNCACHED               93     102

Of these, _CACHE_CACHABLE_WA provides the best performance for both
cores.

BR,
Hunter
