Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091787;
	b=vHKas1LPHzisRDSKfx203Wireok9immp40PsupdRjpiWQB17s2GvNGnojW0Olqx2w1qZ
	 /7BfmQqQWWjZ2cS0zdbdkpWUvXaAe5lEsfYGO+L0/KKvNTmLFXYnWpPZkhM6mUJ7jyTFN
	 YQjhs56jaGSXGD8ywqdWgdFO2U6uvnDbF2qaei9NTIHLVA7dKvxRiF3ZkCGQt0sp6l3bN
	 crbjY7UVoM6wy08x1XSmZdm0/+zFTpZQsKy3ReLNKGETuQth4o+urCjv9emSO1ndrvfAX
	 QFIsoq8DfMd3qr/w85fqBqxfGDAX8uU9jY/Oypx0+SVdQ0ftWhCmqBpDA5mj/dHTgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
	b=QrWzqYTaZfq4O5HsWngTl30zHqf5TxfVqN9Kr62gv+xbjIe5E/U29lTNg8B42McJXA8H
	 Ld5S6cUTmvcxOuAGmKPyAIZgkhen2UG68AM/A/n+eKe8tKL/p7Z8NZ/4SdCuOT2RD19jc
	 9pAMpYn+vGeYagTWA1JwtiKI8e4/7UVpQl7yp9/WxULenhLdNpTmB54RFQE1a23X5hD8j
	 P16zmZn9ULBVIeOWGw46zMoiQ2NRbbnPCZqlqtIO83vH+iaib1SHJmLQzvKwPVcnkVW8c
	 9kUw23MMIo/H6Iw5taNn0CiK3z88HlOjTVSJRahGIYULc0m0M3h4CnGOl0JjAgr1M/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQDFCfCj;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3244E606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3244E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQDFCfCj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1216846f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091785; x=1797696585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
        b=FQDFCfCj90ByatDv6lAkoOL9GX4tbLqfTVYJnvIp6tNGkidKl2bhkN91/FXEAq/DQZ
         QvfmXmSqArMUFSWSAWGhL1lp/HkRR84QFZLbjPvkbS5MbJJoiSPFSF4XfTg+PkvqPWqb
         YabY8PG7nS4yD8Agz05RvKX/Im2EZAkBbLHxa1Thd3W60ksGTHtP8//z4dFL49K29Xfk
         h7vnUdLVabdIMoSRB0SuWJo6uKHdRoEsDXNEd5z4FKSPz/uBlehPBFAO+BUY4FRYBlA/
         qwo9QAoYBAaseuG1znnBhUU+3L/NKJEFNcZ20wVvYeojJeXjQh8ys3+9ItHcJQ9oDe4V
         BzKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091785; x=1797696585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grKvxRXhW30VSqJW+zhTjTB1bPMMHzFLtTu/mTUReFo=;
        b=uqsD5+ApJvhCEdzGF7EBSU0ftEERbzBP/Hy7/KmzHZlqb+ot6CLT7JflYzz34+I6zq
         Jdd2Za1ouqUOqi3lfHif6loshk1yIPpRcI1UxfJUx4cGTem4/SM+TYgeI58/JLoNCcgR
         Ys5vBC/d2nqQPY8vDaQFG3ET97qNTOB9WEzWgBbOEGOiRNnWzCj3iXxdqHBmHuypMFQ/
         l9zljPmQ/90Thx9whgiZ9zifUldtIQgTfiHq6ZeHEb1qkzn9vFE2T08XKaiPhWrFzCDj
         yneOE7vR4dbOay8hrUB5SukM5kkpAxbN+ALJNXqnDQQ+gHjX7O+zUMStWOj6RMzLEWbr
         pPyQ==
X-Forwarded-Encrypted: i=1; AL+hErGq1TmHy6dPN/h800dIpd9OTAkwiZui73e5qEIcmXHVqF+DPZqXoZol6BFwRiPHg6OOPOnUbdqaF40kcv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK0VIO6g86xQq2/IQOJZyl9OsKQGQfYUyJugoE3JirSJYM2kFd
	azRPY4t/HVvhnO/IiQdk3gkOktoT4LOKlLLL4sx6I/e+l3YoRqN/V8GcA+aIjNTI
X-Gm-Gg: AZFdTZfPy6Cl3Jhs1gCgMrFlF0aEQjBG2R8U43WNbzvVlvSe5xA8RY7Yyul+IH+xjwC
	/A0+i+MrXChuJdIHI/4yMgY9+I5+ZPfnUnyFL5AXfVHxzuwb9TksvK/pFiDf5OSxXYdkkb7BAmj
	HJv/lpp9mhyjeEPfwCzYH0JWBc+nYzfL/n4lu5/eMRqKr302DFqDEkmEFFxoZ72SfWIofiiOPUR
	2cl0pXAVESfE2cgSvTtmtpicArtUXYmNsxseMtFOC1TvH5HiP9PhrbUeQk0sYrF5tQZpIenWlNn
	LPubegKDYy8/mpXojTXRnct0hYXLtONttEmbWPgmZAlBvFjwllTRYv9mCW1adHNEc/1dxx+YUC7
	owGl4oa8lie4TlkJJcl9lxCZCEjTynonb9CTb/7sgjAs3IiFRRaxNqx9kdZrp8LwxrJltijafzV
	MHBAuOXH9d0IeDs5SKCU/MDvUk51Hzu88OSuE/cwQN7WcWszASuqkqPQ+TtSEvgy8N7agJx01wI
	XXxBDnsXoA1lBCqdoFrd/43nMngwzCf6Wv+s4W7eq4Al9snbN6ax4mGZn29A/xQW5Xgw6ppgs53
	y62MiuJN/Cv4SRx/ttSn6gN4/Vs8J8YoZxwHMj/6PltSeYhwqlo8aA==
X-Received: by 2002:adf:e001:0:10b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4e4e5a5217bmr2668176f8f.22.1797091785304;
        Sat, 12 Dec 2026 08:09:45 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7ceasm13173310f8f.58.2026.12.12.08.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:09:43 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: richard@nod.at,
	miquel.raynal@bootlin.com,
	dwmw2@infradead.org
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] jffs2: check the data CRC of a node in RAM, not through point()
Date: Sat, 12 Dec 2026 16:09:41 +0000
Message-ID: <20261212160942.141693-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-263333@kernel.org>
References: <20261211114851.3803152-1-orgads@gmail.com> <sashiko-outbox-263333@kernel.org>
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

> Neither physmap-core nor Octeon's flash_setup sets map->cached, so an
> uncached AMD NOR no longer takes the mtd_point() path.

Octeon's flash_setup sets it in mips-next: b28fa14015b4 ("MIPS: Octeon:
flash: use the simple map accessors without a shared eMMC") sets
map->cached to map->virt. With both trees the board takes the point()
path again. The numbers were taken when cfi_amdstd_point() returned
map->virt; it now returns map->cached, the same address, so the reads
are the same. v3 says the board needs the mips-next patch.

> The list of pointable MTDs also omits mtdram, phram (when cached),
> slram, pmc551, and uclinux.

Right, I listed only the flash ones. Those are RAM-backed, where a
buffer costs a copy that point() saves. v3 lists them:
https://lore.kernel.org/all/20261212160922.141565-1-orgads@gmail.com/

Orgad
