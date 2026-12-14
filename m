Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272632;
	b=Xrxgj+fAEM2sx8xPcgdlLSQOx3URBisP5+pLDdeshpYRUZkgsxvHaYebJ7N5UNajgRI+
	 J+CsP6Xvcc++/kAMru5YrwcgV1G0Mdw7u+HjY2pX9x7JZQI53AZ7XLJZSqPq+ahVMZPvB
	 icMlN/1PhBFfj/QNgiFNCWAfqtZZSeu5FxA6hhpTTSFUtZz4hNuirvJArfSLc1g/rTe5a
	 2CHxsQll3Ccullwp5qDXGfmLyHnfeG1fhh85hFII6qbfYYTsR6QeKtkCWmyfMUF7rweEr
	 cG98Pwzv7/acEy1gFZvXmu0plBhCXoxx3JTL1tjN5oYqpLOKx3Qnq8uH9LhlFR4DzGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
	b=GFXNS1CxJkyaue9EvUE4GgbyU3UvXcmN1uOgztzzid68GMTmeN3hIXLa9b/EQiq6Ox4F
	 e9JPnNjqlzFIdg3UErQsa3GGYm7ZqYf2RZGy5f/QHOBLPGd9lov3ol1drLdUewg8K9mMP
	 fBRU4JyPQinq/gaS9+hUm1DwNlHQgZOQmhFO8/ZVibI3rFZxLo2VOOHJrRVVa8ePyK2nj
	 droUXIXpOaGLJKPfq8h+6JzeMYvYQAG/63mvEBRx3NKMCytHdZmLlHC3k55zAh8s0HPcY
	 TKwPG2y35q61YS01XsMLgkDGAS3qQ3n5IUTXiT+5ybQUCEuC/dbL3XrN4gEdyGnDhSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOx58LG9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3DF606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOx58LG9
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso1249386eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:23:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272631; cv=none;
        d=google.com; s=arc-20260327;
        b=Mm6PIaq7xpecBjGeKdcyddZ2B+9Rx/szwo5SK+pA/bFd0dyDclgI5bdLjiyYKSwG7S
         JVKKbTOikhtaOmqbz4MBQZRsv8YY+Y703oqkdp/h3wVORnuXugaa8+LHYlKK8i0wPEZN
         6t7J3oLjDYQn66I8ajAOMCrx0qCgALGpCzxfbI/DELLvfaaHQhi4PR18oJXHMlkuZ3EJ
         tRV7/gCbRQExtC1rcyQvFfQZbbVOyIHhctS/WzZKdrZPl/T0Aac8V7MtqcSoWFHLDcwY
         JT4B53w9zAKFd807I1/lufqWlpMzc0PU50TnMigV4ahneuW98Jhl6E+fEcAu9L1e37RY
         N9vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
        fh=lxpRpMt52XE+3rjJprbxj5Mq3mhDkQNuRppvlot+4+Y=;
        b=Dvr1F2quDGOybbsD1F3i5D/2Puy3A+ZpiPYlemHYAvjYoWBKL/KJjAntkaHEjjGs68
         zaOk4KVGJVCyR6S+EtyQusdo7SETT8xR88ne2ZtE+w5r16rWGQeAmmZwRNvsABvPEpsB
         s5Ms572oJH/HsNR0Kee13IHGXd/+HeNZeDn8ULFihR8xDFWg281S4aQfBk2fz5PCbvgs
         aLsSPQFnDI6g+sgUPZBA9gPQYDuXx8QTkSSNUYbvEcsvyZ6lo7bwK3cLiQ2MSvT4tQsL
         lc97gymvewou4+0iuoB8fuodjuf+xNhzJw3Jt5Au5Phh7pscC1x8j4hpujJlMgox53ut
         CG/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272631; x=1797877431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
        b=pOx58LG9Z3DyyBfnNz63aqTu2nm7LFqLd6Z3Y0hCeoqDvGEcdg3dbk6xkAPEraQ9hE
         j0ARAy5n4AWtIAmZWqWk3petrpUvKQtzbS89rbbjsKRgD/475fE7bq4shmRAoFOKHgso
         T9JVaaCXJUSIlW5jVopPcPwTteq8hUQ9e9CCz1GpbidxtDmms4P15pKSDMlJeFGt26e8
         NoM7g31LQ69B8M/IvojCDBXSE+Eq4TvDwFdW/Ff+GA5+yTWfVV+2lNeXiyRn7c1b0Iak
         ovWzrByAO8zMQ3pRrfE4Rn6oilu/+2diQa7P/oKYeVj1jvKv1za8fpqhxE2OF7M+ZTp+
         kHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272631; x=1797877431;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1VOPH2wr2hsQaN3l4hxuzmCymrRm9Du6oRk40qtSUpo=;
        b=xb48FyarT8mMP7ezNCQS0FWuSHYnY16LD5c951DgyRoTzbPSdXs+d6/P06jJNZy89v
         /WZJ99Ha3RuoVaaLyFoYBH9dPtdpgFDcdmCn/kKcVcg7h4KpoLi7tZn3YJ+tcMWzipB4
         pHVJb4x6NbjR/1KvlfMUkHVjr4p4TnEQGIfO+eWXTkbMFv5vNbQCuba6RCjo/VDGNDJD
         i1/BPrM6WWsBifVnFreucCoUVgv8DTB/xAdrWZtVQSUPUYhjIUP21R1+lUOwCH8m3+PM
         LnwDHEUwNH/vUb2XG2vCBqppB6TWeLWLy40y81sYZfkdL2OiM2h1teBaGiIMIa/1Q1Hb
         hK4Q==
X-Forwarded-Encrypted: i=1; AL+hErHaDX+SgvbAweOkHlXl0LOY/e0SsFS4mPNgqrXsii9zlvztuu/XYHNhWC+6oaL/pYCZcHB8Tg55PfaRnK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lMJu2t8FROa4xr7j2D54pU5rnGyeG9yvks3+JBxyxaFnWgeXC
	5lSGvtHxiPd9xuh8iW2Cx13X4oDvlEsASJ2qGHqjQW+RQrXweWsUeawUx1ViKG3j86HR6g6Uwy/
	I/vGcNcDxjEqgjguKFRt5mjTrs6tG+b4=
X-Gm-Gg: AZFdTZerKajAkitPz6lrNLdrLQTxhECt+p7bgiAjxBx6pZ28AlxC+t0PDWnc10F+DoY
	bj5pDwIdA8QBXC/hGqGfCrJdDJwRP6TK0pxjPQuC7le3EtRsb4pXBG2iIiiNsU5enaA7jOaSurL
	GIFw8RDIam8T8fjd8JMHxqZ8yMKlbnKNq+Si5lv3EuVWr9ryu3MQLwkGORWJRIr7t9okzKA/DYk
	4GO8p3WfArhi0d1AlQl1KZSVqaj7ho0/2wo7bmrkqm4y6fH15sOd3B5lyfiE7rGN1s2GRSixFKf
	YIZQHCTneKk4+MSv9Cv62rgeqd51KABJaQXFfTueGbcujuUQCA1MuctwN/CDAvzAf6yXtCv34JW
	1PzZ7sfvold1d7uZtCIh9IEDE14d3HF+8buE+Pg+Yfvhdaj7NMsBGsM0VvoVOXMcIdHWyH7ZOdQ
	RItCtt6en0mSHiZ2mo0T/AhJSdZFM=
X-Received: by 2002:a05:6820:8598:10b0:71d:804:2aa4 with SMTP id
 006d021491bc7-71d08043257mr353323eaf.7.1797272631330; Mon, 14 Dec 2026
 10:23:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net> <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net> <ayAE0GURvcfXbmrC@black.igk.intel.com>
 <CANOyQmGYR_UVak0be-SRq86n8i_535u77n4ZGAmSKFSz4QaBog@mail.gmail.com> <22b42931-a0b8-4535-a5a2-0e694d9fe9ea@roeck-us.net>
In-Reply-To: <22b42931-a0b8-4535-a5a2-0e694d9fe9ea@roeck-us.net>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:23:38 +1100
X-Gm-Features: Aa3M54rl2BPBqcgfldASTYWFKFSPF-nEZ7ItWh09OJd38KAPZvOU-eGXi-IP-dM
Message-ID: <CANOyQmEYNrEhKGjme2c7qUEfJXaUt+WD3pHfAjuFYiL=KxphRw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: Guenter Roeck <linux@roeck-us.net>
Cc: andriy.shevchenko@intel.com, dave.hansen@intel.com, jdelvare@suse.com, 
	dave.hansen@linux.intel.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, asafbertizlioglu@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sure :)

On Tue, Dec 15, 2026 at 3:05=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> =
wrote:
> Oh, I will most definitely do that. Either case, as you may have noticed,
> I suggested to Andy to send an official NACK to your patch. We'll see
> how to proceed if/when he does that.
Thanks,
Aveline
