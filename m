Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301818;
	b=pQLGyaV+j5C4/YshAw92hcOwmqWNzQQO41QCc306ORIdiXg4TkR6OB6hCMf3sOnH3YZI
	 d01AFBfAMbPgwQNjRp3OPOHi/wZYyQ8XsnCAWLXsoV8SCapGIeBOwhE0OgDoTD6CXAPkr
	 n9wOirQ74csFVmRSsuJlsVzRf2/fzyfGFYSTW99vpMrHtusqKnYDxJx3WlE1Yg0kObWFe
	 WCbyj68CBIItH8Lou1MBuh7idNScFCZaplNQ3iSy1YY5CQk4Ixc3m26U5A5OOwhYDohGY
	 i/lfux1eXC75qGp5Jt9yWYDFop3dgkdd/4CUA5t/pVnTkQ7jtnZcMQFSHVnszDp1/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+CsGCnduQKjwY0dPd/QIwe5QnPYYlE9pns0QTCJy6z4=;
	b=F3iAfY+z5AZqXpBhXnv1k4s7ifLLnH7A2qDlcodc4rJneQ6qIOIDEfigMZ9dtEAd2x9W
	 jgxelU2rTUC0r8drks1rGx5v/0tb4FIv+neZk2zR7JUzByfY7K7S5VxUV1cHc7QRhzKML
	 RrC38pckdW9wr7JdJtCmNF6wrgK/fRGflqfhN3wICkX/nEyTLbsZbZFKmjQMCBvxLGrIn
	 MeXpu18mN1GzhaS0/2lF+VtovcyKg9VLMbhnVeT0+sv0jNADuY/w88EJxu470AqSRGQtL
	 GJzlc7LrZmIgdV2XRWTgVD0ebxV2hTpsSfEEz1ooF0X/GY0Uyf8yzw/+wUCj4ynQD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKngGY2I;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A11C606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A11C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKngGY2I
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso26042185e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301816; x=1798906616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+CsGCnduQKjwY0dPd/QIwe5QnPYYlE9pns0QTCJy6z4=;
        b=kKngGY2ILQbDCwskhMBQxY3FbGOSgENq2IuEIdRpneisjIR1HEMIBwv3sQJ1oR5d5J
         b23wd+w2d2EX6DgFaRwx9HV3p3NOZ7QPJILy+C9RRwttGYwo0dBjsusYwfhO09U4JFZX
         SGOImg6f2IavjxwYOWNgqfBVk24B9dU2jw/df1uY5mNI3/1FPFTr6ELbQGhnzm6I22IG
         wOYZyb7WJnTwMIZy6Ktcw05JkZTW34hqIza/2tBYLDXZmIC5STvErM6vt7lBavt9NnXi
         Pa+swtt7RmHv8iUs1CGQKNDPrD4VEpME+anR4/XIf7D3ZDT01XRCBfD8m1NEeTdhImRf
         U2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301816; x=1798906616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+CsGCnduQKjwY0dPd/QIwe5QnPYYlE9pns0QTCJy6z4=;
        b=NhVFnFVw4jnQALd7H3uihvapsFHVnW4PtE2MefZJWNQeoCDPIGXACYgaa1iMpNcHIG
         vcJi4TER7u9NtChPAWJgWQVwZ4eYXdSJ11+sh5oElRd0+K42J+2E76gfNthLPv/GI5ef
         Jh84+K7jK3qtpzFQGf+jXnH8PYIkjxCgkpghtLwL/9lK+Jqqddx5FnqQNdjzTo8jW2dL
         L98Zh4VXbnHUKGNrea2erc04yTmSckuacj97Aj/mrF7s2PKOrZiZdi8hDRQm997DZ3Kp
         BTVh6bxjiaotLFfn7HcmXaEkvrvLL5GRSI0tuEDIBRMYneqRkgmGr1Qqecv6/2kI6c3t
         WQ/g==
X-Forwarded-Encrypted: i=1; AL+hErEmBCENr4Xs+3dSCKO2NAuHQtrJ/z/zZ4M0MFoEf3lxpGJkGSR7msZ2psSaE4m1sMwwS5tkEKeos4voz/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8wafhUW6nlNKcEr99vlP+W9eSOQJHXfKTavIvUU3s4OGsUZIT
	5W8mMqKo8XQicjFQrZeEu9ecDnoLgvR6OXH5iQ9+5BIHnLfIaGUtXiU2
X-Gm-Gg: AZFdTZd3VpqjdthH29DbRv76hTLGTbE040mpzLDaGS6Hts3lRuXMSwzNRpmzjN/JDAq
	JMJzRsfr4hnL/ug5qX+zR95e+svzQorhqiADGRERAa3xo1I6aBwqLQOM2Rr5BkpNMBI/YGMHH6x
	G4CbRzmTQwfzyR18VTJnY0yXBYZY/KivBI+vGOUqQoVygRnCXt38NBYOdXoCfltbuQe7hCKh+MT
	xn6ICOq0iTAAanBMzAyhFVPKyUWk5t0+mbusVbsPaP5YVg3T8GNJJukhlvUGrRYQ7CuUbrFWWpO
	6BadgSFvIgHt8ZPwjvX99e8BA72kDS+fzBLdOxh7R5H8JGb1MDLZLcKTJenFvwQJt9TFM7gpFID
	htLb2Ys3zCEPXjUuo4MESEkPUZYHUrz/fW/v52Go/m9CgACItiJ+GX5p3gWxaVNv7HNfVKUn1QQ
	TunXdCtnrVQqlHHQMqo16He+xyX7C3LSOakfXrwZt6IkoGgvsdrEH8KqiRMV/w+HzKBBbrNpOMa
	jzqB9kBYwrItwvtP/g2jglRy1cXeBBjTQiDufx7ItPcTlY+/zXub3MZHOEdFGEREiXNXGeoTak+
	mT6xm/HcBdkvCyxMvpqMUkGHy/e7a64E1TAzFUlYQmCq6HYGeg2WxsifgVhLOb07ksB9aAyd01g
	7MyzXgwIfb1YCn28MNR5wST1gZPV+0/bbi6ObRkxorS5ef6XerCLvGg5TXa9KPg42CaOgzbq6Gy
	PLYpnUbtU3fL844Q==
X-Received: by 2002:a05:600c:a47:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdcf85bd9cmr258423375e9.2.1798301816118;
        Sat, 26 Dec 2026 08:16:56 -0800 (PST)
Received: from PC-Marco.lan ([151.59.141.23])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm498990565e9.8.2026.12.26.08.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:16:55 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Leonid Shutov <leonid.shutov.main@gmail.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Sat, 26 Dec 2026 17:16:53 +0100
Message-ID: <20261226161653.1428017-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222121426.47554-1-leonid.shutov.main@gmail.com>
References: <20261222121426.47554-1-leonid.shutov.main@gmail.com>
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

Hi Leonid,

On Tue, 22 Dec 2026 at 13:14, Leonid Shutov wrote:
> One thing outside this series: at 1296x972 with both flips enabled I get
> no frames with the series (without flips it streams).
[...]
> I did not check this case without the series

Thanks a lot for the thorough testing, and for the Tested-by.

From reading the code, I'd expect the same result without the series: in
the binned modes the window isn't shifted, and the registers end up with
the same values either way (0x3820 = 0x43 and 0x3821 = 0x1f with both
flips). I haven't measured it, though. Could you run that one case
without the series, when you have time? If it does stream there, it's a
regression and I'll look into it before the next version.

I used an AI coding assistant to go through the code and draft this
reply.

Regards,
Marco
