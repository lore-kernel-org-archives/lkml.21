Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839561;
	b=NVyDSQl1saqRj10v376mGmjk1hn2TB4oxM9bleVD9ahbDpIKT9LkOqCe3MrgOw4mSmBb
	 0Xi7G0P+rAEwb21CRDUaPxA6bTIgb6WubHWSz83emGr7yJclHQPVQa396s2rQiYnv1rGI
	 OpA3TsyHqeuD96pyIEuu0L/JHQnATpRAba2848E/WjNGsiDotUAb7NCA9q4Nj2d9ImTf4
	 3H4/fjhNdfSyvcdBsip61nTroNQA9iDLdBKVYQVk3FMXhszIhzNGzzLhlyz5Lq+b7Ltg5
	 kV8mqE5wx6IXm5TMtrWsd9Oyg8Ldsv4Mj0EO7L/5AziaEzTmdnhpnjeJKe7qCZibcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
	b=gQgQAIIFuP8g4w5Dphasrvhc30jbTg5pIOh7IbrPbSyf3/3kxRhrneXWcaHHl+1Bp8nv
	 GzrwNw69HYftSLww567Y6/mVew81/X3v7wBTcwOpQ9PQm/wcQllT33EJbIhG123RfZZLH
	 yvoC0yDrLwIBhylKJUgjfdmSQYUo8o90G62KgbI1RbEJxSqTbDZlinIhC0vDxpBgyLswp
	 6br6smwamSXrRBHWskfOR4P9hD5T3EddpOzIBAI+o5JntZvyJAp6blbJOeO+yI7tKJW//
	 kEI0H2tRDaz5Yof5iBVpdastOjY6Df/86NZCPC6PSqM/OGFWX/n2FBmFLE0fsLCdBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PHA8xJaV;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99872606BD56
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99872606BD56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PHA8xJaV
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so683625f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839559; x=1798444359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
        b=PHA8xJaVKxkS1DgkTo5ojv2aOSzkCrP4vvRMPMT2bo2fcOw8R4wPAhVs1GvpqxbV3k
         RaC9mL0tQ5vF/Hs4gYAM1Au7CX2sMWjZDxV34rhzb081J97+UXAsJtIpPgx8Y6vnKEU9
         16vy0Tsdt32QSG2PkbMvdu9FgOm1Uo6OLAoQwHefcrQZVJrHCSnUpsPIZ+LI3EFlTir4
         WG+0zGNtChDPHuRWne8TB53qDnVjjel9dgyxrSJDyAVLIdUPuH/ueK0uv3BfwkoN8lW0
         eN2yXSbGvh2WpBRoOme7Qlycqd3rwmW6zgGns9TjZGvWkCq+yJ93cMyM3SRCSJlAgKyq
         WFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839559; x=1798444359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
        b=o2q7FU59DFWqWUJ8gYH6CI2zfqldwuzyP/00vqlBr91a9BDJv19Ay11BMMiDxy0+xW
         h3ksgAfWtmABtW+jCstePyXmlWyet2K+USVB3fwKNdrAqXJCC16Vb/Jdf5dzaSCwwJJA
         dbJQmmXqlf5uQWgD8K6/yTVYUSqDTz+0ORHVDoxPXSJwLaQ8yhjt0s5lbGFowl6KInlK
         jCVNojODlWDiJaAo0jxaDF5k+SLU+4h32GmkKbXpzoNKZGkFjI+sPrfXLPY1wpkBgTR8
         MFMwtgFjx7OrZY2L2x9cJPu4kKDK3zrlhPg5873l/0Ko+b4k/iMsWoJ/4pW27ch52TaO
         swhQ==
X-Forwarded-Encrypted: i=1; AL+hErEZa37Hiz410eHJH221Qp17dsUFMBfJb2jdGg8nMjDIjYThtzx2ctujC12dXBYAcm1uPpKGI54X0qtjMLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9n92DM+7/9l5c7ljWiAXJgD7ud2G4zIICAXgJYM1GZy5lFFMe
	6Qvj8v5Iu8C9GrYsoY5YCxVqAHnan6oYZnsTr59VWAkK+TP2NtHEh4sD8yae9EvRCCZiU2JPLql
	izIc+rMM=
X-Gm-Gg: AZFdTZc2hbHE0+T/4sL992OuKYwZYffSlqf0tRATjEKF+7D0tf8bwQXe1xlPhGXptSq
	JdxTMTJmbIbiFyRHRW5P+AXWBAenb0JFFw+DOgY/sIfqCSd6WCupjgJCnezgpq+msB7A6Pqd+CA
	rGuUKQyYOCDblH5QKbT22n3PkQv4fzWLgLhF2Y1VXS2TlzWAg3lcuS+AC7AnGQm/rDqKPCir29m
	byb9ZP47luz8rfhS9FPPzB5B+8pagr5x/FtD79G3F0G1ape1Vh9gSIKgN9QOS284mhfrozLzGs0
	AxrTXHek8Ye6JqlrXdvV42VibsYqPG0/hOnHKc6h8hsyJ0Wa0LfyBbGXBHgAA+ddptnVOa2FQc/
	p/Gnwi65VgaCoqgMXSPiiFRoIxeaCPyskQSSwNSC88ibPpxyZMwpjYGoc2DU3jHp0ARbiIeq22o
	K2/MR+2lWLy2h7aXCza2ZxLGfaGzLnufgjzLRYCU3vt0HZghhAAXGFSbB2Jc0HLsB4w62l37ikk
	vWdT7qU1tSssKvI0Yr/Ao8qya0gQ/JNavcClkKwhfM4e6249m1EuiYZMle64S+OJtGFxSvOCEMG
	UoW2oSc54mNuPi9M1yyllB9bmrH2oraWWo0URsg5OdOXzFbPE6JgfKTvzautTnSNSCEDwP24A4N
	Kgq2PsUJEv9RdhEVUivvdwBqfjnjdpTPt/vRf6haEeFITVd7XehMMw3MeeZ59fvhaGAAD3Ew=
X-Received: by 2002:a05:6000:454c:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4eee37bf86cmr7038237f8f.45.1797839559185;
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 19/64] ceph: release the new inode if ceph_get_inode() rejects the number
Date: Mon, 21 Dec 2026 08:51:24 +0100
Message-ID: <20261221075220.308494-20-max.kellermann@ionos.com>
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

ceph_get_inode() consumes the reference to the preallocated new inode,
but returns -EREMOTEIO for a reserved inode number before it does.
handle_reply() and ceph_atomic_open() then drop the pointer, so an MDS
that replies with or delegates a reserved inode number leaks one inode
per create.

Release the new inode on that path, too.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ee7074f0b69f..91ea0d87f9d0 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -286,8 +286,10 @@ struct inode *ceph_get_inode(struct super_block *sb, struct ceph_vino vino,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct inode *inode;
 
-	if (ceph_vino_is_reserved(vino))
+	if (ceph_vino_is_reserved(vino)) {
+		iput(newino);
 		return ERR_PTR(-EREMOTEIO);
+	}
 
 	if (newino) {
 		inode = inode_insert5(newino, (unsigned long)vino.ino,
-- 
2.53.0

