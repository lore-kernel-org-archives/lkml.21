Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748427;
	b=mxDLRRbgZJnGFPZrCG0PEkIBupWeUDEhgJUU06k3cc0d+6PwHyTBgbeNM7AH2nfgBSff
	 5U3tBDmALRE/qHdjvYadwUClUTqqopi/dIh3ohZ1OmDRQcJoSrTp1jHa9v5wWizzt0Dku
	 h54RY7K802+mgrqc4P+YyncwqxamD1/pL7woWDOnYn2RfVEc86dlA4OMJHhT8YnH+wpv9
	 qNwH9gpYZ7SLMfwmkmU/WnPYtTK6FrDHPx4Glj7zcvnN71xerAjdRFgFpK8vj1u1dOio/
	 KYuwgO/NOwHI1+gnmseVU89TWk1t3TJOiPwgIILr9o+8MfiAxBogRQGC+1uoCVHuZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=brI0YWiRuPt9rf6BMK13UKCfcOELv0zGsjoZ9iyLx7Y=;
	b=conoHRKjvn1tw1b/L7LgMYY6eGr17WMMwocj3PQK3mbX2EANPiY6fK9l2dUihEuvCgn7
	 Q3D7lFU97mxM6Xl+V5wPnfZEaJCkHLq68ERDpGZ8tdbTx0QsxnsjxvwuAjSdJO11cUARY
	 sD9ST6EFNRktdmJfWIHvdXopJlmW7mziw8KYpZUI42Z/8zipNi/ZW//Gm3Up+5BDp89r6
	 maY8ddaF01cLTiWaV6kM5J40eZ8Ezmn7p0+Z7RS6oiuhOldq+cnYhe+uQkrTlc4+sJ6xp
	 ByBt9bMZP0sfQQOFiuhKUutf2CdqwZyhN7saQFu5zP3XQLE5UcAHJI0FvBH2ydzZ6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=so+NEVLr;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863D7606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863D7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=so+NEVLr
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so1373986b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748427; x=1798353227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=brI0YWiRuPt9rf6BMK13UKCfcOELv0zGsjoZ9iyLx7Y=;
        b=so+NEVLrKuwJi1vrdqRlA9Jr/w+sohED2Zqk9+eR/i45tUZr9vJaO4+Q35RykcKd/E
         8Kxl80P0+Snitq+N0S0dCmBYx7E/gJVCVR4eO/A4aBTBMg11r26nM3ug9RJ7jnczsiGd
         Shw+6L8c2oZA2O7CHZcWVafOItYg3yz/R+u54vKiOxOBXJdq/D2mbw0IzJN1dF78yB7Z
         Edd+HWx1CSajVtPAkHV6fcOP2Ed7dbG9Glqebk8IoQBJFSmH++ORA55W7JuZkDpswIs6
         6TZ1cJj1i3wKSbWDP+0GshLhykDoSUvJHxMb8IikxGSeOTFumCCRpt5GEQDBZYNra30h
         JCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748427; x=1798353227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=brI0YWiRuPt9rf6BMK13UKCfcOELv0zGsjoZ9iyLx7Y=;
        b=QTG39OiqOT0W3+9pb1YUvnyNB1DF+z2fIEHzz8rIy8rMqXci0QaPQLSLkYgTJfw62L
         6NK+FBbJ8U6xOhh3KsekulIgwJh/+dJPme7cjSSzcaHQLAv85KLi3MB2t/dfp4x4w7Gv
         2aHdDAKOX9UCwsUse5BZbRtHZfreqkD07zqfDRZKZiEp2eQkwNggJNzvhWKuxI06uWWn
         RgGe8RZhci/TIwYqhvtA8413Vxg2Rojgd92+bPMvwUT7MfIYe22TvvZ2PA5J1C6EDzLQ
         U2LKlFEjb/0S1uAGrNB06ADTSbSxJK6cxN5WkH80b904N9zhYy978gmkdBPp6vvNUj4h
         d51Q==
X-Forwarded-Encrypted: i=1; AL+hErHMJpOS2a1E/Gg18jszPdmiGy/SeR5Ypvj/PlRNSkaezmeDM+PMwjQd4StBZXSgD2AdqWLoQ+IeLv52tRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeFx2qqE+rUL6kkVyL69bWehE4f8ws1Tp13SDj4FF/cOMR1Hw6
	6A4VyiGr5SNBt5mn/zxa3y3Mb/6Tf1F77lgGQgta7xRSLWtRnSDs6TbK
X-Gm-Gg: AZFdTZcw0lRIWywVcFH9t1pWPDIvbchvlFrWrw0jVrpnbQNmq15wPIElvl49ddFq02+
	DlsW4wwVCHrqrXj4upMnesgR/J0lDtWRA+EfC+KBpNjZ0LzRUdvAVqmyXvIq8VYcsSph1lXJqHD
	+0NSuKFHvAUiiNOqX2ydrdLNXI9R3XRzXw4prAlcPnIhqpXYznvXK7c5jMrsoLBfiJxCVWj2L9w
	mBrALQt3ZN0Ij9xSjcwfVZP9Mej0jYjxej//SxZ8NIPCjJnlLe4Z0qPn6w0BDaaLHyfru8uRtLq
	EdJEn6Cqg2SymXCqmJ/KxDFzv+1stuS8ua3Oi9bkQE8sSqjruDDnArO3WiU+Vh0DJmulDkVYJtt
	tmXzEaIPAMh8bnnHCQuw+9L+4PLaoAQiuPkr/fy4Fgetq2kPqdYzaVD/Lj+KMrOviKxXfUJTH+b
	HpXjsfs696w7HwH5bH6DiAmlxVGLtl3bW8K+Re4t1BEBEHv00fv51ywc5crP5+Xk594oiIzvwDC
	YpYcQcB4gssAZez5qKl638iFlUAsCH6hi+IXMF3qQpbEeLL2DPZwJ/IRGwesIxQqm4XJcAruQHo
	++d5/KCd1nvAyY5cA7cVzIUSbqknyner6/5yaPkH0l4I+zS4hHmD674=
X-Received: by 2002:a05:6a00:90aa:b0:8e0:c5fa:cd1 with SMTP id d2e1a72fcca58-8f2461269e7mr2788090b3a.57.1797748426651;
        Sat, 19 Dec 2026 22:33:46 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm2553998b3a.9.2026.12.19.22.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:33:45 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-mips@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	=?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>
Subject: Re: [PATCH v2] MIPS: Make cpu_has_mips64r6 constant on 64-bit r6 kernels
Date: Sun, 20 Dec 2026 14:33:36 +0800
Message-Id: <20261220063336.1296074-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126055324.3562889-1-shingekinocore@gmail.com>
References: <20261126055324.3562889-1-shingekinocore@gmail.com>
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

Hi Thomas,

Gentle ping on this v2. On 64-bit r6 kernels, it lets __fls() and
__ffs() use dclz instead of the C fallback. It still applies to
mips-next. Could you take a look?

Thanks,
Tzu-Ching
