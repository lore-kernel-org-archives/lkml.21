Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717497;
	b=UtYrjdSX1oU1zaEU3ADBWZsGNYApWtMBD5TSk4GoaRUmto6gA62JYM+xFggyfwMaYIff
	 tOU0Ch+o7tZV5WmqnJVRt8RsJFP8qnyhp2GyZV+5wTKuqEFk+yWlZ4JLEHfjn3KIif7Lc
	 2rUs4VWP1WjBzdvzoVHQ/yd9GUG9HUKNfmcUHjfeNcDKQua2W00H3uvBMdcLstBFoUINk
	 9a5rY7gD9CYaRUVeCqB78GQEErbE5pQRqcUjQwt/wgzrJIUhhhDqnx1Nowp/6whX5t1nH
	 sgAIobAN/LYNSJ59tjg29jp/lGf7hu0OwlFvCPNXkrfNCyxtNpMRp8yuUKmBhvpldoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/a2LocB154LVcu6pB9rUaAVL0Uf/CPUhZWY2UOwzMxQ=;
	b=YdKGBk77Gw17kHmwvJ/UNVJ+hdSxJlkAylQP3OKCwQEplJwuHkEmFwIrbDedhh+kxNtG
	 LCP0IZnb+U5h5mzyC5WupQEIFTyycjHt2IV7URftJEMdnluBe6e0kjkNko92xrRKEkjBc
	 UoNXnjFUqVgG0VVItOqGFUfZmddKo1TrfW0Gj8Be0t02t9pktYXeu9HC3ymsrjMMfyIcx
	 G/4auBB3X1VQL591Ol9NiMZwuFuBDv0kUR0YegpTiKNh6nWwQ8Q0JgvLEx4H/KD9Uw3i6
	 FTQIMBSJHNe+9nKGv3wMtXsMGz4F+TlPb9lEy0yLdi6DM4+BtIIW214KA01EaoTASnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vy/2KM+e";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82929606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82929606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy/2KM+e
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5a82078eb6so285457666b.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717496; x=1799322296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/a2LocB154LVcu6pB9rUaAVL0Uf/CPUhZWY2UOwzMxQ=;
        b=vy/2KM+e/u2sCyBpp/WJoy/Na4PT2Psfg1qsrzDmSGaEqXQXpUpD9JeJmjLSjc/zOe
         SY5NL2D0hQUUIHrIa1KYOE4i1A285m9FsQab6PXJe4N2wI1kWnDL04OFZ6skWCk9oR5s
         6eNQR4xbGl5IIE1s8nzGU1Wml7oCZxMndgRnXHkq6xVvYfaJK7aKRf+Oc42Mn1NsotIw
         O1vg89b1TLH3N/oHP+SGDYXjK7//DCHpckHxTthfW1SkCPjY0OqWCVMSP+JX/MxlCrQo
         LsM2bQlJUe2L+VOfjd16TtF49cjidjCoLHu4Mz7HDg+dqruskeij0mO0IGlZO7iYvzyt
         sIkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717496; x=1799322296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/a2LocB154LVcu6pB9rUaAVL0Uf/CPUhZWY2UOwzMxQ=;
        b=wkeQ2Sd6RSpXDJIDDWj8MH3THSxTP8MVPb2T4nNcZXGcWNNxJkdPuqVgFK7Vas+B1G
         qwh/di8xzJ9i2uo41Rs+RFQr8eRx/YIlj9ra2wYmcpfTJ4nb0eD5yWTrTrHS45tu+Zv2
         P67BS+nCA0M5rrAgvPhMHO/7dWyX3EqPf7ADQvABbMWcTpdS9zpvey+by03bz1P01E1u
         D5XupFWRgP/YZYtI8YksU4zw9/91Uy3wEEU0ZucKSMClUc2nZXyX79l1n8JYr4J8CQXK
         vAb6zrncEtpHH9TZbYrGor1dNB2LNVGkKndRdxbcSAtySOQj+ZKzzohwy5oIgnrL2gQS
         xqFw==
X-Forwarded-Encrypted: i=1; AL+hErHlQ/WtmJ1JhRCPE+qgLCrmQuFZtgoG5nCxEDXndpRY1Ze/t1s+veJbdDR/j8XHDsEW8zaPaL8195UwuPk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoV1B1+mOwCyHCeWs0AGQ9gfZQRTGC2jElJo7XEUW5+0uCVTkI
	LZhzlB9/kS+0ehsCIB2gny2xCsc8WZFYY+kxFgZcKHVN83Yq+VVcvDzj
X-Gm-Gg: AZFdTZe2NowvYUv/DxDQJKWD1bClTj0RW9jaIftDWBIbFXYv0uWcFZx0hX8UvYugA2D
	cgVJYSUtdW2FkbTgdjukzQ+ti1YN8/f27jG3N+ocPc+5q9Yv25RmSdbNGyZfcU0ASa8VGqfR9d9
	s5F5oaOiz9ZYOAbIF1Epjs1hrr8PxPq7gZ84MsoKJX7qoYJiw7RregTrfBNROYE/bMargIpuNRt
	uvHc4+ErKMm/sSEbbKPW3Tvvue6VUXZ7wdaLqIxvZctkneg/OyIAFrIHGUJTI09i2+UDUg6u/dV
	mCapA2IfDR7Y79auVPasuUBa/4wabe484REgremKpBchOpOwhfUam1rm664r8VhM1k8q+g8YnDa
	8KjVfykhFL5HD0uy9hddRSC4YrzLQGIS7O1YsjhSJ5yw4uIEjrCaMZ3KR07BFSoDZY5BKA0B7e+
	/p9iJUOYbOWa7maxtH/oUsLkeOv6xV7lETK/sq894KVCq9SNDkBSxGVvU8gPn/D0xYtmOLeD1If
	qZ5Dby1UqwIZ5fJoSDMsqw1ytRcrhE8O4wEQhzIpC7wN/lh283B82MTqJAO4htwUc29iBtoIvXO
	fNFkWhzOqKo55m8PKw+MDJEG3Q0Bf8NBd5KUtqoa3QG/yrli5yceIfqkThTTMPxLh9yyIGdgOyX
	/L9vKoorwtvPEYK8vvW9v
X-Received: by 2002:a17:907:180a:b0:c59:a638:7769 with SMTP id a640c23a62f3a-c59ea8264e0mr1607144666b.34.1798717495411;
        Thu, 31 Dec 2026 03:44:55 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm1054832066b.86.2026.12.31.03.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:44:54 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	=?utf-8?q?Fr=C3=A9d=C3=A9ric_Aime?= <frederic.aime@gmail.com>,
	David Dietrich <d.dietrich@vortex2d.net>,
	Armin Wolf <W_Armin@gmx.de>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v2] platform/asus: asus-wmi: Expose Full Speed as max-power
Date: Thu, 31 Dec 2026 12:44:46 +0100
Message-ID: <20261231114448.1884676-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231-asus-wmi-vivo-fullspeed-v2-1-39a808b24b99@gmail.com>
References: <20261231-asus-wmi-vivo-fullspeed-v2-1-39a808b24b99@gmail.com>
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

Hi Jaroslav,

On Thu, 31 Dec 2026 01:08:16 +0000, Jaroslav Hejtmanek wrote:
> Łukasz, could you check EC profile and power limits on the UX5406SA
> when switching balanced -> max-power -> balanced, and note whether
> thermald is active?

v2 works on the UX5406SA, max-power is offered, and both the EC profile
and the power limits follow it and go back afterwards.

I switched the asus-wmi platform profile device and read the state 15
seconds after each step, on the 65 W charger, with thermald active:

  profile     DSTS(0x00110019)   EC profile       MMIO RAPL PL1/PL2
  balanced    0x2a070000         0 (Standard)     22/37 W
  max-power   0x2a070003         4 (Full speed)   33/37 W
  balanced    0x2a070000         0 (Standard)     22/37 W

The MSR RAPL limits stayed at 200/40 W, and the EC set no limit of its
own over PECI. As I wrote before, on this machine it is thermald that
applies the MMIO limits. I did not repeat the test without it.

You mentioned that on your machine the combined profile showed "custom",
because amd-pmf lacks max-power. That does not happen here: asus-wmi is
the only platform profile provider on the UX5406SA, so
/sys/firmware/acpi/platform_profile showed max-power too. This test
therefore says nothing about machines with a second provider.

power-profiles-daemon was running. It does not know that name and logged
one "should not be reached" message, but it did not change the profile.

One thing I noticed: while max-power is active, Fn+F does nothing,
because platform_profile_cycle() returns -EINVAL. It works again after I
write another profile to sysfs. Derek: I understand from the review [1]
of your commit 5aefbf5b6879 ("acpi: platform_profile - Add max-power
profile option") that not cycling into max-power is intentional. Is not
cycling out of it intentional too? Without that check, the key would
wrap around to quiet, the same as from performance.

The review also suggested copying what the physical button does under
Windows. On this laptop, Fn+F on Windows does include Full speed. It
cycles down: Standard, Whisper, Full speed, Performance, Standard.
I am not asking to change that here, only whether the key should be able
to leave max-power.

The kernel was mainline c912c0c963de plus a few queued patches and v2,
with the path changed to drivers/platform/x86, because the move to
drivers/platform/asus is not in that tree yet. I saw no freeze at
graphical login with this kernel.

An AI coding assistant (Claude Code, Claude Opus 5.6) wrote the test
script and helped me draft this reply, which I edited later.

Tested-by: Łukasz Sobala <lsobala1@gmail.com> # UX5406SA

Thanks,
Łukasz

[1] https://lore.kernel.org/all/e801bef5-158e-4422-9c23-93dc2210f734@gmx.de/
