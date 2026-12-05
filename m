Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512056;
	b=D8r1QgsrVSUfyM008w2UCtGek6pQnzv85SZMyCeZNKlN5i9xaYtWZikO1jWUu2Zq/vHD
	 XN2GdilMFDH0OwWQFOq/YZW3Nb44M6FREE43mXuRAoSC/3euHY/Vqsw/9YJZG3Wbx4GUT
	 ejWTFcl66GUy8534cXMBptqaQGuvsVK9fsqPvuGnpGH0aZsSb31b6EYuuMNbi56R9D6lW
	 cspRDYnHdu+ZW88O6hJojhdOKiHWee1+1Sd+tiETjPz6Z/fUY6Nf3SEE0ZYZWL+JTjdkG
	 Hx9rQPZIRQW4WrgJYjFTfOHuqi/Fggj9s1QZt038RsXrOahHREZI2sA1TSH8279+9Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5CQtVnIMjeRd4p+tUT8n78q3q1chnMs+z+wW3Lghz+4=;
	b=0L08wEl6q6HBLLzlFxafxo/wveDqsChofDoa2ylDHuQ/gtYPeJwRP7nX340fNYs2XKfK
	 pxeqCjPGfzJchZMSvCJ5DqtvmQ9jXhuHc+0Qd/hEij+ERy7+Cr4WJ9vQkduZPqCUyjqzl
	 dxkPnvlxCDNt2V4tEvsFLIjwclWoQ0sZ84sDe/NL3SP3RubJX6xp8YDKTxPKfAf9wkIUP
	 mmVZfyMHL5zyksM92LVauvbMsJAnLhuPZRKlYUrXlyPAFbEKQdeoILXIYPOjqzcLhbRYq
	 ssIr7JbdXNnNoC01YaMLMEGaNYPCYnmhFiD00rcOaO0fHHlTfyFD+6JGgoVpBxUDfVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+ubT9xc;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A8C606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A8C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+ubT9xc
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0464dd6b6so13899965ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796512055; x=1797116855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CQtVnIMjeRd4p+tUT8n78q3q1chnMs+z+wW3Lghz+4=;
        b=y+ubT9xcmwPiKh5HcwQ0dp9U1hw8bSlDtiqCw5sarF3iP/m6qDzkJpaHJbO7WhZief
         4ffDTu74UFMfZM4usE6xrQOVkGwV/owwFSqI+4SIRc4lm8vP4s9vUv+++8Ag6SPjekIu
         Qc7zTKhS5AnvrxsKXbArFeRK0haD0S6VhZ87HiO1ozVLzVOHBBdENlnLqy7lKDwjlCvd
         5mF8fjizXSUVHJEcTS++NCS+7lfuDsRWENsGwOD0Lzp8/YSBo1nxgk5fHOJ5V3M7Ocs6
         SrojZteyEqZYY8UiiHCLUjmlckhVJp8HLqoT9MIf4xk3ISdBY1c4yhFVcIxtKfo5beGk
         k0dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512055; x=1797116855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5CQtVnIMjeRd4p+tUT8n78q3q1chnMs+z+wW3Lghz+4=;
        b=zWmhr/ddQjV43+q1kfUSe/xcURQ6+G9q3HDzOH2ax+VRbHyBt2b17VDlmd76sA/MV+
         oqQQhy5AamJVmEMfNmVwsBAmBYiYFCSf9sH5P44+QKd6XoYjMVFzN4uX6Rzx9ZOFcC1R
         k+ecmIzXDUZ9Rv+nI41dG1YqbK0d360zl39uHN5axJGLL6bLiFaPjq3tC2Pa2wJS6ywa
         +0UmP1andypNdsNz4fCupvB/rvTqP0LzNwTT5DoAffLwIPULI1VLjHLH3sKIMw3ufOXj
         TigrWB0dzJD0ngB+ahxEXQZooHJGsmcRD5gc9wtmL0hbmbn0DDSl6C6QmnzkjTfMaiIz
         hrFw==
X-Gm-Message-State: AB4q+uET0O3bNrHUvrkWETylvbY0XgpXF2waCOARoPJiU27MLnWE146I
	KtilJE8kz2ghROzjRoyFIMtF+CmXv4utn95RWZ6TIwwPZmbXKxDpzQNE
X-Gm-Gg: AZFdTZcJ89H9gAOCljghNbWjclbbqoIIS/TjIoHmOe2n2qbIHhH/b0aZh/90XCi39Gz
	LHc8KPpk2Jo4EsEWGEOpyD6BdrJELyWmeLIQeXbxjne1OkLVnPCb67VXHQrQoC/aai0K8/Rn6tj
	o43e+a7+CX+80+ZJ/vhB+EDtA6KULYqRKlmWubI8rrp0OJLA2DT/4/rAOT69tDjCI8nfJAY0WGd
	DcTmxSviYHdKd9y1dTGmNZtcnbwAQB1M8wg41twv91OPkcvK+95NVwludTq2DhTF2MMpkV5VUEa
	Y2D7OyYahXuAkFi55w0LS6JaPzQvkL+pTZMjfpDcXv0b927aaQXfcdpIGLcfH/oya4opUg7giai
	oPaYrHhs8pN717Pl9TnatEM1QYrP9EJ89RK/A2nVZrz+V2bMgH6Ovr8ltC8Ij7sZDcGfuTdpdAv
	fh2n6EgLf6qg5CJqUZd+2f/t0voiGDiGgAYKd+zfz+UWZa9LTDcNKeDbiKm+kUXmNWw8sxQfNGW
	dP7o8z0kDZtdoGt8laOLA1YK9ay5Oktq6qybhZeBD11PdKiy41tqI074gNCmWPENJyF9fe+C+mi
	72v4O1XeyOsR8mkVu9jJyzL/dWcaI1HNj9RbpHgm9bwM8d0O6JSV1V/WhdHikaWVvo62RAwB0s8
	fqApKbG5e1934pJ+KTbPMONvjn8+5guc09ECd9i93bQ6yGjcap9HqOfGFMSSqXibgYqzLMB0ZRz
	ujMrMtdSglQg==
X-Received: by 2002:a17:903:388e:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f1ba12ca9amr63895505ad.15.1796512055090;
        Sat, 05 Dec 2026 15:07:35 -0800 (PST)
Received: from localhost.localdomain (2001-b011-7000-3d44-f9db-4d6a-9586-a354.dynamic-ip6.hinet.net. [2001:b011:7000:3d44:f9db:4d6a:9586:a354])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm30385095ad.1.2026.12.05.15.07.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 15:07:34 -0800 (PST)
From: Jyun-An Chen <jun930436@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	Jyun-An Chen <jun930436@gmail.com>
Subject: [PATCH 1/2] lib/btree: fix btree_remove() of a key 0 that is not in the tree
Date: Sun,  6 Dec 2026 07:07:22 +0800
Message-ID: <20261205230723.96179-2-jun930436@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261205230723.96179-1-jun930436@gmail.com>
References: <20261205230723.96179-1-jun930436@gmail.com>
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

Unused slots in a btree node hold key 0 and a NULL value.  When
btree_remove() is called for key 0 and the tree does not contain it,
getpos() stops at the first unused slot of the leaf (pos == fill), and
keycmp() reports a match.  btree_remove_level() then removes that slot:
nothing is shifted, and clearpair(geo, node, fill - 1) wipes the
smallest real entry of the leaf, which is dropped from the tree without
its value being returned to the caller.  If the leaf is the empty root
node left behind after the last entry was removed, fill is 0 and
clearpair() writes in front of the node.  If the leaf is full, pos is
geo->no_pairs and keycmp() reads a value slot as if it were a key.

For example, with keys 1..5 in a btree32, btree_remove() of key 0
returns NULL, and afterwards btree_lookup() of key 1 returns NULL too.

Treat pos == fill as a miss.

Fixes: 5db53f3e80de ("[LogFS] add new flash file system")
Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
---
I used an AI coding assistant (Claude Code) to write simple tests
to check that this change works.

 lib/btree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/btree.c b/lib/btree.c
index 9c80c0c7bba8..3c2560173c62 100644
--- a/lib/btree.c
+++ b/lib/btree.c
@@ -600,7 +600,7 @@ static void *btree_remove_level(struct btree_head *head, struct btree_geo *geo,
 	node = find_level(head, geo, key, level);
 	pos = getpos(geo, node, key);
 	fill = getfill(geo, node, pos);
-	if ((level == 1) && (keycmp(geo, node, pos, key) != 0))
+	if (level == 1 && (pos == fill || keycmp(geo, node, pos, key) != 0))
 		return NULL;
 	ret = bval(geo, node, pos);
 
