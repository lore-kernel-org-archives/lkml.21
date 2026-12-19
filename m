Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671860;
	b=e4EOSX3U9H4LglQB9uMkNk1fMwFPYiXZGX1X+xwPQl5ka/BAocqxBP/XpBoLZTqEGXmy
	 yG0tIbkaH0alYAYqqCX0GDHLv4pjvQ7xPVmfkuJTpijQmI20IXoTTEO/n6H/TrlpwfIhN
	 UgdU906sn+EP16MeAwc3u3OpH7mrS3ILaxUAy5G3qZeZftYsaYNHR4kbzLSI+XK6M0ML7
	 nxX6iJJSOjhys0nAxOurxSpsOMNeruYMy4PaQzUg9wSgUgQlTWKmrKtpmKmLjyoM/P2uL
	 qYD3ufxzvOqNTQH2un3tDdn9UaA/3nq1iB1xaxUG69zNAQMtHbhTEQG3b25Erp+e/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t4mETpsrWCjyM5uriBPVz7LPvvtC/z3jdzCzQ/Ln5w0=;
	b=2LqOwNmFJTolfcI1Kt05g8X3OyLywsmjRbAsinWhgj2zRdssGCc4SZVSOmzxlcZKqeKj
	 igs0a7K0BzY8r2mcd+PZQijt/G6KTTahSK2zZ5gIUxSBnSuT2+8gvt73p4qOBVy1uP6w5
	 0P+idy7BkcsyvmdDGvqWvytT4HdVdaNWzIW0GNM6sV8XuHII/hF4ErWPj8LRNRKs5Uj2k
	 uSwbKaEtCVhEZYem2C7A2bg+JrZe9+jBkXuK1vpJUdsbLaQD/1l9sDfH4DSkxutYvBJ5h
	 0Pljnd5by4KLO9gUZ+NtnYMw1Ba3aR8E1WgSNX0SM6HGGVsi8AaVL0IYHsEsrhBdvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh6V1fwh;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5BC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh6V1fwh
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so794569a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671859; x=1798276659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4mETpsrWCjyM5uriBPVz7LPvvtC/z3jdzCzQ/Ln5w0=;
        b=qh6V1fwhYE6fQ/PS2qFVRf78hN22Dtfl6UZKUuPxqAmm8sNdawp7Rizm3pBHhLUbBf
         MlgMh9Kpl+VA2HyFJU/yJYXen7r9Rt2S9m+jX+0gKi4RG2idVhBfxci494tSFuFZOc8V
         Jb+//sZtKkF39idrHvLZ6sKL8PyOwF3E+9Yo8IHIWGorE5TZ93oVkiqwafFChXRwsdMH
         9rm3r0bFgD+SDM7KOCqhbMNRCZ3lpabhL+2fS7Zk6YNUagQnuoBIGRq9smw3x47rIuR9
         piLyGWOMh9SqURXXjCtJl8WZohqAMdpghTiZw2ywEFKBOoWoOhFJ4OpTczEHne6eKQT1
         JXOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671859; x=1798276659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4mETpsrWCjyM5uriBPVz7LPvvtC/z3jdzCzQ/Ln5w0=;
        b=HXR71EkbSDVjxGnVPlJiWu1/I+LnAkKbOA/o/Ojte3KZGmOKyCs5xwAzkoFmcC1KjS
         i9lUBofXYKz3fTnmk+2Xb96q9Sb6wlltUDZZzcTecjbhrRkH/7YgXgpxfQ9U727xJpex
         toT5FYHR9lDd/1Bus4SyL1swHNzlmDUecSGz0kBcYWjxlh3vDJXfdf8+fYs2WrYWdblJ
         WLPVthjgH4aJb2ivottbCGNzcElAMu0n561W23p1eTe7STFr84b8d2knlIcOigpGRUJg
         p/hOoSYG74eI7piISjrHy9iH+0IzGSN0VRBvkKN2sJMr91isv1BoKgX5WA3D8wAbu6Y6
         6p2w==
X-Forwarded-Encrypted: i=1; AL+hErGa1qbRjHJlcEWN0xPWh8Te344bf0kkkEcwf9RIOXzyCOwZ12iTNg89pw603LZNTg3lWCLHO9eFdYyaULc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdih+zt9ARr6calWgqx+aOm/iatkMx/hsS1Z0tW5AZmjEdP34/
	uXfD43IR6044PdG0itxBkt2M5wzAxQwRbVIgMqIEMammgmPLr9HQlNKB
X-Gm-Gg: AZFdTZcCOhz7bszTA79p2LNKAZhH+rZzZ9vlIh4xC/DEfGk9nlRMYNJQnDsAf7k8m3H
	JaqTxOhrUTOm2oxt4QNYeJRZ9F+oyoTlk4aRyUDM8iJv0jbWwUXRbNKfFdMmvKV+oc4HPyDPi0f
	lpPfnNOVG8QN3Z5TGR37WK9dX/wnMPDD1/srsJU/R5715R7mj3VAT7k08pLyRcWfk9rKx7/NUk0
	nMiLtv4pdy8aVZ07lWcl1gf87ZRrtUFs+rB4frHiGZoGoLitb2qwkxX7TvxMY3p6gfXtTAv+oFa
	WzExR6Oyuz5GQVtmDcjBEaBgvoSNCHJ7yBonq/gMy1IrlZ4h4kWFjuaWYCogs0VvTmi0VpgTstQ
	AGw6RmBG6xRrkNWZstoM8e3ILzvUjncbrC7EVgwlfUYx/NYX1dGkkYljcLxSyt24wd9+brBrsTi
	gs3SeXTsG3Ee2bKdJ0Mb0mWbzAvm4qvBZ01muSj5+YRrGImkrdpGu5XN9BDvO5ek8n/1xzXOwxn
	tYpG/PrVkHrJlssgALANzUhD0lzJ/uZwaFgsW1/xDa5X2JTwB2f0fJL/ltxuoaWc7mvlT4NK7+I
	gvIJ+kEAqaZ4vkZzWz4RUlI+3IVTitNgN/S78Ow+NqO9Lwz5MgxorZk1RVWF6A==
X-Received: by 2002:a17:90a:d884:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b9b3d49dc8mr884455a91.50.1797671859373;
        Sat, 19 Dec 2026 01:17:39 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08dd528sm2279503a91.14.2026.12.19.01.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:17:38 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] writeback: limit dirtytime_expire_seconds to INT_MAX / HZ
Date: Sat, 19 Dec 2026 17:17:21 +0800
Message-ID: <20261219091721.1075000-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

vm.dirtytime_expire_seconds accepts 0 to INT_MAX, but its users convert
it to jiffies as dirtytime_expire_interval * HZ in unsigned int. Above
UINT_MAX / HZ seconds the product wraps, and inodes with dirty
timestamps are written back more often than the setting asks for.

Reject values above INT_MAX / HZ seconds (2147483 with HZ=1000, about
24.9 days), so that the conversion fits in an int. Writing a larger
value now fails with -EINVAL.

Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
v2: limit the sysctl instead of changing the conversion, as Jan
suggested. Dropped the Fixes and stable tags.
v1: https://lore.kernel.org/all/20261218151451.838531-1-flashhhhha@gmail.com/

Tested on x86-64 (HZ=1000) in QEMU: 2147483 is accepted, larger values
fail with -EINVAL and keep the old value, and 0, 1 and 30 behave as
before. Also built fs/fs-writeback.o for i386 with W=1.

 fs/fs-writeback.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 122a02cc446d..f05ea4e025c5 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2670,6 +2670,9 @@ static int dirtytime_interval_handler(const struct ctl_table *table, int write,
 	return ret;
 }
 
+/* dirtytime_expire_interval * HZ must fit in an int */
+static const int dirtytime_expire_max = INT_MAX / HZ;
+
 static const struct ctl_table vm_fs_writeback_table[] = {
 	{
 		.procname	= "dirtytime_expire_seconds",
@@ -2678,6 +2681,7 @@ static const struct ctl_table vm_fs_writeback_table[] = {
 		.mode		= 0644,
 		.proc_handler	= dirtytime_interval_handler,
 		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&dirtytime_expire_max,
 	},
 };
 

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

