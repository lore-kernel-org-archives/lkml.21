Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518235;
	b=fy05dDDqQ9mDOH/LHWEU7erZvnXl8VsQRkXP+aDqIYa7W4uTgdLJ0OP9rT3Y4vYCmBF3
	 NY2pJoTA519cP68E+Fef3fhIe216nlKK/1AzCcxmJpCdDxqM8Wx9Myz5gHfJv9TQZ9LCM
	 PoPDyxf+UhZEfqi//70pu8obGKDH05ggE3ny6WPc4byPBUnJxIo1wYwYhVbmEQFK3i7R0
	 iWFY3kTu2Q6h4xOta96+61C5Q+e5Ml1za1mBq+MDlCltRPCi1ZEwG8po+uMv8wb4OMwRx
	 VXf2LXPacIhDQcRwDOnoZ1luVGegu4nhz/ncJPJRCBo0V1R1E4SJsAulGyZ7QusBvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
	b=sIrAok4sIvSxSd/k30+X/RwRKO10pHLFRHUhHL2CTUJfuQp6o6TueRQsFSA2H9C80XEs
	 xiQC/gtdrTV+8Sh6rM6eO1jh3P3P/rUwJeX09dqrPtaUlU0Ns1cA2qQxs5Nmq5cXghNpG
	 OnCTRiAD0bJ1rTTapFsGVAjFXZuxHkW6v7u4aWMkM2X3uhKZCI/ThSFPUFA5oC7/QcpsM
	 ZCYAJz3EiYLDX+0Mae4pIipoAb1HV3C8R8XuBPEj7ZBYyNGt8eRY4PzlghKFR6Wwo0lxZ
	 bI32sNqWghRgRjcjOjhxR817am6JTHXKTVDGzroVQg4gZ5Pn5NsDKHQ+vS4rqp3DYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKXcz11d;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56882606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56882606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKXcz11d
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso13029581eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798518234; x=1799123034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
        b=NKXcz11dd9OCW197peitMu+6FoWerKyQq/N73xV5/BAa0GCkL732oz5Q0KXgKY3nL0
         w3jOn4dmXR45bVJ0Ma8vNL8nHqgk76Ws5eZWT441LUsXGr/xlNn9eOzxXwPAqPb0vgog
         qbSeOdMjuFuE7WWEuYzeCNDcYEYihBOlgqoxMazmWmd/GOt6ewHMIHkqRXAO3pcTBai8
         5PmDh3IDUMOCNJhAQLVrP5e7oTcffM9Zjq/jefcDR5OnIfASybeQ7V/OB+s7Iys0HVNO
         YFjipBBwzQ/Scmvggc7LG8iGPW4ftrm5ktC1e+QYqgXdoPfLe6/gRnVhzJ+Ha+sV7nGC
         8wvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518234; x=1799123034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
        b=Yh8UIxz1bWvem/NxOErrAtf90YPW/fT3ED9YmjWrd0IovY1X854XY6iiuN9RlmEa4c
         s82kqgf8F9MTVTP1BB6sGHFKLb1nhBEcvOI4ybAzeLFuQShBAinfEdVag0aVHD3wO16W
         BwAlNYL3WmhD3f5jYFKdEALLzuyOq3l5X6AH3rJpWpGyYyNLDbkqyO8eX+kepBHQGr3F
         2+RXSrRrMKnT438IvkaolYeuvrAzE4YrUMKhxHeKP1DjmstNXrTyv/dnCyMaZm3Y90lt
         5GssW3SKF+rhgcnWKtp6BJhAYzaNR2ccyR3iwh1tgwrtdsSbwVLd8mz5saO0djIchq45
         q7ZA==
X-Forwarded-Encrypted: i=1; AL+hErFRkMGDD8En64QXfdGKEWOW8IXKdaKJaEc59cdG+lZYhLY9PYzvsTqjKtAhDWi1k+T6lqEUtPHQYt4LLBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEWCg/KX27dDyEN6i07LIWyQECrLZHHxPaTSlYBJjKe7lMJYvB
	GCC6FKAoTs5rUuv8MSocwyBzUViDIc3fEslvnGNAo3wnmHjiIt6Q1Hq5
X-Gm-Gg: AZFdTZd1kyYxXbCGzT1q1kn+uHUEpDV7s3y/JIqYwn3BoD3jmldm/DHySavI8rh+T+V
	6ZM/fsGfKAw8CjFkNCcFMFpDg8v88Ib424iD3Ao647lQHCZ9mWs7oAVySMxfeMLzQX1yg8dy/Vj
	O9+rCPOiBE4mUbANcnkf0fwiLktHkAHb9onLgGQsxiWUij69c0XJbrVBtSXaVBdzmPh2e2Kn2rM
	/Hdc5gLLqLOS16uqw212D0lwyzKSnpavPed9jg4pwxraD8DwMt4TAQjEQ5mgLP/FmEN7EqizodM
	ISOhmIlEX7HGG3DeZGA8iNuFjG3lOpvtd+Th/MKrDHLhTrK63lJaElB7CSMlunvbvhaTAbQrPhw
	7IYU8SzEeHz7lfV3lwcoxO7qULsWK5pxS65P+PNWhTYnFQFcT2T4yV0RWRvJGEPkUya4WF/g6hT
	KGXSsjIDd2Ucanc9Xj2E2OlooBuq2zGLOrm7ntpECSMy1em/hIycA+Yrjdyq1uyHDVsbc27dX4O
	uoV28tuO3yC3SUGsRNb5yuGnKor57UvgrtB6ZU9043z5DilHNdiTRKbFbEWZGT2pVNQCf5WKT9S
	P/vBFZg66KU1KOHKcD2FrmzFD9Z78d6FT5DwVHKoBMWg7Mrwkcgy3yVzFrPKNjaqwyC84bw4bmm
	IGrqP7w/HciuER+AUa8xsVlY4QP9z4rYCxAjAxPjCRdg90GdLHgSkKXjHXfjImZoq1yOVc4EjR6
	4WVK1i6XUQwpvfyf5q/+ov8ZGTc83XR17b9vev6fQNhQ==
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr33818965eec.0.1798518234404;
        Mon, 28 Dec 2026 20:23:54 -0800 (PST)
Received: from kdev.multipass (mx-ll-183.88.46-196.dynamic.3bb.co.th. [183.88.46.196])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm73197282eec.15.2026.12.28.20.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:23:53 -0800 (PST)
From: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>
To: ammarnegm2023@gmail.com
Cc: dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com,
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Subject: Re: [PATCH] Input: atkbd - disable event_work before unregistering input device
Date: Tue, 29 Dec 2026 11:23:48 +0700
Message-ID: <20261229042348.2413-1-nckcvckforwork@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216143800.461-1-ammarnegm2023@gmail.com>
References: <20261216143800.461-1-ammarnegm2023@gmail.com>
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

Hi,

I tested this patch on mainline 19ccdec18fd3
(v7.4-20033-g19ccdec18fd3) in a QEMU VM with 8 vCPUs and 8 GB RAM,
with KASAN (generic) and lockdep (CONFIG_PROVE_LOCKING) enabled,
using the syzbot C reproducer for extid=1e2ef9bcb29af666b2e6.

Without the patch, the reproducer triggered "KASAN:
slab-use-after-free Read in atkbd_set_repeat_rate" on the first run
(1 of 1).

With the patch, I ran the reproducer 20 times: no KASAN report and
no lockdep warning.

Tested-by: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>
