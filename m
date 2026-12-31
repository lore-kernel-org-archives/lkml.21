Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743629;
	b=LuVTYeiIWFZ0v3ElzxsZ7/T2WowxCDT0LEp+F+7psgwalJ3JADUKUaJG9bwWllNleklV
	 6pOLNRO8CsZIoFgc598+CubDn6eJlbcTzPTvZZu4t/PQrqw9K8Fv+K/nR7ycBdxu0/Hpl
	 d1/FmxusgBCMxY9USqrxDqxWFLO93tWmk15V1VQ8cpDGMzn+IfkxuWYmyHC5nAzhipnkp
	 nSnuepdemzPRLum1/Ol3chk4lLbQCzLgbu2MUzZZ88saK3orJTPfeOVpTg0XkafU3VUx3
	 4T/UbbpAebVd8f8b11TC92vY2slEVjmfRtDkUwPq/cgXyaAs85sTUAFohOZYQkxaGdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
	b=iPk4ja/h/l9fYBma043Pvci9188y+S8x/o7pP+hgzUe3EcP9KqlGJaG70eKil1f9EPUp
	 p6FVqDBN3azb8mOoy2N2Txukg6EZ4EM3MMStihoA0YCKrig1N6FX+taWeUxKicg7tzTV1
	 aZd1g9lYCYwo84vY1piuLhSrEYGsUMgGrAeo140nUUnNuZcPiT9Q4MqajQ3i3s7q7Xbrn
	 xlK97MXHx7o2nzOlJCFeXbdWdpo3efEkR8LPhaAwqM3CMcSrjOCFVssZqFO6aWzP2k3X+
	 moKiju7T1yPw7HwBhhDeko9b7vxv4wn5d2PrZJtSKc40GIwka1qcc/NotoR+05vWZxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7D6606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ec031ae62so4466909eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743628; x=1799348428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=ewsS2NgDm9Abvcq+0UDzzgHvwiMrrAYQRcaLZeKQH7gQzFDfEX+VHznMVPA77L4d2y
         PIXa0zzqoBFICL6TCM+cv/2d2JaJOmFDYEvt1UrboeM7GHHe+zd2tGJYk+JU3Y/Wij+y
         D5nUSCELBQF0kBy7wp6GLAA7jhqny3/8BcUd20DcR+GZnZjZpb1bGnJ1RBja+3on4bqN
         S3neXLZorlu/pDEMHvKhmaUkkvSFjyBQw90kE+QzMZSMh++AfIdC8ZfK5au8G2kw8bOV
         oqQkA4GzOdcy0S1sJh9yDe/L6nCWuH4WK32WZigZNtc51w5YFPRJcxhe9nvxWS/YNZTa
         pa6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743628; x=1799348428;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=WG17MPrz2FfIcAt8C8RGcevTqRW/AiPLyzMFq/IAeaYMYbr7SRytLQJ+lsQFwZ+3DY
         K6Td6KhzUYHDRj23/7IjmJLgAkveCdOyXlNX7x35pgNT5nmogw6V/987xYOgtirrpQu3
         jhozjh4yTmhq3NVbT6FPSemNsooBMwHyd5AZt5gOSb080T1cL1Ie5bZkvk4VOWztNQYH
         vEwUenWPQD9T9kQYs2b9Hk2o06ByKUOlM/d2RjzqGnWQxjUIIZbX2K/NBVdvZar2jHQr
         pIUbMk2k3J20Weg6iLvSjnSjoc8ALGPrwVzXQePxoxpClTshnQJWfKtKoMQHXLAtHqfW
         7pgg==
X-Forwarded-Encrypted: i=1; AL+hErEimDzPQbIbHuKYg+LlZQ7imj2XVZpORqY+TEu18k4e46MOsF6z+nZygbOglviSZpUCAzsJRdojmhZGEwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+d/SOwZUsg+4gZqL5+Ghz9HQ+XP9pq3r3Hxdy9OUre7/avvdB
	S20FrQgF9HIn2bmR/k5ps65neCW5p+dYBaWn8IY8p2jFZycps+KuUsrD
X-Gm-Gg: AZFdTZe+083TkVrsPJtL7JXv/245obSv4Bb+xANV642n5Hrv356BAc4/oxaKTVo7Ak3
	gR6wLAUgoqH78P5+dXt0v8oTr2KQAfy/DKrHjqO95y0JhrdGWiv5e4N6sUoqwta+cBT/zdjiqpl
	3ph7umdy7vRnGS02qMD+viUPmdA7rJ6qDhPC/myeFo7BNirkyzf2lPIfNxExtZYutPWGgHP/+FI
	4V8GBm9n+7J0/iaocOJjYqa8kklEdvdUqBhCyvy6heLivyQ98QWEKhIRHLnlWQTgo+89cIFOqLx
	uHdYFrppd75yt47exKmzxyf3yQCeul0rCPlrEQ31qB6eOjzZeJJai4NFkXXfyafuD+MImWoMyRK
	tKJDjhNdEc9Cc0Y6N+PGcm7PWYXEDKuSeL/0p5bUZBavpwFiaShk5p/UB+X5olkwU3OgeeryuHf
	VW/eivjuwoj70Ktj2HvRCkx5PYxfkmWauxJtvP0N0Z6GOUyiNWk41ZrzYx6AUfsUL64TQMAX5O6
	cihKLZx7hd8EgFJwQmnfwRVrDPHtIhyVSxkcCOd1Gzi7PJ/lh0znd2zvpZa8qvdeJcTJDTHcZqO
	ks44QbTHZFJyerHWawSMaQJS6BjOmjeXCYORACC7MRC2X6kl1+ypZSNGwLKbqK6BChUttRxocci
	N/pruL1IpgYkTevrL10FiZpSgkIujvLeZIbGX3yg=
X-Received: by 2002:a05:6820:c746:b0:71a:eb63:f39e with SMTP id 006d021491bc7-73ac69620dfmr19248806eaf.62.1798743627901;
        Thu, 31 Dec 2026 11:00:27 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 0/2] userns: don't ask LSMs for CAP_SETFCAP on creation
Date: Thu, 31 Dec 2026 13:00:21 -0600
Message-ID: <20261231190023.147890-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit 2397c70f7645, which is new in 7.5, SELinux and AppArmor
policies that allow creating user namespaces can still stop them from
mapping uid 0. In Fedora, the lightdm login screen is gone because of it.

v3:
- Revert the two commits, as suggested by Paul, instead of skipping the
  check in SELinux and AppArmor.
v2: https://lore.kernel.org/all/20261230130025.11225-1-danishkhateeb03@gmail.com/
v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/

Mickaël: this means that denying CAP_SETFCAP with Landlock no longer stops
a task from mapping uid 0 in a namespace it creates.

2397c70f7645 is marked for stable, but no stable tree has it yet.

Danish Khateeb (2):
  Revert "userns: security: Inform LSMs of capability check during
    userns creation"
  Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid
    0"

 include/linux/security.h       | 2 --
 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 9 +--------
 3 files changed, 3 insertions(+), 13 deletions(-)


base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
-- 
2.56.1

