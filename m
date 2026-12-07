Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673251;
	b=pEJ+JY5QJ5Cqc9IKUjGWPH3hG3UxwUuZWKhUudCvhOL4Yhe5ojZoPhyl3SYKU2hPa3Xe
	 UpKzPdtCXbiToApniE2BpzfkMG6M5wAaEKlm0m0542PWPW/7ZRiQxJ+jkZJBkhLdxXN7C
	 8rIA2/U5ubej0rCMjtywq6dxZCUfvlNGFgYZqgPTFmPvt3CqOH88ujz+nOubORadY9MKO
	 vHZ4lfDiY6VTEkqpRfeKxbZWaHgzDxAy36Q47H5hKsm0rU7akBp1/bznfhnkUhBDCzGLZ
	 H78G0+Fabje8IsZHQApMAUXkoeNojXezRrSk3bQ0OZFugPijXb5INy8mUpax52BXJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
	b=mYfwl4dhXbUdqXq26Em8qZbXV88Bc0REszHzuucegeHhx/qcRtrBP3UCqtStXaqNZerS
	 WyKt9PGO5yrqsyYwvJElZwqgxyY4IrjakOp/c7GutdMj4yANr8++BKWk4aYFG+MUVT1rK
	 ihbKplWbERE76r0152rAn/wBfcgFZq15Q9lzF3oqLTeJVu2khiUQ8akAkBBBlBDTuSZ2i
	 OXU+ZOKCECMRCkxMx3TiA4wd5lXrgivjZVy7ha83HzOuHMDHHEoj96quaYAq5K49YG/mn
	 0KpDBV53xz8futXSOA4inN2CfoZANe8VE+lMiQk8ML2qFqlbksaGSubKsm3hp6oz8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkhyN+N;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C31606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkhyN+N
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1623715f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673249; x=1797278049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
        b=YEkhyN+NOHjEJ6+iXlBmKjXKb3mFyf9KgZBF0HtN4QWLyktDXD7Pp1jp727JjoUdHP
         7S2v417Jq9sxjyiqiEcIK+lJ/z0WYi03/StboM7PxedMtqyb5VCxiFtZde6AkyOTp07v
         PWSBAnaiUo0F1yKzj+GOyWv71blzDy1ev5HpV5vZfSTUbdgPuoXTnmGVyaJfIDG79/T7
         RNMbAZgnh7fV+p7nhEpOOZVIHkc+ZgTv7r7nrFFkjqRiBuaBjLg5uhug8DtF+cJV+K+S
         v2ctwYf0DW0ES2ftUaPZSf5kn/IzwV6INYHixMi4kZFRaGjDH7uLeLiYcmPpLdzWWe2D
         HQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673249; x=1797278049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zq2Mb0B3i4EvEOVHDZ04xpQWXsSDulRsVlgQdhai878=;
        b=y5QZkAxjA3ujeswgqKk2oIZIA52O22hTdOQ1INi0TXt8prtmFgEFmF2W0fMz16uCpA
         7ecGO+cewozJQ4S027yEkhOLL8AG5mBBFbbI6cjsaCyUx7IQageJ1TtVit4Ud8RVEufS
         WSq4xdK+zzM85F2ROeEYwwBHiui8Y+RKSOIbin55b0ueXlFuYio4m6ibilxnkpJUxM8+
         76Q4uOqLmlC1J2nJ7ApniC+1VInUX3wtVzJn5pcXjUCb34X3XHQwd+o+IIoRPMKBtbIq
         i1tMzTuF1QVtcpHr3mXEZd2yRPnOAJM1WnG3ItA7ZQnuTEzqBlRIg2kzad2hWhHKEyZW
         Kv1g==
X-Forwarded-Encrypted: i=1; AL+hErERQIsBFDZ7DE/90oR2LZQcSCjTduAvXx7JIA8b2ZDfrpZzXjXv31thnpw1LprF0Zkf1ERUDyzwDGe0ZKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8C8Avqb0DxJzQVUEBeRdVFvC/RPowdyv0s2j+IqlB+cr2nIuw
	BP0AD2Rm5bHPsAiBf0+Jb0Nz3FMUqxmko8KJ9LaH9hnw4YDRoxmDNXws
X-Gm-Gg: AZFdTZf2FHwqCZlzYMW8rwXNPQV/WZr0X9sVP+ndGkoVkJJiu2CmZaso9YgdKL4k0XD
	OalZgFK+vM/V2hh3Ff342ViQSJcSaG2TWbmId6rcSP/qBkgOpu4tiPr6UZmCuvMbVJuZ+a2T/FG
	xNHZ3v2WKX08P2lJ/DTNIeCSIaeYFl7sqPUvXhL3H05H1YAbFxGP7FYKOnQ9jzxoTdYZkAYqHEy
	LXVjWdrUiOXzI7M6TDepJ6pgbyvjPpJc51P2MHqFa5NYyRZ5XQ5PpSDSa8ovFgYdjzLzY/ahEUf
	vncx/Ik0mB3DrkJZPbZ7AfHguo5zaEhs5WoOBvsLGztzUcXepJRI1oFs0vyNkTfK79dVTT2cESP
	YjU5XvSU6UfZK7FDfIzdbUGK7dSZ942mH4UlAW51xbx3mv94oVITSlAW1wVzopF5WCQBxIhcyYe
	AZjHUbKsYXw9uOfLvnJpaRTpxl/fchuMx9AyNtxFj8HwEdvHFpmS+kUzc20YI4/Y05ME5iM5Qre
	8QgRN9z7XfFifCKaLfVEoHF3InJ9J47gWIjKTFhpZwfCDqsuDJ/cX8yK8I6Ib5481ZAnAMgpJS3
	nOsue4XOMmj1+qOVRF6UmXOTzQwXzIxtvJR+nP947/2Oq7w=
X-Received: by 2002:a05:6000:2b89:b0:4d1:5412:fc56 with SMTP id ffacd0b85a97d-4d1e8dbcef0mr15163933f8f.12.1796673249122;
        Mon, 07 Dec 2026 11:54:09 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm26861148f8f.35.2026.12.07.11.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:54:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Mon,  7 Dec 2026 20:53:44 +0100
Message-ID: <20261207195345.14981-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com> <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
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

Hi Linus,

On Sun, Dec 6, 2026 at 10:07 PM Linus Walleij <linusw@kernel.org> wrote:
> Don't do this, let the watchdog handle the reboot.
>
> The following patch is already applied:
> https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
>
> I don't think you need any other patch so drop this.

Thanks, I did not know about this patch. I tested it on the RT-AX56U
with the reboot node removed, "reboot -f" works and CFE comes up again.

Will drop the reboot node from the binding and from the dtsi in v3,
and add your Reviewed-by.

Thanks,
Wadim
