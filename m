Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894257;
	b=e1dpkirlvwqdhBV/jBH8ZZsvMCXWLRk3eMVj9Cf2vQLBqmW9gD92zlVPRFCNVwgzeAkk
	 sdB7/MQ4Rq+5b/0oG6AUxqLtbMeKD647nyiuK20pYY1GPet1v0Yz0tonRHOMq/QH9RnAO
	 UkC5IRFeCoarNvRLraZdIaPA5Gr/FWHW2rBZwNRw0kYspXdbwYJbVVVeIgX2YkAoKcrhy
	 5GlhvquObX3f2+LlvSxyJ7K9kdHWBk6YPiky85sIbqmhmQR0udV+zl+haNgfvoJt/iyRZ
	 O2yLkixmBhPvA1g606bfuH2daOajm35YcEKxp3kHNFwfHi3aQeVgSPOOKos9QGOGZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXis4fxEItnSH/lyL6SNUDz2Gol1016V2ZVpgBOXcEw=;
	b=J22q4Lvb+jaqaNLZzfsIKQulWVFQ2kwM8qQ3OFtc1IDDeYR+xvb7yYhd+59JibpOz+bp
	 k8PLU7zCixYv5u/H6Yzgjhph01yhO45YSnDh/RDOrdBnTAZTCZFcku93vrkaZh4Zhdf7z
	 hM0rKNXjjlDPhhWNALXtWOWlq+RQBs0u0sQOd0C7RVm21z1sVo/apgsbLWSTJ7M+yoBQz
	 sYHIojTViuXa0x90RDKsvWEqtZzU6kCa57SBUL3k0APBLYyv8I10tgYhnYnRidRegAuOi
	 VlMDqjII7+Qy4OOUUwUBL1jto7zUwY2qROTsQ2+0n2/9vAlOr/BGjIBO3NhNFbySyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=p5Hnku+s;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D15A606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D15A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=p5Hnku+s
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so3770999eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796894256; x=1797499056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXis4fxEItnSH/lyL6SNUDz2Gol1016V2ZVpgBOXcEw=;
        b=p5Hnku+sXc8g0EErZyr2X3avUm/GJsRRklGgvJlaFBUDEF/7GdHj7JlrcRwtitk0oq
         7I1tX/rNQTF9BrdUe1d/dewrRXn+t1FXF6GZhbA8VQpSb5sna/Z5SH+qdzxFiGzpY09i
         LE9rm7ZjZH2PNy7ItsUwtUUNIMGAhRMOfe4tbapxb2EC2iWXlIkVyvPvI7u7zr98hbq2
         CyPo4PeMGEZTRwXmOYMlg0i9oAvUwFE+l/I0Sjva34aSJ/mOnVp0idpiBjDh280weXbZ
         c4rzURLxZjUe4JqBb0X7icOS8aYgLoU+CfhdqJmSeaKAmqjHN4sHLZ8CUorKm8gUEOJb
         br8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894256; x=1797499056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iXis4fxEItnSH/lyL6SNUDz2Gol1016V2ZVpgBOXcEw=;
        b=qpwTOfWLdlDd3DnN+NTQ9W7CdXswiksqyQfmg5eX4f2x6nTiqvGYs2JbfTV+wAuPb/
         p6OsKT/MuqmDdc7l5MEJpe7nHFlI0xu1NH2B9YjASNTTTVbEmkNykdcTIeUP9fFNgsnm
         +QK+Cnmc481VoeWOZUNjlAopO0UXy9o55K+JFH6DakrL0BrlPTSTh3hVbQUs6oHrkuKg
         bfcs4RFbrQ0k5uizcvqWZcyQCyvvYJQRap8RMTLr1NLBSVvQhTeop4U9uMNZjluElUhl
         X4A9ZVRe0KiURYr0OQviUPPv0wNOt8MojjwP4S0zA2vT5XiyJ9VQSlhmGs6v9uZ7zBML
         Vk6w==
X-Forwarded-Encrypted: i=1; AL+hErGO24tbZ58Zfv+vOwTIjpmS1NSU05EW+Uf01YvM7vRgk8c5Q6NZMOVZr9R6jbjAWTKov7KazcDFCp/OIgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEljtFnPlnEhkYnZ6MAwv6+dW8m0AUXws4PB+Z+xbDoqhy9cing
	IzSCj5zlmMLl9jIrqdfZnC+JNH1l9K81J1zeV2eiph7VkLSWEZdhyvL6Fzl5HIuLGTw=
X-Gm-Gg: AZFdTZdWeRdduAmvqeVUl+QILrvSwJY2S1Q6J1+c9v0T/rL+3cBQNb2RqDSuthKKj9I
	5/3Y5s3Wrfr0VyP0o2lzBKrVTZUMLaKkHwfWw2YoQ6MoKUEzyKD0l5oetln/UqFma+04lGyQRSm
	NSkRUFLKprl0LuNZzTvVNIDgqEAIfK0ciTf7ZdDoX2ddM3QoDITTAALcDvfQDvdh1t7lnEftClL
	4Amrj0S81Q/vG04HV2eX/jtqq8+eiq3vDZZhKiYhnrcQhSBz3e/qzep1YEz8+y3LEul3vLu0QNK
	Lyl4TmkO3fnNZnUGTmoGxt9lhme1oL0rS0f5vflS/Owd5GohjNvxfRSxbNS77DeUHXWoquw2uP7
	+r5AOEismL2cobljvV7N52iCHaDRMULC2/4+Ox4J72CxKfwrHmw33sv3qwaeHo0QeCxGGtVsuzx
	wHUiabKrVth3+YxuAFjhu+8HUnALEOmP0/9iOQOOIVf2UUBStd3+f9KCkugEaFSfy4QMh8gxRQY
	9iwsExf12Csz0JFsgXGF9RNxmPeSJrZeA/ZqV6bBoxEltsC1L313edqfaQXrjWyaZEUNWhUcEXi
	2DDZl2Z4+HgwloxxbKg6Jvj16aBYNxFhehluGazPQ12XkCYcjVM6wICKdDeXGNc7f4l14bytM/3
	P3EvHm/1u+v5pPoTvM/FfnIbbOfcV
X-Received: by 2002:a05:7301:1b:b0:35d:4185:5395 with SMTP id 5a478bee46e88-389bc52324cmr5348653eec.16.1796894255482;
        Thu, 10 Dec 2026 01:17:35 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm15643309eec.24.2026.12.10.01.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:34 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v6 1/3] amt: make the A-B source walk linear
Date: Thu, 10 Dec 2026 09:17:30 +0000
Message-ID: <20261210091732.4091243-2-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210091732.4091243-1-omar@blockcast.net>
References: <20261210091732.4091243-1-omar@blockcast.net>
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

amt_lookup_act_srcs() computes A-B, the sources of a group that a
received record does not name, by comparing every source in the group
with every source in the record. That runs under tunnel->lock in
softirq and only the packet length bounds the record, so one Membership
Update can already cost |A| * |B| address compares at the 128-source
default.

Mark the group's sources that the record names with one hash lookup per
record source, then act on the unmarked ones in one pass over the group,
clearing the marks as it goes. The cost becomes O(|A| + |B|) and the
result is unchanged: a marked source is skipped whatever its filter
state, as the pairwise compare skipped it.

Found by review (Sashiko, on the limits patch); not seen at runtime.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 43 ++++++++++++++++++++++---------------------
 include/net/amt.h |  2 ++
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index b145ed3ca..79d68bcc7 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -1649,7 +1649,7 @@ static void amt_lookup_act_srcs(struct amt_tunnel_list *tunnel,
 	union amt_addr src = {0,};
 	struct hlist_node *t;
 	u16 nsrcs;
-	int i, j;
+	int i;
 
 	if (!v6) {
 		igmp_grec = grec;
@@ -1705,28 +1705,29 @@ static void amt_lookup_act_srcs(struct amt_tunnel_list *tunnel,
 		}
 		break;
 	case AMT_OPS_SUB:
-		/* A-B */
-		for (i = 0; i < amt->hash_buckets; i++) {
-			hlist_for_each_entry_safe(snode, t, &gnode->sources[i],
-						  node) {
-				if (!amt_status_filter(snode, filter))
-					continue;
-				for (j = 0; j < nsrcs; j++) {
-					if (!v6)
-						src.ip4 = igmp_grec->grec_src[j];
+		/* A-B: mark every source of A that B names, then act on the
+		 * unmarked ones in a single pass over the group, clearing the
+		 * marks as we go.  This is O(|A| + |B|) rather than |A| * |B|.
+		 */
+		for (i = 0; i < nsrcs; i++) {
+			if (!v6)
+				src.ip4 = igmp_grec->grec_src[i];
 #if IS_ENABLED(CONFIG_IPV6)
-					else
-						memcpy(&src.ip6,
-						       &mld_grec->grec_src[j],
-						       sizeof(struct in6_addr));
+			else
+				memcpy(&src.ip6, &mld_grec->grec_src[i],
+				       sizeof(struct in6_addr));
 #endif
-					if (amt_addr_equal(&snode->source_addr,
-							   &src))
-						goto out_sub;
-				}
-				amt_act_src(tunnel, gnode, snode, act);
-				continue;
-out_sub:;
+			snode = amt_lookup_src(tunnel, gnode, AMT_FILTER_ALL,
+					       &src);
+			if (snode)
+				snode->sub_mark = true;
+		}
+		for (i = 0; i < amt->hash_buckets; i++) {
+			hlist_for_each_entry(snode, &gnode->sources[i], node) {
+				if (snode->sub_mark)
+					snode->sub_mark = false;
+				else if (amt_status_filter(snode, filter))
+					amt_act_src(tunnel, gnode, snode, act);
 			}
 		}
 		break;
diff --git a/include/net/amt.h b/include/net/amt.h
index 9ba097127..f36efcdd9 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -287,6 +287,8 @@ struct amt_source_node {
 	struct delayed_work     source_timer;
 	union amt_addr		source_addr;
 	enum amt_source_status	status;
+	/* Scratch mark for the A-B source walk, under tunnel_list->lock. */
+	bool			sub_mark;
 #define AMT_SOURCE_OLD	0
 #define AMT_SOURCE_NEW	1
 	u8			flags;
