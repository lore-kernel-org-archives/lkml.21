Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668562;
	b=HmdweNU7wbutlWdcRSexrrdbX6G2HZvDSXheFb4c6rOeqCTCThb+du7WNIsWEy74MNuJ
	 +t+q933nug+ANWaCtqddbfAwbWm/YHDGYF1vS0TCKbp6X07sN2M1wBDrI+csOkwagF1sM
	 sKJ+iZUZKfwyJzOQ4/s1b8gSS10sWESEtawxGwcuu3/wno8fX9cz2+HWLyHS/pV80Ps4e
	 LLvv23wm7OpTQ9yxcyRH7hlyo1VaBjmBlAole3YnboyZ3rcoC4YYcDse7F3t2xoB8Erty
	 YzUSlTfNZ/HyDZTZRZ/vY/t2vO5meoSohtekvBwQETe5hrVvFcwila8AZtUyiyUeZbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
	b=skmopX6H6tMFbquO4ngKm2zB+DHBo0pdHmyaj350msTOImDKQzQ2o5LaTfkp2iilXcUZ
	 jZ/dJGff7bOhxSNUEc9bIwOWLJwlJhXiGlWm+pkbLOdCXMd2VSfG487L94RfCEpDn2J3s
	 OpVw8GgX0Iny/O1XdJYjhHgOIYiC2zG4/+gaDKV1nCEXVs9rk+0eUiLBgszky7FClxH+L
	 4vv2u88/I3azb0EshcPqxVzlQ29RFziNvgqtWIc21RHpqC6j8eN1/7k0JynxQCad2WIsu
	 aCP497ehx2GsqJbMmKXkY/Pad1zVBKp0mRwSKc1gR7yyJF7dMw3Gcix/9CCos/uRHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCI0gooN;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54819606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54819606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCI0gooN
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so871473a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668561; x=1798273361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
        b=fCI0gooNtfKz1mZOIfv0E7tfBXJXNr+4tP0/fEq2NYAtlOx9qQ4u2yR/pT3JwuwAqR
         Dz9sfN9Hgk6CfEExcQBEo4cLEt/CXd+BfO9eDhpEqyZI+RwSuFHGnDXJrMinulHQ/uny
         J281gtsQ1f+ix2VryCyAAsez0i1YHj9JvSOebYC0oVTmVuh1l9x7kuKHC50J+5g5K+qw
         MbNRA46FtByGHBh+czQSHFQ6YnzWm2ru7ZBVEsGAhCOKQvBwT4UtnF8MsUC2m4XYo1eS
         4qn0AUR4QZcSr3J8/ioZ5cX6BdD9odOxR0g5luEsfl0adnpGkZtDmYV8Fs+yUEZRYz3f
         tXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668561; x=1798273361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
        b=yEQBJGB6c2jMl7yJQMoAOe6qsPupXuegqSy+MvWrjlssY/G9Tp8k/qZeEZsM2vDZE7
         D06hc6l2whCJ5ousv+9coB5ErWU7YhDXdoOHIdcWRspxvH/vJa1W2RtTASCrllbLZzdL
         mgQ+TWpwUjMugPE+hZlEX5rsofWmycxLG8O+HPEKj5IW/dHET357femngvPUsE8OrEgp
         gK4DIzJRHv2r480Dw6mphxiaJbb2IyV4JhCIn+30su827AtYAaPTfdSRx00x23Zx4rZd
         91rFc4z09H0jqzlYDV5TcjH76W1KzCkUChWH02XNbLTkq+yCxx6WSTrFyqKK/abeyB2L
         T4Cw==
X-Forwarded-Encrypted: i=1; AL+hErG8bfQRxezL8dA5yTatlaufC1JEpxXWSdfN2TFnQuhamT6p5Bp0DCBdBUuM6gu/ng/0tWVEdIqHYQxoHyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH853PNMnQXzaEedftht+plWqef1SLZVj0UHJ7zt0ESuzIC9fWS
	w96o8G5ZE2+MCrR7K4vIyaNI3UVK8Dppt6wSHUB8c+GiXQcbQC0Qno3F
X-Gm-Gg: AZFdTZdN8O0hwyjahwzgPVoN5cRGuUv04Sub+OR/ol7z0YXtgg+C81Q35tGlh+eouBm
	ZqOSRuQCnZBsbK65Q3LyV5ciN4OoDqIq02JBweh9VooNtNI8akUqRQxw+lw2beoQM1KbmW7z1mw
	hnhMFHp24jSOW15CuEtDdAekwZT0PTV13YrSGQPd1pBcbLp/BCqkymbLnjhRBQyQtkg69/Kv8xx
	j2fSy2bGD2Gv+jVZ0wKc1oiN639CBfWo7mG7Tqkxkm675bfqZXOJZV2zfzw1PNpOHnWtj14MHav
	IPtEKjv2wmPs+zIsEXqp2QTvSnCVXcpEN72N/nVHZS2PVh4gofgCIHd12yWhtJu/htL7vVUwTXz
	JN3W+cYk+ObN9lzgdUV2GtJJBiwuB5ychRm3mz/xQXg5FNGQx9a/87wWPGMHEK6ySnJiUJfCRxO
	nYnePB4zooR1zWhKFv2oB6mglGTfwhlkPJT5W7yfMzlFIBovW/iOUXSNlLHhUk/eue5nCDMbFnu
	LQ3mqwAiuEqt1vIqNegnnpgh3p+l7x/dOkdyitA6SUmLoMiomrZUI5cVoSmS8HTdw8gjPDLKOtB
	VsxS8qUuux84XJ55PZf3VJw1tSqsA34IT8O1FYmAIoh1lQ/ItG3n8Kq2Baw=
X-Received: by 2002:a17:90b:440f:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b9b4249f14mr974490a91.47.1797668560695;
        Sat, 19 Dec 2026 00:22:40 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d35136esm954805a12.27.2026.12.19.00.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:22:40 -0800 (PST)
From: l1za0.sec@gmail.com
To: jk@ozlabs.org
Cc: ardb@kernel.org,
	anisse@astier.eu,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] efivarfs: initialize statfs ratelimit flags once
Date: Sat, 19 Dec 2026 16:22:33 +0800
Message-Id: <20261219082233.735061-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Setting ratelimit flags after every rejected request clears the internal
initialization flag and replenishes the budget on the next call. Set the
message flag in the initializer to preserve the active rate window.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
--- a/fs/efivarfs/super.c
+++ b/fs/efivarfs/super.c
@@ -96,12 +96,13 @@
 	storage_space = remaining_space = 0;
 	if (!sfi->mount_opts.nostatfs &&
 	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
-		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
+		static struct ratelimit_state _rs =
+			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
+						   RATELIMIT_MSG_ON_RELEASE);
 		static u64 storage, remaining;
 		static DEFINE_SPINLOCK(lock);
 
 		if (!__ratelimit(&_rs)) {
-			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
 
 			spin_lock(&lock);
 			storage_space = storage;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
