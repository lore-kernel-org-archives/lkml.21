Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796789508;
	b=CuhWIt9oQdFd/RqPqcNjAY68UiZJ8C+0Hy1KpDOrmOs2yaZFsST+bbHzzHiITbiT4eU+
	 jF7fJG1l3lwaeOxvmgbJdT9d7QRBXTJjgr6Hz65qQl56mb2gqW0u3WpBEa0agwVP4Nyts
	 GGnhZQC9oU3YIVMrLusAlC+mINEkJ02KvT6HLQ1eM/WaVK2m8zwBn4A8PeSXOUblqm25y
	 w7SVAJnR2eLb2vaTRn9ti7J8dnqhIYuX34v07+xYYQtdIqX8HKVAiJqvzv280mJ34kJSA
	 K1eMznwD3IhGhSUVDSzOhbQWYeKhqKvHKCUim+4/qc8WAK9a8Bvw7oBws5FoyB9eXOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
	b=AzPeIlAXT1dyc2pjKEfSD4aXmwVWDWZaSPZA/xULLm7GdrclzsYJ0o94VLZsF8kz8m/f
	 BxFuahgmb3anwcNj64tvow0/FJ8wRfksy/0gtU4YgsqOqucq4tmzea7jnJpc2qKTNh2Sj
	 L4+K6S8fRXJnV7PLLEdMVoKoRzNSHg8ob/F6oQ7bJ3f1dH88+EmBfvor4CiAd+AcKrCUC
	 jbbXef0MUPOFKvAheISjnJfsdDuomZflaajHgp90FRFv93TU21/s8UqCP16k6FkYoZFr0
	 jKuhVnOxxXcx7M7ovg39QDcFMgd+ZkC5ENNMyFeY3hP3podoTUdwV/eoGGVIxTxE/zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mKjY0GDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F0F606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F0F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mKjY0GDi
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4e04eda5aso4216587b3.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:11:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796789507; cv=none;
        d=google.com; s=arc-20260327;
        b=KYZjetHcHYMc3Wp1tAWxlXVpLwNtC4hoCAsHnW+UGvNfphlOus7nMvSpFQL4nmvBwK
         UDBhoz4AnlDcFVeVS0cHX091RPqMZbo0er6UaxAQtZnEaExV+sf4q+NccgryGWhnenrq
         71Zd7+zh8jbT3cRhdfTdvwzvCOj1+6z5x+/NyDI3uOj0XgseEkNnnslCqOL8sOTfMznD
         3cEXnHOnoQNA0UABlRzM+sb3T+y3fW+ynsXE+aCEcr39PAN3OpzSHho+TfFkcr2Sq3Tz
         OvT3BdgJa7xHU7mp1V3nrCZFnv+C8k4TjkXXd+R+1LufYSR2XkOwUszccSvmfqQAL6lL
         IOHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        fh=HyQapDG7Hu4d5Gm7IHWQ0besIvq0iDV9EW1Hx3GdaVA=;
        b=EvlLEy6GXFvxJ+ELMuohDI50mjpiYv7e5yNH4/34kxkrxAkv2lhE0YJksR5fhvoY+m
         oFnheA1b+Py30qnFyNgN4F6bRT4rG31Wy/emVzmLaHYj7ThUOzuqRY1iCXQ2NfQTHtAh
         4tkeXUAQFRqqh3WJ9GYljufJwd0pgfuzWAVjXs0ETmnpJSiWfV1ZikAstMFjI5vnFAOn
         IX8AQ82HHJQQCgUWSzh2pAuOQV/GMyruNWranqiRI/zFcUh9CeTJK39bZ236MzIs7648
         GK3MTH5nrtjoXCoBJjfHySIzbExocqbeQUHz3jltSmy4W0fIijjL01/qwlS4uSJH4lOq
         pIdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796789507; x=1797394307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        b=mKjY0GDif4W2LfWPMWaZp+mgMAYm1/O2kinVg/LhjtIMVYhQR3iNNQW1v2EEByQc1J
         d6aPca7QcNOpGiv7blknw0x1T2lYngGJWQM1bYezSptaZ3BovTgvQe1XtuTvqd2xgWlC
         Kf/LIYSzpoqEKzD7jBMtZ3XvU1meL6tH09leg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789507; x=1797394307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        b=otU2nKxW7UOwQdE4Y3n4BTJnQ0suKix+bec2pJ49xgfBiwug+d0DPopQl4E5ELzEGS
         gVwZJ21+rWs2z97ZnOPXlXGGfZwObMgJLE92DpcBC2zc+qR63BYANhUSWn8pbJAyVNLH
         aHkY+7nYuuIs6UAdFkat/K5LgFkYz0WOSGWV90WC50dQQf6Vx3U2ELbSuTSmqUZLYa1R
         CCaTa+GWHD1JGev6ujG5eZfznjBtpunVHE8xbOGRk6b4seI+Rspr7/j+JPsXSqY4Mzg1
         zSX9H6QrAA3ZV6TQLanB/txAdKeeXv423Lj5ZKM2KGZh7rtNhwtpWLyZlqDRkU0tP/OQ
         p6pA==
X-Forwarded-Encrypted: i=1; AL+hErGJ1++ayygR3p3jfnjRWVdjHQAYyO1Px1l6MnQ8uNtt+IAJr/VUU7Y2lg39yb5epnUZ6XJbemQ+ZYnSPuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBNkSIlReEMUXIpVNTFd90Ar1OXAf+XVsycap4xjGgdNN/ERTY
	htRGi12LGsWic+xwlhKz7G/axC+aYa36UQ+KyckWW73ju1W75UvBUJl8T4ymeC7I5CzSC8X7GfZ
	zoTQUTO2l1IWnFKXlvz2HNkuL1yTAtM/t24eDXFtA
X-Gm-Gg: AZFdTZfztCMTD0tmW+Yr3U7oQNRQNxvyYw8WErLOPlY6x/cXuPJ6HiYTN95r9CCxT/U
	EgPodu3giKxaF+tYHZNHJ+uXrCH74hL5r8/CeWYWukwqTFFGbrUmO7AjWvx17Je50LgpgBJaWhi
	ffRhSdC5bIA2JLI/hjcNcMgM/l/YS+llqeVEHAmideECj3IWvgWbUa8jqHjtKxHOnWWTAF+woL3
	sgn1OQzXsjppN4mlRUe4R0zPKHbkU7ZVUoAND8dexnMs1jyuqvB696ehcByqZ6YXAc0KYF+HAVt
	GaURlyrxp8oajZeB3vkb6JW7XKN/8M00lgJMhkbB07w2k7fyevHbODJvWvetBJg1WVcm84gKW1/
	XYTJiVM9beA7UdqyguIlJ7rOfOEcBDzLfh6oT
X-Received: by 2002:a05:690c:6602:b0:8b4:ccfc:e397 with SMTP id
 00721157ae682-8b7359e56b3mr6976967b3.11.1796789506786; Tue, 08 Dec 2026
 20:11:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com> <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Wed, 9 Dec 2026 09:41:34 +0530
X-Gm-Features: Aa3M54q28DSzRXDjIAK-edsjYs7-BjkGHnmEVXinR9pwpILASsRCpmUtlqlPeDg
Message-ID: <CAMdUbCMzPm3WeEj5XVtK3q2fFdB3EU3=RC50423szfjWexieBw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	"ulfh@kernel.org" <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks for confirming the 0x888 behavior and for being okay with handling
it in a separate follow-up patch!

On Tue, Dec 8, 2026 at 3:28 PM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> I haven't noticed any obvious issues with the v2 changes.
> Could you also confirm whether the PCIe configuration
> space has been verified to be properly restored after
> D3cold resume?

On both system resume (pci_pm_resume_noirq()) and runtime resume
(pci_pm_runtime_resume()), the PCI core runs pci_pm_default_resume_early()
-> pci_restore_state() to restore standard PCI/PCIe config space (BARs,
PCI_COMMAND, PCIe capability, MSI, etc.) before gl9763e_resume() or
gl9763e_runtime_resume() is invoked. Our patch then restores the GL9763E
vendor config registers (AXI_REQ, HS400_SLOW, L1DLY, HS400_RXDLY) and the
AER replay-timer-timeout mask via gl9763e_hw_setting() right after
disabling LPM negotiation.

On hardware (brya/taniks Chromebook with d3cold_allowed=3D1), I verified
across 10x s2idle + 32 MB direct I/O cycles that PCIe config space,
0x8a0, 0x8e0, and the AER replay-timer-timeout mask remain intact with
zero I/O errors. To be completely transparent, our brya/taniks test unit
typically stays in D3hot during s2idle rather than cutting Vcc in the lab,
so while standard s2idle and runtime D3hot were tested directly on
hardware, the full Vcc-off D3cold restore path is verified by inspecting
the PCI core + driver resume sequence above.

Best regards,
Athira
