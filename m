Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069669;
	b=JhTApUsQSyqWm1XZKz/oZe8tIzO+ga6wsHO0E5q6WrGXoccQzQkd1aLXqO1kOuwhkC3c
	 3FS7fUtmm4Sur05vMTZqY4UexmNVIFETcK3mumZ8THPWlt4ICtmqX+H8TrDZPPjwwSVpF
	 fWvwBLvNDP/H66BbehEU6zpOUqCu8vmergPSuYz7iHNK4hmuQphoXnap2g/R/0jAXX8js
	 sdHWJwUkf+PFXc7+cfHb2Wb+Rh20RgM84eBEXHmhHcK0CJNYOLM2tZ8DK5APQn8V7gC+k
	 k2BaXiyFQ9GmcmYc7z0uneL+/4Cag7vYwVuPSo6874LGJrIJaAfFOeFPN98gSfs61qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RwiS6VXSmlefn/SNLCFjyoAjsigf9Ncyme7rHUkWjdg=;
	b=2insUUuJ4nbp9HaVUaSwnVN8764PGVE2PeHV2RdskOOetdZs0YLQNvWfnxIGNzf6Nkjx
	 O7RtqSY9QgYRKgL/Td4A/q1Q6ynH5szpUHdhUWkBcmpw1hB9FUCiU8LfGiOq7q7curTK4
	 QCHE1PCDlAL/ik4jORqdZXtT+ONhnA/oEwW1MUYC0GZr7U47Ak44Pqht3iN9HyywBb67m
	 7LSFpuOEU0rZ4ZCtrc1HUg00RXzaWhN6+Lx7H2Ecmh5XCgdU2l0pjt1rhq3fSbNqpSwaB
	 r6iOsDKQgoo7pnbIY4iO+TJL+UchneOAXOBcFyCvBeF5TU2Ea3jAIA710xWXwDSembA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEXR0AG5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BB0606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BB0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEXR0AG5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so139892625e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069667; x=1796674467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwiS6VXSmlefn/SNLCFjyoAjsigf9Ncyme7rHUkWjdg=;
        b=HEXR0AG53V40+cKXyu2wFI4RXZ0w5MNWZSBrwsJtDGBiZrccZ1aydp5zPuttMs/01v
         u/LHAOhoWjK2msxq+e3yBs7ZdxHl/DYwgELADFYFkNCQ3Wlc0BCxY7VOwMwx2MV2c0V9
         Jq2bV6TA+jODOr/p+V83gzL/sPCBtrduqqRTOYNTeV+3j+5mFoLfcSqfkcVKUZtej7zT
         HnXpQmZPGkfHkl1r6py6tn7CS7OhsEvIkPrEKlT7UWsgYccR+jZE75SJG/TxqOz6Hvkm
         PBt7FdW6kxJai8XpqONMGWbgR/hZiqcflleXDNPq/Y2muXU+j/qNknwQuBiEkybxY7vi
         v3fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069667; x=1796674467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RwiS6VXSmlefn/SNLCFjyoAjsigf9Ncyme7rHUkWjdg=;
        b=Wf/7o9y4tQIaa1ZxPAq7DsZ4hkVJr8OBx4mKZ71BxOn6UrX6KBpdmaGuiXKgQAqFy0
         jYYK8Kja26RWF50uxpfFmlPBtrAuteMpRR8YqmePPjJzHwF/hF4QNOH9035CDumoYC8b
         FWKcCiTPzGetWmRNiU8DFEaV0R8encMgtPEmG36VTD8DMOUdpTOky0g7urOGMGRDvHBF
         MtBnS3Sa2Hn7/acCuIOOYVp6DbdpzJonkiGlaZCTXZny9OAmIB5uSebuPTWDvzFnVl1Q
         s2lxxfeQgLKTVIR3Vxg1986hPtEsLxUdtYXeQHPOJlPpnrtvffHLyMLgaPSiHYmXA3/t
         f8fA==
X-Forwarded-Encrypted: i=1; AL+hErF49ZDJWfwb/EVC3IzyMk1xu2d8qlat/kY8iadKXlIKWYyRGKYtgiTJoPFQiM5NUDSql7Yo0s9FJxGbIHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3gG6zedtgQEhbyuhjLpHRNc24erOb3QX1zDWXlqdYvdIAWiVU
	Z0q9vRMiEt2PBIFjZPpNV1mP94x1JCaIVO+J1JvRTtpsdVycowS5znXH
X-Gm-Gg: AZFdTZcrWhNnbfq0nCN4G7Zg1bmjljM9dBhslRJZY9DmsfNMOetI5VupJjhxlf7VfOi
	LFgSR0ufXgup/w0chN3XjYKImmJxImNChZvyrAKrMjNOxCCzZio7KqkC6AjHKIScNosKSxAt9Ve
	mZ8vqpVLV5oKVQq2If4IKQn2ITVcNwIC+wC5xDyMEICfEOhxOo+akxXkOFW+uyH7U9iq5MTBlHe
	mL2jexdoFX0A4ZVN9qngp7a6eKs3+vablS232kLuJ1q2DB2byIvUi2B0OvRVWDGL5CFzExJPCU5
	Lw8PDmYrbmwh+0h0o3j9O4+v0lbofSMOazOcSqjTRK7P4Y0/vUPqwudANMnGiflhylzo7+HeIp8
	OqX1xnnLCRxEOEfzYoBh3n12ITjxYwWamjbh5CT8wfLh5CZHtZT43WtZfEcywHiMF7C5iJRsstF
	pAnZTaffdSPv65E8u+0ZHQOu3ib++9+R4iS0s43A7PR/cXyLiOhi/aau+6fQbHzgaVWbH2GBL6x
	fxPoZQbgIT/EdyqeeFGuCzO1GsJuDUzvvGL3diQnPvUQI0JBdddS7zSD/b8F6kg1HsZPUXfVtVS
	1Il9UB2r77Mbrd5wMSqrhR93pYIATgcsKQszO/0F9PsGtDFiFezzNO/HjEiJM8tOiG8zl8xNpLh
	H
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bb887fb678mr648153355e9.4.1796069666525;
        Mon, 30 Nov 2026 12:14:26 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:26 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 2/3] bpf: account for local storage map elements memory
Date: Mon, 30 Nov 2026 20:14:03 +0000
Message-ID: <20261130201404.80321-3-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130201404.80321-1-mahe.tardy@gmail.com>
References: <20261130201404.80321-1-mahe.tardy@gmail.com>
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

Commit 7490b7f1c02e ("bpf, net: bpf_local_storage memory usage")
introduced bpf_local_storage_map_mem_usage() to compute the memory usage
of local storage related maps but left the accounting of the allocated
element aside. For users of these maps, the elements can quickly make up
the majority of the memory usage and make the reported memory usage
quite wrong.

Maintain the existing per-CPU map element counters[^1][^2] when linking
and unlinking local storage elements. Sum those counters to report
memory.  Note that the existing maps.debug iterator also uses the
counters to report cur_entries.

[^1]: https://lore.kernel.org/all/20230706133932.45883-1-aspsk@isovalent.com/
[^2]: https://lore.kernel.org/all/20230719092952.41202-1-aspsk@isovalent.com/

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
---
 kernel/bpf/bpf_local_storage.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/bpf_local_storage.c b/kernel/bpf/bpf_local_storage.c
index e470447d6218..ed849546afd1 100644
--- a/kernel/bpf/bpf_local_storage.c
+++ b/kernel/bpf/bpf_local_storage.c
@@ -240,9 +240,11 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
 }

-static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_elem *selem)
+static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_map *smap,
+					struct bpf_local_storage_elem *selem)
 {
 	hlist_del_init_rcu(&selem->map_node);
+	bpf_map_dec_elem_count(&smap->map);
 }

 /* Must be called with the owning local_storage->lock held. */
@@ -263,18 +265,21 @@ static int bpf_selem_unlink_map(struct bpf_local_storage_elem *selem)
 	if (err)
 		return err;

-	bpf_selem_unlink_map_nolock(selem);
+	bpf_selem_unlink_map_nolock(smap, selem);
 	raw_res_spin_unlock(&b->lock);

 	return 0;
 }

-static void bpf_selem_link_map_nolock(struct bpf_local_storage_map_bucket *b,
+static void bpf_selem_link_map_nolock(struct bpf_local_storage_map *smap,
+				      struct bpf_local_storage_map_bucket *b,
 				      struct bpf_local_storage_elem *selem)
 {
 	hlist_add_head_rcu(&selem->map_node, &b->list);
+	bpf_map_inc_elem_count(&smap->map);
 }

+
 int bpf_selem_link_map(struct bpf_local_storage_map *smap,
 		       struct bpf_local_storage *local_storage,
 		       struct bpf_local_storage_elem *selem)
@@ -289,7 +294,7 @@ int bpf_selem_link_map(struct bpf_local_storage_map *smap,
 	if (err)
 		return err;

-	bpf_selem_link_map_nolock(b, selem);
+	bpf_selem_link_map_nolock(smap, b, selem);
 	raw_res_spin_unlock_irqrestore(&b->lock, flags);

 	return 0;
@@ -377,7 +382,7 @@ static void bpf_selem_unlink_nofail(struct bpf_local_storage_elem *selem,
 			 * is sleepable: see below.
 			 */
 			if (likely(selem_linked_to_map(selem))) {
-				bpf_selem_unlink_map_nolock(selem);
+				bpf_selem_unlink_map_nolock(smap, selem);
 				if (sleepable_users)
 					keep_fields = true;
 				else
@@ -556,7 +561,7 @@ int bpf_local_storage_alloc(void *owner,
 	 * such a storage through the map. b->lock holds off those who find
 	 * first_selem through the owner and want to unlink it.
 	 */
-	bpf_selem_link_map_nolock(b, first_selem);
+	bpf_selem_link_map_nolock(smap, b, first_selem);
 	raw_res_spin_unlock_irqrestore(&b->lock, flags);

 	return 0;
@@ -673,14 +678,14 @@ bpf_local_storage_update(void *owner, struct bpf_local_storage_map *smap,

 	alloc_selem = NULL;
 	/* First, link the new selem to the map */
-	bpf_selem_link_map_nolock(b, selem);
+	bpf_selem_link_map_nolock(smap, b, selem);

 	/* Second, link (and publish) the new selem to local_storage */
 	bpf_selem_link_storage_nolock(local_storage, selem);

 	/* Third, remove old selem, SELEM(old_sdata) */
 	if (old_sdata) {
-		bpf_selem_unlink_map_nolock(SELEM(old_sdata));
+		bpf_selem_unlink_map_nolock(smap, SELEM(old_sdata));
 		bpf_selem_unlink_storage_nolock(local_storage, SELEM(old_sdata),
 						&old_selem_free_list);
 	}
@@ -794,8 +799,9 @@ u64 bpf_local_storage_map_mem_usage(const struct bpf_map *map)
 	struct bpf_local_storage_map *smap = (struct bpf_local_storage_map *)map;
 	u64 usage = sizeof(*smap);

-	/* The dynamically callocated selems are not counted currently. */
+	/* The maps of an owner share its bpf_local_storage. It's not counted. */
 	usage += sizeof(*smap->buckets) * (1ULL << smap->bucket_log);
+	usage += (u64)smap->elem_size * max(bpf_map_sum_elem_count(map), 0);
 	return usage;
 }

@@ -830,6 +836,10 @@ bpf_local_storage_map_alloc(union bpf_attr *attr,
 		raw_res_spin_lock_init(&smap->buckets[i].lock);
 	}

+	err = bpf_map_init_elem_count(&smap->map);
+	if (err)
+		goto free_smap;
+
 	smap->elem_size = offsetof(struct bpf_local_storage_elem,
 				   sdata.data[attr->value_size]);

@@ -902,6 +912,7 @@ void bpf_local_storage_map_free(struct bpf_map *map,
 	/* smap remains in use regardless of kmalloc_nolock, so wait unconditionally. */
 	rcu_barrier_tasks_trace();
 	rcu_barrier();
+	bpf_map_free_elem_count(map);
 	kvfree(smap->buckets);
 	bpf_map_area_free(smap);
 }
--
2.43.0

