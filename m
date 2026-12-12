Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053154;
	b=q42vzTzWriTgY5Wb0nmvVAfxCjDGnenE1wO9jBInC4A2MEssWiOR+omN0lwfdJMgmBQP
	 HwaJ8i6MGYkXY5MiCWLOobPMrKlX9a7491VSZ19FP/mTpf2dwu3ktAaIMzXjfEo98niBd
	 UPergDd92QPqKPi0zrmmVdl+0pblztgrvD3Zif04LDUht/7vf8NkjQASiNegtm/uuTeQ1
	 pql3PHhwRsuy32kVSx9BDAoRPauRUYvp4ZlatHoKQNdpsofmgdkE2mSLRzGd8d1SoZnMs
	 6O5fG/0plBaSfefo+Hm2GMkFqu8ZX68dQ/l/d64CCSa+MmGwVw0UmdHN2fP8aApE3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
	b=wlAROxtxjMRH8ppnIDNVxoVKf1VBMuJa0YArQrfyW8zoGfZCzBU5+0e6Z9+nJiMiL6QH
	 7VJlA9QqdjZNwtY0sa7th5QAbT8IGcTQ1XTj4lj26AWaG8GzuIl7cLjdIU7JkjJYlQ4A0
	 lcc3ds4xrgA7CP573v4FpnYDdoP5v/6c/e0jwqUiw9o5eS4hRfQycoHVXek2vaeiDcZMF
	 QPGkcxkc0BuEcXJZFr9zJGoieKU6vt4guuA35pLlQnKQP2guqUl1gfIOjahNdSjdnubee
	 83y2HSJSFnJggtLMlWOOJnI+3se9CWl7H77ibgm6nBBbzBf6Lr9WeXLiOO/mUv9bQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmiOkEHc;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8243606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8243606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmiOkEHc
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfd7870927so961732b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053153; x=1797657953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
        b=DmiOkEHcKUhP4Wb/0bGbwpRSSMM99M12dNdE4Hp9yXDny3eGSYOlQ5zxr8ahhE+eXO
         jyuI1LJ+JQe4yz5PK/32Ea6KbXrMe/Hqae33Bx6AarlBIOen+NvgQyF1rrjIko1Ga0hf
         yK7nsoEV2tSr5ssM688J9PMl18I9sbRonfVljTtovSKLNwSB6zQ578FVE6TnsPU95IaY
         T8A4Oj9TxXr9vUQ80SGnKLmoAVJ9RmFgyOOeCMv2m+8DBMA9YQuPUSW0+5r9bwExfxYq
         QcQUOB+8apgWOaiK53qQUo5H4+FUdfUux9IJGzFeXfob7n+60WSDP1ulHtWTasLqdEuH
         adNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053153; x=1797657953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
        b=asJUYcEOyHYCUI7ah7Zv/fHRAZck1c3AjPiL/jwxroZqoKbpsNcDB5Cms2dfuPM7Ar
         i1LptH9bShqQc82PjeBFHrO5BUqg+Rxhxj2l4ZPgZ7r/A+RkxqZFGXu8qBHoZ76ps6Zx
         2TS6RprTKEkM09kMgaSPWhR2+UcHY0rzz2XFNa8lMs8cxYGZZp6oIhCEQUpY8vGszzJ0
         aTSduaZ8gdtlh2wx1E0LnIJeEqpez3ejYPYmL2GkLOb0AXOYqAWB/pbY8Ia8KDCiszaP
         hcsrGugQZEhhXiwd0umuEnPA0/KydwuDOTHfEoDQ/xPTUNbguKfBgrBNK6sCof4FgPs3
         uFzg==
X-Forwarded-Encrypted: i=1; AL+hErF4BKDo0hHoYs3V6AOm6MUkny3v57F+40NLrAaDRR49KKiJDDSeYuNMfxL8dTgxrNY0YO1ENzD8tDKODTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrZE4OghezY1obtA+G0GFPER5W0QHmuw/w5xXDUCltdecKrXun
	M0AWEiEW6CUzTrwDRNPJaDo+6DVFBL0diKalYvBka3OHVonfMEPYH2FM
X-Gm-Gg: AZFdTZcYtgzUNvQ7XL13CksQOO9AOwz1wu0kZJCDPWkTf/0PDRBH/Li8XhcOCcR/WmY
	Z2Kae18dp2b2zcoCkKVRhPoNGe2qzxnp+LE5zxjgIqZ244biCmIPs1AovKcdQQQ///C29HOXhF+
	/A+R5HPpJflEb9xeTMVIQDA9m8GG+B2Jgnekbo9wRDK5qkvI2G+qEmV8HeRCENw1KesNV5lx808
	LYQIkyrtZ6MF+z7+eL/1oa99a0sQLApX/WuggTql9UYDOfwqpKGXVES41MWlr08tgyaIlpbLcSj
	wYU5AsiVkE7ZVhdTVaV7mYssTgD3HDFEyjdALais/Ol4w5Hkpm1BPYrq7eExzr/ooPsK4r6YISD
	wWiQX26tbYN+CoFKp42AK21AZ3wW6mcFmK9jEAmtG0jdRn9r2tDpjvt/mgaBIwe6ccfVS2S4MRs
	cMUkj0EITtOMEi1VyiC+2LGH7jVJFDrwZLsLd9e9d+ESqkN+s+x/1mt/23uwqxVnW1B8ET3z2bx
	jvdfUBZiYvQFs1uhCXmF61Ya1PQetYLkdcwwLMSxV93TNcAZCyDwrkKCc7njEG1QTCxPQhqGmMj
	SRmM3n0IsGGMajgEJ9Oh1D0aY5sfNCJUn8C4MM61Atj9BGmfQMwjBRhiYBDNW5v/Y43vL1PQsll
	WDHS8fg==
X-Received: by 2002:a17:90b:4d05:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b8e06beb79mr684020a91.50.1797053153108;
        Fri, 11 Dec 2026 21:25:53 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e96a9dc638sm632057b3a.26.2026.12.11.21.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:25:52 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Dave Chinner <dgc@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Amir Goldstein <amir73il@gmail.com>,
	Daejun Park <daejun7.park@samsung.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Date: Sat, 12 Dec 2026 14:25:45 +0900
Message-ID: <20261212052545.6-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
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

On Fri, Dec 11, 2026 at 11:19:50AM -0500, Josef Bacik wrote:
> I raced readahead with hole punch for 2000 rounds, and none of them left
> stale data behind.  If I take the invalidate_lock out of readahead as well,
> almost all of them do.  There are no new failures in the auto group of
> fstests.  Patch 1 is only compile tested.

Thanks for fixing this. I tested both patches on for-next ab1a77ab136c
in QEMU/KVM guests: an nfsd server on XFS and a Linux NFSv4.2 block
layout client, sharing an NVMe/TCP namespace from a third guest.

Patch 1: the client writes and fsyncs 300 preallocated 1 MiB files
while threads on the server keep reading them. Files with stale zeroes
in the server's page cache afterwards:

                        mmap    POSIX_FADV_WILLNEED
  for-next              300     0
  patch 1               0       0
  patches 1 and 2       0       0
  patch 2 only          300     300

Zeroes reaching the disk also happens. With a 300 ms delay added before
the conversion, a 512-byte write on the server to a stale block zeroed
the rest of the client's data in that block. With patch 1 the data is
intact.

Patch 2: 40 POSIX_FADV_WILLNEED calls on a file that another thread
keeps overwriting with 512 MiB buffered writes waited 1.9 to 2.2
seconds in total, and about 0.1 ms with the patches, on a kernel
without debug options. 2000 rounds of hole punch against readahead left
no stale data. Without the invalidate_lock in readahead all 2000 did.

The other tests also ran with KASAN and lockdep enabled, and they
reported nothing.

Tested-by: Daejun Park <daejun7.park@samsung.com>

Best regards,
Daejun
