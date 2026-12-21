Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877025;
	b=MGqq29mm6pYjfqRRMUfpcbPIdeCFhpY7FYiH1aH8dQyWBnblFqbdZOGL8lojyJX82E7q
	 sx/KuCaYWF3Wlz6ITaHygHhMLdk9YuR9DGvKDNotXKyaLqOVgRtCW/KjJjOT0GjRJwXS9
	 8M38doVX4eocB7NBTsD7+kVS7xr0lVzonmSPJC/6IJ6trNsMWTwcI3Ha48eWDwVUKx0Wp
	 iQS8vKoEvNN8j9mxMU9WQDvQeTndBIPfyH5+Yeu8C+4GdoVAo6WS9JAi2bqMPrBg2orBt
	 FJVpQe5ok/1JJM+Oin8/G4QQR6tKSwK6ORDvH7vS4Nv9bTMAGnSZCnh/7sOaje0P7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
	b=ptBhpaZjInCBWHlQ/VretVo4P7l2FtswwnBaQu/UTvZom8Hl7SeKaQPwROhXton+L0UI
	 lj6GkvzTZMKYXFOYheysofvskDTjZ2F5YrzbE/mOkPk9a88vA0Y1xPyNmBOEuVHwGGZAw
	 LugMZZ0TRybwX1/EyxMOohmIXrmwpyA1hq4cjJFqFz9EZcn3mSMHFPUeLTNMCRr9OPax+
	 Z6zfLkGBqMQewvFlzc/wg4mCpykmTV+h88KMzU204S7W+P0LcAsc23iDmSF4Br1zmr9tp
	 1f0uUT/3jb3ZQG6QVhNcEPmtQW2HsuSochHLOS03Lcytu3t/NKmiH/nanLdZv/KLxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ex/Kiigc";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1D9606EB31
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1D9606EB31
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex/Kiigc
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so617425e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877023; x=1798481823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
        b=Ex/KiigcrluR1CAbO0xhHnPMmQQAnsDB54ReUu83KJVBQT+K1HzF89fH4QZYVANPpo
         ORGKWsY5/l77qqyO9Z5nh014pPoCM8K4zdjwJLeVgk5IjuF8b4SQ7YbqxjSSFL9gTgdX
         ZC5gBKvoqWNOTPjpTFi6BAjPkcf5BGcuIYF+c1WPS63rHorro8ZqpHU8jMkHVEhJPpLB
         99hv8C7hqR/89wznSJIoCBHBp4COyS773Oj9zG9DVWD8ZaiaKXOPfbfAOho03qg8qXI5
         5fcPdBR7HAa40fzcsWUOFgOw7FHLWFxa3pM7kyIT3g07VNcYgID7JlowgjM5WLRluoSh
         F8Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877023; x=1798481823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hSz4zXPgrb3+uYRb91Zg9RJgU0kpBc28eMuHaPSVtk=;
        b=OdXiI5dHQoh37VH+5C2+Q8HSQhXI1EVkgu+jvfiYm2IdVkSMMb0vW/Vw1wIIevrhD0
         WBVax9oZ89I37B+RrRS3m9RD4Vtjk1utX2IyNDwgFK5G9H+YrufuJ7A7AKPGvjhmn9uE
         dEHwDFwH8wvzTD8fERT9wtmHJtPzX/HVVufQQDTfbkyT4x3JjP3YdiSczr5InO+KzqLn
         knJamKo4cYZYAHSRH9FgJqWuWOpCQaYvF2CFCAMz/MEJco+qlYW5ZMImp4rGZCujOiqo
         ywI7WMUJ//ND//7aTCqYM4CPk5oAh8gjza4XKAaCLLia2keLxoss7hHz7U8HUpVIqRi+
         QSKw==
X-Gm-Message-State: AB4q+uEB+FPQj6a4WTrSgnP+wdz5CHRVVHI9bGLW3woztxSBsohUi77D
	W/aQrC13yoI+lSscOa+5pAAAEJ7fLpBXLfzj0HjLag7dIB2PiccqcP0Q
X-Gm-Gg: AZFdTZfOn0YqD2HFwSh+ANo8wzmeOMC97UmF9MTR5VboCGxRGBSFtb77MVNm3eumZeA
	PHn9aPSXHzE7L3iaJJ8duJDvGV+K98hI5vv9RnPguKn5Fi0jh47ITZWQvbs8s2HMEtuVeHxBuMo
	/Q50UkwsiEjPhHpDxEo8tHDJeAFV8Bn6ybrKLljQRraZeDVf3l82rSfjzCTbLRRg8jWuaOcTLWc
	ygeBxgEdlhzaqP9to/0W1RvbOSC2epUumfcbaR0f0cEBEbPcdPGv8w1IPoCEBCrwlFmdfiBwSou
	AMjf7EQqXwCxHBwF5ymXMJCgkJz0rUjAwzJPx05qMIQ47Nb7kUW+hM1B1UU288NaCM9o+800u/m
	BRItuwNpa3ZTyN2t4Cdo4EPxL2Dyasu0kjgNHM+Rsa36MjU+DUo6uMQHtUwnxGHASb+sQ/aWe+R
	4u3Olwq3na5/NcL4S8XCEgOIomzQEFf3DFDu6degujInEsgaiByjFRb9HLmUsuTCkaptv2bluNt
	jkHfyTlpO2UR4JEZPY55hXjEldkGLekcl11HL4UjuMH0VFF6hWC9IJHHlbJOg0Ryu8QosDknXeT
	JREfVt+dKsYq/xtdJfOV/fP5Ovn737TiIF6L9K02f2xQO/J0QDYKr+wqzA3MvS1cjK65KFuCfpp
	KRfAK54j1aJ/4yaeds1DogEjI+Q/+ZUNV6a82YzjBEXESEdm3vQyQfLsou9QCeQXHEIk0HVOF4f
	l/8oxZKVlZyVaQan+HxJQqYXHKS4e3JhheqmBY73riTyyW1dcEM3ppqe+9UDNmYpmMbLg5f2I/a
	A==
X-Received: by 2002:a05:600c:83c8:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdb28a92d4mr136806955e9.11.1797877022636;
        Mon, 21 Dec 2026 10:17:02 -0800 (PST)
Received: from wael-Vivobook-ASUSLaptop-M1502IA-M1502IA.. ([2c0f:f3a0:124:8b99:8be:3e39:3fff:83d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm221762075e9.5.2026.12.21.10.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:17:02 -0800 (PST)
From: Wael Hechmi <waelhechmi100@gmail.com>
To: parthiban.veerasooran@microchip.com,
	christian.gromm@microchip.com
Cc: linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Wael Hechmi <waelhechmi100@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] most: configfs: reject link names that do not fit in mdev_link->name
Date: Mon, 21 Dec 2026 19:16:53 +0100
Message-Id: <20261221181653.12103-1-waelhechmi100@gmail.com>
X-Mailer: git-send-email 2.34.1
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

most_common_make_item() and most_snd_grp_make_item() copy the configfs
item name into the fixed 80-byte mdev_link->name buffer with strcpy().
The name comes straight from mkdir(2) and may be up to NAME_MAX (255)
characters long, and its length is never checked. Any name of 80
characters or more therefore overflows the buffer and corrupts the
following fields of struct mdev_link (device, channel, comp, ...).

With CONFIG_FORTIFY_SOURCE=y the overflow is caught at runtime and the
mkdir() call ends in a kernel BUG:

  # mkdir /sys/kernel/config/most_cdev/$(printf 'c%.0s' $(seq 80))
  strcpy: detected buffer overflow: 81 byte write of buffer size 80
  kernel BUG at lib/string_helpers.c:1044!
  Oops: invalid opcode: 0000 [#1]
  Call Trace:
   __fortify_panic+0xd/0xf
   most_common_make_item+0xe1/0xfc
   configfs_mkdir+0x126/0x264
   vfs_mkdir+0x73/0xb3
   filename_mkdirat+0x76/0xb2
   __x64_sys_mkdir+0x26/0x36
   do_syscall_64+0x6d/0x1ab

Reject names that do not fit with -ENAMETOOLONG before allocating
anything, and use strscpy() for the copy so the destination stays
bounded.

The other strcpy() calls in this file copy either short string literals
or input that has already been validated against a fixed list of
values, so they are left unchanged.

This bug was found and the fix was written with the help of an AI
coding assistant (Claude, by Anthropic), while reviewing the remaining
strcpy() users listed in KSPP issue #88. The assistant reproduced the
overflow under QEMU on x86_64 with a minimal kernel
(CONFIG_MOST_CDEV=y, CONFIG_FORTIFY_SOURCE=y) before and after the
change. I reviewed the change and re-ran the same reproducer myself:
without the patch, mkdir with an 80-character name triggers the BUG
above; with it, mkdir fails cleanly with -ENAMETOOLONG and shorter
names still work. The most_snd_grp_make_item() path is only
compile-tested.

Fixes: 2bfde348879a ("staging: most: add new file configfs.c")
Cc: stable@vger.kernel.org
Signed-off-by: Wael Hechmi <waelhechmi100@gmail.com>
---
 drivers/most/configfs.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/most/configfs.c b/drivers/most/configfs.c
index 8f5158d95..45012f285 100644
--- a/drivers/most/configfs.c
+++ b/drivers/most/configfs.c
@@ -426,6 +426,9 @@ static struct config_item *most_common_make_item(struct config_group *group,
 	struct mdev_link *mdev_link;
 	struct most_common *mc = to_most_common(group->cg_subsys);
 
+	if (strlen(name) >= MAX_STRING_SIZE)
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
@@ -443,7 +446,7 @@ static struct config_item *most_common_make_item(struct config_group *group,
 		strcpy(mdev_link->comp, "net");
 	else if (!strcmp(group->cg_item.ci_namebuf, "most_video"))
 		strcpy(mdev_link->comp, "video");
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	return &mdev_link->item;
 }
 
@@ -526,13 +529,16 @@ static struct config_item *most_snd_grp_make_item(struct config_group *group,
 {
 	struct mdev_link *mdev_link;
 
+	if (strlen(name) >= MAX_STRING_SIZE)
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
 
 	config_item_init_type_name(&mdev_link->item, name, &mdev_link_type);
 	mdev_link->create_link = false;
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	strcpy(mdev_link->comp, "sound");
 	return &mdev_link->item;
 }
-- 
2.34.1

