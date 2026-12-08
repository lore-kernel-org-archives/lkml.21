Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729116;
	b=wAxkiRQzD6HSv4bo4pjjDhpNQj+ZGSQIsB8T+YwLvVy7rttFmxM0VHCMD6RpSpqSEJfu
	 YAkqC6w4OF8q5MHPmo7eps6UE0PveVZyK0cIe/XbVcsAPJbS9gGBB4e3xF3aNFbUSbbs4
	 ejpM05tW7CDv3kqZu6rQ1F3pmPqo1SdVqE70vqsRh592TvT1AMWZYVoKWckT+Zmnzlvzi
	 RkoS3s1xT/WumMq+XKKap5boJ7YAkMQvjolk9eAlp9NUdRukD2XJ/P5bg1mLtUd7LlEoY
	 5XmNFE+vva+Tr3+e+EUtLsofYWn0hkbEBf3dHkMmbAokcgM1rMiboG1vwhZ/05Mmu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Lh9zEa5J7F2oU+Lh5n7UXOah/3SPq9PTsWb2RfIKxck=;
	b=xj+j721Tq7BXcwRjt0H7YgHLknEL8TNblkI6jv+ZCY8XObu+PkzMPcSn6GfC6RcHFzAY
	 afZoaTx8o9ual55jAx6ACb411fQ6JUfSX9lCTVrK1jK1uFaVIc5RhYpZExcTLUgYqOITX
	 an9Z/3aIgwajsgmKAO2LrAbQjmXeVVBkBye93cEFC2D7H43jXU8gUHknJXMj8/gaASmkA
	 XUXFt8HHZo+5I1cbRR8xzjgcUZCSGjPYJu8Zq7sw5pai4ZM/ltoq9qx5U10U0epUAXq3w
	 ONRXLcKykgBKguy8QvSGgFW+vPYf4x+iMR5yV7fuUWC1z1mDWtFuayqi9sbtqneZKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Px3hZho2;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAFE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAFE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Px3hZho2
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so321900a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729115; x=1797333915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lh9zEa5J7F2oU+Lh5n7UXOah/3SPq9PTsWb2RfIKxck=;
        b=Px3hZho24fGQoElxgBU9IqU17s5lsRx2de2CxvZ15EZaecoaodtK2k24Gn9zBxo3Lt
         NPnpqzvYOoDMweuNrmtl3F375G2seeLnGuMGylv4bC7P1ijPQZLOUUEpgFXxqDX7Wrkl
         S9FMvIZr4sUmtcCh/+DAO2RjHFNNIguyBlPlo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729115; x=1797333915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lh9zEa5J7F2oU+Lh5n7UXOah/3SPq9PTsWb2RfIKxck=;
        b=J6iAh8KtZUNqU+XHX78ybC8k2aQrcTU2tDF9zco0Q7Wz40lqGkzI9fQNd7prY0HsTJ
         Mec733RArvYe5tHEYyJXaUNhTeYemwMvledT8Tys+P9wN7camUJZbCGiO7J0rua+Yi/t
         Qx4H+PVk7tcVInqD5h3c3p4mpjjnBtPtlf9AVWfwF2hkkqWOnnqVrbvEMyMeX5Xzr02l
         2juaSvTXav77qlzcwWKpe4VOdazom+es91nXlzJKdR4tUO5n1c1Cq8y1Obi+JivJ4+FF
         BF00kKdxQuW8k0g1yMyZ/rqokVE/M+MCla7XriC4EoFcEauNHKOqFOob0j6p0Fp+in/q
         L7nA==
X-Gm-Message-State: AB4q+uGWkUkba8uSydr7+ElNo/CYKlkc6UIbtpIFRHHpoo/lZVa7MNTd
	8R4nM1qsfLVCqkrj1vvRz0sSTjLCs9XkuhzFinJKMsUUk5bT4xJoOvbQ5IDdphyMtq8=
X-Gm-Gg: AZFdTZdqkbxj1KnxoTPw5DSn7XmkkPYowj4GYu/4cULmQYThDGBvUYXpUrp4nZATe4l
	KZpZjmvdajZ1+TFE2NQQv8H3ZwomIogK/44c/zz6PZQQju8KDXY7pPV2irbaU5iPBLEcHfyCvGV
	7b9ytASsYOozVOCh/jJmeEoYNbz96ZEygsVhicpJ4GOSNofGSC1QH7OIxE/dmx14kkseLauMZBx
	7HwhuetK6wDKUMcd4UgzpBRmRQkSSFoGo23AuPwY6Q5G6D5rvL8/1LUzEcn8IZRTcfYhVipMaXo
	7pYmLG6Khwgj9pxYoAqOd8k1G4l1F8A8AdComhNP7WoFtq5PZLnlKNdtOVNhEkzovB+KarnB+ig
	IQu7ANu/T7r7CXLhRVx2iIVKhjI0fr/Db5Tc60mw3FH1BCcIeCqFOqz50ekQdLvk8pRXeRMdaRq
	yz+gHuJF2zg/r6IwiXIPCauYOvJNoCkXLgen1GM9lLHDuRW20yJQunkZGcDgpVx8uhFFMDx1OZj
	uIknMEMUbI7K1zyKVrTEKBx39sk4MHjJpGIIDPVIGmdi/4/guB8+hbSRNx2+E4P60F0vtwTKzGW
	eG9Td1UuwSgh67+AF6NxMhc+xz9DaFiSLjnpLzEAN/IljJ8JPqF7hCUjoglDLjInKPnX5AxSDZo
	wXmi2q3wnc46yA4n4FzCLIZ4HfE2dmrII8IN2X7CXCg+JAZ8Dg4K5znetKecvJ+/A1mVk9kvMml
	5ezjH4XQ6w+g==
X-Received: by 2002:a17:90b:4990:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b5e06ecf3emr11111812a91.58.1796729115111;
        Tue, 08 Dec 2026 03:25:15 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd2066asm3967827a91.7.2026.12.08.03.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:14 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN IE
Date: Tue,  8 Dec 2026 16:55:10 +0530
Message-Id: <20261208112510.4039322-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ieee80211_mesh_build_beacon() reserves ifmsh->ie_len bytes for the mesh
setup IEs once, but two helpers copy from them: mesh_add_rsn_ie() copies
the RSN IE and mesh_add_vendor_ies() copies everything from the first
vendor IE onward.  If the RSN IE comes after a vendor IE, both copy it.

The RSN IE is also copied twice when NL80211_MESH_SETUP_IE is longer
than 255 bytes, because ifmsh->ie_len is a u8.  If the truncated length
ends inside an element, ieee80211_ie_split_vendor() returns a position
past it, the u8 offset in mesh_add_vendor_ies() wraps (256 becomes 0)
and the whole blob is copied again.  With a 511-byte blob that starts
with the RSN IE:

  BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon
  Write of size 479 at addr ffff8880203ac07b by task poc/9462
   __asan_memcpy (mm/kasan/shadow.c:106)
   ieee80211_mesh_build_beacon (net/mac80211/mesh.c:1110)
   ieee80211_start_mesh (net/mac80211/mesh.c:1187)
   ieee80211_join_mesh (net/mac80211/cfg.c:3636)
   __cfg80211_join_mesh (net/wireless/mesh.c:214)
   nl80211_join_mesh (net/wireless/nl80211.c:15923)

Store the length and the offsets derived from it as size_t, as struct
mesh_setup does, and only look for the RSN IE before the first vendor
IE.  Peering frames are built by the same two helpers and get the same
fix.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 2b5e19677592 ("mac80211: cache mesh beacon")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
v3: fold in "wifi: mac80211: store the mesh IE blob's length without
truncating it", so this no longer depends on it, and drop the clamp
(Sashiko review).  New subject.
v2: https://lore.kernel.org/r/20261125043805.883952-1-piyus@iiitd.ac.in/
Tested with KASAN on d70570cf8003 (mac80211 as in mainline c3500c5ef648):
two 511-byte layouts and one with the RSN IE after a vendor IE wrote past
the beacon in 9 of 9 runs before, v2 in 6 of 6 of the 511-byte ones, this
patch in 0 of 9; a control ran clean on all three.

 net/mac80211/ieee80211_i.h |  2 +-
 net/mac80211/mesh.c        | 12 ++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index 7a64aef6890d..e0f1bc0a618f 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -826,7 +826,7 @@ struct ieee80211_if_mesh {
 	int num_gates;
 	struct beacon_data __rcu *beacon;
 	const u8 *ie;
-	u8 ie_len;
+	size_t ie_len;
 	enum {
 		IEEE80211_MESH_SEC_NONE = 0x0,
 		IEEE80211_MESH_SEC_AUTHED = 0x1,
diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125375..5259c27567a9 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -354,7 +354,7 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
 			struct sk_buff *skb)
 {
 	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
-	u8 offset, len;
+	size_t offset, len;
 	const u8 *data;
 
 	if (!ifmsh->ie || !ifmsh->ie_len)
@@ -377,14 +377,18 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
 int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buff *skb)
 {
 	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
-	u8 len = 0;
+	size_t prefix, len;
 	const u8 *data;
 
 	if (!ifmsh->ie || !ifmsh->ie_len)
 		return 0;
 
-	/* find RSN IE */
-	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len);
+	/*
+	 * Only search before the first vendor IE: mesh_add_vendor_ies()
+	 * copies everything from that point onward.
+	 */
+	prefix = ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0);
+	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
 	if (!data)
 		return 0;
 
-- 
2.34.1

