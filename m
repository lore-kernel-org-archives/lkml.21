Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220840;
	b=JgDkgEJU7OAbNG8L+P70B3ff9yVXcp2KWj65IqMpmgisj64+I5tHGktUW+mKPWSd/dve
	 KQb3x1v0OIjWmVrflV0OFEQoFcogLJ/vMukdwIOiC59DpKkn59WuT42lwA7lOaEfUiG2f
	 oGkvqgAzAY0I0nvSirjtFp5LYEJOyq1LkspIuBulBpwSAwd7aHAO9409qrWHk0ad77V0k
	 dA4xW2O69i21x6F1KNr3BjWgOfGDBxmzGZ4JmKDhEwIOIWe5/02lZXBll6WIoJs3P+2JH
	 EIEAWSVUG7hRpxPDXJmBIGTqkQFidmyGzsxGYFXRFoBc8eZOdFGZSRwf7th6DbsQQTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
	b=pgsJeGhE/UH5tUwAuehIFwyVI+QTUpFZHL6EZjWXb0WAv74PQXP/RVTB00oC2c7/t0C7
	 T6wLdKbwr8q5xSefX4XWxxm5s87IIU4S85cmEJB3HTW/o+w3g9dAOvP9m/nX9psuMxhgd
	 IuOGiBDr9uS4OaDW49NAfp/8Oa22W6gxkDNKVpyF+pVpVOhQwpUEXSfl7aU1iVjoojFYz
	 2S8RkA4a7YWCg+dPsR5kdFx7gyrTdG7U60ZPJxgMDOEHVNFYZ+Nxr4Rh44nKSf1z/IevW
	 Vmqe3b8MCmCcNcSoF678ykLiSWuArOuOdPfzW/zwq/HAiETMBKVvxOgKKZSfkzjtd+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=gAi6lyBm;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF087606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF087606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=gAi6lyBm
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so26349805e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220838; x=1798825638; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=gAi6lyBm7nQjHaURjH/TyfE3E98KlS3JjfT3VF3ypSH+tkArDVMeG5G6HUGjESBLA4
         6cUvQ9fcN/HuslwdG+0xViTEixceVmDvQfXJXJTHacD2/wAur/MaQ5/3XIHGzcMveOoe
         P4kKIdcqGAFbKKSNS7vpvxpEOiDyJUgvhmgDYe8jrYXUTG1NVBkLk+/VPXhbNzbWAwkU
         HdpX9xiyGkz/uXj8065719q5zaAMGTegY6hcMouNTCdWC/lhPODZ+vtr+m/Sv8aUQrWX
         A1TePT73yz5DEaJXMqotw7OpEJ3jpmt95GnvzRVXYPeyKLQQ1Scvrypoc4bhM/zf66rx
         OLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220838; x=1798825638;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=nkeXeH9q2Je3aOHOqtZ1E7DxljocyKYAtkWrDgjdtN8bf44hRHjzU7QAr1OXHJ2yt+
         VcyteloupXdzsiR5hCdPBLt1mKwQytdKlDXKihdSwlMswik/dKiUzthPZlS+g7cNbERP
         tfLNjQzoDFI3t9w/h45ryoVGELLOflzMLQyu/ZHHnEo8GpkvMO3qvnj3+eApBziGTwVH
         wq5H75RPWWUdv+DSCzLQHn+Ks5spXFnkC5Jq4yS/uw90dFWlBxFDqie4b5GM14Ypmjja
         cvrrpOccRztpvkTchgS3z6BeGcLd2fO7lxN3UVAXiswge65fWGii7OSktGGJggzgIgQF
         gzbQ==
X-Forwarded-Encrypted: i=1; AL+hErFWXxzfx4Ht6ZwRr5ilVZtGKeBgW22TsF90MxKOQ5M4y4ryYqdNzxedVWIyNsY7mEFl0cm6kIYdJADXXoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHJq/wfeWcEiL3kA+hMH3t3ewzmnb75SJ+mTfhqkTbiepGoBt1
	x0erghdezrZfXr5DpyG0Vy86o5MUv11B84Z3z8R3e5G7NJXOR1MPvlenxfdkzBLiwzY=
X-Gm-Gg: AZFdTZf2X6DvV6yUNJGSAPXx3RWmdMCSw0LeO1H5LmmRhwLNtINDW3kk7XuAHqvt2i0
	JsL/2o0s3vD4ou9N3Yy87oBNYWtJMy6Blz7NpJU4RyUCrZCr4cepBsHp5IrpzfqJUK/LF17iS5H
	lzRVJvr0bgn05yXcxolUAZupKHqq9++wJuGISDVMHaOo+/9j4Wo8E2rbEY62arma04qb/Js7xmT
	lvrvcgxffaHtWtqMZCFrCYPfl3HOZQYlOD+sRnkdt/eCH7vTPa/tcJO+15wtyyGZT5UdAI5WN7f
	ByKBltXLDCYlpzilv/mmiUO+n/mrcwxz7g+TQC08pq5DylqFhvUD3VSxPG65sRk/IAxv1mgqfS8
	tWRa7Rq9OFQhYdbVV4xXR/Oro43k8kV7NLW23Nm4pO4iTJrjbsPY25k4dZxMZJAEug4/7VSPnlG
	zCWqqpT+MzgSn0EVRPm0nMxWPeSaNrQgAJRcYh9hCHowFz2fEgicJM7dwS3vLsiE0d9aZZ9kxvO
	T11JY5YFFNdQ5/nKIc325k2VBsA5K2mv0VyFhbTW8v6NU3n2IQi2i2Frb0qS7TTSRM0UMA01TqS
	wHqTbCizdc+E1ksy9SX3t9DCzSy0/6AUR0ZBOP7ApeY21a19RwYKzT50m+tfV83SWGaNtZR+WNG
	3dhUFL+r32LdXGYIgun7Mgg==
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr191816265e9.20.1798220838170;
        Fri, 25 Dec 2026 09:47:18 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm455484485e9.15.2026.12.25.09.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:17 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:16 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 6/9] dm btree: add dm_btree_find_next_absent()
Message-ID: <c4f304160af5abde15e15b9fa3d76340da8c0e57.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

dm-thin needs the first unmapped block at or after a given block to
answer SEEK_HOLE. With dm_btree_lookup_next() that takes one lookup per
mapped block, so a long mapped range costs one btree descent per block.

Add dm_btree_find_next_absent(). It descends to the leaf that holds the
start key and walks the run of consecutive keys from there, leaf by leaf.
An internal node's key is at most the lowest key of its child, so the
walk continues into the next child only if the run reaches that key. The
caller passes an end key, so it can bound the time it holds its lock.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/persistent-data/dm-btree.c | 70 +++++++++++++++++++++++++++
 drivers/md/persistent-data/dm-btree.h |  7 +++
 2 files changed, 77 insertions(+)

diff --git a/drivers/md/persistent-data/dm-btree.c b/drivers/md/persistent-data/dm-btree.c
index abfbbab8c7c6..e160707f4d26 100644
--- a/drivers/md/persistent-data/dm-btree.c
+++ b/drivers/md/persistent-data/dm-btree.c
@@ -498,6 +498,76 @@ int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 }
 EXPORT_SYMBOL_GPL(dm_btree_lookup_next);
 
+static int find_next_absent_single(struct dm_btree_info *info, dm_block_t root,
+				   uint64_t key, uint64_t end, uint64_t *rkey)
+{
+	struct dm_block *node;
+	struct btree_node *n;
+	uint32_t nr_entries;
+	int r, i;
+
+	r = bn_read_lock(info, root, &node);
+	if (r)
+		return r;
+
+	n = dm_block_data(node);
+	nr_entries = le32_to_cpu(n->header.nr_entries);
+	i = lower_bound(n, key);
+
+	if (le32_to_cpu(n->header.flags) & INTERNAL_NODE) {
+		/* keys[i] is at most the lowest key in child i */
+		for (i = max(i, 0); i < nr_entries; i++) {
+			r = find_next_absent_single(info, value64(n, i), key,
+						    end, &key);
+			if (r || key >= end || i + 1 == nr_entries ||
+			    key < le64_to_cpu(n->keys[i + 1]))
+				break;
+		}
+	} else if (i >= 0 && le64_to_cpu(n->keys[i]) == key) {
+		while (i + 1 < nr_entries &&
+		       le64_to_cpu(n->keys[i + 1]) == key + 1) {
+			i++;
+			key++;
+		}
+		key++;
+	}
+
+	*rkey = key;
+	dm_tm_unlock(info->tm, node);
+	return r;
+}
+
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey)
+{
+	unsigned int level;
+	int r = 0;
+	__le64 internal_value_le;
+	struct ro_spine spine;
+
+	init_ro_spine(&spine, info);
+	for (level = 0; level < info->levels - 1u; level++) {
+		r = btree_lookup_raw(&spine, root, keys[level],
+				     lower_bound, rkey,
+				     &internal_value_le, sizeof(uint64_t));
+		if (r == -ENODATA || (!r && *rkey != keys[level])) {
+			*rkey = keys[info->levels - 1];
+			r = 0;
+			goto out;
+		}
+		if (r)
+			goto out;
+
+		root = le64_to_cpu(internal_value_le);
+	}
+
+	r = find_next_absent_single(info, root, keys[level], end, rkey);
+out:
+	exit_ro_spine(&spine);
+	return r;
+}
+EXPORT_SYMBOL_GPL(dm_btree_find_next_absent);
+
 /*----------------------------------------------------------------*/
 
 /*
diff --git a/drivers/md/persistent-data/dm-btree.h b/drivers/md/persistent-data/dm-btree.h
index 1b92acd7823d..fe487edb194b 100644
--- a/drivers/md/persistent-data/dm-btree.h
+++ b/drivers/md/persistent-data/dm-btree.h
@@ -117,6 +117,13 @@ int dm_btree_lookup(struct dm_btree_info *info, dm_block_t root,
 int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 			 uint64_t *keys, uint64_t *rkey, void *value_le);
 
+/*
+ * Finds the first bottom level key >= the given one that is not in the
+ * btree.  Stops at @end, so *rkey may be @end even if that key is present.
+ */
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey);
+
 /*
  * Insertion (or overwrite an existing value).  O(ln(n))
  */
-- 
2.53.0

