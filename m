Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762861;
	b=bwFJtD4/FWwFuCDeNJjAJJOs9cj4TCyRH8bOANlziS3dfkfnbMmdmpaJR6cxpIqL9Mln
	 rDibPt+Gbc/RSK7PvBDGezhL7XsC2UsY5nzvXb9w1rqV3FEx2DvI5g0i5fEx6AdSXSILw
	 o7HYYCNZnff5ACLhOJ6+jrMvo6KzLcijUJkIhjHQ0khojb3yWoG+G2DqpfwSHGjo1nC+x
	 btPPK9weQ3ln4qMFugxN0lia+du764aojwD5xz8rMg/QIN8GMqgbS0sIXgCyVUhIk2RCN
	 aeye4m8A8vIgNnp4h7Yn/EisRNPgl6T8WkzgV/gQvR3qb4lQanF9nNWOolppFUhEiIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CX5kkh5JODU/BJDqja2J+oZfoEu4pYkQhiyN0soXYsA=;
	b=qy+hTTLxNgxP34k4lPVhtypvDkkqoIWhVAdNyNUPUtVuhMvBqDiWtCH69cJq8BKz8v3V
	 FAeq6ovM+4+zMgPMBxvmMwnBIyfzkpzPWUREmQGubHbifkWq03/Gamomt7kkVufm0NZ04
	 D6zKBiiYcL3hxG7ukXzuU0O7PGKYawdOtMwiLJj2jtXhYUkK/nyE1hAZ6VHu9wsKVDXtf
	 RlfGijKzaM9116CZoZDa6PVe8X4P4pH/+wiO3TfVRRjP5wZeFSNAFZyOo71qLJip9l1qG
	 zWo12+gvw2dWVvDzWrh55u5qKm+rtC0YCy2lN7NxtFYtirS1IVWCAgo81uopTnKXPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N9/9ZcxR";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2296A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2296A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9/9ZcxR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so27153535e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762860; x=1799367660; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CX5kkh5JODU/BJDqja2J+oZfoEu4pYkQhiyN0soXYsA=;
        b=N9/9ZcxRrLR7h4nCyjOtE4fBWRZK5+RBy+cgALxD3yrSza0QJQtMPq75nxCFnTt5gq
         rPx6EFuV7Zx8Hb6IR71DSX3IXuJacnqA5ZH1xHntODk8Hns9dqUGikaP1ksTtBImMjS1
         HAlC1tn5eRh494FhF3lblL2ZSicRhOnU5x4u/VGUVcgDOOsAiglMyLlUv0RQBGwKErah
         oFa4gTXRaQMDtOps3WH6wrHWRrXUEVUx7beKsstsnMKDexGay+DDazvg1PjUApu8gk+x
         XfQYX2EtqonDQQ+W5BQ8zQlZSvRMocsgwnPd0xjQLOdK4XRlsYhcCMj91C3shpmgjonM
         sHLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762860; x=1799367660;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CX5kkh5JODU/BJDqja2J+oZfoEu4pYkQhiyN0soXYsA=;
        b=XTOufCqO8KUOVx4BeuLcYvLtiJ3hddLPGMwfZlBcxXDVs5morXAkuMp29GLIwruKXA
         pgue9xl3ORh+9TdJ9rZRoiyUdoOgd/o5VbNYBDapetiwj+Wd1KRvCeSL5Injyuhh1IZO
         BXlJUJCQFFDFrhK4CkU8x2TMn1lymDg2j9bNZZ0ir+p/lLhkVRQ7sr4C8pQFBTRu/Asb
         TQE/5GBtlKVYiJoKXbFlRK0yRRsyOt9RPx9mN/KUrU5fK8Jr1k0wkb6kitDr30D7/yuy
         Q/ahiCpBB5Gnn83PDOvuijVf+OKXgwUoUB7aJ5WPUnPQsJelaiTrcQr/HpmWOuPy1VUe
         DHYQ==
X-Forwarded-Encrypted: i=1; AL+hErHvFIqTZihObxaty4yLokMrpVRYyjW+ibcOK/UrMPfuNSBMm4XrnZUFxbUsVULe3ySgodpKpht4zjTcLHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGysSmQR7O6tZJRemKUIiuUIuYOw3Sx+H0MH+VX4EQQmfBYu/Bx
	O42poKbxLavK/H36VDviiPUcxm++jt4qr1FjsV7GFapoMIeCbzvuwz9G0RYUL3FC
X-Gm-Gg: AZFdTZcOWqEuPEE8uD/JNQd6fX5PeBaFQQukOAzbuU+rMgd4rMc9aP71tojpNZA/gLB
	Jx9IZQUUS047iHVgetdikCQv2WTVhoOtRHe6fIdDcExh3vd0Sa0I/vmdA5mt0Nn0jPnHoNbob4m
	m92XauBxi+3ArlISiQeVjd7zlII9yeJnFAnPaj1IW4taoK5RPmErgNOrP5KIMhx8JL8FrfWuSzH
	y55SEbODkkE2ffpcUCeIjUnMXAtpn5ytOUXXhL2DFeYsUxan8kZl7CQbWK/kqWnc5LRvSlj3E6D
	DAl2Ns05DNKIK+Pxmy4MRh9DsH2LBM0Ce3UN0EQHHPiW53HHTx0W9XQZcUOGGR8UCymatc+fzg4
	k0wYJONNDO8aULgqvi2vCl6sfhYdG/DPmi6pYuI3UxAqblfnWuVSOHK5n6/ACmw6LI+RmrNeMPc
	SyUcdFTv7nFp2ysEawGu9YYd1SOobw3z7vaoCJErGSeCMNqLJIq91SdyjXCwL5LV5WfNm34ULCC
	n2xBIwO1HTaIadc3UkjRl0brBdJqYCngLofQJEVAF2XmHAwqoLOEoC/zqdEjr+Jd/STBOGWrbxC
	ZUllBRVg/NZFEYibsRCFdKCmLoRBzcFaWWKPeTtFyuoXF8u6RG6qHIZvFw==
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr347482875e9.18.1798762859584;
        Thu, 31 Dec 2026 16:20:59 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm830744775e9.1.2026.12.31.16.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:59 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:54 +0300
Subject: [PATCH] wifi: mac80211: Don't WARN when an AP's DBE capability
 comes without EHT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-mac80211-uhr-dbe-warn-v1-1-558fac1f27bb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPduEjmSCr2I8dKNASZymAyUhv
 LtTj9/h/3fIYioZLtUOJi/N+kgFdKogTpxGQe2LwdXOk2sI7xzb2hHhOhn2QfDNljBw573QQP7
 MUNqnyaDb73u9/Z3XMEtcvjM4jg/ZtLHVeQAAAA==
X-Change-ID: 20261231-mac80211-uhr-dbe-warn-ba966e1f167a
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762858; l=2135;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=x9uHdfVCwrmR+kssY1GkEiO6ng0ULs01fl33fA2tqnI=;
 b=KAlSP1CfXuwVEMSCfGIj95Gd8vVIeFRCHpt4kbUnQVHyXg0S4BLy7qkmYVpckT/ue1rvcnGc3
 NQkwI9xRWbyAdUwfvCTv6LSA9CFJ4zKscZ2BxTak47wQ0lA9G+ItJw+
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

ieee80211_uhr_cap_ie_to_sta_uhr_cap() warns when the AP advertises DBE
but the station's EHT capabilities were not taken over. That can happen
with valid-looking elements from the AP:
ieee80211_eht_cap_ie_to_sta_eht_cap() returns early, without setting
has_eht, when the PPE thresholds are larger than eht_ppe_thres (for
example a PPE header with NSS 16 and five RU sizes), while the element
passes ieee80211_eht_capa_size_ok() at parse time and the connection
stays in UHR mode. An AP can then trigger the WARN at association, which
with panic_on_warn takes the system down.

Keep ignoring the DBE capability in that case, but without the WARN.

Fixes: 4a516bfadb48 ("wifi: mac80211: track APs UHR DBE capabilities")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
An alternative would be to drop the connection out of UHR mode when the
AP's EHT capabilities are rejected; I kept the change minimal. New in
this merge window, so no stable tag.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested with real UHR hardware.
---
 net/mac80211/uhr.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/uhr.c b/net/mac80211/uhr.c
index 80e02f5ccd..daa68aea9b 100644
--- a/net/mac80211/uhr.c
+++ b/net/mac80211/uhr.c
@@ -34,8 +34,12 @@ ieee80211_uhr_cap_ie_to_sta_uhr_cap(struct ieee80211_sub_if_data *sdata,
 	if (!dbe)
 		return;
 
-	/* must have EHT as well, EHT function must be called first */
-	if (WARN_ON(!link_sta->pub->eht_cap.has_eht))
+	/*
+	 * Must have EHT as well, EHT function must be called first. The AP's
+	 * EHT capabilities can still have been rejected there (e.g. for PPE
+	 * thresholds that are too large), so this isn't a driver bug.
+	 */
+	if (!link_sta->pub->eht_cap.has_eht)
 		return;
 
 	if (dbe->cap & IEEE80211_UHR_MAC_CAP_DBE_EHT_MCS_MAP_160_PRES) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-mac80211-uhr-dbe-warn-ba966e1f167a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

