Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588971;
	b=gwQci5WiHKDSfMA2DNoslN3YZFGvQYXGgdonQJ04En/ws8T7KWAPehgHLi2Nq8osh0//
	 uqMNlI4SS8yZ5vOgYw5uDOpwCwN9L2UyCoP/DHKvO5bEQlONQycBQmfVuBCTgGTwsPmaa
	 6yoZshUnsQZ0JQwn1Y5lXnfev40Cbf0q4pz2lGr4BofSpLix6gU+UylbnR01Iqr0rdg8j
	 GU44UaMXQ5uk0wSvnQ7b9FtwVl6eyqfpGEWaXN4baWNS9VeIftzQc6MruJ2Rq2Iw138nK
	 2UEDZeB74NproglzZl8CP7JO06pz42fnN08QGKek5lLnzFRCZb+Qt91g+0KaYIRlGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
	b=KgHk2rlLRWt1SjvQezLOt8cBheFGnjtkcs1sVWToQ+4UFwOY7rdviKtcQsyIlkgsssn1
	 35M5yNRtpe+EPJ/Szt0JAiup1++Tr/eUAqsQ0fg+hwr0h4nGJV67S3RspPgnIwx86LlZM
	 3DOK0mgEraclCFm8mQRuNnHrho39GUZP6H6bN/PrJnUXqtSKq5OdFy1qH3O5hO7MzEaNk
	 G+pdo6y9PbtvXs/Qttxi+axfjWjFIV0KJeRDAj+ZVhB5V8tgXQlnb+V5qLtJ8/mTOcf6Q
	 awXS7VDdtLezGnoiB3i0oLZGJvr8l09HkmRm3cVGunDm+ftqJgnjrF+H25HBI3RDN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7BB606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7BB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254011a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588970; x=1798193770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=nDU7qpJ7QHJJEk7YCp3YBdFyFMs+KSk5VXwZ/AtXrvRT94qKodTOURuAykGM335Ei3
         4o0h1qxm/ouWUfaUId9/OzwxLMQD3e/Ru0xrcJRmOpKHBw/IEwT3TjLSFOxS7qTNuMOb
         uxrjZ+sIASbIbj/LT0owVCFN9e7DRUBCjBWHYT35H0AlMwfXSKRaZFa+NcgSAp4Er0qg
         NkFIY+fVqQwaG5vzYAmPJuBkBmz77Pzj+Kt58F8C9wHZ9uFCLqQs+O9AjIeNNz96auAA
         imjn5G3nHRoXTIgBg72Rx/xLMrMGFSB4I9ucGvIMlncu/hh81vYCj3d82J7GzHSvIBjT
         jU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588970; x=1798193770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=0Ygt6Vn/yc1d9jeiQeH7YIjDdaAveswlMqNsQewvj6BJW/2WF5ruUbbxARMxmReAKI
         VoW0nAAtjtT9+GJmrlqW/GS8uoUPNYpzB6XSEFzD8fwPe3yyCDpGu1HcluVhb2BJTpxG
         MfSZ063zUorlD2XN+kGvJMfHHFPMHvPNcIY328rJmVwv8DXDTihlKP2zln73IGNf+6X8
         0/WJmE6vpuvew3ciLzdeGmMqqF6H7pB0QuJxXPxXxftTCKzu8dH7JsTMO9Lch8QKoFHi
         cPs+/r/Gi43C3zg7EIY7LhrvYftlGMDJ1zNVXu8MjaHRw5nApG7ab3ek6e0mCyKYBPjt
         ewFw==
X-Forwarded-Encrypted: i=1; AL+hErHjYUsru1AXKo/S/Gs9ynnc/yiQsMJu9ARXG0me9ImbSTuvYhX1wuUTbcJm1uhg7qEEkApEbwb1IdEFSZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoPfAqYIuyPXUfIXfc6Tgfax6tFp51aZNxGoW5902mMVYIKZF9
	jYbKD+18/e+F76rrAxxKHSoJZWCZ9HjRpub88jTaNrfoEzGih6NDsvoE
X-Gm-Gg: AZFdTZccGhX/LenCkPeTYUNkXiNv1V0OE594x15+Il6FW/MRbdFA7y39tz/AGxLbluv
	yta9VK3Mo00fs+h/jstT449h0548BHZN2lFrY4RhDYE6CpidTHXAOsfqE4E7c5MMammAbP+9i2T
	FdOvp2L1G9jg0XroX3E4GeQddvPLvt8VXdnHWygkQTvM69RuE/9aM/6Tj9+nw4bewyUZ6/OX0N/
	cN3oO0vf7wky5KF04BZtpxjwDSMdSVH4I5DHVl7NTfYjaZaFRJ9f430bXSsFochBTWhLP6ySMcZ
	wFuwDHdyUUuu7qWEkK1Yd64FFHNrufAExx6MUfN1xZ46hp5xJ4LU9NL7wDMKvY1zK73Sb/iC90h
	wjGKViRzWckzKbV1gPmsBwlmiQX0eoCh+ZVvDoPboAZ1j3gV1165EVSv8cmNCOFXGMpTFjBugZw
	TrgxDKUgpispZPiDCjiwqzKDMp7cB3AtGmcGicgwkzFy62yBeLm1LRTzOPq9LZVyxBWcm3z5CH/
	I4gY5xEQHrOTxfKo2Z8oZpT+7/KQtmiC9xjpJrFoHDVFLivfK+PTbbfXmvRHLPsnXE3oPPo2LEa
	rGirRbp9apxDENWgfm/HEROeavAbW5hn7XeJhQlyuB14rGhItH8OfaUxxPXK+fzJpQvQtdiWhR6
	X2yYaeY7zL0NgrY1aFikQQQ+ODE4izWDy/hsskR88N18Q6ZxaqLKe//65JA==
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5939307a91.5.1797588970036;
        Fri, 18 Dec 2026 02:16:10 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:09 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/11] ext2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:55 +0800
Message-ID: <20261218101202.241119-5-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

ext2 does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ext2/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..7db0d4f90837 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			STATX_ATTR_NODUMP);
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

