Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929113;
	b=YnOq3oOUSfy7uLGQVaNi/LS7QFXexz1oW0kEzL4oKhFa0f9IMok8H521bogIfxz8pAEW
	 KfBFuKRF8W3zZRSnjKWxndM1ZLC3kgB/Il1aa03Snj+Vmzss/jSEeBIpUDu9u6jHiGgOD
	 ZFASWvh5O5Z+f/3Mo51Cw8n1yMv68x4FrJUE8OvWVl+WxKQ+7SrA6WEXGpCnuNNLBs8UC
	 q4eJnf113nPRm7VIcVEsN4M8WRDc7EnlBBpCaxgHDdQJve0JscrZ0VdB/TF8fknctwzj9
	 lFYZY3usq3bF/UxR7FC+nr6ODcSW/P24SFaso1tbG/BqMP+a0Yv4bJt+/XYa5HbVw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
	b=3Qa+X2MishORzSSrm5rHOM4dQnmuw5cQ7E57RA4eINGCdsB0PR81FGDCsipyk3slbjGf
	 Fk1GpAlIlYtEL1XrWEV+gZQrpGZWmnEilrDWS99JqEezk05u8hvmH6RqjaUwfc3Gj8yxu
	 mghaMaJ4dSeUeHyYV46n7jpMDj1wb9mMjWTdmtJlCyIv6ugE2fZ70sC0j4FSHP8YkR0WW
	 NS3BE765QJrVzn6kO7khNnqnADI7UQR9JpKj4d01ZW2axXlSQLpZLm3pJ5aQiIRGCrzdf
	 5eH182TiW2MELNAxtpDAfroodX6CUIbWeTczhzO2qSKLXgv5GM+iThGunHCHLrL8Cxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pquOkONK;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A0D606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A0D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pquOkONK
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde84cb8803so2602328a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929112; x=1796533912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=pquOkONKkIyaLTb1sbFgzSXqJMBFQ+RUsVsbwlK8iK5RGYNbaoGjwcl8GQuI0okWWm
         1GXgOHBF2vjjpZag14jUJdXl8STGu7sboAVpGJ9nvOoOBYSktKl+UDWfRG7iSTr4SFvN
         44HzhaY5vTnN8BiKyV63YVVHNj733jLNC6pFO5vxN8l/Pv3FDoY+GtsvJsSMPrOI4c/a
         kIJnZLCmCFIhNTmcjKKPbeJLyF8EgoL0r27GF+F4XkhaZLl/qrorP0MMHn2YYKDNj9tu
         NVErFkR9XmFbwTpwNDYyvnOohXCKwHyGAr1vFLaWqE/2pEZHFq5IiO7PSvbR8O5VmOfz
         K4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929112; x=1796533912;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=k9m0iqg1rPnmOGM0Rc6KlnQMj3XtFUnwS0FyjwsrkpEQpXxLPN9f4FUMbol+UibBXw
         50gxBYfj8gTNI5MHRkABy6domTvIUxZwKC2qZbpoeNHV4JhSYoMNyaO3ueBHxQYIajW4
         w81SQew5j87bTI9sYQkeyRlDVjU5QtQ4yVrVZ+Cc9ogmd58lMUU3G015wZN+OlLpROij
         js1VPuIp0yQkV/wKu+bQH10Zy2ja48vYBKMlP5b0BBAxLnnk6Y/YiQVyX3yJVgpjemB3
         UBGXKRHVtzDiOnofLyrjksfaPrdpKxgZNrcOT7OJaeb26GFZdZokLfH2THLESPgD9a6C
         oAzw==
X-Forwarded-Encrypted: i=1; AL+hErGJMudRSkTjSOc8vL/YfmVXRDp27DH3XJ56NSgnWy5DaaVOZcE/+O7V03fL+a2bGWhNKj/arNa6B9kGofw=@vger.kernel.org
X-Gm-Message-State: APuU4Z92SrT98CI3+ZAgGigG0SAJu5tktRgEyOC6LK5yK+w+XPdho51c
	IjN919Rf38YQKQcMni/Qhrb6nw0SrpPnRU0IomEfLXtekeQBzYzxaiGyzWQOoIMe
X-Gm-Gg: AZFdTZcoZtZzQ7JkZtGvCWNSFsJV3ECAySy5Z9YsH69jMaclhF+VTL7KlUEmvUaWcYL
	7R6MCOWC9r7x5T7bdKQLjF3DbLVcfaB37nEFVN0pRn5+dGDfy0WxjwNurMpkPQuXfJiRRw5hto+
	a0aBPVyU40JuBRr/0FEPX46fI+zP7K9mzlH2A4SBka63GpZTQyb4B4P5d+xsO+z/NsO9u4Z6KoO
	u6uJJzAt+ODCp/c8UdXLLu6AnTcdZguCZ9PU72SJVr53hWq2sIjLUMCgr3pu3oiGfdfenBCG1n7
	XJlG6RhGWjMbInJlmQqijJUX7ep7vskzRvaCT+ko6pG6Ot+heYDpobC3cK2H3r9cPVBq3e6uxNw
	WqYLWQ4a+7a1hxl5O7jkAK3XTwhUjqaxdgc3aiwOFmjKnwBixyQTPlkaUoyl1jCdKqGnQV1BGLn
	lIvEJSI0aHeYr/h+AbylQQhgUcNWCEvLLZEdYAaOmnENSC45J9Hl96O+ziUHKGELKhsmdnkYl7q
	k/LE0kMe/+MAEwHgbG2JMKXSzbqalyECCs0NRzqkktFb3VVFKwRV74BRwNeZr8339mk6AoBlpB9
	8UQkypdfAjx6UedCLJt4ROZeYYifuCs5++qCgHIBXztVQDEppTJHsT0nNSCaILHg8yi7kff+fUT
	nkbuIPg==
X-Received: by 2002:a17:90b:5407:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b41c8fe453mr31375337a91.29.1795929112439;
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
Received: from [21.0.7.175] ([47.57.232.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm48993705a91.12.2026.11.28.21.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
From: Vaskar Kafle <vaskkaphle@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Guenter Roeck <linux@roeck-us.net>,
 fuse-devel@lists.linux.dev, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] docs: fix spelling mistakes
Date: Sun, 29 Nov 2026 05:11:48 -0000
Message-ID: <179592910887.2222.8084251064997207106@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Fix three spelling mistakes found while reading the documentation:
two in Documentation/filesystems/fuse/fuse-caches.rst and one in
Documentation/hwmon/dell-smm-hwmon.rst.

Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
---
 Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
 Documentation/hwmon/dell-smm-hwmon.rst         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/f=
ilesystems/fuse/fuse-caches.rst
index 0778dd3d..de1a452f 100644
--- a/Documentation/filesystems/fuse/fuse-caches.rst
+++ b/Documentation/filesystems/fuse/fuse-caches.rst
@@ -156,8 +156,8 @@ in several occasions:
=20
 - When a new file system object is created (e.g. ``FUSE_CREATE``,
   ``FUSE_MKDIR``, etc).
-- When a lookup is sucessfully performed.
-- When a dentry is sucessfully revalidated (``->d_revalidate()``).
+- When a lookup is successfully performed.
+- When a dentry is successfully revalidated (``->d_revalidate()``).
=20
 A dentry expiry time can be set to 0, indicating that it is stale. This means
 that a ``FUSE_LOOKUP`` will be sent to user-space then next time it needs to=
 be
diff --git a/Documentation/hwmon/dell-smm-hwmon.rst b/Documentation/hwmon/del=
l-smm-hwmon.rst
index 3e4e2d91..243ecd2d 100644
--- a/Documentation/hwmon/dell-smm-hwmon.rst
+++ b/Documentation/hwmon/dell-smm-hwmon.rst
@@ -180,7 +180,7 @@ models/BIOSes.
 For performance reasons the ``/proc/i8k`` doesn't report by default
 the AC status since this SMM call takes a long time to execute and is
 not really needed.  If you want to see the ac status in ``/proc/i8k``
-you must explictitly enable this option by passing the
+you must explicitly enable this option by passing the
 ``power_status=3D1`` parameter to insmod. If AC status is not
 available -1 is printed instead.
=20
--=20
2.47.3

