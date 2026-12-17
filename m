Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526828;
	b=crJ6QFHutko/DLS82uAaMgS+Z1eCcjfVzwiuquSWH0GESnoua2uWU0kn+o4w8Fd0AHIV
	 60jzq73LrgqIMVN6DNILL3VwZReZKdxPXNOSWiJjC8KD5h/oRN8C2h2qKXxx9U7kwROp9
	 DW2cwy0cSopKtDqvtQPBkE/suyxIYabnevnv/oveXqv8DGYBZlX6I/a0avg3iYDyJWlGf
	 CJXbOoHJHWCUrcVLvTGG28AbmR8WrduRQUltdO6gNVnSUBha6YfVmSXdEUaA+TSq8fyke
	 n97A51EqT5B+OsA4LqdflGEFs8I05+OCygOoC92WHclL7rLysv3iJ14A4L76CgyF/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
	b=B4Kyl5Ppw+6RRQWJzvgJ8LoW97SdM+PjsIzwDxQyTspIQ2cYdy9x/3Kx5mEJP3UGFgLC
	 E9VlYJmT/9yFavV+5JD3I8ayk71YkECpWCFbBViQIGWwwsROAxKeSqeKYkjkPHrI8dQm/
	 z2vR5iQPMakBmy+g8dZGi9d4vleJ3ZU6rjjZotuMe8mqelzusjW6Y6HX4hVPqj9UivOVG
	 ytmWJKpdewgtZYK91nBv+ZReEQVKTfwGxNp1kepdQDxRvRqFrEs5KSD0RmAXQEvoPTfHt
	 i5cA0whWs3LCuVOnKSVzwp2cG4G5ka71xJMG46HuUWwcX8YMWpFwE00tcgvLHNMMd9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="f/SbaBnH";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DBA606A85F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DBA606A85F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=f/SbaBnH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so609269f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526826; x=1798131626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
        b=f/SbaBnHzZvrUWL3MRg2QIZ0Y0I/hqW+2FaqqrhxpE4ZfXhaXUDPm2hUb/llbcqdHF
         swVwQdTCqWN3w2lH+MyuRFiVw/Ezhkvc/S8kAisj/D44qQFnn5Eqr+8YA8sHd4zi/UT8
         U8nc6uP4n3v/kIJNRWze6GL9BPWwUW9U3ZIP9//zg5o8lUFlZDM52/AHWQiymoqJU5yM
         HCdGrSPUwWfR1edwWiN1qqqS1/QELlaG3w2iKxT3BAuwOWktCtoK46wAdMWU/tcT9K1A
         0G994gK6BvVFgC1zxm5CukyqQJstuY4tQ45OG0VHVRzF/6SjUCnqjdSh63wj/OZOHIem
         PCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526826; x=1798131626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
        b=pqFTVkT2yRKs9kTgoalYe8xJiGX54BcyaMRiTN4ZAAyubKtk5MfPMjQGv/SxiyDbGL
         fCH+Lz3vCAQ1YoLbC5G5VgD6epU7Nmi1MGQtu701exjD3QN+m712NyYeHhFBzAwOG7Hk
         6mI6oh9L38Bl4zvQCzrKpYfhTsGjIPtJDssm8RVSZP3Lq2cGfaQjvkRZuzZjEWuRIYmM
         pPXL53Kdg7hSwikVD+SsFVgSKNGXJxmL1/SVI8ZcYLMUrN/4k9oyVY9Hvl8Z7BC9T4Rh
         9VI4aZC/7eRGy3b7x9NyLodSOvLlu8L9HqA3d4uuXMJzvjxpcsvxdlrl1zNUAtFLLHNN
         2YIg==
X-Forwarded-Encrypted: i=1; AL+hErH8JiPGemNajo4fZVYKgJIfzNPoWuaLQs076CrsAeKwaiaLoptPc5XbfVuTKBgEpDYPIMDiIDapjO0EVn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuQrCqDNruIbMyoVq2IK5qM4KE4Cv50P/u/hgmtRkwviWCN9+t
	4PB38MNePs2NkiA5126ymxOHO7Juw6BDdEu5AEGBMDb+IKKVjvU2CZCu6LtdQmJSc+k=
X-Gm-Gg: AZFdTZftB51+5xDIgKQfcHidSXGFbKfL3mtazq/cEli5wl1v8oz6hX3FgEbtXt0JQ+m
	BIV9yePsavEcPl0Mk1RhPRWz2J0kb7/mX3/4fDMGDNERMaALfZRtPgLvWuHCFOkBVQTGIUSRs1d
	Uuf0U0GYV1CnFGZl0Q7SvXIo/7lsoRNDDXBobMelcZ2r7eYMCA/hAModtk2lwGJvDJTJDjrZKuD
	7Bx9vLkeDNt9KGzaVjU7scKTtS0eGXGcCKcAiMcT1SwjdU5cODT8xVNyNQOczcHb3BDenPTLrWz
	trUXjmmvjS4unKI5XSwAml2rK28HMsv+LYLm+7QUfS4zXHGn6UYzKGYDDzp1zcgx14W57uYo4nn
	gxiYngjzTVWkHFPDoDWjU/f5fZN/H6HPHJ2U65Vryszc07Wxm9ulV6oSEt1udhYXbPU2GF7nu3a
	ntsee84/rSNXiPD4ppSJq2opXoryk3QO9qcBgMFbD8J27SNwKLwZ5UUCyU7UOw9bmUQQ37pju78
	a6YxFO1+w/aSlTXqVxqOspSBaQAn5D8/XCOiq+bdiR0U8RvW8OV5pL6G6F+eg8fJd6CxBkz6YNC
	jd+hxw0ijjt8Cg9/aNCmtN/SbL4gM2LlRIFCHxVC9p04qOipGFJ1jUb4DRqtto/7bLXGumj6WW4
	SxcLRqyLXCjfTj5Lr+AJm2/J0J3kVJx2fKzrtM7K1XleIFR2xCvY=
X-Received: by 2002:a05:6000:24ca:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4ec1cfe5296mr4449953f8f.31.1797526826601;
        Thu, 17 Dec 2026 09:00:26 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:26 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 27/43] ceph: fail async creates whose session was torn down
Date: Thu, 17 Dec 2026 17:59:39 +0100
Message-ID: <20261217165956.2732454-28-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6d0a563b107f..d5fadd0077b2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

