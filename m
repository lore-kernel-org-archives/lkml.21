Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064864;
	b=0mnrx254Xrb8FzbyfBarLoj33T8dar7BskvnL/g+lsWsdkqOhmqnMCDiwcSu76vHtxU/
	 Ecq9DXXcn7pv9sjWMdmmJFAGP/IqQ5KoT0b5nTyuLqSGvy9gVPq9Y5nB4mFvtX7gsWvw7
	 4rdMmyuQZOmNowCdGS3e4UxjFU5NhkDdf18qPS/tfoprZPfrCogKsV/Y2tg+IiFceyGQw
	 FA+zVyi7bfDZom23vRHHx4Idoprx/Tz4FcJDNjvf2BDn8/T4ZVoDzAaPLed/CQSt1U8OZ
	 OO3QZVC2x9zm3TUOjM3w4u+s4CYaJ/xWKEsgeg+JHMaDq50sFKhZ6noVl0uy/a+VTTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=S+rvVhyuKPq7dRYAcEjitWJ13CyqOZSPfYg31Brtivk=;
	b=QYpRmcpkuv7/1fWZc3CTjA7Z/8dma3Xt8iorykP4vrUrxv8X9qO/2qAxxICWaEQMfhfj
	 p3LOa6wdsgbFZhcVlvbypLkUyW6UOX654hVerO9Rsc5DbP9k7sXWh1dUNl+2ojlC6V8dm
	 54uSSbn6fOIbh4Wf8yhpvluoeCqMnLKDhJQJ3+bCBgPyofebdibGdQXX46mwaieqWkup+
	 3/e1lU6Mmk56MwUQRk8xpFrlXYXgqCoSnQ11ZC4swTm0FKahmNo6NugeTQU1sBAIdsEV+
	 CxKqoWx+dXoPV+0eWO+yFryR2tuB9jLkj+K0bogcTUUlZvq6//p2uh5p+FGEUjF0a7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezvJgRGV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8D4606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8D4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezvJgRGV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so10383644f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064863; x=1796669663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+rvVhyuKPq7dRYAcEjitWJ13CyqOZSPfYg31Brtivk=;
        b=ezvJgRGVhUTDpxQpvOt1PhuFCP1OyRMIGyIWjC6BAJZPfkHZ9/TmBJhhJMRNrRadL9
         QM8LT2INqJVYI3T09+70UolRWKnQfKSFM5JGPR1pF8wMYCEyE2zEMGcbfNkF3vBG704J
         JlxEzxfugSOLlpv8hH6uLPaF9Kshz2BJWvSXpNbLO4VEAe6XYAoPwDDnHlyP9rMHwPK0
         ibc8s5493QE0VTiX8sL/NHYQDUYF1fyYI7qPd+p9z8g2TGRwK+z0gz2sXIUjr+5aXsoQ
         9fqUNCYEzbkHVL0YjHahToYNSoSYFMx/9Uiuu/aYI+TphXl8tIyDrZkP3ICkqIqCBuUx
         KKmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064863; x=1796669663;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+rvVhyuKPq7dRYAcEjitWJ13CyqOZSPfYg31Brtivk=;
        b=gAuY82zrzkvEN91lxnzX9/DxPmZmGiuC67e+HHjdgXxIUDEGyNUJgqBjWw+OklPoTf
         1n15IF5V27FrcM/XOLmzx8AwCuNm39+UG7cZGsHV+pP5Pe1llCIEpPkHif90rpmk/NdG
         oejccanhkBgNHs46u5SZJfxSPZc9Kw3DtLi0sBB+V5HHE/UhLQRx9pa2HMnMASQcrGHA
         qbw2ovx6FMPIqDXce0ZiicVm5SCiCGxST6iL4AzH72oPMXCkPBip2OjODO7FMXrj3KxY
         EO9OyI2+ZbpqHG7KcWd/P2Fi0bWfqytqfn3JuhiKDAVpHN7IOkgzqCttbQxgS6T6Zgln
         5+AQ==
X-Forwarded-Encrypted: i=1; AL+hErHXzEDIOfK/GLqGHCX3uQFXhV3Bis7uJR70tgraRHt5v4LzKL1IB9RuyV1YnKUgCMzOIM9cu0w8v1ibhKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eruhNQcOE1ygKnJYnwnsjutCSIUqq14LRrXhj5CWI8XncGXTz
	2BWlR6b6e0hxFNEaF4K3ZFGCHM7+w/SFxwxUsYSQnL4KZu8ZEAAmV8go
X-Gm-Gg: AZFdTZdiTWMD1hCGFDxazpZoMRHjjPM3eJjo4QngDmxemmjB3axTimgM94s97dQKJKA
	kM0O16JyHjJzWfFBQxyFErY8YA/u3caNSWSIJyq1Tn/BhKTt3DnTl32qsVBXs5cLdaDLcZOTiRt
	ELLInfhmCFKj8h/K4Xjvno55YNbhWpzb5/fT3/GgGRz9Vvn/Es+YoWv5YWpT11Wl1HBiylhKSkF
	c9nNdLEHgo0mFwOvNFC3gFHgt/OQv8ig9byYCX3EhpCs6oaYfaUM7968ymiPirVtj5vSRY+snde
	ICpmb4d/sTGZAR7G/hWe01AGgO4MgkYdhLteR56Cc0aiQe1xjzd/RFmIhMf+dv6PCdz0Hkx2pmP
	E8wfamV+DGnq9IxZuhVe3bMWBBjL11KcbrtZCiipu9ipde0XaO2laTjh6jNCCV0r4IpNmm5bHif
	xdStAp3M6dLr0skHC6WiXlSVMEo50CUD1MQ+MBC1WzwPlYfTnC0l2Za6kPlZy75u8f/DiKoAzBe
	cW9TgKJOVejZeKIFzHDYypkzkJb4otS9uF43n9cV74iHmpeNKErQvbtPKSWftlHRPqPCs0dUhWn
	EpVh6MVPSMPCfWAYe1wGAUTrIzMMeNMLi8DyTzowiozWNmdttax2QUA4HpdYQ2igSqcdo0WwOIS
	TC8uqH4RK/ay3856uMYduIsHOcIFOjJADu0UGEoiiGVB4LGsWLOdwuZbI9GK4UpPUR4WEXPo=
X-Received: by 2002:a05:6000:4617:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4abab5ea335mr68489629f8f.1.1796064862657;
        Mon, 30 Nov 2026 10:54:22 -0800 (PST)
Received: from fedora-portable.home (2a01cb0082e4ed0003fef01df0cf8b0e.ipv6.abo.wanadoo.fr. [2a01:cb00:82e4:ed00:3fe:f01d:f0cf:8b0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30254567f8f.57.2026.11.30.10.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:54:21 -0800 (PST)
From: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
X-Google-Original-From: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN reservation fails
Date: Mon, 30 Nov 2026 19:53:48 +0100
Message-ID: <20261130185419.101774-1-ilan.bonneauzamon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130183410.GBaw3BopZC5xce-C0j@fat_crate.local>
References: <20261130183410.GBaw3BopZC5xce-C0j@fat_crate.local>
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

Hi Boris,

That was poor phrasing on my part—there is no homegrown workaround or
out-of-tree setup involved here. My point was simply that if one root's
config space cannot be reserved exclusively, failing the entire init
skips setting up protection on the remaining roots, whereas failing
with -EEXIST when all roots fail avoids reporting success with zero
protection.

Thanks,
Ilan
