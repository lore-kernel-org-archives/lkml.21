Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570613;
	b=d63/UF2O91FkHA52ukFWzSIVfObYC434bSGv9PQP1eJDuvPZsCWLfhqGU1tccdwfD7H8
	 Jbnb/8ty/1KdjcIyi0IfP17RV8R10sVQV3tSd2Z7GhXp9jRnXHGRv2WDM0pwlwIiiIf0N
	 exOpW3LNYLDW4TLHpDRcxklNJ7Fb2vVscmmomNpJAoXv15ChA8LbXrFVGOKD1IATbyTpA
	 9DkJhuGBpBYVBgz4QGlGxvpMselaJQV3OxfAqafUoP1jXS5J5pwGRdr/EU9nLFZ65y59F
	 4tglRUrwI9sSH82ehX6712QhjQdtSJLX5uO9maa1ywLMInzLmOSe6ITEUfxUkesrNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=f2M9s1lg+WUXJwumTNnzJuxYII1ieW7DhqjF1bkONF8=;
	b=Ip7jZJe6pKQiGuyQP7CkScXstUg4g+KUfXq8YYP2ZeDziz/5YlAd3BbXLk+XVgQgmjN9
	 wxLa82efNuVK3ljRYzCgFs1HS58ikrANUyg8uKSgqXBRSSF5G9a+QXP++KHz1g0tC2wJr
	 hd5aIy2dTlfmQOlVyHZBSkkA6JmNk25GH6QNYcys9iSx8Wjevg0EyHFQqqt/HyYlCbBHz
	 lYOh3sHTlUQ6yZkc4l1gy6LfrWST2Ww7FcDCvRo9U4ZucwClbawuytgE5n9mB2SyeSM/O
	 2UzsxIVIEgksbNL94gsWv0wR00LCXl5Ywk5gc9IhkJeUIsziosSqZfaVsPh3wUD6pHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHmmqq+U;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B663606A685
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B663606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHmmqq+U
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so44268575e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570612; x=1799175412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f2M9s1lg+WUXJwumTNnzJuxYII1ieW7DhqjF1bkONF8=;
        b=tHmmqq+Uryb6S76Fg7qGRySgOkV9IpbXfCR/PHYRlNnSFm8BgGgtiQ5ngw+sklbikb
         fAt8xt20q+LMx7tEd6/WAhahXhLFUnzasXDa9zI9B2I4u5ncd1SJmAVx3suVlVXR8Lcc
         NFoCELCOEN//D4ueJDYuuQ6OKCksqT1KiemMGoR3bSQzbaYBlt9WiqXm10esPPh2MRLZ
         joZGgGte87dGTgXePjL3nZTlzaxXghwifTXKs4yIwIDYD3VjgCjBuR+MMBZiXYiLw0Zi
         ++7stCsalk4AIiAOEh+zwm9+JeFq2DUmHo7beMNMuYisDz1f2RzY9zAm3LZR9fwpn5Sz
         elwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570612; x=1799175412;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f2M9s1lg+WUXJwumTNnzJuxYII1ieW7DhqjF1bkONF8=;
        b=MzXTeTAgvoZtIr0Vz5XbdxVR0w5cGPTahJGiENZ55hK2PBgUl1d0tNZ+5pr3QyvxMN
         Tt7o7REwwgt5yXyfIgPlhNccGW9yODP7J4BeUCbzBee4TI2HyiE7S7/qgsVcGnMumR6t
         n5raWvOC8xJfrDMmeazTqpp33Sx7Y2ouIzKgXVBN+l5SbDenIAYLkX6dcm00zJNrYHrQ
         WWqBUnvN9h/J7BupPhe2hqCt/nKjK+FDt87cEzdAdNGv20PSDb4nAZnbHgQS35wVuKZ1
         Q5Ffka3Mq71GPoZFC/k7KwQCzA+t+CTRHuKdPxs2hMUpRhFAeWZ5mqz1Ve6WMkUAMX6a
         opGg==
X-Forwarded-Encrypted: i=1; AL+hErG/8UztV1aGftnpMxNxl2H7SmSfJTyvvkAmEoC7+dHGvtdZCdHeRUAMHtNg/LIJAiulTbQFj7rsYE6sbMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG39vieTYlCxWkjMKtlJQZVni1O5zpM5CPxhobQnlyaPHISWBrZ
	fA2xd3+5ffnPRzyZKMDvCkZIdj8qeKlYcEJBRsE0ZSwtGOKeZ+YEUDvt
X-Gm-Gg: AZFdTZe6Yqt3thWoFrguHkniSY/7uMP3GeD8khRjIZ9gxMZkADk+G1yCC0YzVnatmZ6
	9RsqDE36snookdFYQhmHWuYsKCyJpE03eyLjrHlLpkYE/RumsYM6g6l6qDkE4lWBw4MgI917+V1
	Sujn3RBgObeH/7RSfKqRCqXwfemtuaMrUEGW9PqzxhA6VPjVOxb+SH4DFFPYU0K8QSM8Yw23Dxx
	WiEunZDBTB7B+9RxRI5UBVcu85bPPBDyc/fmvJZk6kgd4jOasrI2jTa5SpB4ILuky9VhXPkAW+p
	O++i+99DcvvfyprISKNyXg/9Vsg41wa/NK96ZNXliUAms2Yq6TPAsxnQq6lVSODNoHVqCq4Pmv+
	L7YjXrhx8fVA1dKhVk4PRlIWMSzNi+7QXB1WlfB3p52NH3CNDoJR/Lpb3oorSsgM9Qo87mECUi8
	BvLwzq8ijlEEZ6EC8KfSlDQWWwHsnJfcWj0bDJpSJbFM2hh6pBWMm1LlgJRsP/8ASx2YfdUdeLT
	rz9ObSMtCzAlJCxWvMubYgJqWsC1C41T1TjK1lgmftR4dJxms4N7ZrDOxX8YFzuThlseMFEL/Ff
	SYLZExu+7FOHp3oyAdzW4iuvrkx5vEbM1Oj0A2CyH+5sanTRp6HMSNtozqnuYTtvQvVAZv881CY
	Vu1laXyb28ikjWQKUekKWSWXN0G1w1/Vf
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr351536105e9.11.1798570611885;
        Tue, 29 Dec 2026 10:56:51 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:51 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] fs/ntfs3: honour nocase when reading an inode by name
Date: Tue, 29 Dec 2026 21:56:40 +0300
Message-ID: <20261229185643.78326-3-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229185643.78326-1-eyupcanakman@gmail.com>
References: <20261229185643.78326-1-eyupcanakman@gmail.com>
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

On a nocase mount, opening foo.txt fails with ENOENT if the name on disk
is Foo.TXT and the inode is not cached. It works once something else has
loaded the inode, for example ls -l or an open with the exact name.

The directory index search ignores case and finds the entry.
ntfs_read_mft() then compares the name given by the caller with the
$FILE_NAME attributes again, but always case-sensitively, and returns
ENOENT. The failed read also marks the volume dirty, so the next
read-write mount without the force option is refused.

Pass the upcase table to this comparison when nocase is set. System files
are read by name before $UpCase is loaded. The table is only read for
characters above 'z', which their names do not have, but a damaged volume
could. Allocate the table zeroed.

AI assistance: Claude Code (Claude Opus 5.6) wrote the patch, the tests
and this text. I reviewed it.

Reported-by: sulamufor <sulamufor@proton.me>
Closes: https://lore.kernel.org/r/b-QfpgeIM7Dlb6u4_o6qJhNO7ulaAq_u3NdHYuIPiRICddaT6UipUPJOH7p1W9o4OQStfgJzX2sn3uQYdkygel1cEM5QlXo4TnCdSbsEgsc=@proton.me
Fixes: a3a956c78efa ("fs/ntfs3: Add option "nocase"")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/inode.c | 3 ++-
 fs/ntfs3/super.c | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index db065d59b..1f1fa108a 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -52,6 +52,7 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 	struct runs_tree *run;
 	struct timespec64 ts;
 	const __le16 *aname;
+	const u16 *upcase = sbi->options->nocase ? sbi->upcase : NULL;
 
 	inode->i_op = NULL;
 	/* Setup 'uid' and 'gid' */
@@ -225,7 +226,7 @@ static int ntfs_read_mft(struct inode *inode, const struct cpu_str *name,
 		links += 1;
 		if (name && name->len == fname->name_len &&
 		    !ntfs_cmp_names_cpu(name, (struct le_str *)&fname->name_len,
-					NULL, false))
+					upcase, false))
 			is_match = true;
 
 		goto next_attr;
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 6eace0db7..c23aedf38 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -1927,7 +1927,7 @@ static int ntfs_init_fs_context(struct fs_context *fc)
 	if (!sbi)
 		goto free_opts;
 
-	sbi->upcase = kvmalloc(0x10000 * sizeof(short), GFP_KERNEL);
+	sbi->upcase = kvzalloc(0x10000 * sizeof(short), GFP_KERNEL);
 	if (!sbi->upcase)
 		goto free_sbi;
 
-- 
2.47.3

