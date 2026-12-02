Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240912;
	b=T5NTo3vDgvEdKnZPHhvu9It2i6u0bx4aBSqGY3cg/mc6mWl5kA2rG0MEMYaHTJ8bsnAQ
	 Kw4lv4orO24lxTkOfKyvdX6vQAG8yjJLTrKwqLbfxMpfgRg8aw+5fNGy5veVfobE2TLgl
	 /P1Fe+ktnBuwX9gpIe5Kv7B+WKHYoG0KR70RdXtjjwuC7atQaIEkWhspwbeXITUyMzBVu
	 aLjNcudeSSuKRnVLW6Iq8/4z4HxBpuF0t/aSLqD8utHtxdbhpa00Vg7Tu32M3a/ajZ/Tt
	 yMU5fE3AYkcr+8RFb1qYLs7v31rXJ3+jUR9prhfV0kXOXoYK8uSiAusL9IAfdOzgmoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFnxcXaBYkaNbPB403IENC7qemrXV7DtTDhJXVWgYHk=;
	b=wMehUzEbeXUrdM1yDh1t3Kr/Sj9VMomZniirFXSZp1FfODLKF3zz7WuaUQl9TYh50twR
	 K5PUTx4hlLvMAbTUUco4GkAq9a2ZYJkG8vEXl0pgP/pta1BemFbSsJSoBiP0ySfvElCAj
	 dcBMOVHrd/utr5ceGDU0GAjsQaQqRFFRT2y+j44Vqj2/0iHvuVQh6ixA8l/pLDSbA8cnw
	 FgJqP9Ui+P5ZufLja21VAWIrviBHbwGtmi0YM+oPQoTm52W+kETo25WjtsFQHZLhiQQYa
	 cOvPasnVb4PlpUH9lOcG0YG9Oq919guqbFMQVoqTb6u1AcN9QdnWwyo/FRDTbfhha5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bg6pJuz0;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FF1606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0FF1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bg6pJuz0
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9496577d4c4so20411585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796240911; x=1796845711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFnxcXaBYkaNbPB403IENC7qemrXV7DtTDhJXVWgYHk=;
        b=Bg6pJuz07XyncPV0bviV07A4qvspT4F2SwAC3XPae2n9XaBTwRBaIR47nX+1Udy4G4
         WgsjDvZJd3ZTtqwgOcOmTwGoFT/CE2sj5tnUFRRd1qzq6Cea3lfgzHFQRAsr5kTV2tEV
         kKGsstDZgM3TNX2aQedr6iLgaeXjYcORTnWOW1oUvLYX/NtVraNE0DI39j9La2vEABRC
         aMlwsA89OdgYUc937e4pH7SBcrYThxhimll845j1kBO1S/C7UWeZzHqYAjhEDCeb9SzM
         Ao9rQUtSW6iQ8vgi4dh6Y9GwK7YouanPYNbf96NyJ6ZB8ij2QWU6vdeEpirit6KdoyGU
         d/1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240911; x=1796845711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFnxcXaBYkaNbPB403IENC7qemrXV7DtTDhJXVWgYHk=;
        b=KFluI5PXC+4dgOhea7JRfKvNz69euXrPFnTY/H0P1EoUiLD0nKWMq2uT14AlYZpu+C
         Ee4kMtGuMmCn5gPGYCL3/IjsrTmMpDv5+hOSezSN4JwUoYANBlcDO8oalx9OLMevVvwr
         Jt2ve6RHNaomNSfqAu8eF/gX/BcQRfUO3v628uCqpMsTpWtxA0i+8Sk9R6RIcxVxmqBG
         T7qOIevlUgsq6Yfz+8hlhRyqirii3I4DKJYK/ZjNWTHx5uMeFhkY3C9eHikMcpAolj0g
         GsFb+DM5GurkRxkS20lDXPIHivJPzql4DR2tSjOltKYe1no0ykobeOJqNIgIzqrB//kp
         +L6g==
X-Forwarded-Encrypted: i=1; AL+hErH9rn5FclpUZgcQXhZ4JTEHxDcIVQvUWL+I6XOOJGTNubFtS2hVwuntX2gu7kq7pEzti9AJZD4vkA+N1+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gIHh/zFYV9ToFXqKwIol9FfRk4nn1dkvkRLBIhZGJtHih8/zV
	GdHP0a3Q6KXS3XBApNzi9Z/QTTMYWKRSgaalx0FE8NE7CGXeMQApgQa73W3OyH5uNKc=
X-Gm-Gg: AZFdTZfgYqM+M+Dcw4Yi8ivw3BZ8noIWvPWL1OK4fyXZgzRenzJ66nY1Q8F+cj8DQ3Y
	bXAyw2sLpHQ8CBu5CwsRxgrhN3KNOxPvG/IlR0nn13I1h085NBDjkZJ7yqN4aun8qKck2oUaVAh
	UaHxmeWIQZPDnAAZ0+1vpVUqLxJsGrdb/DAtrTD+Su2xGbVkjxzyDFfSFi15RDx9qPhUXdeD0sX
	E1fP7fcsNRy9VFXYgJkuNiil5OuaGa1QwwDAp7vKtaazM84cNJKEJeu2mjGf8Nqk45c4OtZe2FY
	bC3kmpubgtMBbNCXGAEJutrrkbwQZKiB0MnjuBaTIYrKHFaYWdG9PtyFUmESo+cHiZCXnr+kG0Y
	n094XOI6i5B3HRpMTcUc7C5NI2h0i7PBIelr9Tz2FVhamKUp+nvj5ruE11w8eSYRBWDXzZ7ZQV0
	tMDj+bKypFih/XhFanWJXrS2F15CdQzbLD2YnI9lq6RFED5QWdx7oFASMJoGWkqNax1IkCMxKBd
	JLBUJF+f9nhvVqnuMFH1/BenKKudyrujEJvfzfj9Kg76BE4e8ZX7WNE9n6aK3QPYEdZpIBlG1vJ
	1GoHtQmUufm/xAQd5eWRvsQYrfnpPmnpivgsOr3hTcLJWvlpahotbSejXXOcKh6D6O1WiMBmbKY
	e
X-Received: by 2002:a05:620a:2986:b0:949:aceb:b799 with SMTP id af79cd13be357-949b357272amr7615322785a.13.1796240910726;
        Wed, 02 Dec 2026 11:48:30 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm3178625685a.16.2026.12.02.11.48.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:48:30 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next] RDMA/siw: Fix overflow in inline SGE length check
Date: Wed,  2 Dec 2026 14:48:29 -0500
Message-ID: <20261202194829.5633-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <63fd6336-4370-4f2b-bcec-1e18c6b5ce84@linux.dev>
References: <63fd6336-4370-4f2b-bcec-1e18c6b5ce84@linux.dev>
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

On Wed, Dec 02, 2026 at 07:18:50PM +0100, Bernard Metzler wrote:
> The bug is that 'bytes' is declared signed while 'core_sge->length'
> is unsigned. Just make it unsigned as well.

Thanks, Bernard. I tried that. With 'bytes' as unsigned int, the same
test (inline SGE lengths 16 and 0xfffffff8) still posted and KASAN still
reported the out-of-bounds write, because the sum wraps to 8. With
'bytes' as u64 it returned -EINVAL and KASAN was quiet, the same as v1.
Would you rather have the u64 version, or keep v1's check before the
addition?

Andrew
