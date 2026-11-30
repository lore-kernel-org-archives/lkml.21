Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069668;
	b=2fM1NmCK59BIQuw7Zjcz4QC/QHmbxzLWMKErI49XjhtELEa50Pmxswb7pJ6ccXbyYZpZ
	 wM+9QsfjO3JOwqBz6AYY5yO5Uz1agtluRU6HbjuKSfMInE8aFWGI6MHZAgGLmMmf/eJuf
	 fwLU99Xug+bdZDTanbk1YMxEaxTRSTfcWN0vnNHIZsa8LOVobqxAVCuXuTRXFoMztoK4H
	 db3/WKemWVIV3clSFu8OKYi5nkzpAo3aq8FDwYnQEjiUgAEOASbqjNrVhyZ2EAUwF2ycM
	 J5CZ7eSwsij/gLim0388WW60LsIpl2tnGGtm8OvR1oQIuVHtx0tMpVABX9zVeLGGqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hz5ho52OYP2OFEIH2kXEsyrfB3bkWjSyNBLwRTdqh7s=;
	b=IQBckHRchufkfxcNPmj6EZTU8f3r8a+covb6VfI6Z5pOMxMIlJPxUSZel/0A1Mc5whvk
	 EEWHX0UVKodZ73J/5lwLCml1L2N7suOBqTJvFaTlu7ldVnkUdSTDKzzWX9M9coj0r0GgE
	 rY7D87DQ6xjtnpIqkND+UfR6CJPa9MAr/FN3n01pXmqg2th1zdolgeUOFVZ4IohH/TPeb
	 T9TFZUdVVhemLoNI0WLRDsIlWuH5IXBDmTpVl4jY0hNiikstyT6fefRmY1KFs/OEjllX+
	 QuaRJnvgOkNzm/rCyVFlfEQYHY2Ak4qbB6TH1xb9ABeWkj5B8BCj0uiNpAqSDTFotSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4bOy0th;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AF4606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AF4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4bOy0th
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so93536745e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069666; x=1796674466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hz5ho52OYP2OFEIH2kXEsyrfB3bkWjSyNBLwRTdqh7s=;
        b=G4bOy0thkORBvCcrPDx9C4hF67g6Wt1xBkVv35RPlpippGwRvrY0Xi4715LVccWtMA
         9Ch154qzulUYyRY9ErDPWg7qwm2jHkc0wgQyEbxpWjQ9t+jFG7I5YdiMUOOItMt6G85R
         rPy7HMrVBfvwjDQRC564f8b0DmK/WxglVwKpzTKE9X/ToA7byuA6iOHvaUzNBLWFLAHS
         s9+Pbn958nIicEXtmkYoldtADVvZ3+U07NB3J8lhUH5lILXFWCUkWQI73vWNt1/ucM/V
         seQu+9XmPPIPpKhMOizSSyUQ58A+zpztXxpzhtWtlKtCoiw+d+ZhPhyeu1MDVbC2Q/6t
         4R+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069666; x=1796674466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hz5ho52OYP2OFEIH2kXEsyrfB3bkWjSyNBLwRTdqh7s=;
        b=GdHWLdcjBf1iB8APZWpZXAz5cKn/BZlxFWP2ul3uooHcQBH/GKisznrqmiNm7zfrCm
         2wbXpVnosY66uz69jg9S6jFBQ2tB2zN7V5cbRzxhs/bab97AA4q2OEP4qoEoEFeylUFf
         wPkrovdYiS6DFP/hBa5233aiHN6bxPNrrEPZ874iUioMu8uHL42hjv5jUvXlxMSELRUF
         b4Jim8o8foK1BRPTftnoPmNHZ3M2N8wmCo40QoRCQ4GZm/X0y1+bOygKqJlHmFrqZnjP
         TF7LjpGZAYBCSoAgia9VHudAjF6XZOdtRWx2j0tqwn5oIfLke/de9wdvE7A+rBP8Vtxf
         4g9w==
X-Forwarded-Encrypted: i=1; AL+hErE8Tjn+PjcESVKVz0QkZeeiHiZJP74+HHbaP1FUBzDqIOsmRAjFPifQ/YZ2rRUmNUN1WkO5UW8qE0/+95M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fnEVMSzcU0rDLMi6sdumhedyOPX5p4vpxa60W2rMSsTbO23Cz
	DaHHtxGfvGjXY+lsufHPrIYgAULphUz4QMXmR0NbCgIi2YwKDPpejJfq
X-Gm-Gg: AZFdTZfz0KtFs0WDjba+gGfAm3fXXh1c5rsmFHm0nsIlbNtQo0UkOss2TkxLaz0qm6H
	zIDKHkNfJiFUyQhWxmULPlJbjITAdlJ7d4KimupP+xAMYjHhEmiqNdrhkyGKo+17ax3uXDfwxgT
	ozf1lE8LEadhnEpE0mkiAbOmd/c+VVxAVnY7Re0V2eGI0/KjTxoP9e4G7wglEsR4G+DY82psbyX
	0mkj5PR0cp1aPk6TeKoPL4skGhcYjjfhoUtmfGvD8HPFFvCgdsKBL8iwN3QjTvE6EZmroxZLUG6
	Le2FrE9Pja0bxgapNj7N9Vg6Ar3nRAWC54RaNSa2/D5rOTzb+2VERdg6VoPs1VYdBGKgecnVVOT
	uI+eNkdYxKuVb//jWMBTq2x9fSa17eGnKUqO+eRB88D2l/7OIwaajmOWYAmNR5X2icMYAwM9LXi
	bzebsN41EGv/35Lf2ymubfZWCg9OvSCuDBlItksu4xJU0EN3A6Tk3Edqq8dnIwWw8DOMWeQ15WB
	GsiogpuF0REuGFC9nZtGv6iolqIURJq8auROBXNKc5kyuC3J2Tw+oltSfpQE+Wlu4fNEC4xy9uB
	KnlxwrSnvWRvWCquQKOGjd3L4f/rSN6NHyCB0RNulDdh8LX+aT2bL/GATxv1PtzmxAXco9q7Z4D
	6UA==
X-Received: by 2002:a05:600c:64c6:b0:4bb:6a75:d04f with SMTP id 5b1f17b1804b1-4bb88807d96mr663760035e9.8.1796069665964;
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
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
Subject: [PATCH bpf-next v2 1/3] bpf: reuse local storage map link and unlink helpers
Date: Mon, 30 Nov 2026 20:14:02 +0000
Message-ID: <20261130201404.80321-2-mahe.tardy@gmail.com>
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

Route map-side insertions and removals through the existing _nolock
helpers. The following commit will use the bpf map elem counters helpers
from the _nolock functions to estimate the memory usage more accurately.

Signed-off-by: Mahe Tardy <mahe.tardy@gmail.com>
---
 kernel/bpf/bpf_local_storage.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/bpf_local_storage.c b/kernel/bpf/bpf_local_storage.c
index b12fcec47ffa..e470447d6218 100644
--- a/kernel/bpf/bpf_local_storage.c
+++ b/kernel/bpf/bpf_local_storage.c
@@ -240,6 +240,11 @@ void bpf_selem_link_storage_nolock(struct bpf_local_storage *local_storage,
 	hlist_add_head_rcu(&selem->snode, &local_storage->list);
 }

+static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_elem *selem)
+{
+	hlist_del_init_rcu(&selem->map_node);
+}
+
 /* Must be called with the owning local_storage->lock held. */
 static int bpf_selem_unlink_map(struct bpf_local_storage_elem *selem)
 {
@@ -258,15 +263,16 @@ static int bpf_selem_unlink_map(struct bpf_local_storage_elem *selem)
 	if (err)
 		return err;

-	hlist_del_init_rcu(&selem->map_node);
+	bpf_selem_unlink_map_nolock(selem);
 	raw_res_spin_unlock(&b->lock);

 	return 0;
 }

-static void bpf_selem_unlink_map_nolock(struct bpf_local_storage_elem *selem)
+static void bpf_selem_link_map_nolock(struct bpf_local_storage_map_bucket *b,
+				      struct bpf_local_storage_elem *selem)
 {
-	hlist_del_init_rcu(&selem->map_node);
+	hlist_add_head_rcu(&selem->map_node, &b->list);
 }

 int bpf_selem_link_map(struct bpf_local_storage_map *smap,
@@ -283,18 +289,12 @@ int bpf_selem_link_map(struct bpf_local_storage_map *smap,
 	if (err)
 		return err;

-	hlist_add_head_rcu(&selem->map_node, &b->list);
+	bpf_selem_link_map_nolock(b, selem);
 	raw_res_spin_unlock_irqrestore(&b->lock, flags);

 	return 0;
 }

-static void bpf_selem_link_map_nolock(struct bpf_local_storage_map_bucket *b,
-				      struct bpf_local_storage_elem *selem)
-{
-	hlist_add_head_rcu(&selem->map_node, &b->list);
-}
-
 /*
  * Unlink an selem from map and local storage with lock held.
  * This is the common path used by local storages to delete an selem.
@@ -377,7 +377,7 @@ static void bpf_selem_unlink_nofail(struct bpf_local_storage_elem *selem,
 			 * is sleepable: see below.
 			 */
 			if (likely(selem_linked_to_map(selem))) {
-				hlist_del_init_rcu(&selem->map_node);
+				bpf_selem_unlink_map_nolock(selem);
 				if (sleepable_users)
 					keep_fields = true;
 				else
--
2.43.0

