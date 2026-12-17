Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526813;
	b=kCcT6BC+FdeuHNJ6iwkxx3Jgd4PthX7pM+CWfO3FZL+mo1voK3ii9NWEbV+NwTgpz6lr
	 fARn+GCMJt2BBbJbjyFoQqFItHajUDCh76QcL11P4gnmDvzsqzb8Q399Mec/JtKsgqZyg
	 5uKcFC+bVT/UcZwcJap07DiI9jwS1trK1z17fwcAsBQ4QywSsiHCQMQdzVZSXVMjApP/5
	 c7+yZe61CCsjs62xkxAqzFeRtcy5zrhDBpsQb2KNCkZ78FlNHh+qTC4AHT/tlNTwPYSht
	 cnvf4+VGMSL2b6qGCJqhGp8jNaPSrbmRKNXdv6n0nccTbkHvC3T0lka5vw6eMu8iUUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
	b=O4IkG/FYNcXQB9pom5KV5hMEn5gSP0IPoiWGC/nFFKN+ILPscHnkwGPuPhiZmBG8M/Cn
	 eR5X3ABgYUeQhcrjTyGqXFcmgU8rK+e1d1o0/PlRTupPldJoP+4TOpDcPubwx4kmpcOnn
	 I+0/qgNN0qcBeG4RBSVpwqobtTQpmTsbdlI8+7mrHSDg0m3KR8YxC4EQfElBT2akUxyL2
	 sDekY/W2ExD/x9Kftoil1pekBgqeOZcStK6sXJ9MHPs5T/LGdaKivx65JbwbB+m/qkSC2
	 w6XTEEY7haw8O/AFY5W/iQ+48OfSpNEoniFex8CBAQGf345vgX98gpjetT0zH9Q3JeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="WOmI/KPP";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB4C60A3814
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB4C60A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WOmI/KPP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso621979f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526811; x=1798131611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=WOmI/KPPe+29SKX9Hie0eIuQ59E4+vsv07EJbjzQCsIzQFK/K+4gJXA/yNNvOmWfFT
         +BSb+FpkJqa97DQtTCwbx3w7A/hVt3sfaO+7zky9wHxGBtIstyvyehB+zkklnAW0zGB7
         up/NrldqUXW/nZ4OieeAu85002ZmnHk2RCucCPxcX9Lt+XB0NInml50+Lug0nV1zpmoQ
         78CzvuKe8Dr3GidBRFrO6XukOn+2OB9Qc+iSr0/heONZ47mhJQIxNDXLyt2R/fmkx1S0
         W2B78KXZlI3b7e8whtatLbljKriyUOn/2z/RPnuEy3QYUlGOTV3lQoh3XgioGByVa0s7
         H+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526811; x=1798131611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6BatO6QjXGFCxW7fInijSuHunIY63I4XdkGnMqjiTM=;
        b=pCOXu+rGZZ9KQvkGexqWoboMZXwBlgh2mlG4XKHCEAjrjsOUurGKWZLcao8Bs6jA79
         F+70UENqC1zJCaZSp/LoV8ZjjOWFtXnArp9kn2WlVRR/bhzbhtVvIcAeriOmgnm7coRV
         Le0RaSRvpsULo1rzw+RCqHo67fB3l1k25x2OH3p/dBW/pJGOpZ7QhXwxLTR8v0pgw1gm
         cpbZlW/5qm8a/gWLVnJdTqWctIXPlLTcgEQyl0c4bikSSwvBThlT83MIQHPtjJl97ikC
         8PGShzzookgbgVFFACXJ7MPwKAETInEjU/d46hALwunTytSgJAspVXUTyIAKgPzwboaZ
         I7tg==
X-Forwarded-Encrypted: i=1; AL+hErGsRt8GN4vWY01hvXXvul9ArFAQM2PFR7AEm76mWsIoCk2wB4YQeA+uiFOrD8vqfiH8/Kd+2RR2Nc0XOIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD3J0BnEcerLLN+cyBMBtgk7IJ774fRET67LEZDoj4rks4NSHK
	WBfLkX7Nlk0F5zCJOKPvz5pc9813/bLoW6uQq2YvtqzSHzCO2tPIm6y1ecs48kaSy4w=
X-Gm-Gg: AZFdTZdLZfQ6/Xd86WyMavBhlh/VlbsCK0rLnNAh8bTdmSLSxIOd1fhhx7wQXNg8ui2
	4s/EuBDCFDYW8p7e4mmfu5SpZBo8AE25n2K4vJ/xsPJpj1X+CVUlO54SE6/g4atTbwPjGit7s+F
	FJutKlXhvRfDnUv9GkNlIPAsSzMmuMIphXlvmNJ9CBKh2XChQfdQyRVGyTY1HNGX7TRAtrnN3UA
	eLhY5YeCQi12GIkBJWJfucrsUp58X0Onqul/c7EYfTRIlL5GbH4liIt2w77dhGI9CF0EILRmkjY
	UUPryItAI28UDxJ40KgIwFXyj4tjdFwvyG4pONiUG/Lxpf0V8B5oRGk6iRU236k4m9PigoT5/o/
	0o+GLUsk7O91UiUtVlcScXpYBOlnlq/Pd2tQNtByp4DgfzCnBad/YpvAUZIP6geadr4Z+t/c4Nv
	eJ7c8iDtw9EnwpCKie4/n5HbH5P8mDEQWdbBsHhvCaet/UercZ8rSbi1OfGD3Jnoc13E7nrvxcV
	aAqk++EHXPckf52l76zd+2eu4UjQ2WCCb7WDzK5qrfdF8bU25P6I7HaNm0iUPm41b75MIOhm/0h
	We3GVOQd8/kZliNPSGgiryrPEwuCDKpZIpcAgAewT0VbpQwrzu1iCIECxViKXrvgWWzev4s290R
	y5hP6Nj7zaqqkvyPwBmDQw/VFJzuF+GobbTcKoFEjAduAvTj6cN6G3Ncu2ZAzSoMI+XUnb/Ve
X-Received: by 2002:a05:6000:268a:b0:48e:bf0:30f with SMTP id ffacd0b85a97d-4ec1e42265emr4496272f8f.34.1797526810965;
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 09/43] ceph: add ceph_find_inode_nowait()
Date: Thu, 17 Dec 2026 17:59:21 +0100
Message-ID: <20261217165956.2732454-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

Add a lookup of a cached inode that never waits.  It skips an inode
that is still I_NEW, and unlike ilookup5_nowait(), it neither returns
an inode whose instantiation failed meanwhile nor waits for an inode
that is being freed.

The next patches use it where waiting for I_NEW can deadlock.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 33 +++++++++++++++++++++++++++++++++
 fs/ceph/super.h |  2 ++
 2 files changed, 35 insertions(+)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 6b3df6645155..b5ada477f1e8 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -180,6 +180,39 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 	ceph_fscrypt_as_ctx_to_req(req, as_ctx);
 }
 
+/*
+ * Matches only an instantiated inode, and takes a reference on it
+ */
+static int ceph_inode_match_nowait(struct inode *inode, u64 ino,
+				   void *data)
+{
+	if (!ceph_ino_compare(inode, data))
+		return 0;
+	spin_lock(&inode->i_lock);
+	if (inode_state_read(inode) &
+	    (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE)) {
+		spin_unlock(&inode->i_lock);
+		return -1;
+	}
+	__iget(inode);
+	spin_unlock(&inode->i_lock);
+	return 1;
+}
+
+/*
+ * Like ceph_find_inode(), but never waits: returns NULL if the inode is
+ * not instantiated yet or is being freed.
+ */
+struct inode *ceph_find_inode_nowait(struct super_block *sb,
+				     struct ceph_vino vino)
+{
+	if (ceph_vino_is_reserved(vino))
+		return NULL;
+
+	return find_inode_nowait(sb, (unsigned long)vino.ino,
+				 ceph_inode_match_nowait, &vino);
+}
+
 /**
  * ceph_get_inode - find or create/hash a new inode
  * @sb: superblock to search and allocate in
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ea6f0af6c86b..ae38cb22f29f 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1202,6 +1202,8 @@ void ceph_as_ctx_to_req(struct ceph_mds_request *req,
 extern struct inode *ceph_get_inode(struct super_block *sb,
 				    struct ceph_vino vino,
 				    struct inode *newino);
+extern struct inode *ceph_find_inode_nowait(struct super_block *sb,
+					    struct ceph_vino vino);
 extern struct inode *ceph_get_snapdir(struct inode *parent);
 extern int ceph_fill_file_size(struct inode *inode, int issued,
 			       u32 truncate_seq, u64 truncate_size, u64 size);
-- 
2.53.0

