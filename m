Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045303;
	b=O30eUe7x1PTkg56SoAvzjaRiMb3lDgaFiAdOcLUXAz3aHQrHfflBDMfDg8lPqKhLYJEM
	 lnWvBzQPgBZ3/ORNJtl7/MmCCx5YYJBpnCW6UgTkQnc1nphR48AxPMv2C/61v3DouRNbA
	 ST5qPndJ1eCNR6yBZDHvbJ2vb/I+SEskd9fHQby/91Yv0UwPGGrqnwrKFoxgbIHjHfBxJ
	 bkEVAVkGW6e5qXcMT8FPJJwAdhpz92nd4Qj/W0iGOdUkgKms2dbYFIOhPgcyV28QhjS+N
	 VBPrHqzfTVXfUMJa1MgPUGkBxOSfNDuLbuODcV7/WaEwFnj3VvgZFFH16bxBPQVwylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
	b=RtHKfWx6DAeM+b32XY8JT3PxCg59JmpZ7TtqEu5chn1VASXITtktmwThToq2ujaNZhRu
	 viiTLzxx3YI3cSjEaY0INV573TStFr+MzAwElDJYG6jlG/r9z3GzVVcrdnEB7artPAQYL
	 GSrcyykGqpQUzuZRidC10e5p0jCbyt2xNyHCvCQklnzIJ+TDzu2VJp0fMrP2Hm2EPavkv
	 1OAdGxBR6JhQbUo4YGdB0R2HNtJUT3U+x9qTlu7aO42ZVxVlG3uNgC1Yyi3o0RejxO2n8
	 YcFV15yg97anqN6VKJRl1XB2JiLr/HAVawXYy9b3aMAHewUrGiWx/ABYabTqHWveIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhaC5zJ;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCACA606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCACA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhaC5zJ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so2547474c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045302; x=1798650102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
        b=0ZhaC5zJGa/JZiiKsZAvbeKHdACkE+6MogC8SqgMXE03iK5u3KtQwaI3GDGaDrhF/7
         HmzP5qzv2dk0BP/vouxLhTJtgGknovNBGMRIuxan5/TNtFLpawntv8SFuuswJsltXxG7
         juQjMv0h2y3zIEyBOU+L73QpocPVZml2AzCKlIqUzp/rBAvRI+NuLY3E/qviKaJCvWRP
         k9/vSCmxw491aoLaz1Myfa0DQp39GlUjVIPXXWhWjlWU/ip3LEQ6j/k1cMhzD7rzz2xj
         ZvzkEdSTdMJKIh+oQrxtykg0ZavKm6wew2zQM2S6tExKOu+3zmQxZ/5WL8d/wAZARAvA
         nH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045302; x=1798650102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
        b=0c6ZShpDuowszkIGsGAdQVCoNB5HTv3wMHErjkfdPpWm8bjCeGT3sYfoZ/kZ6EoepZ
         nD9LkXQFRkcA9Eqy3mlsgmwE96rmwRYl4yTPEnkdRRUESMEU63NwBtI5D4JFke9L4lil
         znMufgCrImCKVWhMHlwfHULyDv/BhwNiv0lm1JisBBDYEmDnMwR4mnCUoC07shpdD5id
         y5UrwTJwQSsrO5yFl3EB6uWBp+akbgA9Gae+32kR7OUrpUVhcRPZmxVRhr+rdlBWhUb6
         yp4L9KletsiZZ3AUu8iUqtIeO+I7C6mZb9F5Zh+jti4VZggqs+ajB/WOFR2gOShLvPTQ
         7zGQ==
X-Forwarded-Encrypted: i=1; AL+hErFM0L9bjiCKmgaOrbOF+PK+iIl1e6NymTISkdCc+yPjyVeyFJBJalHMEUNrCckxReBmiwpIws/9YHBa5bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSKWRvmELtRKEV3I7CbARabZB5q4BkDKCeV6pmmao9PJslueAp
	d0H/anakn+DKeBUFIdFgw/3Id1AITbGWq7vgWaBwo57vpThecXqRY07c
X-Gm-Gg: AZFdTZdzw4IL185EtWHMWO4kHqiXsVoIOLLbvfYwSKCWWJhHTMP2QohDVnuN+/d3a/J
	/SGiRakSYQC6QTAzqUoX5v+Kok4tjs3UFd9w7xSMtolo+ekNhOcTcSNjcu/MGEe6oZtfN7a32c5
	SlPcYzC0IO9Zd9dzXBXQX+dIWZLTXZDrdE0ZpfDNMr7Mn9CnoNqomNRfzUM60RO4Hrcw9zLNSwX
	aasbA1tQ87O+NUF7XdWXt7BLXvqgdoC3hD1UjbnVltJqUa/4nnGkZIbiSBVR1bgWlE/vQM2k0nP
	Z30n45qwu0MbVepMGHvglEqwpp5Udwable/8vyx/pXY30TD4/npEdPL6rP1oO6XrZVGLzhlZYRU
	3NMfv5EfyVEJtBeyww3jIr0a96GImtxkv7RPlyJQYthl3w7RIkMc4ZL1tLc3ekdiqKhHUy07pfJ
	sAcfkkyZO3BYmMXwJ2IlrwoA4ZCVKS8ZzHQ6ablWQl9ICI62dypgmBwQe8elJAjde6rXB6GwKZV
	l6ERdt02dLJCZAUXGwcwCmVwBKRGtc1D4hHuBzdeSetclj6UEenyxl1nWE2K7I6Ztk2457lqK+P
	IjuRPVlw0NTD3PKcmKlpN6bqLFeP/HL12jKUSB1OrGPu11mgDlo8s5t7lsPRqS1J2abIGS59nVJ
	2gY+L+OeEeObSH9U=
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1c9b26d2bf3mr5508356c88.1.1798045301770;
        Wed, 23 Dec 2026 09:01:41 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33087166c88.2.2026.12.23.09.01.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:41 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: validate index END entries and node VCNs
Date: Thu, 24 Dec 2026 01:01:38 +0800
Message-ID: <20261223170138.74510-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

Malformed index entries can have the INDEX_ENTRY_END flag without
INDEX_ENTRY_NODE, or lack a valid child VCN.  Index validation breaks
out as soon as it sees an END entry, and the removal and reparent paths
then read or write a VCN through such entries, which can read or
overwrite adjacent index record bytes.

Require END entries in internal index blocks to carry a child pointer,
and validate the node flag and VCN before using an entry as a node in
ntfs_ih_reparent_end() and ntfs_index_rm_node().

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/index.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..98916dd 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -303,6 +303,21 @@ static int ntfs_index_entry_vcn_inconsistent(const struct ntfs_volume *vol,
 	return 0;
 }
 
+static int ntfs_ie_vcn_check(struct ntfs_index_context *icx,
+			     struct index_entry *ie)
+{
+	if (!(ie->flags & INDEX_ENTRY_NODE)) {
+		ntfs_error(icx->idx_ni->vol->sb,
+			   "Index entry has no node flag in inode %llu.",
+			   (unsigned long long)icx->idx_ni->mft_no);
+		return -EIO;
+	}
+
+	return ntfs_index_entry_vcn_inconsistent(icx->idx_ni->vol, ie,
+						icx->vcn_size_bits,
+						icx->idx_ni->mft_no);
+}
+
 static struct index_entry *ntfs_ie_get_first(struct index_header *ih)
 {
 	return (struct index_entry *)((u8 *)ih + le32_to_cpu(ih->entries_offset));
@@ -404,8 +419,16 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
 						      vcn_size_bits, inum))
 			return -EIO;
 
-		if (ntfs_ie_end(ie))
+		if (ntfs_ie_end(ie)) {
+			if ((ih->flags & NODE_MASK) == INDEX_NODE &&
+			    !(ie->flags & INDEX_ENTRY_NODE)) {
+				ntfs_error(vol->sb,
+					   "Index end entry without node flag in inode %llu.",
+					   (unsigned long long)inum);
+				return -EIO;
+			}
 			break;
+		}
 
 		if (!ie->key_length)
 			return -EIO;
@@ -1965,6 +1988,8 @@ static int ntfs_ih_reparent_end(struct ntfs_index_context *icx, struct index_hea
 	ie_prev = ntfs_ie_prev(ih, ie);
 	if (!ie_prev)
 		return -EIO;
+	if (ntfs_ie_vcn_check(icx, ie) || ntfs_ie_vcn_check(icx, ie_prev))
+		return -EIO;
 	ntfs_ie_set_vcn(ie, ntfs_ie_get_vcn(ie_prev));
 
 	return ntfs_ih_takeout(icx, ih, ie_prev, ib);
@@ -2035,6 +2060,11 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 
 	ntfs_debug("Entering\n");
 
+	if (ntfs_ie_vcn_check(icx, entry)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (!icx->ia_ni) {
 		icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
 		if (!icx->ia_ni)
@@ -2049,6 +2079,10 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 	entry_pos = icx->parent_pos[icx->pindex]++;
 	pindex = icx->pindex;
 descend:
+	if (ntfs_ie_vcn_check(icx, ie_succ)) {
+		ret = -EIO;
+		goto out;
+	}
 	vcn = ntfs_ie_get_vcn(ie_succ);
 	ret = ntfs_ib_read(icx, vcn, ib);
 	if (ret)
-- 
2.50.1 (Apple Git-155)

