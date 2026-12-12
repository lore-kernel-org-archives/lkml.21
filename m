Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089106;
	b=eV/YsQvrKrqTxcSeB2cHRBuUJzrz8Rhy7C/4N/QlnDfaFDUuJP97nSmjCw2whlwBKFhh
	 hbi31s4tVn6yq89jGBAI5YEoT0KHIso/YlRODmhPTJr7jk3HwLFZxoqnjJM3BoSIe9k/0
	 VDODk8DNLjMD9iQZ/BqjSIelAefUChJ/2fCxfvbDISZFhQTUltFfU7cdRBVE8m+WsiQO6
	 cLiep3909Az5ZZexXuG9qNFhpMPLWLbWVVa4QswB2gpXLKKbLP8+5uvm0hDc7CeFhiq1H
	 NhFim3bAemF1FV6t+VQ3dJlgcGmw/t6zPZ+gQ0megXR3sAhzAlbLmBbnJOgtegkwVwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MajR+M1p1YvEwwOVMKBWubMWitXULrAIIlAN4nNG6yo=;
	b=c0hNy7xWLxl1AMS3Kye3HqbnIzlU5nFJEIfslU+7mG2E4VaU7lE9bDAkOjzVyz7QxlXn
	 C6ixVLaIV4RomAvsxPO3oL3uOYgNyKUwTA0nud3/yGGPX9nsi5CMVP1FrXMgf5mR9saQl
	 BUXn1OG7R6kw3cEAckv4/7ccl47eKkt9BIjwYiNdWlwuQaeIwMy8SwMEWLiwFN0gE4g5U
	 pXNdMltDA9dbCRdrRR2P623C+QPtY+mLuESclNFtngUX17+JqqhstUM5J7ANymWhXCX/F
	 k2+SIB1xkmJx59OqRdq1qUP2RixCpqKVg72wrIVNS0k7p0ck5XeD+rxEs+u+Uz7ZeEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi6DsyfA;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D147606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi6DsyfA
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso11540985e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089104; x=1797693904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MajR+M1p1YvEwwOVMKBWubMWitXULrAIIlAN4nNG6yo=;
        b=xi6DsyfA0V7k23dyB2M1Yt05ttTWvVnE2w1jKdkQcyht80CT9OZfVd1N+o22tsCD0p
         S7xYLm+afUGeVL3ZfbFxYfTSIRVipUfM0r+gIaGjC+zOqftBY1kjALDbWt1Kxh68an8j
         koK92hIBEYAc119E6zoctb8NtDUOwRyzNzK4k7GrH8gmBbWKn0H8ECbjm8wNHOk2zrrv
         ICfUCBum2bEOTbKc7xJDbc0vjP3+xziD347JNJ2kgRu5jKtaSKGJpLoX/A4lB0V5Lt5J
         nnrJTIWphU0hmUmb3w3AEG/ERFu0ugncvjbrOBcZYwQBBJYdD7633mZfrWbYvdiWlJH2
         ZK2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089104; x=1797693904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MajR+M1p1YvEwwOVMKBWubMWitXULrAIIlAN4nNG6yo=;
        b=FD5JZojen5zGA1QQTauQlWtJurgdbmTivCVWEkrSEIYh8nxstgr+PDFdvYvvimvD4L
         7vK+Oc/Fhg2vSYxxwbCJ46fyNk+Z805oQ/CmSIgG9N9p5FYYqDQ8skYz+876uTGNK3NJ
         vvDOboJ0MW4u5zIeWMaxAwnPv/ExKgxg87DP5eP0HyQDfryWQvcibstwP2HJ6M1xfAow
         SkyFG6cyz91EC71Y4qDW+ZKAH/OzcUCiI8Mi2OeEMB3tfI3xcJdJCa7LT/fFApjmuaaO
         LTC4/h6Aw+R7SwD66yEfn7sEwjgoUuoDyfITbunFzOzBTSbCvUf6YRTdL9dEh/qITqH0
         63cA==
X-Forwarded-Encrypted: i=1; AL+hErFsqYkIpV0DjsNBSZ1y4xp0jT3ByTeakWnhTA5XOMZ3cxtA+HIvrrwYip/QvNTbG6Y9jHi4X2c+f/EoZuc=@vger.kernel.org
X-Gm-Message-State: APuU4Z92oJZpxogQEma6DZYdTcMDNzJ8zoBGyDDZXfOPoa1b1AVVZAGC
	GcmhfIiQR/D5ifj1v7rJDvkUze84c4urKhCRtks7LECKz1geY2M9Wd22
X-Gm-Gg: AZFdTZdMpn8LjGHQU/CtSw0A047667smFsY8yEDI2bwtt1cmsJhNeIN0dTn75L5EJJ1
	XpiqdS2A8d68l57oYcVeZa8f9OAKEqf0qdu6iNDhpJS/TfN5x7yTTLVtli5OVb3QzEjKZCkq1U1
	sTEA+ELfIrnICmESHazIffMb9KR7F2tFT9Y0tZromYz2NMgj3l8S+4BKO7aHK7qHilWnLupCl5m
	eVRNkncnP+4NBL4s5QtcaR8hZwteoqc2aqMuXcwnxYhP/E4PbLFAeGvZzVfUeoK53P1lj/kbvSU
	C+zMVBaviNBgEf0vMLY83UDyUaqtdPzWSZtcF2yR447jYmraiOfTVYoL7RuboU1VBH+WSb2mV9E
	LFDGWSyGt8TgpF/fYDIx8wZujkHhjPLutoVXaiqe8c4k11oD14hjBWzWq6HBgYYN3u7p/Oeq5Yk
	0P/TWrE6ET29JEIQo14vnwxiNLg24tYkx2hT/jJE4BmOqjzzOt9JU9Ug8Lb9JRav06eAzWzJD5v
	0gFCQ2LF5FfbWnL9yzW3/JBoW4lHgHC9GrpGJ5L57vjdOf/BGKN8Sv+vAkYQyaSeN/fIZ73U9Fj
	vVBY7Ro5eMyDhvcQpVbfwyCNStInGmSLjxz5/WxxstqcxdKQAms5y4YjqZ6+tCnyyJ3TuQXtl6O
	5636Y051jImRDFjMWXDrGT2t5EWx/rnm7FN25z42WzD91O1vqgUlG3wwXhA2Bfw==
X-Received: by 2002:a05:600d:82d0:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc34d6e4fcmr44422465e9.21.1797089104378;
        Sat, 12 Dec 2026 07:25:04 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm195547395e9.5.2026.12.12.07.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:25:03 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Kurt Borja <kuurtb@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
Date: Sat, 12 Dec 2026 16:25:02 +0100
Message-ID: <20261212152502.2137333-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1e59239389b5280e1b413b2d51fcc209e1b789e7.camel@rong.moe>
References: <20261211141448.761440-1-karpenkovladyslav227@gmail.com> <33b2845f1d3179b041402e8c17c471013e9c4fcd.camel@rong.moe> <1e59239389b5280e1b413b2d51fcc209e1b789e7.camel@rong.moe>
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

On Sat, 2026-12-12 at 19:27 +0800, Rong Zhang wrote:
> I am working on solving
> https://bugzilla.kernel.org/show_bug.cgi?id=221347
>
> Thus, I will integrate your patches (this and the RO probe one) into my
> series with my proposed fix.

Sounds good, thanks for the reviews and for picking both patches up.
I'll hold off on sending separate v2s (I already have both updated
locally, including the separate U32_MAX patch, if you'd like them).
Happy to test your series on my LOQ 16IRH8 (82XW) once you post it.

Thanks,
Vladyslav
