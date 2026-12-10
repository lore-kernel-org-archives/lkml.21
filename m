Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891498;
	b=Z3Zqi7g0rXE0ho75DKuZPF+uaXd/n7VRhmkrZbvGPP5zBsA27KBz3kk3z4CUMH0rhDu3
	 vLUqw0nudPwaJosyrxNJnt58EshGgjF3qYW/ukxWHFmyijOtrj82mETAMmEeqlF2Su0I5
	 5RNQpqv3dYx7UQh5y27Am1g9HP1LUGqGqtrE67zwOtavqU02Ds27ssNyUKiTP2h544KP3
	 sVpMJYfl6x+BO58ar4vzEU1+GnZDGKHEkSLr1tN+/sOu4fBmJ3oHzqrhhQ/YhkxliJ26c
	 EE9FcJxBTgrpn2mQyIMV9zN31kp2455VjEBLatzIW2Ipn6GBoxo52MPYRPhsQkRLuYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eBSHy3n35v5OiCIzxlv/CxIRSvn/TpV/VVM39fwiAxc=;
	b=d2B5A0PeYXDUd//ua1wAECrg5PI+EaHTZAKME4GtpZGxGKV217NYBnu10sJC9HBu5cYw
	 bTWe/OKcm2p0+o0PA0HeiNhYwg4RQa+BiAIROBzyqaWdyllzApgjantso/Hse1xBTMBHo
	 DsOtY8br7Z+o8zrLFnAET1a9/Y7oU8fO/4Oafuj0wJyhFAU3TzGghGxLsq8eRLjRfj1go
	 8hcT2X8Kq1Kn314nOci/6FjCcHX+6qgYcJ657NLvM8iSc5f026ukOppxo41WdeMjLzHF7
	 PgXaz8eMCNN6dl5lhsiVrlPM2c4A/TZ1HykTxwoxwPhYgHXTDyc9KX29xRMbCUZdelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSRmWrNS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E86606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSRmWrNS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94CF51F0092B;
	Thu, 10 Dec 2026 08:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891498;
	bh=eBSHy3n35v5OiCIzxlv/CxIRSvn/TpV/VVM39fwiAxc=;
	h=From:To:Cc:Subject:Date;
	b=aSRmWrNScg9tY+0C84Ewgas6zZiHPYW0X44eee8Wcf5QIMs/IUsvHHERdW3j3TwT3
	 CdJpVhS9KpWJNg7gtKXkpTuDBkyoIVqoeNgXYmfGXyzz4O6yiLOFjw3XNAt9GdOGVr
	 il/qInUozHOWB48bnY2o0HJ29wL8MrDpTamyZXsMtwoFu+JrN5rFwlkXCciCs3gJ2B
	 +m1DBsOKTQ0a6WP1r1wXRrY1XcFnaVLGgx9lxTqvzNoyXtx3w2qh8dJP5QtqoeMJ3w
	 bk6rqMNZ2z9feizVCVEhXkKc39IqlmVAnB0TpxxwLuDsw548wzuzqennXeGjvK0Iw1
	 mrgs8Ztj+GjNQ==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH v2 1/2] f2fs: doc: add document for num_compress_pages module parameter
Date: Thu, 10 Dec 2026 16:31:29 +0800
Message-ID: <20261210083130.3147508-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

From: Chao Yu <chao@kernel.org>

num_compress_pages was introduced by commit 5e6bbde95982 ("f2fs: introduce
mempool for {,de}compress intermediate page allocation") w/o any
documentation, let's add it to the "Module Parameters" section of f2fs.rst.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 Documentation/filesystems/f2fs.rst | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 22677bf54a01..08cafd6d558a 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -469,6 +469,12 @@ max_write_bio_folio_cnt	 Maximum number of pagecache folios in a write bio whose
 max_write_bio_entry_cnt	 Same as max_write_bio_folio_cnt, but for write bios of
 			 cached metadata blocks.
 			 Default: UINT_MAX, i.e. disabled.
+num_compress_pages	 Number of pages preallocated in the mempool for the
+			 intermediate pages of compression and decompression, i.e.
+			 the compressed pages of a cluster being written back, and
+			 the temporary pages of a cluster being read. Only available
+			 when CONFIG_F2FS_FS_COMPRESSION is enabled.
+			 Default: 512.
 ======================== ============================================================
 
 Usage
-- 
2.49.0

