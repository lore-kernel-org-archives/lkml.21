Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972660;
	b=DbuWtaSygpUucE46+Y1TAgcBwxkunJYr7PSZxW0Q7DQCOLOgibivoRzBbK2FVUwmzVib
	 pqpvMv0zwUKdzsM6Sws0oQ1z4YaogBI+F4VxPAxrA68ghIamlZ2ktEcmzt4xMnUr4sQxO
	 layKnRI/YogUj8FusdaoXvzm79gxcpm04yu5jz6/xF6PCByiXkZUKMqXKYS68bFt3uNr6
	 tlc3mhyChqIKCMzLIiqV9uTm0Sbd9b/XyhMxAiuElok4nKQDXXZt147CqiLdHdg/tt4QJ
	 MYYq+S2IuwYmVPsDypvss/VMGIR8qW9ImkeB63+1SFKdGNZHWn8M/+jsGldLYvQ5Gpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ocJakScKMeMVogqWN/84lvXA4nrz/sK6DVNF9z7rU9E=;
	b=43uojaod06Avjvqb7in4aGCWSqtbB/gjA2PaR+z8X9UxWAPYzodolEV7vVybCu0jz1oS
	 +BbP5uvUlnHS2lNbAJqymLpZVdC5kT41K/AQo5t7yN/MF67AY36IM1uHELwiK39IrhZYJ
	 ez+4lgx/h7UnZja6lSdOmbetobxmsYGk/loAGFUxB+sAI1f3G+ltkj2rMyiKljXrt7efZ
	 gBqJaFe0Fp0DOydZxk/76L2Ry+/dchHYUW5HC11zQ7RXuhrEJJFOFJUGt3xyVji+KgcKy
	 8Umt7dAYMpXzjbVR0/rYvMmT76p83KlGICoaMTJdHaXrjb5vmz4ww0MU47eaczuln6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QecDdf0r;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB46F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB46F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QecDdf0r
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4157160a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795972658; x=1796577458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ocJakScKMeMVogqWN/84lvXA4nrz/sK6DVNF9z7rU9E=;
        b=QecDdf0r/Dkgs8XQF/XziBJvAIl+pte7vF4cv/hyu1k6xTB30oXth7+kqO9FwpZTo4
         BP/mHInKt4GvozjLXpTISaCfAQD+8/JMqs0wkEJJgVw5IhKLARE2n2J/jsdb7Zs3c2nA
         u6WpkD4rdcqjpzbYIU0fUzTCOUuX5cl+aNhO8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972658; x=1796577458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ocJakScKMeMVogqWN/84lvXA4nrz/sK6DVNF9z7rU9E=;
        b=m34O4ytRCy0ewrdoO1ExnmgJB5iBa/c94PFlR8AVQpFjzzZ3UIVuLU3UgRhWfPaZKw
         su1TSMop+WZtylAoKzP7o8nVsYkgc8tXFc5xr1sUj6BBKA1NIzxbu6mwOLmdUbQvBF57
         cnKYfrqzcW4/iZBOPEjPd6P+BcxiKtbwImQqHc1fEpLAapWG5b0MQwXOjedxW+8Jzs9Y
         a8vYGIDqWy014csnzz2DnRfPnAceft+gI1mqgtJZOf4oEimehUCK2dBe0TZLju7OnuxG
         KQB8SYwgGa11T3qJMmjPb8XEfw4sY7x1mSzysD4jh3s78h2zXOhehM1SVfiV/ZgpZ9V3
         qASA==
X-Forwarded-Encrypted: i=1; AL+hErE9WUH9U2SMPEfnnSCbSGG5tRkMB8yIIg1hXM9jxwY+IE6X3/T+OFv2z9J1Up/AeHlzZ9zl8pKoRXKFPl8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HNXTTLNouloxYLExIWdpE6T9g6ngJyREMiYkh6kdOtAh1CVP7
	F5921SVFqZEKzae+Yqk0YOoIl5MhazeTYzzN3joQIag66P+C25YgLzyvw8DoVgtr3Sw=
X-Gm-Gg: AZFdTZcxUfoIPlwZMUEEsksELwFvgC9EQSi/I9OaTRxAL4u9LD+Gvnqm1+950ZmHI4W
	rnEk6HrZjZrG/gpqDsvKbW6b/b3kPvBlZ4ImM4mxdhVYPZrAFYLOKtM+plyZotaCoYdj33d8LrZ
	NtdIm43yQIVgvbpsoI+/LlyQ8C37krARVhCdWp+0BwXD+obeCALOxqMaRgUd9L8QKTAkiHtP5Ye
	+3LXo6K8mv7l07pTM9SJDugbGP1opjO3qH5rCw67+GOidfsCzFN/BBo6g5dTXonu7021sQ8VIDy
	vWu9HODk1NdyLpPDTp8vWIfRLTkfdx5NTTJ7+A2C6VcDwuQ59vlqKe/d07Ptmc87iPtH3hAOjaR
	uodZggOdtH1VbnPPmcqLMzrNacy2XmwCI7c74EpUwd9xrldqjcVCF1aeHtOzVIydtJSzC25RA4U
	8fIr5eFeiA7sBhww8U0IIydvlH6VCjQQBE63l+VID7JdsunaRDlRCpIytxRlSq2c2quKBJMyb1V
	W3CMmN5XjrPru4kdqZMcBOUk45nXEVOIFRAw79l/5e1GT7C+O3YL8+dxsWNgsHSHriGtynM7i2C
	gSlzHsheb+LDyFnGhLYCoXrtLL2L3TILyJCVGqBYeSgS98QFFbKGmjVhcAASoA90i2D2VYeO+0l
	tYziKcgitoDMh+U1Z791hPtZvW2gQWRJWPFHABHVDMbKPjHeWY5arJXL3/pJgnvZt
X-Received: by 2002:a17:90b:1652:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b532db0403mr9639768a91.27.1795972658224;
        Sun, 29 Nov 2026 09:17:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm50043695a91.1.2026.11.29.09.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:17:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	stable@vger.kernel.org
Subject: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
Date: Sun, 29 Nov 2026 22:47:32 +0530
Message-Id: <20261129171732.1877563-1-piyus@iiitd.ac.in>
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

mesh_add_rsn_ie() searches the entire mesh IE blob for an RSN element,
while mesh_add_vendor_ies() copies everything from the first vendor IE
to the end verbatim.  When an RSN IE follows a vendor IE, both helpers
emit it, exceeding the single ifmsh->ie_len allocation reserved by
ieee80211_mesh_build_beacon().  Because the scratch skb's rounded-up
tailroom absorbs the extra bytes, the builders' skb_tailroom() checks
succeed and the subsequent memcpy() into beacon_data overflows.

Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE so
the two helpers cover disjoint ranges (an RSN IE after a vendor IE is
still emitted as part of the trailing vendor block).  Clamp the split
offset to ifmsh->ie_len, as ieee80211_ie_split_vendor() can overshoot
when ifmsh->ie_len (truncated to u8 in copy_mesh_setup()) ends
mid-element.

This also stops mesh_plink_frame_tx() from emitting duplicate RSN IEs
in peering frames, as it uses the same two helpers.

Found by AI-driven fuzzing on top of syzkaller via a mesh join with a
vendor IE followed by an RSN IE in NL80211_MESH_SETUP_IE.  On net.git
main it writes 479 bytes past the allocation:

BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon+0xe3f/0xec0
Write of size 479 at addr ffff88805ca1887b by task x/9448
 __asan_memcpy+0x40/0x70
 ieee80211_mesh_build_beacon+0xe3f/0xec0
 ieee80211_start_mesh+0x192/0x220
 ieee80211_join_mesh+0x6e1/0x7a0
 rdev_join_mesh+0xcc/0x210
 __cfg80211_join_mesh+0x9b7/0xc10
 nl80211_join_mesh+0x932/0xa90
 genl_family_rcv_msg_doit+0x1b0/0x260
 netlink_rcv_skb+0x183/0x2b0
 netlink_sendmsg+0x6d2/0x840

Fixes: 2b5e19677592 ("mac80211: cache mesh beacon")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.ac.in/

Changes in v3: the commit message, the subject, and the code comment.  The
code is byte-identical to v2 - the only lines that differ in the diff are
comment text.

v2's message restated the code at length and quoted fourteen lines of it;
this one keeps the three things the diff does not show - that the two
helpers' ranges overlap, why the bound has to be clamped, and that mesh
peering frames are affected too - and drops the rest.  The comment is cut
the same way.  The trimmed KASAN backtrace is new in v3; the full log is
in the [BUG] posting linked above.

Changes in v2, for the record: the search bound was clamped to ifmsh->ie_len,
without which this patch added a second route to the overrun it fixes; the
netlink attribute was corrected to NL80211_MESH_SETUP_IE; and the
peering-frame effect was documented.
---
 net/mac80211/mesh.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
index 8f8814125375..3e1a3273801b 100644
--- a/net/mac80211/mesh.c
+++ b/net/mac80211/mesh.c
@@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
 int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buff *skb)
 {
 	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
+	size_t prefix;
 	u8 len = 0;
 	const u8 *data;
 
 	if (!ifmsh->ie || !ifmsh->ie_len)
 		return 0;
 
+	/*
+	 * Only search before the first vendor IE: mesh_add_vendor_ies()
+	 * copies everything from that point onward verbatim, so an RSN IE
+	 * after a vendor IE would otherwise be emitted twice and overrun
+	 * the beacon allocation.
+	 *
+	 * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() can
+	 * overshoot if a truncated ifmsh->ie_len ends mid-element.
+	 */
+	prefix = ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0);
+	prefix = min_t(size_t, prefix, ifmsh->ie_len);
+
 	/* find RSN IE */
-	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len);
+	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
 	if (!data)
 		return 0;
 
-- 
2.34.1

