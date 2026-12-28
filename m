Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465199;
	b=cZz7BzcFGBFYUltY3LzyAktMrI5sXMxEd6icBaYlwDN5vR+QFyHr+nzd1dcCiyWhEdO9
	 CYJj8ywFnGPY80SVtKUdCcrueEBpZonHGUw2Hn7IxNQhZtio2dnCWHydK2eDwAyu/oUFs
	 bst2sVuaZiFmYnfePPPH7A2PRuTzhbDuoYdxBpYjhZAE+jxoSGABrlpr0anUq4CC9pRXs
	 XhDssAbbyYMUs7o9zFE5tsouYxMWpagwBeUKz8oF8gp23perOPGL6dr8IU0gQJ0c5au8R
	 CotLSHPkiNnoy4YZ+41GvtqEgYAypdCySPYRolVl8D+DKypbKl7l2nhU4PQP2SoXXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXC1iASVD3t/k6IzhjfrHaHaDx4rXJdGXaTQvl+4X3Y=;
	b=gnZFSXJl1OLXGdU/HjfxUUXntEL49RmFOTeE9cjGNV5aFAsHTY3AVrrrVecnaMQLMcNj
	 b1LNNZWVL2afGZ9NA9IRmkIU4SU8sDKEhPl1+ChmKmrYu2ND1lUaICkwES0VSWB8Ht9id
	 /zfqiYrlheoSPoIDPT/kL6KaW8sVlb8W29yQIEXd0gM7787kptkLjxb1UgjICd0Nw2L9W
	 8ZlKu/mv+mZ4w3JBmn6tJiTZhC53uiItkyktwQRyF+ou4DfG6XnxOylg84+KlBMymcMbx
	 EIGZfXkZDkLmIJ9/6RhHuDDWEzejwE+AHIPSN+9fVyGHvwruKMRd7Ujk7c42qeO74qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AObacwHa;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA09606A693
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA09606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AObacwHa
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so5738056a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798465197; x=1799069997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXC1iASVD3t/k6IzhjfrHaHaDx4rXJdGXaTQvl+4X3Y=;
        b=AObacwHapgl/w8LBkv+CviQ3TF0dwUloJTnIUOtIuLkSilvkDSl3naTFN4q+Ul2zpi
         CDHOSf0OJSoQj0V0t4mZ+Q1NIofW4VSjHImt0IzUaivQIiz4dVx9pXNLSHZVHcMSeqEV
         wfM0rORTk6hR23nstfKajzMh1uzFeXMvcCw+OD4fECVGfu96e7dn7rUp9Aga5+jLeges
         nRu1x+PXoyX5WPmC2Q0bhnjdQ17i3lY24bnvE5aNHXd9h8atSnGCcbB11k15wg4uzpVj
         EroGkDGIXvsVmJBIlsqJlFP5LmZ3LpqJV9uT22SH95XkWedUMNd6+ZzFdB3i8lc/fqmz
         uaqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465197; x=1799069997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXC1iASVD3t/k6IzhjfrHaHaDx4rXJdGXaTQvl+4X3Y=;
        b=Vnq2yRSVLy4AaEypHsEPLQosDxCaR7QNv9b2EMu+PRUDT98LnDk10po6vvMP40o2SX
         5P/4BSVCnxbrtvnz6nNWRGIto7kos4olb4e0D1wcYNax+Pnp44IJnXPn6GWvYsiT1TTX
         aVY/IUrTXTnO6N5rrk+S4Z/GAUVGOc8TBg8Svml0HQGZQ5D7kUWRuIpTtPfwrj6v6m1M
         hwEo26uc6XJVn/7byQT01d3ym0xAa5xyQR7vwycfj6ZjlRI5BWmC7TjVetZfdHTfpms2
         agowLEyjL81I56cTW5T2HxvVJ8PIRy8fpue00Xujs9NNjaA0E1oqlP9G9EewhW0xisoq
         1ADg==
X-Forwarded-Encrypted: i=1; AL+hErEtss4i1Pa9e4ONwtfMKBhEFdQbj2vbR+BlmzS/MN0l6jyN4aq2+YUTlmjkWGqaJcr2JwYoDSszB+AyRAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQi9mMeBY8GzjAtbK19CI/ho//VWdsa8uwtDL06m1e0pN2k393
	bW71cecZpKBOuuNpqa5yYwgH1grcTndBImLREGFKNSrvxCbOUSaTuACRJzFvRDIvBA==
X-Gm-Gg: AZFdTZfwLfZ3n/X2zgvR+gGn/0qHSCCf/bXLrzOUHR/vb0aqiNd0JR9FbpoBpQFgig3
	8mwGk6BjVbLC/w8Ty01ry1bsAg0YljZFj8fEamRMG07+wj7kl9s4JrpsvZiupiu5Y17fDLpwlb6
	OyBYsVjnPDmdoz2W+CR9iB5kme8OjpuMp9qpeGyi5S4atg1NFROSMCDSIVr2jlio69GUm6eHyyA
	h86z2Fea6aFusx9Zd7hR2dZNBfvTQ4QfJ1ykQjefPLNwS75F4+oW9S8VIh5iP1ELGnJo41eIvcl
	of7e+aW8GXOUiEv/zgyyLTSCYB5SnrQb88tXuAPqGkn4j5qKI6fuAaqLbrFV3MWx4imQk0CNP/F
	uKMg0vXChZYyTDpanRo4lzLHfackXmlj33hGt/D0+ifF1PKxEwbpzTzTypEKw0pLEWKYUQdImEB
	clc8tzkllIANzEEapLcZMfsTolBW8CE+XQN3XvmzWl2gnoghSK4CYqqwBRd3nNBb2ua5mOSGIn7
	f4vUtIy8doLUImZkPOV9mSC0lNiZ8U+zN1nhuAUpINUy3Z2KSmzOnzimxDiDJBhpZGl1DXJ8bJw
	TCj8oXc1vEJT0uUNDZMly2mNmqDpCaeULSkDz8YDsXMCVtjQdTcU5NqNd+KWx5UskiTLROHzshK
	0BZmArJng0OiUfN/985AejKzw7NxMnhfJ4yfbSz060LZrrWeylSjC2+1cmJmH0NCkfP6YfEzBZE
	Oxx042DOIEgSpDLEegMy6dXhLo3S+fPB6TuUolSeF7vtNUcbYFnIRr0zlB7P89ysOZCA8rasCBm
	ED1bNWZzxPkmni3OVzP0OPEwJJsj4wGMyP91byNXoJgauaiRmdgjRkhZM8114zypdsh91x2gCA8
	WjywWdZYmfl+2h07ct0FZWxiYbzm/NsefY8gV0YvP2GAkBaG4vtZrUeCz59kj8Q=
X-Received: by 2002:a05:6402:916:b0:6d6:9006:2ac1 with SMTP id 4fb4d7f45d1cf-6d690062dd8mr5475919a12.39.1798465196963;
        Mon, 28 Dec 2026 05:39:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm6115023a12.4.2026.12.28.05.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:39:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ben Greear <greearb@candelatech.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v2 1/2] wifi: mac80211: restore debugfs files when adding links fails
Date: Mon, 28 Dec 2026 14:39:50 +0100
Message-ID: <ed82e628924153a94b8909535d0a0410dedd8666.1798465182.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798465182.git.julius@bairaktaris.de>
References: <cover.1798465182.git.julius@bairaktaris.de>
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

When an interface becomes an MLD, its debugfs directory is recreated
without the files of deflink. If the driver then rejects the links, the
interface goes back to using deflink, but the files don't come back.
Recreate the directory in this case as well.

Fixes: c942398f95ef ("wifi: mac80211: handle debugfs when switching to/from MLO")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/link.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac80211/link.c b/net/mac80211/link.c
index 2d0263ee2fa37..e2fe44486c944 100644
--- a/net/mac80211/link.c
+++ b/net/mac80211/link.c
@@ -453,6 +453,8 @@ static int ieee80211_vif_update_links(struct ieee80211_sub_if_data *sdata,
 		for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS)
 			ieee80211_link_attach(old_data[link_id]);
 		ieee80211_set_vif_links_bitmaps(sdata, old_links, old_dormant);
+		if (!old_links)
+			ieee80211_debugfs_recreate_netdev(sdata, false);
 		/* the new links were published, wait before freeing them */
 		synchronize_rcu();
 		/* and free (only) the newly allocated links */
-- 
2.53.0

