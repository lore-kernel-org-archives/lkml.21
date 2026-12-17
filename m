Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527494;
	b=yynC7T/dTQUzs6Wlh8c21P+Lzo+VjeSwt32KexstDYKfqVOTr6hxZqJGv1nZEgM60yzn
	 fkhbnIdipZ2RJKY1xJHc2P7IJZAYvUJy6nPmLOezKfk5KV2CCDAVHY8T5YE8HWEn4MeZM
	 dZZ5hcaIsKpsbrlQK1GsLcttKDiNyPXTPWr8Njb4QSfrYFGJCnnZbtBKD5dzOa84uloPo
	 oXv+8gnNRViWyf2yn8aKfVO2kctwlKUa3LyM5WRz+JorXOBPqiSH34J+y12/XXHHMUj3g
	 BPaSQnj8Ffqt4ov3PjMJ1O/nOWIfVyJ7GEDsm49e1GGrKsY8glx48h3JJuljy3vORSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
	b=MytSGkrW8N4eTuHsyuftCf6dp0xbmSrwpEZE+Gy8EUYCp/m/T6tnBIuRKTMTONXvSihF
	 DPoYcaxroFGh65WVyRhT+S/d5FGF7UdSRhYEXHwj+BgG3zZF6Rr12eBGr86IAKBZQupN7
	 Ttng/vsteBfT3UzWmz4hUO9TP5PyALjmePxTlt9odaaGdGkyqVTKh/F5CMR9b5ap6PENv
	 AQuXQ2eAA7NywMZk9KqoR6DvNRx9OTMJLMSKCqqBs7fFR0ssN++BxqaZhO5n9UJI2+EZG
	 C37AdoEu8Ni1YJwhbX8lsQZz9iBjGyIAIsqfIXtAFQB7YvMEhboFSWHjTGb8Chhyocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXtTcot;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F069460A2603
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F069460A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHXtTcot
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so7536425e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527492; x=1798132292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
        b=wHXtTcot/9YJoNXIHftcCYplz104ZnI04RlwIbgQSxOug0t7tVw5o1tq1SZ5lh3XoU
         BkQFO+n+Bm7XE7A8wc4ukW+O1evilxdGBDyPeIqOtgrLVtwQcTt3fLWiJMoQxRzO+mfs
         rwhcz39DgQ6yEU3ZnuaNqcV1luQr5VAL+mGjKjQx9P616Jkbwiv+xpyACfJCxVOgAI5F
         hjX0VOe6wr2Hcb6MHz7mPfPqLnmZBNzfPY3HaESOpJC/PPnx8eCMATpDhXVhtddN84tT
         /DRbzgFl4Z+Ej9QBRC+athxsKW56kC8gWsFuECAGo4FgBE4VTR4AxPzGHq5rPQapS8JZ
         CBNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527492; x=1798132292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOCKuqKAoUyLn4a4F7GbOPzt8V1RUliEGP/IFBKuRj0=;
        b=CANAFfhF7wa8v9CIb91QiMBEId1jQBPii3AQkcvQB6ecHxUQLvpprx2zty+yya4spm
         byBKBmaEdY1Bsd2uIXNEdoBiG4zzzjg+9b3bdClaCwjJ9XfaB7Mad19Hd74ftAPfnaqX
         Ao5v7AzqiGUS646ofFDmsjdx3xB58wd4+pM0htC+6G9tCqzV2N//9PIOMurtb3KEG58G
         oOvRcX3PBNN/Hj2GvasD7hRrsehcw6mgIAunU0m7aiXDhqRq2qd9IaTrkDYntUt4fn/P
         Q2MIsnvO71fzjqOyZX3fJAXcsEx5y4YsjcAIkNstpagyCy+kPkR0+0eI6XOCK/wAvbdU
         5K1A==
X-Forwarded-Encrypted: i=1; AL+hErG9qmg7BBo0M48tIeV52oSJ+YDGF+2X84xLGFvkgXQ5pM26RjvcssSwWDWM/WOlFBpKSXBxN+6NRZrHbQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj8IgGVSfJKA3BP7tC9cnRDbtGTdkBrFBFtV6z17vCrRsf5TCr
	EZKxmOMtBFouJ2oVnDce6YH09eWEG6xasVOyOjuth1NWdh9i8YiGyKZi
X-Gm-Gg: AZFdTZd/XfrIgpYURW3dQKUY18ltDTvBg/3EbbBfDhPx5x2E2ZwREr+fgjyS5yP2+eE
	gb8cAwrZkPzBcDaUHOdz00piQ1ScthT1OS4D7n6LOHb3PMbrtDeRNWzW3F//9REaN/1zy+n4YDH
	SzeQlIaoCLPoRtnXkz1/kOqMx9qpSgZe1cQ1kHj0Cj2L6cRVUKf+/eTeTxFOcH9+MGxiO7TuFKX
	AR3FgSw9NjlPryk7DD0ss367DZXGQHnIrgSOBDaKsanFja+1ThOqSxEpSy9m4iEzL+C5LJGqS8p
	iHmzHGdQqan6Xb21lRAJ1n/Vhpf0a8w4+7okTmOHd84Mdl/8ct6n/BSnoW5frSEvDFHcGEhQG1U
	2zjuu55CbKMBo6/DQUiJG8j9j8PwZesadw2nKcRI4oxV5PM+vsuzgApOclEqDvdp+SYMJ4SnMhN
	mkubFz8o9acKNX4pzUHLonpYQKv+zSyHpFRJMRPKZb7hZGguPvcXkqW8qy2BWuDokY1g3CIgaPd
	7fcRfktMUZW543O/1vLec7u/pMPYrsbAICoF103V2Fo/5i4oox1PZ+AHxpZDVEtiFZ8mDvfkc5Q
	PPYidmmtZaadR/ApLzuLeIS93Wyq5X9sGMCRSjHTY/tO7T12DAt3ue7gS0U8RjWBySvLo8vHjH9
	n
X-Received: by 2002:a05:600c:4694:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd9e0cc8camr45125705e9.21.1797527492212;
        Thu, 17 Dec 2026 09:11:32 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm230207905e9.14.2026.12.17.09.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:32 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:55 +0100
Subject: [PATCH v3 05/27] selftests/landlock: Fix the openat() success
 check in fs_bench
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-5-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

fs_bench expects openat() to be denied when Landlock is enabled, but
only treats a returned FD of 0 as success.  Any other valid FD falls
through to the errno check, which then reports a stale errno value.

Check for any non-negative FD instead.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_bench.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/fs_bench.c b/tools/testing/selftests/landlock/fs_bench.c
index d13a88dcd1ed..78d1efcb2d20 100644
--- a/tools/testing/selftests/landlock/fs_bench.c
+++ b/tools/testing/selftests/landlock/fs_bench.c
@@ -189,7 +189,7 @@ int main(int argc, char *argv[])
 		fd = openat(curr, "file.txt", O_CREAT | O_TRUNC | O_WRONLY,
 			    0600);
 		if (use_landlock) {
-			if (fd == 0)
+			if (fd >= 0)
 				errx(1, "openat succeeded, expected EACCES");
 			if (errno != EACCES)
 				err(1, "openat expected EACCES, but got");

-- 
2.56.1

