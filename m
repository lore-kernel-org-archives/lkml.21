Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982324;
	b=ZL5p/1drW39dUW41d7aGAy0HURFP7e9QmP6zy5s2zWZfueUMTIoCGxdGVf1t6PBBYELO
	 WVavlN5k4nMLrIzs8QsZq1MVxMtLXGCFfLebjO8yYJes49vXhfg7Y870pqBZ2pYtuWebD
	 qfvTTE7GqTVIEIvxGeKsEu84PTStHySkkO+8x4C6+BxxPEidWgLYkIPsT/Y0n/wQ5D9tE
	 0PutpDm74wvA2xcPwxo9oSNdeYzZrrcrzxK54vkFSwVsi36hEO8utkrvVetJ68gw+HFKQ
	 Cnr9FF+Pf3g6oBR3Lp0LqkqZ+PCWOyQWks6SJb2SQWdaH0z2v+7y2m5K/JyV6K8F7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
	b=fiZvHUYxea97PQ7lQSsdfSJGLZWuP1fWSLaRY7LjI0muNhanvMGjD3YuJpMU954k9QrQ
	 cbLLB3aJuJ//okonDyyF5teCKrBKvKm3NGM2ExrYVp/6FVxlhV3Jp+C6x0Ahv7UEFI3uW
	 VQPUhVwPTnSi4ZKnJs7VYSy4k774QE1QDTNXIwLrl41T3ti6EJpVyYJHTeQTMs77ZFXT9
	 Ic0rMuACwd9kTBQSKlXBE5pCqp19xw8SjBA3IbuU3ZxYKsWiZdIcflOJ6v6sg3Q7mudSK
	 cnm6svFtul8+eIwae+N8F8O6yxlNG37mlPl3lrr7Zr1vKr1TLuolDv3/kx71u6isrew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foelzuFm;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B514B606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B514B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foelzuFm
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924840cd8acso10499026d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797982323; x=1798587123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
        b=foelzuFmFeMhasKR8MrIXhZ31+ivhjpjPV9ayCNVfmLftc95zky2o/95dDKkKUSi9o
         r/gf8YBKr8vxBjS+Zl/ZQ5fviu/6Vcu8n/4gNsBrdQb3/tTOuRRzlY7e+4wtN9dkDm29
         ED+avPFa/fZJ2+Lv/ONFr8lrkhnpc5n8pyRS7C+vHbHSRgBeWUcHev2hua4pdnuTkGwB
         G5seEWJ3dpzWd7R3CPudMolYpOb689IoLDbBwMFVsNuyKyohLAiYgrHjMQ44z5R+JGU8
         DE9n+epJezgVXNUa8eEU9lnxUjTUugA9a5zzIPw7vDOX7hO8HuYT5RbZTh0sbIdH91Wh
         B8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797982323; x=1798587123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRCKitTyzA9S3jYVdl7wtetQqb9YXirLwzJ4Hmv2b7g=;
        b=lvDEXkY7sAhW3zgUOnMlzFlin/ksF/vRHJfMMyFLxuoJ2KdgWOC2+99zvMVBDMEe0m
         G3+seuOiuitsakzs1YgsMN7NnwsKMuePvHHm7Fv7u72ntTHWbWWzNm0TgWHlcWzJ6XSA
         HhFH1QBRiAYF/Poxy0l0foGbjQLS174pAR1WYMTglgOWJYIh/skrdCPlU0RlbeApqCGd
         z2kSiH1z4zCn7WRGCNh/QPgPiPFDhGboyC5OTfSXuxsfkwnzy7jDkNh76UOrpUN75w63
         5A+oy6fC2cqjJcH3PfOsBSUWwQ2nEa+048yJ0p6OSG8Ac57pOQ+PFUAKyI+LXu0GrbWs
         D1ug==
X-Forwarded-Encrypted: i=1; AL+hErGpTH80xOpcg2qOvsxiwsh5kyWZpgAIvO3N+bCnpM82eaxihIQLyE2ejRpCbfoU54h0u1su8bMu8YXBScY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWmihCaXvkXPgft5VKNUsRO9P3XrW77rYQdullNTxtHlFpZGz9
	h+lg8YjiQu9ptT5ZGFd0be/AbfEpKHGlLzDQUFAmlp1IJQ08UVx/YXMo8YEv/03l
X-Gm-Gg: AZFdTZc0cpzoo2d5+/CC7hieTVYCFdzzz4zsZ82fds5HQMj7IjbKCbujpja5TJbn4aX
	NYmRCASZTnOE4SXioYeVZyblHyj6oYDmvlIksGoA2houjBi856uSQue7jBsR+WmK+hJQ7fWXFrT
	j+f/5p5zC4n/Rd4Ev7tpNiriaCVoj7pQ8B/YO4QaX2Nq4CgbuDRs4pjUayLuQNnB8I9F11gBVh/
	OnkYFp80mo/lE3QFwFPlQvhWu6JgD0OZKc+WEgMlcOfXcwonxCSWZGT5x3zbg6tg+9lbOLjI6hI
	AVMki/QU60PVjxA3jQQK7f2q9j2pXtMANagcW3+ZWb3CRJMqgT9556wnt37HxOwINlbBsJChQ4W
	OAU3JBF/QUCfR4rWAm0vH7qJKe+upWaE97Na2tEIRjpuyUi/qGFAWVy5e3a9FsA1h6lc2tviRLs
	L/ldLXO6BBs/SUE8vvU3SW/n7zIUEti071gyYEuFW7uo8W6JsgfE9xa1gGzc1GX1KJ46D33Erbm
	+yNYkXkz2HTF0MUh2JWWSBhDLTQVYURJ4nsIx0Pm1zcbT2xiukLfIzP40XAdtlEXdwm+X6Jdrl5
	siP8OSMTO4nQZ2fVqtqWhNpSvYeNGOuE870/EFBIhZTmCdy54Ldx8gwKQhkwIaAlmlgEfNmj6M0
	u/DOxJX36uc8+FvR8VdzYgM1gdsMweEqcbVRabO30vT5WbptAV11P
X-Received: by 2002:ad4:5e88:0:b0:924:9a05:9ae with SMTP id 6a1803df08f44-9249fb7c446mr70826526d6.3.1797982322369;
        Tue, 22 Dec 2026 15:32:02 -0800 (PST)
Received: from battlestation.localdomain ([65.254.2.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4057fsm91055446d6.35.2026.12.22.15.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:32:02 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: zakinko@snowrabbit.org
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Date: Tue, 22 Dec 2026 18:31:59 -0500
Message-ID: <20261222233159.761986-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-ntfs3-03-v1@snowrabbit.org>
References: <20261125-ntfs3-03-v1@snowrabbit.org>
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

On Wed, 25 Nov 2026 23:18:20 +0900, Showta Ishizaki wrote:
> When a non-resident attribute is truncated to nothing,
> attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
> the record.  chkdsk on Windows reports such a record as corrupt:

Thanks for this fix. I hit the same bug, and it does more than upset
chkdsk: on Windows 11 (26300.10251) a program that opens such a file hangs
in the open.

I tested your patch on mainline 204d9a62039b with 24 files and named
streams, in one piece, in eight pieces and spread over several MFT records,
cut with truncate() and with O_TRUNC, on 4 and 64 KiB clusters:

- Without the patch, the open hangs on Windows for all 24, and chkdsk
  exits 3.
- With it, all 24 open and read as empty, and chkdsk exits 0.
- In QEMU with KASAN and lockdep, writing the files again, growing them and
  truncating them a second time works, and ntfsck finds nothing.

To repeat this with named streams, touch the file itself after changing
the stream. Otherwise ntfs3 does not write the change to disk, which is a
separate bug. I did not test compressed or sparse files.

Because of the hang, I think this should have a Cc: stable.

An AI assistant (Claude) wrote and ran these tests and drafted this mail.

Tested-by: Richard Varone <rich.varone271@gmail.com>
