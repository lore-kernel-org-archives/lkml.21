Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663396;
	b=MMl1a8OBxwoBclKHW/jqvmMwy1upnrGn9UQFF1JaBbC+ARDN0A7Z9JHgS5dGnOfkRaOk
	 hzvCKhhdL7thOiWSMkxUkEf38A+nZWmm73Ada8tKZ9F+lmxBIkwkBewDeP6f+jGCRcO8J
	 gtaXFyr6Za5mVP5a7PI7P84avXz/B12gWH2NknNrXvSgsQCGaAoSUrWuAFl1Sl+D9JOyV
	 3orVunTn+Rqh6fgueaYTTMxc6Ry7GxNLD6EK/kXU+RQ+QFV/1oSqPbrRB8+RoCYobkykQ
	 yDPs67aiolpSor6Xy0gp6HSE0kDRYON3qvQkRRe62CsZa5MT98CvlC5TOsHYR4MCFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
	b=e4h0vENAZCMyvYURTVu8kZsqrigYA+7A7vDBfDwULT1Fyd05G29/IfvYR4jbcgzxFzPy
	 qeT+QZc4bsCNtXhpqyYpnHljMfBMO2Y014nYxIHHVLjqvuRUUhsUlL0qsK+b0LkXaQoHy
	 nh1k7apxCydPtuqPl4LK0cYmNO+A6gLNmSM8M26BrylSZ6jRbIVpBqFWXmE5bW4e06Zsn
	 t5dlrw6Q4NAyYR+IqCNHKGlJ1l8lvoLdFAAmP1tGPGx4vg7b3kSfk5H/h9FsQEdLU9FBU
	 8DazuNNqGydCU2Bet4Pva6XUZVIDsnQti7PNYYUGYxsjYM4GAsJY1VtANY8caFaO0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rRs/BS0F";
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E329606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E329606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRs/BS0F
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so851386137.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663395; x=1798268195; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
        b=rRs/BS0FS2/0paA1tfhbC48ilB1AIihBghHiELjQ4RpTfZc5KL8YUFgPEYNzGWtxD+
         TIylVhWBTafyzztHbUOjzQUBMEaynGL3rX7WSF/5W6jIcJXh0OuPwE9oD/b2NcxjjFzC
         AFVxxyQcAt46IihD+J+ebZ2biABzuS4MyIQrqEjH746W0aZILiJNeRvK3se7vtpqmR1L
         80j44xu80/eExnzg4TFDrrRfgMyGE2QmjnindxLexx8gn+odRuI/zhahAKnX66toowZT
         63O13fnaSwV+DphQeFO3PD2waWT8CdZ42Cqm2HsgDVORJadzW4dtIIvJMmiwHFamHDqt
         xn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663395; x=1798268195;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iArmiSglU9/3ksaKCji2siJazi/qRmHycqd3ZUd4AlI=;
        b=q+C7ZQ34Q4jq6bnTZbyzSmf+vmaQIXX+UPgrtmgo7P3eDOF6k6LItKLLynjZOveCCb
         ZlRjw+gOdLQbVDC2Y6HMyq/g3FewA3UHGwWBAYiD+ooUGfSDyMqIXfITZCeLHp7ptzaM
         C1sbMi1gNXc+lTfuSx+4yjAHeQvLqxtRLm6IkD3ZQ9rXF+mHiIwQhRw+FWBncrPd7cP2
         LRyMb/rLCidMXibIfybKU364UFs9ZnOOvFp66qd1wVpod89zLniBKrOhEbtJLMb6sc0c
         ZdtMJPb0OZYVcCxlvcQPBoavyL85w5sGXql5+1ToNuwNqPO6njsGyX8f6+U/ShZLuVKz
         aSnA==
X-Forwarded-Encrypted: i=1; AL+hErHvn9a3tyAACMWa+cAtOms4YHCef+q4j0zy+0PVW+9lDDTTyzHvQxI/ufsqOM45xkuP8MO5oNpZY3MRbxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3GS/7MXzGkD9TzEZ4sCcywyKVcKjJWmWvgxmgof03yfSOXDST
	Gpr5/lU5VxVTC9IzocDSq4LSLsWHxb60f7g2kER49c7QblVTVaFmeYFU
X-Gm-Gg: AZFdTZeIece9qqoERWKohafUVJdWjsRQmfQy6koApVxJSD+w2a7AJ/Uuy9qP5OW+sPj
	7NzWUqUbWuCdh9W6YBYdDNgjHYnb34k80c+UpSsV/DFpIN2TNnB/y6OC/Sbjfr09KtkTDn1zDi1
	L6I0RBAUdH6tV/NS1KTDHcOoP13xFIW1ob64Dct3iWYW/pxjpfFBmyTDwMsEwAegSg+SbeFpcsi
	5egAllbblA6tbQurz6EpPbVgtQH7L253bRV7lZ991cfvEBaAYza39tlwH+ck4sMVXUvML7NlHrt
	cGF+uIXRh2d4q98eOaUok3qp01O0EBv6A2R5zvrOxIXWGp0cGlp4WYQe/HtZXxUODTBC2T0wQzD
	u4AgWSiQGC4WpMszSVQfOl18ayJbNj+bx0YV2zsrzlZRoleEX5+/b96Y6MkAFIrwgvQKyYNZpdb
	5yhgpCbnzffiRwUrxnl3XbcdcGavHCc3h25LDr2wzLiT1D0AG0PTum+WV824d+gKOva4vmt/54M
	L5+vAevqOieq1CNgg5b3JhBi2CpHvDfSUKyFrvwzcyhJ4sDrM4g6PeoBedgfCgkPi1Fpm8cUsUb
	dtP1HraQyxZDGlZKe1J0KXP/o+NAT4CEdEfmXNyO3d066UBObyFqnlTTMNwKbwlPoRoAWck4hu8
	5DD8SyaTVfeArt7dKjiv0nhrLuHDzwAvxzZlzp4PFrHAi9MnddR7WJhLcEsayaMIsa8HUBFj4xK
	Lg
X-Received: by 2002:a05:6102:370e:b0:7db:b809:81f4 with SMTP id ada2fe7eead31-7dd930943b5mr123605137.25.1797663394907;
        Fri, 18 Dec 2026 22:56:34 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247d3asm245741241.8.2026.12.18.22.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:56:33 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:56:31 -0800
Message-Id: <DNOIHL82V5AX.AEYTVNQJO339@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Kapil Vaswani"
 <kapil@presceralabs.ai>, "Andrii Nakryiko" <andrii@kernel.org>
Subject: Re: [PATCH] module: Ignore SHT_NOBITS sections in
 any_section_objs()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Piyus Kedia" <piyus@iiitd.ac.in>, "Luis Chamberlain"
 <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 <linux-modules@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261208174344.478067-1-piyus@iiitd.ac.in>
References: <20261208174344.478067-1-piyus@iiitd.ac.in>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 09:43 AM Piyus Kedia <piyus@iiitd.ac.in> wrote:
> Only a caller with CAP_SYS_MODULE can load such a module, and with
> module.sig_enforce=1 an unsigned one is rejected before it is parsed.
> By the code, without KASAN the copy reads kernel memory outside the
> image and oopses if it reaches an unmapped page.

That's not a bug. The same module can run any code in the kernel.
The loader trusts ELF after the signature and blacklist checks.
find_module_sections() runs after both.
See Petr's patch in modules-next:
https://lore.kernel.org/all/20261119-module-elf-validation-v1-1-69a74a84552c@suse.com/

pw-bot: cr
