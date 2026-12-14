Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276585;
	b=OMzhXyZsDnMSJAqA5zURjSEeI4NNp61gQ86NQQ1JS3EFj7hUfX93NckEQEY7HjivgPHg
	 85JEarraynJ7Hikx93o2BcrzH/FJE05VU1B2C6Pl8X3TFWQ439IWaiS6AxuH0w9BZq1J4
	 kRTFfLHKV/7CiVBPfvzRzJMAdQvd0BHdG/hRceArRWr9p/dtpO2bqW8IN50ogdiJFEFuk
	 y38AkCf+xctZqz+6BEgvcjQzxulq1pFIRTgJZREZ1sxBhNYD4hWNmR2HMgog0OPZueqNX
	 3t1vf5GMApnlW1r8OsZNm03zXEH5fVWiG342XOUrpMzEnZpcqTZgiaX66GfFDFml/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
	b=GfYPFRe4ZycHROR7pVUgFPsml/zRUrKr5nkcXqYkhCJsL64Q7EO+GCRT0gAg9nRvCmVR
	 7ChqVrxvNftLEwCoVnKCTepWq0OTIuVI6R0SfpkjdclvNLhgKkLW/y0e9g7EhqxPasnSZ
	 tE7r/0z2ILDZfNfp3QZUOouYhc9YlAFQWE1foyIqAsfvrWZMoyIst1KczgscbIMb3djMj
	 PJ5OTFAycmBc4XpuXpVx+9/xDVCUJAHFNuml6fDWtvWH+TCqcAnC9kTvw/FoXtktVwD5q
	 g/G8fLxm0CXsMEqY2P/3ir47z3/tlJn9d1LvEeZzySh1zQnW3m5lpNFuNqJmBeR7raA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3317A606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3317A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCheyKSA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso938065a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276583; x=1797881383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=FCheyKSAiI1CtJ2kc2QQ9k6jlSJmKll33S21jvS9+LCtZlKvybnlt9tyXUVgSFdyrn
         IujYAffbX+Mj2l3KW2li2ZiVSjnZlLIxDUibT1XCHkeApl4ljFXwO+PsjeEHhJzWy7sq
         uc/c0bqS2zIEfgrfXQXhkPpzkYTrg40581C1ZyqgmLIxD9c70/CR7wXpXHTg/Uefh4Dp
         BXtfNAkup/sUyCC6GA4VncSQ4Eu1EzbbytpCfjbw57y77JnDmWxrCQb6bwQ+3fDBdYbi
         nXSYQ7fSU/4bFrNFgm5P2J/25/y/lCjTFHT7yJlNwk+xI0CwI3mARUJxTs2/718MK5LT
         mVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276583; x=1797881383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ig4k2EIQQSmj8oav6IgmTr9Rf+z4jSXzZhHjhb5Dhbs=;
        b=J9XLOLOv5bOoibE+wc5b4nyoCu/9YlyaJBcdwM/81vSvxkVVBefF8GzSjtQwqp3u0A
         clWad4EbYPrRxTs2TIW5iF9ZEboXlhlPRJ2b+OzrRa+75b3zjxLtRd/5y8GO2uuhsGsj
         V4Lzwgg11rvzvHBAp+d17jK3zechETqFD4uJh/1+RWBF31KGoT+eUAOpz3UF3uEiz2UQ
         zJYun2E2Gx7jJTrxXzlSFldpNwsjVzIgrvrFWpyuvCpMyOO1ZN4h/HgvfhMATX9NVF6R
         BE1QlTqjwPwR2yQ+uS7gvG/K0CeGGlUJ0G1s3STSXa3pkVWH94WsdaZxUM7IRtIV5ctL
         ybYg==
X-Forwarded-Encrypted: i=1; AL+hErHtz9Q0UgCyyhx/HYO8cLMU51mO9WmCHXWjzmf5OE9IqhaK8bGoY0dn2O4+W4ioTb0mXUNGHpr4vW372u8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjgZw/4PHR4Ran4rE1chnivfZTkzm6hKMRABYZHEiERDW14n44
	qcBffmoH+1NMXGzUNz6FcNGOooNGo1UaCk0aSV04ZG0+cnPC+AGhQ5Wi
X-Gm-Gg: AZFdTZcqTO/rbV9EaGj6RW8576hRRgYQjGKQ1/7EQoDEYSsznkVjXAtnYn8qz/HOS9W
	PMfzi1s4L26OsD9mRHEkUhrrV/9SYViNZqDnxnum8Kv/ZCcAOAEToC9Lwd/D8z40IcFh/MOFCZ0
	i2YvFkgsoIPRl4VmlhF6Jwhrz46KYeuArLpnjfdVzcMDdVV2ezjL83xBUla0onVlM3JjptMeAiO
	HKoUGrBCKZW1hEGPDd4Ud98IHiRkQk0kAPpWu53wuezzWOSdYUhIU05bLflfISr0H/h37ev+jjJ
	Tb02zC0gYW7CYU2aF0kfYmuwUMOXufdPv7jXQonf7XS2MTdTsFqd0VvQFwpCjzmYKdOeu++Ebe6
	BsuDQG/abGgqqPu40eRZHaC9vsOM4y/qjVT7I6FN60oy3upcwGgzZYTG6n89JatIXR30sEPIwBT
	VITz/DewKSb8p5mp+URfEUalcOrwTePkoKD/supL0QCdVq9YWZwQVS38VFqMmqQ+DTFQCp7qqH9
	YkPh+qz5V54TVi5Jhu+QKdsjiLvz6O+QqVrzmP+zw3l20pyF0rA/AVkl17ffWLyxIUg11O/X5C8
	fnJWTVQcwC9kBafRhcAGVy6YlQ4=
X-Received: by 2002:aa7:cf88:0:b0:6bd:2fdd:4d32 with SMTP id 4fb4d7f45d1cf-6c7c5afdbe9mr37530a12.1.1797276583383;
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2399264a12.5.2026.12.14.11.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:29:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Grigory Morozov <negrusti@gmail.com>,
	Jie Feng <hjf3108@gmail.com>,
	Alessio Ferri <alessio.ferri@mythread.it>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 20:29:35 +0100
Message-ID: <20261214192936.3524787-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <42d2aa00-5e21-4079-891c-0e3b1d863a8e@broadcom.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Florian,

On Mon, 14 Dec 2026 10:23:16 -0800, Florian Fainelli wrote:
> Whether we go with brcmax or another driver is beyond the scope at this
> point, let's focus on getting the bcma patches, pmdomain, dt-bindings,
> DTS patches into their respective trees. Meanwhile let's continue on the
> side with whether a new Wi-Fi driver is required/desired.

Ok, makes sense. Jie asked for the same split. I will send them as
separate series:

- pmdomain: bcm-pmb WLAN domains (3 patches, on pmdomain/next)
- bcma: embedded WLAN bus and d11 rev 130, together with the
  brcm,bus-axi schema (on wireless-next)
- DTS: WLAN nodes, after the BCM47622 / RT-AX56U board series is in

The cover letters will point to this RFC as the user, so it is clear
what the bus support is for.

Thanks,
Wadim
