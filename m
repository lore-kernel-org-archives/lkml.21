Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951214;
	b=0nOK81Qr1ASGnbuQ+iludww1V3GiPUXuoGjg+0tvCmrGBQiFMjtFg2ejkX8o2W4Uv8go
	 RyATr2g1lKPvMKGtMtI4LPEOGyEMRwPgJux26v5aptJtIfM5J1SvjkU8EGV7/psLVFeLs
	 CH9SWsrk34MkIMMz2LoCWn1ocorj5dMzKSY75wvtmGQZEFSUQSWgvUn9Hw5NyiQoNZlvm
	 aBWNBRK9+QAvnMztltHti22aPFo0J3cJr7kAxR+UVObO2rRu+uZKnvwNq59jBENi2okw3
	 72/qU+7JF1hgRS0XzTOvtuzTP+2BsLNdkziMAuQKcxiXrPVLEgR9UF3swGyxXD8yxzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
	b=ufLQJJUCfdqm5VZqyT1RtdP8x4y8fC+0au9DGftF/1DS7pu1kSVszXH+pC+DS7ujeGDB
	 mg1Jmwa/1wkU2R3tPfpJHshZJu/8h4O3MWOcdg52qiSBgdTGrlSqa3s9BeUd40i737r2H
	 bWSqhcdRht8UZTy/VEh1b5Ki5XOmj7LbfUhZXVfhGEvFakHFCBIRHB8W2WIENgFswrw8C
	 p3+eZJRj/xaf/VJZIS6KNuNJwEyCBIf91xRJrQRFdlBFBv4sU1jIpy/BMGPEM2e0TyzkL
	 cbgGiB6SsRrxcNL8Jew27cuRVavq4bSpFot7Tfi1V4Ad+hlIFg1AU2ByAZAu6PQKd8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hRYfkX5y;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AA0606A6B1
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AA0606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hRYfkX5y
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4ea3c5afaso2995837b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951213; x=1797556013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
        b=hRYfkX5yRIrqraniP49UL0F31AynMXU0CHWryavNofsXHk4Nc9WwYMywMmPbB7FSxF
         k5pYWzAgYW8MS/+h3R8AyrVgrXb6Rbg9GzQkUKGIvbyzgtSgmYR1wJ5K7dqGWM5Ic+vx
         I6IIiWWLqkPa5BzbIduh3iQsoW/kzvxE9uy7Y03lauOcNrPbN/z6Ti9uulBf9E4GsvhB
         Ke7gFJMmsNrkrcwLxJuz6prhsq894cSsjmY+eBNE4nvDM354m91dc12Bzi4VnXfhYjP0
         RBqKNgNNAYdK/d+MhPwtuv6aEzc68FYgIEWThIzVqq61J5BfFgi2RTmHdumYQudRuDYc
         lLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951213; x=1797556013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
        b=fIpNDNh5Kxxvt3Y4Mcd95/1A69/6pHronC5NTZdzCFZlJ7aSHeqhdpO5ZEluBcDpnf
         jFJhtYj/Ig9b/H+sedE+rnXbHX/5GTHJwYI481i8qbGmo+DIrUc/s95haZvC7pwWSEXc
         42qbwxqPUcqQYLXgvj7Ab0WBbYwuLX1xzGYxaEWxiymi3a151BNT0ggJvAGUuPoBtCa6
         paBaBIkIhaoPCF2UlwGaV9SeLvOLzgs2hXHGhTrPjpzTf4bNgi9cni+Ec9TGlyAN7OVw
         qnLdhU6mPtnUZLom7aAsNR9T1CAHhF1QQg96z4ra2gnbohxAIP37YD3jEx2rP/FuGN4/
         KQgA==
X-Forwarded-Encrypted: i=1; AL+hErHoZc/lYp3PSQmsvMO9ywPAnfL6fkPSTLDopwqcmTy8xZyj1RXcZbP7R64EMjRSZ8VeUMLpk+OiEHPlUZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jm2SiFxec1YUwrno8efPXDnAB53jG3UZdS4YuuH9ocAmhKuQm
	NIca83nG6RUmwHSPA6XoK0I9tl+9bYHW1+5tg5pPaZGhczeWcLQb5g/2HgpxJrvzhsk=
X-Gm-Gg: AZFdTZdb2mxxeaNIg40fj3EAC0qoRXpyx8dgjO4eM+8QghKym+uRC1iIZ4ELMgxtX3u
	mR3U/aKtWsov1yN+i32GREv8rq+hVQTI4AgUcEq5toIpbYPDID4PBRYkojL4pT4QgfcivtPLRjE
	gRd807rxUfTQr8yBDS4K08P4kiH4wcG31IYMqJR9pIjCiT50uMqemFOajAna990Sa7RRxeWwbCt
	5LCkm2Hqfz+2eDzrbYaUYo403XdmHZfANVBZjHIYJ1ANKk+5AgzN3eyUO7vhso5xb7CIa1t5x+m
	TVCC5rD8MMpUDiK3AhOSnbLxVYci5xG0UXKb1SYQP+QeIMYHJ0RKYVPYPJAKvcy3B9rrzMitxnW
	9j2Yt2sCz2s2bVG3FJtug5LOqKEH8nMQXU4IdLQ+vDhJpillTNks05JQBekA9EB7W7lLIFBsIIW
	j/WDHe4l37pHzjtlsPwOeQ1y/4sIxtp+o41NhVUqA/i8lKD8pACqWBy9NQ+iyV0X/H0Cqi3xukS
	fHN+lsfex0P28ejDmkSWFYCggrwHg9WvRr1yMpihstU16YHg7PKf/b4DLxRItYMxi5vnmBb0elk
	RwWQrYW5ZqboVC0WbavUu0A/0BjD5k5rijRb2EFM8cnW8zA10raMuvOiFPyKVYedibemJrAUysL
	x45QtCD+oOi1fVHk+555jlmjLpIaNGTuxBiHNW+UKTvRZMHXW6nclKzvSYdgfDQmlmOeu4ndzwU
	aAlDZS9kJqj+oIu3dZ
X-Received: by 2002:a05:690c:6610:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b75eb08f76mr4534887b3.48.1796951213182;
        Thu, 10 Dec 2026 17:06:53 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:52 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 05/11] hfsplus: return -EIO from hfsplus_map_extent() if no extent covers the block
Date: Thu, 10 Dec 2026 17:06:27 -0800
Message-ID: <20261211010633.502503-6-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

hfsplus_ext_find_block() walks one 8-entry extent record and returns
the number of contiguous allocation blocks starting at the requested
offset. If the offset lies beyond all entries of the record, it sets
*dblock to 0 and returns 0. hfsplus_map_extent() ignores this and
returns success, so the caller gets allocation block 0 as the mapping.

This can only happen on a corrupted volume, for example when the
extents overflow b-tree lacks a record for a range that is below
alloc_blocks, or when the found record does not cover the requested
block. THe hfsplus_get_block() then maps the file block to allocation
block 0, which holds the boot blocks and the volume header. A read
returns that metadata as file data, and writeback of a dirty page
of such a file overwrites the volume header.

Return -EIO from hfsplus_map_extent() when hfsplus_ext_find_block()
finds no extent, for both the fork's first extents and the cached
extent record. The iomap conversion later in this series relies on
this too: __hfsplus_iomap_begin() derives the mapping length from
max_blocks, and a zero max_blocks would produce an invalid zero-length
mapping instead of an error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfsplus/extents.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index 7410704b9fe3..f2e2a2dfbc31 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -67,7 +67,7 @@ static u32 hfsplus_ext_find_block(struct hfsplus_extent *ext, u32 off,
 		}
 		off -= count;
 	}
-	/* panic? */
+	/* 'off' lies beyond this extent record; callers treat 0 as an error */
 	*dblock = 0;
 	return 0;
 }
@@ -375,6 +375,8 @@ int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
 		*max_blocks = hfsplus_ext_find_block(hip->first_extents,
 						     ablock,
 						     dblock);
+		if (!*max_blocks)
+			return -EIO;
 		return 0;
 	}
 
@@ -415,6 +417,9 @@ int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
 	if (was_dirty)
 		mark_inode_dirty(inode);
 
+	if (!*max_blocks)
+		return -EIO;
+
 	return 0;
 }
 
-- 
2.53.0

