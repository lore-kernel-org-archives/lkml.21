Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770226;
	b=kn6UslOCfdT+Q0IXxV4qU+81MutYsZQlKos6sj3IsiO6Yp63cZCoxXFZu8tjRHTYInxN
	 9pTCbAphW+LrUAV+Ujkp4zvB0fB8hslulzFC0Yd56x4LDhjtKu53Glqv68nUlYkvQ2NHz
	 ibGK6KIUINJRWiKEmoaTDVH7nzI3z0nQQvq99eaWgyk9EpNkZAPUUDVgEGpKm3t0SlLtU
	 id3OB0hDulFUylDOnZ0+1jnD80LVo0sNV4uVfXnRwaDh/UwX4KGoCfPlaYacdlfsD96gV
	 zWtiZo3/IV7Ge0MVqIa0KSQlUMv8Obx6YSEsSsgg01TSUw/urdbyWXKQmws8zJnTbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eih78dxZyKpMPxcNzC0q7vRXsvY6Tr+wVz3eFYjzDIU=;
	b=Ik3ipb3gZ1ORT6y5rI+U7QAT40Sg9G2cVs9k7fcq/uH5t0y6DKKELTVBk1g74Jhz08X0
	 GflCTTSKmU//FQWwXcyUljoriVTotfi1ruor5271HN5Ua+o6YwChJ9E3bc7nR2hGu/Saz
	 9TUAfP18bP1D0P0E0lRNBq3407uFINlisfKz0m24m6banTrT+u18CN1KMBNLU48eBeIq7
	 X73dFI2mhrBKcBLsQHYJsoZ3jsMhvIJnaatN0xF0oq4/nqe+zMb7Cr8L4QAHVaUt3IGHH
	 am1fSisd/FZsnWErt0bhJW+Z5tp25jyZzjaeS1+y+ayKBKIEbYbDgaZHAdE9NeiFJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sHJMD/uR";
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B680606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B680606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHJMD/uR
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db2037c561so1747221137.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770224; x=1798375024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eih78dxZyKpMPxcNzC0q7vRXsvY6Tr+wVz3eFYjzDIU=;
        b=sHJMD/uRYibHjJaQjdJ70iLuyeHPiFrcuOsZjiZAq6hx0+V6SkdQelEt9hVNQ+mSh5
         W77SeZiFN/TB/rrkNH9HY7qkgb1yBqREcJRz34i8CO38AhU0fJqynB84hn9UopreB7Jo
         RZ3nN6sQQY59J3jzJm3arHXqxGvD9m2xKoOTQqsi2g64ia4p/1Ba4cMvMIc3D5wgxEB/
         664WyzlRD8YOFx0KYpYV90aaUWk/TqlTiBBElgIK/mfGx3SdT6QDgpxVA+4t4lH2xjZs
         cSrft961/B4vKyI9bto3H2N1NG98T/MWdD8FS3qwJ+bmkmatviTw9c3bYo7nr3BtFsRl
         082A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770224; x=1798375024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eih78dxZyKpMPxcNzC0q7vRXsvY6Tr+wVz3eFYjzDIU=;
        b=OXXaGvdW/MOCzSHFzAPJ5RToDm8BYK7CKqZ7ZEcKJ9dFCq2ICEvnbNxjw2b0ilQ83o
         kmYalwLvGt2kBN16nf8AkAhb9i3FArE+j8k/KeJ4/y70KR6SsCXU7M7HIVu9FlD9BmHF
         VWPViagDBcxjgHJhg+KyrMem9ID3UXWMyNVmkjusI9fm6Exb/I/fhVAVUAVaFN/ZGSKu
         ETjCx2lG3/6BrdheKYekuwMI8HZ5mxITvJvvZUf46EB6TDhl8V8a5fmitd0fu9t5JQjV
         MmiOx1rkc1p43ZLEIvu4S/9asB/ELDb/ptdqse16rhNDG2KcUtw7GWoUdAD619RLrVvK
         G7RA==
X-Forwarded-Encrypted: i=1; AL+hErFwVH71Iyo7lRp3cWO1hmX2OeMQZ4mg2MytMHdB1qTAIQ8prmGljdx87SbcUfkHV4R+lEHyzQDsL2LRMss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYE9GGcE+vX4rvkVCftQOafSrOIl5vZoReZR4mwPkK4iQXHwzC
	PgCn/Bu5BPl8qmU7TKZ7BuyLHUWl7T7/NB8QJZeb4VLuCRCz019pF7x5
X-Gm-Gg: AZFdTZdLoW+gRJsYMxrpM+YcmO42wx3BbTRcrCoHejXY981aft/vuNGe7LPC/TfMTMU
	qguCg0Bt6fYG18JFNyPUyOE8KMs9HONndz5xqFiw0Rk5u8RZwoYhl1giKI9yiUWDJjETiu5dXnK
	iuWacwKxUE1h+UaluUX2LCNeQQuXmmviM1ZZyI2/p7ZmF3HTV86yQkZC+f1LJUbNhnzB8eZJsww
	qStk+9vAsRMHF9t5SFlqeHKkSla/S1760CwwQMGSYoWlUdsdfoq2QThj3zfJZRrOAlu+qLLb35O
	OILUGJ8WF+Y0fpx+jiNJOQcAEC9W1wAIrMn/vs7GlNvktBNQRhw7OPhc9g2gjLfrdAYf3Ni5l+C
	eEQ4sfa4hWp+qQYGWKTCln7/4ckBP/xcP6oh5ZFToY4TtAeFsNdJCcUJdLLpVpSwUMK/IHOTr/H
	CsvCdxzaCqGdK34q1kj+0NOHc2ILzKdPEW6Np+QiYfCQvJH8CXCMnYILFQnpnQ1DHaKVxEZ2g5W
	OTZJyIxeWHSPZV7ZvPe3bRrjCl1Gedn2awdAfU9Esj4nWAEivYTYjxPIkVTNTDFfoj6GVAcXPQ/
	uoR/4vuKMPm4kqyZG27EdQpIGcHoIlekshwgOhx6clNk6tfIgnhM8AJjQXtci7aKAP8VgidDp9F
	6VuBuGcFlMdZSqFw/ji5uOnOe5OrVhkC0ke6fkd14eAhX+DICiC7uSwCm7Azq+XkUC91ljoQ1wr
	Q1bNh1Lmqxpl8E1LKnzbFNjQ==
X-Received: by 2002:a05:6102:510d:b0:7d0:6e40:f3e2 with SMTP id ada2fe7eead31-7dd9091cb78mr1161959137.28.1797770224409;
        Sun, 20 Dec 2026 04:37:04 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm1391167137.1.2026.12.20.04.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:37:04 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: bhe@redhat.com,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coxu@redhat.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 2/2] crash_dump: do not unregister configfs subsystem on registration failure
Date: Sun, 20 Dec 2026 12:36:43 +0000
Message-ID: <20261220123643.5039-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220123643.5039-1-davemadmaxxx@gmail.com>
References: <20261220123643.5039-1-davemadmaxxx@gmail.com>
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

In configfs_dmcrypt_keys_init(), if configfs_register_subsystem() fails,
the error path jumps to out_unregister and calls
configfs_unregister_subsystem() on a subsystem that was never registered.

Return the error directly when configfs_register_subsystem() fails and
drop the unused out_unregister label.

Fixes: 180cf31af7c3 ("crash_dump: make dm crypt keys persist for the kdump kernel")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 kernel/crash_dump_dm_crypt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
index f8d3b50..138d4f8 100644
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -475,15 +475,10 @@ static int __init configfs_dmcrypt_keys_init(void)
 	if (ret) {
 		pr_err("Error %d while registering subsystem %s\n", ret,
 		       config_keys_subsys.su_group.cg_item.ci_namebuf);
-		goto out_unregister;
+		return ret;
 	}
 
 	return 0;
-
-out_unregister:
-	configfs_unregister_subsystem(&config_keys_subsys);
-
-	return ret;
 }
 
 module_init(configfs_dmcrypt_keys_init);
-- 
2.39.5

