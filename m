Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749330;
	b=Taegm10K3cfjDmQcnznh/mza6FAZfrV/FgNrOeeCuyvr+1SQF/IKjLBWzBTQU6R9U/kS
	 +XyVuo5arFnQFnvjg57W1lirtFlz3cPTTo23o+T8Vlcp/8JnwBdzd2dExviNSyvAR/mqy
	 rXMf0AJyYtuh1Tk8JAwq3GxKotynd0p9pYvEGDEQxkq+Ut638Ecru4W19v7lV0ScYnTvG
	 b6sHtm3BXO17pgfE2p63VlBUZfHmSD4Juw2unIxdtEZgFaTSG9sxesFChd0ZUgI0G+QEu
	 OxFoicA4YjIL2EFzZHvtgfwxfHAT8DzjlZC/6Gqh6/wK74DZleWOYkZll6rCN5f2mKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=x5q1K3XpQ6KqMbisGkXlTp6BMSFOU1s8h52Ctpw/gNI=;
	b=wYzrJSSu86czA+lc1vMxVCX3HcGIfv+E0PpIGUK4bKZo3qTDNmWBxLxlbbQkR4e6Tp6U
	 AL7rIJr4h5DAmbwPzqHKHxkwMBc5YrrQC8sOWsIxKwvJ1t47JPKn0d8NYl8ea0GoZ+jn3
	 zUJQL0phoDrU8WeCmF0hNS63/dxxdajHJw02XyVTqcz6whQ+kPCSLyNnAWxuGa3dCvsw6
	 pyE1KNhL8QtuQn7O15+CdKU97TlGfGmelUCHy38SpyIYld9TdCJ5vFIe+gbOGLNjyG7ER
	 OdSjYuUKvYKdQ+/np6OmBG7po8W7W4NXJZO76ZJ0ugspBK+iq95xlmh+2wsxL9aqTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCqjZ1CL;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A53606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A53606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCqjZ1CL
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5480382c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749329; x=1797354129; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5q1K3XpQ6KqMbisGkXlTp6BMSFOU1s8h52Ctpw/gNI=;
        b=QCqjZ1CL6Qu4jo7p5sCXWMbsHrUZH5hSWwltsLHdEA2AHocMwrW/AR/mnHXXleRQy1
         xcYQ/L6tZh7qjiiMb+nx6iIld9oTaFKaZXq7cd97A/qOeNtg8HCm8VNcBBU53ykxqqnH
         Wqp/yvAmCiZsWvAPaGNnk9iOOpwIEqYdoIJ4vsHrjchlridJ/5Sk3gAFwkx5vS00hGii
         Nfsjy7MjhmgZTF3YJy52vkF3dre35Ahx0WC6EkqVUD82exzBO5Tw0R4/0YO2lIPpmYxk
         EPcHPTbfX2+N3PGumbjx9Oa9NZkPy53ZTbx4RaHpYB6teRZhVFaQmNOi50EJNTrFaOr+
         qmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749329; x=1797354129;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5q1K3XpQ6KqMbisGkXlTp6BMSFOU1s8h52Ctpw/gNI=;
        b=doUpvjPvMV6F1DkvgyoQHChlLSnr+ueQfJwVzPFcKGWPqn4opf3sTQedk7Wx03cc4I
         xi31/mYcRBdgwBI07weXhkloy/EWNvtGammjwyV06xJi+UIEVY1fSWHoQSCL2QO1nGti
         +B/ez4BhTPjmOIgXaLlTqZd7Kwv/s74QZwxyd5CcpAiUS0r4Mmq+qbL+imALtVycN0Vx
         /+YEHaSqrb2hInihBdUFtPFUzVITXWHwLZmCIO5N6ev+VNRemSnJ0tqWsDay3KJBBbzR
         vxwIr0se15CtR+TrvizDhU0ppZ1SMwyfXK7L2S5KOZmO0OKzSpD4VNiNT3L1Pz0DLXaE
         LTlA==
X-Forwarded-Encrypted: i=1; AL+hErFzqoFmRQmds2srhRAo87/ZEex+pV3ayOCJTc/nODc+Pp2VFsXzoExE/BkP047f10/MNMmYuFmZvlHngzs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wUk1iXT8+bZPOewoKXrZ0tVuCRTr5VNvlITxoiDPEpJx7jbrY
	D4taXx1D/Ydv8aHoKTNVxWyyO2cTm94Ijy6qgA05I25pHq754ZWtzF3K
X-Gm-Gg: AZFdTZcR1NtiYG4Ob7fsVseK3t6xXpgYEgexuXEeen0Ye7kWF67XOsdEeS0G4xD4klk
	Cuu1Mj+5ylyvq/9d4w9mWiEDRRvH/g1Fxy7/DbMF0GKsyzUNYQqM1GqIeI26Txg3cxcPk36Lviu
	lKisHbz+cWBXWzbq96FAwEehInTwQTwd9FEKX7ICkjk+P4ZWPX3wlFSXxTymtUNkWeeKNhiGrlj
	/gRFyIdFp57SxsArN7vW3UKin+5KOUqzv3FKv3xFOKlJrbdHrGEKC6kH0u743nNZTVn1xp4HPEm
	x/V3voSaHUHLugg+8kglGH/qMEuemiFA0uiUSIacR6PQIhvqBolksmf7jqgC5DUZyCkNIiz/UOc
	BRbRVN6VXVX1bNWRbMgDIPMtq3kYKMSFcnNxb0igi/3ZcPLy47MT6bs/tt7z6/Jmx2y0XPb2jUm
	ls0/i29wF4vbzCP+CVuHi+nVeqw80GrTlgaGEIluNjbUzdmQBnK/KIN8OnlhyoZ57pK9ppJYz++
	tRKBzeIFV7k21IELo3gOr8egtlG1Yc1+PcfS/uRlbK5L5sUsmLNfWzKwnQyf/zT9AaGl57StFbd
	EJaJP8xUdb1VjS3gjbb8F0EE/2/80sbAdUix6OyRgK8s7JcB6dkcYV/5tT8=
X-Received: by 2002:a05:7022:b15d:20b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5d705cc39mr12270138c88.4.1796749328416;
        Tue, 08 Dec 2026 09:02:08 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:08 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:08 +0900
Subject: [PATCH RESEND v2 1/4] mm/slub: remove always-true check in
 calculate_sizes()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-1-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=855;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=ef+NwafrCE2OA+RyHdrZQUWCQFxF/6v+yiqq+++o5UI=;
 b=FC1EhJn99j8NZiuZlFJq8aSkj9gNAIPmbVlMybwnNOU2oVM2uLE5df6LxLdZnnyQ+CC9jA4Xl
 e1SOse2BIuZCOjVpUEGIKmqjVE1ca2TlD9kO9+hxhiMtVcqG5wu6dNt
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=

When calculate_order() succeeds, a slab of the returned order holds at
least one and at most MAX_OBJS_PER_PAGE objects, so oo_objects(s->oo)
is never zero.

So remove the check and return 1 explicitly.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 47a664427c50..e966a0de1515 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8233,7 +8233,7 @@ static int calculate_sizes(struct kmem_cache_args *args, struct kmem_cache *s)
 	s->oo = oo_make(order, size);
 	s->min = oo_make(get_order(size), size);
 
-	return !!oo_objects(s->oo);
+	return 1;
 }
 
 static void list_slab_objects(struct kmem_cache *s, struct slab *slab)

-- 
2.53.0

