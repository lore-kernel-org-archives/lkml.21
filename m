Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287338;
	b=uyMJ/LhysmILDAgCzI+CnRHnEjq95chyfgWZm7HZV7M+UmDzCaKyk6RJJujTLtEzv8yN
	 evzHidyxgpYNob+Xg7mWHlDVKJTPwVEez5BdMojX1WlUUQMUHHnpiU+HqkgR00gXU7flt
	 qtAINHqt4AOdkxm5bh7GQj1FfrdNE6Erg+KvzxBrEzvJ7b6CX1PNDKb3tXm1Y9or+Dtsk
	 MaqXD+5xfg2tVC/UHwsYcvsAOxWpjrsww5HRbQPQnQErPfOrQ0kILJUD2j2/GZzdoC46j
	 uYe0DJc/d1PX9RBZ84fn9r2lRUgen4bVFk/iR42UFG5o5UCnmN/4aowhNWUd5dVIz6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=oAcEQuwDl8fPmtKbEBfxLSLMhozmuOUPV1YGCG1NpHA=;
	b=UmZ89zoBgTkv190tAX+1LXcC/pEOMhgBUlQ8HOIzMa8Yx48UZS+kO43sJgiUJBisKSJk
	 mdCKxYP1IoFjtaEKAHVGMMW1XG0UzcM4l9XE7Eab9/Njyv3FFgoLr0ThuVI39qAQh3ga9
	 TzWy65BGVFjMyjxbT4mtaDRzMxqpEKjCgCNDaFMtOsw4aaAFldtFBYaAXmxMcsWWpPeOI
	 Xz8FpPvIQ7dIplCr//DY1qy76ROfsuRwwbc6/kxYd8I7JE5XXNBDCRvLIU/c6abxWek9u
	 ezU5qVlFn/qH0ToP96hb7KUIxqIR9ZJ9u6P1l2objBJMSuIZVHwWPX7x7zldL4j1O4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THvmBK0q;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THvmBK0q
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71c17d920f9so141979eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287337; x=1797892137; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oAcEQuwDl8fPmtKbEBfxLSLMhozmuOUPV1YGCG1NpHA=;
        b=THvmBK0q8c4ywhooKSl1Co9N0Phjx5TjRHECYFqt0UPST8kmCKCCx/AzNuhXeJiRuC
         APnrqxbg61MEe8e6+cOl345hDO+b6Kt/qAUaC65/AmWRJANjx6nwDkHfw4r9uEHTYCqZ
         /xonnOlqQUJ0TyA4AXYagu9CZZb57xusRxjwl/iRiCd1wWfRAlkTVND6TsrfzPLQmy0v
         uwyuYS0h07MGlqinC2RkyQhWYplowNoGKcRRvF+PR6AFwxXxulKagmR+Z/5sk1yuAVCq
         yr6ANI2clmKzO6HKECJvNvb5ARL393bXOUbxWzqWZcuW9HORYlSNswdFuZUOhKA6Eksk
         WZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287337; x=1797892137;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAcEQuwDl8fPmtKbEBfxLSLMhozmuOUPV1YGCG1NpHA=;
        b=LIp8VLxt5IlQVW9EBMzSXAEEhtuyMab9YGUxMK1Dt23jkiD1X8qt15xJCFFZvQmg7e
         rviM8bk0MqxNMIsUsNjqGcv3JNqLcTPVYzQnOC5QtRPWdnsdopSMTRqxD2MTusRjv5CD
         EUc+uXb0d91Y4wazrAAp7/vnHHl6J6ub1E/CGZfaoPCJBK2fJaDOJxZsj4rFdWvu+8cS
         ijfVD6q/pbOAkbd95soSCE2Netxvf4TXABx1FbJ9B2QoRVfpEP6UzMhX0JS76ofBbCK9
         1N5xeHTQWM84wkxPiRUSnk5p3+9tbd65Uxv+rTHPxWhUplyUGr/YZYEdXVwWqi34HDnA
         e9BQ==
X-Forwarded-Encrypted: i=1; AL+hErGWAWH/NzqMO2chwtIxUDnnwTxSc21wR4wWmvqWm34Yz5rtpCEYcrQqmYlw4aEl8xsXOboXtJ261Y5b2HY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QR+gcjAzr5CnrKIaUSsuamG4EHmlRhtybK+Cf0wg5+/2rCPCa
	rPn3d3mRwZV/ZRQY8bb2uYBcKD/7+Wor6b0LB2vhbUJmoOhd2TyuyoT/yN1hhh+f7njSQ/IrSp7
	TPhFlgc+YKM8GeA==
X-Received: from iocny17-n2.prod.google.com ([2002:a05:6602:c751:20b0:9ea:2162:c663])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1993:b0:6de:aeea:5c90 with SMTP id 006d021491bc7-71c62364bf7mr6629113eaf.26.1797287336653;
 Mon, 14 Dec 2026 14:28:56 -0800 (PST)
Date: Mon, 14 Dec 2026 22:28:54 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214222854.2845225-1-skhawaja@google.com>
Subject: [PATCH] mm/gup: recheck i_size under the folio lock in memfd_pin_folios()
From: Samiullah Khawaja <skhawaja@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

memfd_pin_folios() checks the requested range against i_size once at
entry and then walks the page cache without looking at i_size again. If
the memfd is truncated and the same range is filled again with
fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
finds folios past EOF and pins them.

Check the folio position against i_size under the folio lock, next to
the folio->mapping recheck, and fail the pin if the folio is past EOF.

Tested with a reproducer that truncates the tail of a memfd and fills it
again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
it into an iommufd mock domain. Without this patch 121 of 2000 maps
pinned folios past EOF, with it none did. The iommufd selftests show no
change.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 mm/gup.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a39..4561089261a0 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3702,6 +3702,18 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 					break;
 				}
 
+				/*
+				 * The memfd might have been truncated after the
+				 * i_size check above.
+				 */
+				if (unlikely(folio_pos(folio) >=
+					     i_size_read(file_inode(memfd)))) {
+					folio_unlock(folio);
+					folio_batch_release(&fbatch);
+					ret = -EINVAL;
+					goto err;
+				}
+
 				ret = try_grab_folio(folio, 1, FOLL_PIN);
 				if (ret) {
 					folio_unlock(folio);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

