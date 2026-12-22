Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907928;
	b=xGLmMokywG3UA4KLA3DU6dSbmudTeeRwShFIv/nKdzVPQeQekupgHnfBVby/jr5AEQdo
	 VF6Ght+dXhiHYvb0p9lnzir4pCBgfTYtcGKgmLZDOj96QrzpfMaiR5+shSEgc8Zk5TcCV
	 BRb7Sph1+55goMX1O13DwCRbB6LjPa5XFA3HD52cHgIrLWVyeP9A+2BTX3GUwvZgRy+m4
	 ZuUM8Anvz6KQDFD/ecb2gtWHv2v6iORMrhzvJXKeNhACyXyK2RgN3BQOEW6AVQA97o9D2
	 KGdUdXJA6kvrz9qDa00iRymJY8VpP+BFy6cOtJMq8MylhY0YXTYwM8nVGeQ/N/uAVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
	b=x9PU6OSe3oXqTNKtzW8XaiZtydZMWKepZZAEQagAWwVLdpCdzXrwEJwPlttg991FbPTz
	 BdqcsA8jof8X/EuAl97x7xgQfwUwVWHRwEow/wsQkXiAUrw47X97hGRN5eeBQhcD75vUG
	 6tuobx2KmEqiWMJRUEb+TVotFGx4Ft+yHCeSb8uCaBpFDiCBF9jXuIQYMmP18hPQnPjr/
	 xr1GPDPJXiY7EbC94iWwGPnFnVXiP6KMpgM80NW1LmQ2B/kvxYf8qkOATIdcI7qJDEZHg
	 Oltk4sRNYV1J87e91XxdZ1DG6OrYM4gYkcCHLdegjYSxktpUSkYpk6Z+vsc3P+edXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/c3sCYD";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8580606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8580606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/c3sCYD
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so176422b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907927; x=1798512727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
        b=I/c3sCYDYbcXVA8JvTPfqSZ1pqRXIYThbqpUoWOvHoEgIvVepngNAZwdiJ/Q0Ozpnu
         0RFCXJel0E/E8mvNcxYTHAlzUuaiu6zhTXByCyzS5eLIYv3uPlUoxok+RzgtVHeaRtXw
         endQg3EJtz4G1Yl7O1rE1swMarFP6YwMaGo0eINYyAb+T3UFlBTku0i9qwWB7I0D/Jsi
         TSHesgm2SL3CcAHAMf05Vx+qSsX7aMXzZYo6rn4RvQNv+KxrAg0d1JxDpJE2FkkZnI7l
         IoZqwRTiLF2xbfEoWjfs3u+VRUTTkO0RaYll5tTVdEOE+1O+LR9VeXlG0L9eyxPvVwaY
         LdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907927; x=1798512727;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLik/MOH8GvFYAhXZfoCurgJSmVEp/g3nvKxvIj61UE=;
        b=iCfzV8wJB7CRpphKKhyIIpvfQnS/WXKMAe3itSaUAChH6zB4yD/OGkNoMC66aTOkYN
         aVWEp6JKOZAVK80mQuacX1RCuseWYzh3r/SQw09uYgnzRw7+qpfsDuCTUPJ0YdgW/Utg
         U8BncfVGWks+F9VCTI+OH+0Xc45UV0Kmx4e5AnBVofoy/kn9ODHHWN7uTuxT5ZLkdJ+2
         HlzvK/DS7qez/AVKDVSW1Nz76pokptAeUTY6dIkjpeAjX7xdnRoLaxsow+31VE4glKQ2
         OMTjOSaWOW/1cXpSFJkGA6m7UIGxVeQDUQa/L29czT/uCndyeMBfS06RqOvf+10+ZUHs
         6Bfg==
X-Gm-Message-State: AB4q+uGWA5GnLO3v+WG7ec1GHmKLIDscKBXEA2GS4YMskSzQVR+ubZTs
	PnNq5QZEyAqxASl4kQuYEq57NPCv7q82T4YhfwIHlb0lPpapP+aywQ6d
X-Gm-Gg: AZFdTZdKP9ZDe/6v7Yazy+vI8CsKWITD5IXL34Os9WUrQewo2q7uW9z4tyiJ0R6978a
	QQnRwcTXDzohmMH3s8t69stHv+bkK3ZmsNf6HWZXEg7jlfUYXYFyG61tgW6V2WC0eDPEbCKt0wP
	W7AcSKgixcJsdKCW+K0jRJUQAEhgXv0oVycsqNW+UfmSSvDjGwYPcNxz9ZOjkauHdef9h5JZovZ
	owb65lQ7hry4CsRk+4npBF71/fRNzK4ZissU9jTVomS4bM5hNRAQc7xd0/77Lk+Ez7O3GUf2hTb
	mJT0ddKG1VQ+d9ivaoPGBkoYpkvrkLg5tH3wkpavof4kdqgAh/DbTarT2eOFCbQ2xnYXmhXDh0c
	z3YZNPUTTU63/n55yNmKNnExO3RlzEYROg/K+2jCWj9Yjdw2q8A/wjGT8sa9f3G+B5/ddHfcNN/
	LAlwYJxNQTtC6UKo0cL/rHs+NL8PGeEtmTY/wiL1T39Qi0LuJm1TezK27lhIitS912s7umcpDpi
	APJwwLmxXOVpKLvJ48PKCm5Zr70lLfcy6zRh0UEnXiLAxacXEGj5Y4EMLIahXXpVnjt79bbKFwc
	eRBCPcnxv1NyVZYhKVW5DytH/+wLmHUdmQ7EGsPAZshn+BBTe5HwQTgUnVK7KqEiM7E/HCESXyV
	btCJ2OlI=
X-Received: by 2002:a05:6a00:2303:b0:8e2:80ca:5334 with SMTP id d2e1a72fcca58-8f274e1e1e6mr417797b3a.26.1797907926914;
        Mon, 21 Dec 2026 18:52:06 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.52.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:52:06 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 10/15] mm/swap: avoid direct reclaim when populating swap cluster metadata
Date: Tue, 22 Dec 2026 10:50:50 +0800
Message-ID: <20261222102026.16f384397572-11-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Swap cluster population is entered from swap allocation and may itself
need memory for slot metadata. Its fallback drops the device and cluster
locks before allocating with GFP_KERNEL, which can reenter swap
allocation through direct reclaim.

Make this allocation boundary explicitly non-reclaiming so callers can
retain outer synchronization without a recursive swap allocation.
Clear __GFP_DIRECT_RECLAIM from the fallback request while retaining
__GFP_HIGH and __GFP_NOMEMALLOC. The retry can still wake kswapd, but
fails without direct reclaim when memory is unavailable.

This can make metadata allocation fail earlier under memory pressure.
Keep the existing isolated-cluster rollback and restrict this request
without adding a task-wide PF_MEMALLOC scope.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 4eb0adc6522e..ea378222cc11 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -589,13 +589,15 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
 }
 
 /*
- * Allocate swap table for one cluster. Attempt an atomic allocation first,
- * then fallback to sleeping allocation.
+ * Allocate swap table for one cluster. Attempt allocation under the locks
+ * first, then retry with the locks dropped without entering direct reclaim.
  */
 static struct swap_cluster_info *
 swap_cluster_populate(struct swap_info_struct *si,
 			 struct swap_cluster_info *ci)
 {
+	const gfp_t gfp = (GFP_KERNEL | __GFP_HIGH | __GFP_NOMEMALLOC) &
+		~__GFP_DIRECT_RECLAIM;
 	int ret;
 
 	/*
@@ -613,9 +615,11 @@ swap_cluster_populate(struct swap_info_struct *si,
 		return ci;
 
 	/*
-	 * Try a sleep allocation. Each isolated free cluster may cause
-	 * a sleep allocation, but there is a limited number of them, so
-	 * the potential recursive allocation is limited.
+	 * Drop the device and cluster locks before retrying. Metadata allocation
+	 * must not recurse into swap allocation through direct reclaim: callers
+	 * can retain outer synchronization across cluster population. Restrict
+	 * this request instead of granting the task PF_MEMALLOC, which could
+	 * give allocator hooks and failure cleanup reserve access.
 	 */
 	spin_unlock(&ci->lock);
 	if (si->flags & SWP_SOLIDSTATE)
@@ -623,8 +627,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 	else
 		spin_unlock(&si->global_cluster->lock);
 
-	ret = swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
-					     GFP_KERNEL, false);
+	ret = swap_cluster_alloc_table(si, ci, gfp, false);
 
 	/*
 	 * Back to atomic context. We might have migrated to a new CPU with a
@@ -3159,9 +3162,8 @@ static int swap_device_disable(struct address_space *mapping,
 		return err;
 
 	/*
-	 * The swap allocator doesn't take swapon_rwsem. Looping through every
-	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
-	 * the updated flag and that no allocation remains in flight.
+	 * Drain cluster-lock users after clearing SWP_WRITEOK, so swapoff
+	 * does not race with operations that started before the transition.
 	 */
 	for (offset = 0; offset < end; offset += SWAPFILE_CLUSTER) {
 		ci = swap_cluster_lock(si, offset);

