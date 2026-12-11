Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032997;
	b=Ac+caIqlMWmuzpDnNKpKo5BEf46njmr8iYPFuS7ffGI4HOW1ce93WYu9sj2wtr0cYcuq
	 IxhHsgSV19UI8yO/ot1gnFFO8ylLrW7oO0NxmNf2hmHKlMdKkhdPMRAm1WYkJWtISzcF6
	 mrrcedXT+Fu73oDvpuibRcof62Hsqaa5JbPt4asyyd03nSEttiitA+Ip9ez+zQbvZmse+
	 hqDKiWaqRWNXYdzdNjJ3dT2V4ZjHzhV+QKajqAtmTeVV8YJFnMWwz18Ce2y9b7iH1nnnW
	 arYQIHRzh5SRP7COMCs0/T0ccJki7VRZL9uE1Bi3wNRFH6jjyXE8yNgDHmrlwxuAKdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
	b=Tvgd7WSnvrZLxSd+uHCSiXpRtTQBLwRXQrQvnymbNZKcH+0G9hCLhJVhOzEGiElV07QT
	 RYcJ7F40pXoCD9c2FHEfVLeRHVfWYkwO24C76g7IMZsvOo5yqcrwvDol5gD40d9iDu/HV
	 YYYXhT0gZH4wu1WFsl2x/zjQu4FCctS2dQrKTmcZ/60AdDOTosUqWujcQ3fF00OItQpEm
	 jCdEI6qmRlWqZFUi5x9Trno/EnUj30NtYLn+GpGWRanlV7wBvBBXYF+6cNLxmeQkbuHF4
	 g9sCq+RKgcRfQQg9HgIYY6uhPjqsAACHEmPGlEVxmESjFJ9CocNqi1CPlxo8Or5rioA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkD5JIA9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C315606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C315606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkD5JIA9
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5c7d1fc8f9dso48057e0c.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797032996; cv=none;
        d=google.com; s=arc-20260327;
        b=fKuKHt80N+amW+ocBXoo3j4zFM/2JO+VQR8aUoZFycHLdycVXNMF0Yo3z8cVf3aGzC
         3FDY+EJTGYTZey697fTQuIgXB472Q1RXAcuVnLk7jVw92SFsjQ4ye0kKLDvKPa0C1Psq
         8svlagsLD2DVoSicwg3jtXnPrmXXvSs1vwOf2A4yP4Tsaa8GttGGgaQcik5HSsVsVwV0
         RAGOppLAUli4+DzwQN2TM6zZJvgF3Y0xfboxFPCXi9lxtPktzIjwTLCsPRkGz6q5EHmt
         G1xMsC3D9pGSPIn+W1z5WCMDC4YzOSRyvlCMF/ns2JKmr/WJEEtX6dSrTTpFNgpcTB1X
         MRyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
        fh=3IPycJGeqRgTYRGrTNO6DtE691z7URF/qJr6FmRT42g=;
        b=Juvf0uyqbNEt6FIsK3K4cZUKoxbItpzhjT+ai63LjpX20UW9GVzNezpzNhl1CDyLu2
         KRif0vCplkfeC27HTsBf6dEQt/2MKROqAHNdJRsg57BLdSweG9p8nXIC1mJQ0hm0P+4w
         g+3CmR7Y9V39C2Zfap9do1HID0dTqadWYwNFK2I8d+OIFFkEbtpVxbdEH3UAXHUallWd
         /djhZh1eOYBs48YNoyrAIXUCd1dk6b1Ag9PUPp+xkfv86EWrZd6GBxSS9HyWQp9ME49y
         TCHFSNM34dg8ok7vHNGFvl0yYjkLcFuvQDCfKv7vzqkGm3eXVSIbphwRf+GZkoz9vyof
         vfFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797032996; x=1797637796; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
        b=ZkD5JIA9BONGku2DQcOB+S+RxfzdeNygaZg6XhKIOURw24o8MGPjJf6EpPev05tvwa
         PuGolN1H6TE7BUeOwdqjq/wWd2e17J/C9TO1ZENtO+9P56voDd79CIMmjmlmVbAMM+mA
         2Bqa1Ey1J32DyF0fN9DwZyrA1h7XAnQ050BaZ51TtXHb0+LdQ2oV/hPr3e/uIMt+rnDv
         Wa9ASCIcf37z06tpBv1iZ+WrVJmPEQSB4uTB4ejYr4hhYeZMsMwUC0hbLUhDL104PItg
         bN/L18mQhaY0WSXfd1yAAptppiouy+9t8XpVRYDWLbuFwRLfDCVblXFvBC71SJ95hR71
         fA+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797032996; x=1797637796;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RoM1PJMeAqSBNl+aovOjQPrl0fVBy64C9u/EpcQKHQI=;
        b=dgMXEDaHJhDyucjEruFi2oQqc4ccaaDEc12Lsoi5usP4+p5cjBYYw8xpgpKU6h73/V
         7PSqSqoFFXEPdPYpsFLdlZV1HyLucbdGhJqi6n7FTkdIosEVQqAstWPCku9bKKrb5rIs
         y+p6teCN08d9eWIVWyrIYq838UEkPj/tMDfdqoGiE46J4hJadE8Ru4uXzIwTiDyLrbE/
         gtFBO/neL39jGKjdXIo7vhovmvqQw4QSEtQZlA1qCRMPcdawmpc358I6XcyHbtfIla+8
         RZWbfDNQeHbINZNLYkGj0tgMQYsbChix4ie6OpL1WH8YKG7jdjWsV0VJIsgYz5x0uTZU
         z+8A==
X-Forwarded-Encrypted: i=1; AL+hErFvlO0Efbm13gKQeWbw8P0cQopth+Zpnb/uaavnrTv3oYsdsXkg45CxEFyrZJ62mhtYK1dst7IMXEHIGWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoz6AUJuIsgQzrcz+07sZq0cD3VKG1IOdvHrGlqbWWggFlQd8t
	sPtIWmq5qZ9BIGLgIOyC+sUOSoDSbIEfHDxi81MbsG1dNjckAtgG12R1cb/LSGkq8z5m070CscK
	fjIXZaYGwArWvxLSvGRjfpDRVtwE/BmI=
X-Gm-Gg: AZFdTZdYspkKasNVRgjEyw5zeetrC5T8a9sPmYeXHrWo0TXML7GI5AV3iRiEnvZZZ/X
	s6zlZwzV2iZ/7Yn5xaz7oqM5ZJLz2aanA1cz7hSUQmRuBquM0jB7JJinuuqbz9jClhW0ftMD61W
	IxTQXQf2n8HlXd9P+83TIS4Lg3W3gLsNjD/6D7u4UpByLJGK0533CAkHhabtgalowP1V/g6WyEc
	wKywsd5z2MLnbRjNVm9QlU+ZVX/ufP6DtAmMNSABLQsSqkJLyvsb8TovrTDr9AFCcPPzStOBImX
	Eyf1TKdDkIGnpxE8dO78XXbi98gXSrtr/GUKeaOA+umWjMtvyPwgPSmnjQ57xUhmQHI3zgQWXx1
	p8eODjiaWwFHH1uPeiYGO5y0Cob6HCCGwfBsnlkqMXcc/aT+lIAhQz2DBZz9Or94mZ9n72ch/DP
	2v/3FumLSnO4sMd8TbvUer0CD9erysDmbCuOte8MtM95Ddx4ugJfU3hMMWDB+1p+W9idsFGODwh
	FhnV3Sg1Q==
X-Received: by 2002:a05:6122:811a:10b0:5f0:390e:6a50 with SMTP id
 71dfb90a1353d-5f17c866f92mr424057e0c.2.1797032996179; Fri, 11 Dec 2026
 15:49:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com> <axxpSMcGI6vtRIHQ@ashevche-desk.local>
In-Reply-To: <axxpSMcGI6vtRIHQ@ashevche-desk.local>
From: AYUSH KUMAR <ayushkumar2.0ds@gmail.com>
Date: Sat, 12 Dec 2026 05:19:45 +0530
X-Gm-Features: Aa3M54pxt9tnwtHjOWUvwf3iMAjtGHdIhzO1v12J9_ADs73ZDl_o4L29PoHG43g
Message-ID: <CANGTaSrzUwXvw5b+g78Yc=UL3YN=yvHYFMrcx8NO6A9+a2zFgA@mail.gmail.com>
Subject: Re: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text, the earlier copies did not reach the lists.
Sorry for the duplicates.

On Sat, Dec 12, 2026 at 02:51 AM, Andy Shevchenko wrote:
> Same issue with the commit message.

Understood, and sorry for the noise. In v2 the commit messages will
only describe the bug and the fix; the notes on how each bug was found
and tested, and the note on the AI assistant, move below the --- line.

> Also, why is this being a separate series?  It seems most of the patches you
> sent are related by addressing the same problem (or almost the same), no?

Yes. tmp006, tmp007, hmc5843 and adxl313 all index a sampling frequency
table with a register field that is not range checked, so v2 will send
them as one series with a cover letter. ads1100 (runtime PM at unbind)
and tsl2583 (defaults loaded after the device is registered) are
different problems, so I would keep those two separate, unless you
prefer otherwise.
