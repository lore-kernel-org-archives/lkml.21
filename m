Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839557;
	b=qpXTGPzIsHH7nkBmmhifbWxmLoiAwJ81ZbMGIXbDQXp+W3cKh36wW6j/g0AZQhctTvXM
	 RtFS10ZB7V2T4eS0rZ/+B4ukp/v6f2kY6vGXdyejcx0tCZeHQ1VUGKGMQSxART0YtOwri
	 rrqetQXOWdlvxBlxEAFpYKk10AmIWs5Os78KatytRjdGhhbMbowyPW9bqxCCdPcWzGUov
	 6BSVEMFzc2IvGx43Brq4hqTQGoPjoVQ4CVZAH8jWsMiOIwqpi8Nmvhrlx00hKATBwyo/v
	 neUfB1vJKaml6QrRcAhdYdCqrb0j+h6iXuDyB18h/OWHQ4xCwzsGC9QhX8J/+q3s96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
	b=o6ehYW/IHvg4dC7a9wrSx8LKbz5ELWyMA8XmaWm0Xl59EhNkSpkadTU4h0wGU9Dtcv83
	 wyCruXN8TIJ/xsmmv4GJ52xwhMAcgpknaQx+RlHAXDOHSLIUPpT3nm78V2R30XT25PYG3
	 y9hcYAB28KXd8l6cFo1hfXAVuR3gjcDQt1SHS57Ib6tyAvbljnioiH30HWcwybofjz186
	 rpm4BdFQolw61YTnQKLxF+wOU73Sd6ZsFTEU7cjXuqEKJ2+QIbmiUQAyUak2GrCzeZq50
	 qEqEqzpFck06n9f6f4dGXh4RaXwKUoK8jHaK8rahC/Fgt8Nd/DwCGGV0CWET86hX9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LcxcyltV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8E560A6F4E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8E560A6F4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LcxcyltV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a6745so672612f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839556; x=1798444356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
        b=LcxcyltViJ8AQ8H+RI0IDLSB44rHX2YPTVJUTtq+W6qzdKk9HZz0NVJl7xRU46EnfY
         /yDy9sUD6BqMnjNofnwmc7szFfMVkUc4gzBtvMWZaMdNTI8LE85oBJxe9fDHb0UJ5u6w
         StsEgtW1rVCDA9sjM0ZyclgskWlZxQcjrVtmtaz7aKMxGHQwanT5KZ/A1HuJJgoSWFhf
         1vEx8SmYvQ+DqyKuJsCGdD/LCIxyMB1GgKawhQSVKkMU35PpESndtrgeYcwg0cduE7a6
         ggrtz5PwcSJnK5K6+dt1n1/VSFPwlRAzud5dbTgmJQ0cOfbKiBsJ5W2evl2hnvy6/ihL
         kkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839556; x=1798444356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
        b=ctpJiVxq5ZlrCZ2muSXG6pl8CP3KsnyAFWetCoiU6SQ5xtqjXP9MVahJhtaDuI33E6
         wME9+i1ctPWM//gFccZxtOc/q7sJsDFpQkw/fJtnhlsc33erJJ8fT0Orw7xha2nGbadQ
         sozsbMfdWcA7df1t4tk2wFKde7N2YmeIJnsCM2EiQkPiPjs0pUUZtqdsbKz1p3HWnXAJ
         3ngelkl/VtxIneO09Lm3bqjWVhy/ZTjKTfYr4gvWCKipa8WZFaV57tigv3Fxgyfoh75l
         fWEFh6/X1GzjyZnv6HALEApA1+d/UZ4RY0NlzbmV0bC5vjApmGQ+NF7e+Pi3MaAxr+1i
         FG/Q==
X-Forwarded-Encrypted: i=1; AL+hErF2/4A6lBWDX3XCQphQoqbJkBUDnWAv6c/mtOraQvJGrhVh4ev+9cgqBKKLNC9MP/2UK8HGMrLXxj2ozY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuhUTYlW+F9oyuanHymkwU4Xk02oKUUblgUcJV7iZbFsmfT3R2
	togCL0K7BDQxk/I6Rm9PBVnLjPVpojYHqUpLPz7Er1NgQlGWSu4ADsIsq2ndByZLyjo=
X-Gm-Gg: AZFdTZe39BQ/MrC1+R1vCIHCZv39ym6RRWESoAOqSZmJQU0Hi+iOC0dc1/ro4tuqm9k
	e4CKGPU7Ne08AzfXYU2dxm8rmRV7Amfr1qL6i3HgB4VUNyQUm5FD2IOJKSxyoI0xPfoD/QFBbMa
	hkuM1dsEG5pVV83pwj3jvp6rN7gpXEwfabDBMtUnYs7mvQiZNJK/FXmygjJuyOrv6bTZUpXpqQj
	+7iZWzoqAYKPUWioYYcqjkEn5v4F0D4Tdlru+wKQvdWJV1bw36UR6I/ye9M8mIrBmzXPcSjN59e
	TUtWzDww4NF9vavMcRclFt7251aCWYbSHvhoRw0r21d3DJxUVBTktwrQh3gRfD0XCq/7Zc7o8Lw
	k6y2dRAkk1j6YtqJ2LXLUgp90skvFI7o4EckSic4NrRVfHyd+aEYQR9FMVUBWAfIxqIDesxtmi3
	s7/O28gkqFUsrQl5vsW2ughrbQYize+9EoN15ZRhfJ3dzuWon8jmoMhUvPHX+xTElLRVoOHA7xL
	0TQWFqEqgwiud+53qztNGisrTl8Q6VNfdDYU+eQbUlmOfyE3hGyhnGCYG1KVbplsaGW+w9/MGd8
	bdKYQY4moer7JgeoycM5htXddSdhGFMP6UlOyHodBeNX9pqiTYj8eGH1iMwmccLLc+I9ZJH4PLP
	pOhsqWtxKSLPNcW/3gGwLLWwYsHohHPDquLxMWkswSH4Tq85Eyg==
X-Received: by 2002:a05:6000:22c9:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4eee1cc604cmr10358025f8f.32.1797839555820;
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 14/64] ceph: don't wait for the inode of a long snapshot name
Date: Mon, 21 Dec 2026 08:51:19 +0100
Message-ID: <20261221075220.308494-15-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

parse_longname() looks up the directory inode that a long snapshot name
refers to with ceph_find_inode(), which waits for I_NEW, or creates it
with ceph_get_inode() if it is not cached.  It is called by
ceph_mdsc_build_path() via ceph_encode_encrypted_dname() while
create_request_message() holds mdsc->mutex, but the thread that
instantiates the inode may need mdsc->mutex to finish.

Use ceph_find_inode_nowait() instead.  If the inode is not cached, e.g.
because it is an ancestor of the mount root, keep the raw name like
before: the new, unfilled inode that ceph_get_inode() returned had no
encryption key and was not marked encrypted.  The callers no longer
need to discard a new inode.

Reject reserved inode numbers before the lookup, as ceph_get_inode()
did; ceph_find_inode_nowait() returns NULL for them.

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- reject reserved inode numbers before the lookup
---
 fs/ceph/crypto.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..12e3d7c99a8f 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,15 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	if (ceph_vino_is_reserved(vino))
+		return ERR_PTR(-EREMOTEIO);
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +230,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +311,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
 out:
 	kfree(cryptbuf);
-	if (dir != parent) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != parent)
+		iput(dir);
 	return elen;
 }
 
@@ -359,6 +360,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 		dir = parse_longname(dir, name, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: the raw name, as if not encrypted */
+		if (!dir) {
+			oname->name = fname->name;
+			oname->len = fname->name_len;
+			return 0;
+		}
 		name++; /* skip initial '_' */
 	}
 
@@ -448,12 +455,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 out:
 	fscrypt_fname_free_buffer(&_tname);
 out_inode:
-	if (dir != fname->dir) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != fname->dir)
+		iput(dir);
 	return ret;
 }
 
-- 
2.53.0

