Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517203;
	b=1jFfUnij6dbnckJnspHzjBuFJEeT5fOwawITS7Ma712LPbq7TIRMT1GwzINGR52LxOAe
	 gPlOm7MXmCIskgzNJVdVhvWY668F+tMVDZlyAv9ttYt5PhiD/EcOqBS3u5JTdZyct5lKY
	 bpe8tqYyAVuTeCrUQXY7AKPAa5Ej/dC6DaIEVbzanqTqujdYQIQwreOCvlzAq/siFo1Rn
	 UlYNjEZxSXGFmRsWIgKGFFBy/epT1Vul/DqoYLbIaNHIm+Tqk22W8KmF+dSh7ICMi/U72
	 0Scmu9/QKXaDS9lTFdRutmjjo7GUKay6bOVM1hqApbjk8ZOnN77sOurih9a0/wdTgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517203;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
	b=WClAF61q0DE31wAw8GKT7Cm8bh7U9a2h7wAB39eyFuK97eoJfn7JMXRrYUiQNxdJvkOx
	 I5lSo5fNjDRMIRO67RpJZ6B66ux+Bis9tRJOkxgxLrT7CG96C6+Ndka4IddrEHgibftMd
	 FVGKVtYY+U16sZsqZKfFaqdwQKAwiTLzUX0jznnSbhZuOyeWKSXbAH8fzfA9TfKIFgK+l
	 scMPUKkLhRJ83qTI0nCCzSomJ/wcgTJhi/Mr4Zi821veeP63W201ETKYlka8wpVpFYIS1
	 Qsd5eDhqw1rXxQF/tQ2kWX2atNEn6FDySa916+KzqzLwart7Awxhw8aowAY8R5Fy1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QF+W6wxn;
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7618606A691
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7618606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QF+W6wxn
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-7dd7794a8faso3147742137.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:06:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517202; x=1799122002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=QMLYyRMe8hMV4rBmiugYTGHvDT77GoXDEnVRaJuLtEmTpuNnYXLrG/nkryhOujkEcr
         JTqbDyB8Fp5KDP5X9QSRjVpqNEMQA0oaArM2A+JQCqL+3wFNbaWR6uWOKbTsqFbQfX9X
         Y81xjgD5peN/2vxCbtVrqaMr3Z0nQ7JtZ7z1lSMVZrmpBsvv3tNtCapMxiSV0tpf1PGs
         aSnJfhA1Yuv7yBXlEMHDwbIQo5WszgzTbASPmQlRgi+MZExr4DFB7Ukfaem+52XGTw/l
         gKt+Or8VH0CpxArRHbbBaH74lWVkpMs+yHrBooZ5fw4jfSVgJ7gIezKad0HIkhZIwsvq
         68uw==
X-Forwarded-Encrypted: i=1; AL+hErHDHIH0BS76wvCGCoownx2e3vvLKqz81EKbEC+kcUXkvDPU18wJaHEOP4KZII1UUa/EgUGIs75aiPvdkB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoG/LRP5Zbo5BG3bz8/5Ncz1/Kryb/JI0QP3l7TfnZTa+lJN2L
	kJxpFLCzOnBK2S2UNZRf+g7RNU4446ZTAsb+eMzM0VrREqwW5l5NbntF74RxWEqo5PBIG6aQd8J
	/ojJbnqHJ0hVHn7ytanoEPjy36UAPFv55VTzaHapcJGh4LaKFW+U6T1Xnq9g6LyjYwuRVUR7uCy
	gFKjaU1DCoUmaW32b+XeM1psTkyqH6Tg/cro7wM1se9JrigOKyokyrtuoyXdfJqxnjk5opI4T7c
	Ya4XQahRPNMulElqUhHwxfm
X-Gm-Gg: AZFdTZfJDrPT7Yo+IYcfxlhwhUpjVuS9+2LjJJK1zNv7Ks2lZF+R3N9EZftt34ZgKMR
	MJQTB6YUcWFt96Os6BhRpKon9NMO77NbsJiOdByiQX6I+UGdEf8ojAEcCCD9NfNfnZ4MtfOPxjb
	9DmN6GDbjDHQJQPkFkkJjmdShCKXme32nTP87xbwPk1T6oqEGRVdb+cIXidgBfXZ+zSgoQS2nuK
	XOYFh3sk2p3FeSu7PssFQpsSOOsrs9Yufe1epAtxI3lO2vXTteh4YZbBxL2dcNfJYSujXQM8AXH
	xXztovFI1AQjDS3p86iwdlafaHABo9Dn8eFMWiI7FRX2eRdeLxWOAEz2VmuxjVSFY5XtEuw7MEH
	pxzpYB6FzBij5T4yPre3q51MfjpkLHtHa8NQDaAuEq/qk8+3CPJ/IM78fh2l4+r4J8D7IBbJTUz
	PeNCdiv5PQeKwKsFiDt93jQ86kaVPFTUm9w31+2DIMETLin6AORd4cGw==
X-Received: by 2002:a05:6102:449b:b0:7db:867a:ef76 with SMTP id ada2fe7eead31-7ddc00a5dd0mr7310885137.24.1798517201905;
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dd902decafsm588679137.13.2026.12.28.20.06.40
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:06:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92655275c73so83239186d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517200; x=1799122000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Q4GHWW5nSNno5AkBTRPjg625880fC9gKqjrxzgU1uU=;
        b=QF+W6wxnmxhEzSUJZqORZVk8XMG4BN+9XSsYpYeHq5gmyc5Vfrc+amHGJWxerFQ8Ap
         /XWncv3+AyV1tbInkHnBn37go8wtSdxhi4Af4AZg1u8nohkmAz6v7poBv9bTBKFZGAJX
         YgARKHTrQzgtBRqRH6mfYuqh9t17YpzMz+Oz0=
X-Forwarded-Encrypted: i=1; AL+hErHWio/5QJfEA2G1kC1M1BxYcn7dLveBEBv0w2h95/uj0t+KgykpZIMnOwUYM2fX0BWwM9jnBkefrJvvL8E=@vger.kernel.org
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778566d6.21.1798517200511;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id 6a1803df08f44-9249fc97e40mr386778146d6.21.1798517200081;
        Mon, 28 Dec 2026 20:06:40 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm246879936d6.6.2026.12.28.20.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:06:39 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Stefan Wahren <wahrenst@gmx.net>,
	"Ivan T. Ivanov" <iivanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org,
	Luciano Nery <luciano@lucianonery.dev>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Will Martindale <wmartindale@gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: broadcom: bcm2712: rpi-5: Make Bluetooth address unique
Date: Mon, 28 Dec 2026 20:06:36 -0800
Message-ID: <20261229040636.3480591-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-0-59039f70c480@gmail.com> <20261223-rpi5-wifi-bt-address-v2-2-59039f70c480@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Florian Fainelli <f.fainelli@gmail.com>

On Wed, 23 Dec 2026 15:49:07 -0800, Will Martindale via B4 Relay <devnull+wmartindale.gmail.com@kernel.org> wrote:
> From: Will Martindale <wmartindale@gmail.com>
> 
> Since commit e0658261d1d2 ("Bluetooth: btbcm: Add default address for
> BCM4345C0") the kernel no longer uses the controller's default address,
> which is the same on every board, and without an address from the
> device tree BlueZ lists no controller on the Raspberry Pi 5.
> 
> The bootloader passes the board's own address in local-bd-address, but
> only fills in a property that is already there, in the node that the
> unnumbered bluetooth alias points to (it does not follow bluetooth0).
> The property was in the first posting of this node [1] and was dropped
> in review.
> 
> Link: https://lore.kernel.org/all/20240731062814.215833-8-iivanov@suse.de/ [1]
> Fixes: e0658261d1d2 ("Bluetooth: btbcm: Add default address for BCM4345C0")
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
> Signed-off-by: Will Martindale <wmartindale@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/fixes, thanks!
--
Florian
