Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654167;
	b=UbTILmz5PFj3O0xcd+JwQtICPZ40FVV1HLOVgiGS7aclsFTfBOCKRmqJEGLHPt13NHXy
	 Z1IZfF4eKj8SDWAUsN6/rV/50rgQgzs5WIbPKpIhscQuBoPQUqmJcxN/ZisZQQLy7E8qr
	 Riud5Eu8l2X/EDziXGp+E3C9i5V4JCyyKnI6JN7VGVaS/FJ9Vxg0JVkcgOoT0NNYWiO/2
	 0bXfmDIID33sKzUKqhc9gOvQbnA8Z9x9ur8BIWesIaEi7zPBIZorQVZ0PgbhZJznirDwU
	 O28d6P6UePQLpEE7kD6rvhQEhHiK1kXlVN6G0r3oUywpEoydo+PNAUpbTOSzqbrJPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
	b=p+lbb6b0EfoFJdRtiXtbNzM7IzekOU/ksQyrJHacUtRi3WKgoiIlMJzQaFcXsBmo358P
	 f9M/iNVBAK9U7NUYncnG7qIq/vqZSrF1FC11aEXQnRpvEOjmUQbegdl5ThKHerC55Bph1
	 9b3IfX69OsD5SXL3kcTpYrB8+/AP90bVcsZV4//9pGZBFwsafQ/AleUQletvASpz1F11p
	 umog9GsOe1SoPLM1p8+7CQ0+PMApNDv9bZLsnQcWaseWYhXxq9y3TiyVXQCZ9Q5JOML4y
	 8Jpfzd8S6XKobhkXaqVt1dyckxCWjxYfgQGA94bgREpMTBy90N5ts26xYFDro//lnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF75Kyyz;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA0D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OF75Kyyz
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f3f8e00920so52415ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654166; x=1797258966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
        b=OF75Kyyzzby2yTaNHVaJlQudK3YWLtVNqjf5n1VURRBJ7M+pGcy9pIIWUQQ5AwVKWN
         2yvLjW8QIotpqo0zB9pmOO6hwsbob9bj23a0t3jjrQvzAaxrOPuD6Dn8hMoFgimGzYn4
         ZSHTtU496h/KmDU1UK1mUo+fpjdu8eHTqyrdooxYgn6ydXhNLqpkW/hkcdejn1+rlCe/
         1VYhorJiCSy7vaDA+amuCFbzmvFEqyX0F/0ldunp5UUYYatA3cso0ZtDAXlmOZM3LFyE
         LrKYvyMeGGohoWYY/FfJHH2LV1rTfGxL63u9ylYrXTU0qFNN7/dZv2F7IujigmJT/1L0
         GP+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654166; x=1797258966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK0OgBqE3Sy7rqopfvqWnYXxvkPNSc+VSLbaUdGpYuE=;
        b=hOi0NRXzHcmR/iieHqsB0DRKhKZBL8VHnvu9Ri8pec9DzasGFB3zMk+DwWpjlsGiQ5
         Qgn5K9BKAvO0TPpX4INMmGfTmX8t5UIddNB9O8TrWdiI2WvMlZgVI+cuirG/o5wUyHoz
         YGMWc5jIb2lxC2Qi3GnhGYAcX9Dqkt1I6L7lJ8c0v8ImW0I9EtGoqMG8pPoJ0XE9OTW3
         BnyBd4FqmvP9UKoaVRejFD/1r52Et0PgI1WX2LP+JFF2mEKu8ipNr9adQtq8eykF8Th0
         GxJdfyy+WbJ//xhH9t8fuZGu1QQjnVdtUr3BUpMAPytZpmo/GMwwdi8CEHiVAGVPJ5r6
         WzbQ==
X-Forwarded-Encrypted: i=1; AL+hErFDzN2NTAyrTHqtFDKfCU/7L+vZjk+Vd4GQAQP6NxPGnYYE/5gP3NdQwv3j97yEIWHuagCFA7JGBFy6yvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xjmviop57AQfZqghdkKEroLKKmJCaHxYhOn2SO3AIzuMnG32N
	49JRESeFZFZp0SnYwR3P7RB0RLG/uw5xIeOF8oXp1TSSnUwPGiWG5cZz7XIof9bT
X-Gm-Gg: AZFdTZdYc88Ynf8OBEuwGvxnYWTtLjhyT6spm1FdLIhL/waltSt4k6e8GCLSFDrvBhG
	+Z+spdSKwyzgWMPfCxqPLCHn5hkTga7DUIr9BGznAuAemuVrEC+L4dfYR5fOzFSmMk+jGdnpa8J
	vPzPPLoIK6z5FI8+Ly+k4zesL3G6YOI7evBBZylQFdaNFSEqo2NfMUQRB+m0fLYEyJR53J93RXQ
	ZIz8IcuUbvpPRQ06/u7H4Nkp/h0qB0rCwlhJh3pY7OHwJ9C4CZjTS4Qzc9J1uM0Gu2N1LucOG0I
	fmSCdNC36sjep5Bf+HGX4BF51XymKNTj0rkNN9v6GyRt135pPUtJpWA9JSGbsabsAlVz+9ehKtN
	Mx3EGvFbxzlH01fhxcwjxEZIBu9HZnD1J92Xek4OEIw0WqB5EFSZo45BORoO7y1TfXlBnFWTtuY
	C5G95O6+L8b1ZJ93O3ydK5Cvpy1c/XJ/6//UYp0FcBSsXYLuGsrVdESYlK8siKOIG0eVKykpw1Y
	XAEHKNCXesjX7AEIB+UwB50pmMXJwV8rrVVr04gCaFrNjkssF8O8QIPPLo88yXenRXWtv6YkEUT
	moFC0iTLqAwMLtAqZ9KYoyuArKhAmoxX/VlWXeTCbQxPQp+uBQ==
X-Received: by 2002:a17:902:db06:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f1ba24e707mr79236835ad.7.1796654165983;
        Mon, 07 Dec 2026 06:36:05 -0800 (PST)
Received: from G7XWH7K1F3 ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3ec89f21fsm6450155ad.71.2026.12.07.06.36.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 06:36:05 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: stable@vger.kernel.org
Cc: Greg KH <gregkh@linuxfoundation.org>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.1.y v2] wifi: mac80211: fix use-after-free when MLO link setup is rolled back
Date: Mon,  7 Dec 2026 22:35:44 +0800
Message-ID: <20261207143544.51890-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.

Rolling back an MLO link addition can free link containers while RCU
readers still hold pointers to them. ieee80211_vif_update_links()
publishes new links before checking for duplicate addresses and calling
drv_change_vif_links(). If either fails, it restores the old pointers
and frees the new containers without waiting for readers.

During a non-MLO to MLO transition, the published link 0 replaces the
deflink, so existing link 0 users can acquire the new container. Readers
such as ieee80211_csa_finish() and
ieee80211_obss_color_collision_notify() can also queue work embedded in
the link. If they queue after ieee80211_link_stop() cancels that work,
it remains queued when the container is freed.

Wait for RCU readers after restoring the old pointers and before
stopping the new links, so their work is queued before it is cancelled.

Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261026152654.80697-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[Zhao: Backport to 6.1.y, which lacks the later per-link rollback
cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear down new
links on vif update error path"). Wait after restoring the old pointers
and before freeing the new links. On this branch, the CSA and OBSS
completion paths queue work on deflink.]
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Changes in v2:
- Restore the upstream commit message and complete sign-off chain.
- Record the 6.1.y adaptation in a bracketed backport note.

V1: https://lore.kernel.org/r/20261207053141.53959-1-enderaoelyther@gmail.com
Review: https://lore.kernel.org/r/2026120713-half-relax-e473@gregkh

Validated with W=1, sparse, smatch and instrumented hwsim/KASAN; both
runtime arms used the same test-only beacon-reader hold.

AI assistance was used.

 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index abca9d627cfc..1bac539608c6 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -257,6 +257,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		memcpy(sdata->link, old_data, sizeof(old_data));
 		memcpy(sdata->vif.link_conf, old, sizeof(old));
 		ieee80211_set_vif_links_bitmaps(sdata, old_links);
+		/* drain readers before freeing the newly published links */
+		synchronize_rcu();
 		/* and free (only) the newly allocated links */
 		memset(to_free, 0, sizeof(links));
 		goto free;

base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
-- 
2.56.1

