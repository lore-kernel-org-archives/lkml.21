Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618488;
	b=1eICTuElJyZJuj3IfID0EQmaNTkuQvVkLFg3GUFqT+TNsIDDEJp4qRd29iYS4QrAA6d5
	 DioplRg91Dv+BgtImaejySjuHL0d5rG44PO0SdHETB8i1Kqe7pBLrEJHvxTCJhNumsmm8
	 JgF1cvuVLTuvSsxSnw6aC4tC+lNzV+NEKwRAJCen05HZMOHnsyLBw53mHXnuSlakjmNib
	 GgEffIwPlcCJUoJ7x5bPR02yYl2I+uyn6p+DV8WeUyVceL7Mjjct40cOQdT4jFJ+Hd7io
	 qNhs018d7pR6gHgHJfnSEpDRkGIAY2k6YaGJjG0T8xGvoSzg8OAy8/653nLF5qlNP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Of5sJKyAKdiVcdw/588mX1O1Txu9xMacJpcs39m5a10=;
	b=O6oVtTB1YOuiBb/WZofE5RrLtGwLQmELqLEe0ZT43Jv1sBy0xgUyInIuuIHbUYyhhSy+
	 t+3ye7k4gsEzhCop8cSM8B/dxwSHbhO2afIjRrTvMjkV0KW95QvyfEeMX30CHRNwPDtlB
	 rG6781htHh5ZzbsacuujgGNCatYcsXxCyv4FPOIRsQXZI9bLKS+vWsrbpZqM/AFHbuqwt
	 20yqxdQMvNLJopVIOD84NuRNNekhkaNCX8F0QypOPpBwKK7gdyuTAMGxNxc8aEIrpGR8v
	 wZhdIcFOutdUvHAQoNIkdCKXdhaNNTxjS5bkFEE7Ob7mp0zgr8PVfjUNIWQ6oiMTLrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nwtNN4Q1;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C8C606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C8C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nwtNN4Q1
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-943e8d35f74so239889085a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618487; x=1798223287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Of5sJKyAKdiVcdw/588mX1O1Txu9xMacJpcs39m5a10=;
        b=nwtNN4Q1pk2bn1jum0pBaeYJQOxFxAcS90q786LY32OFC91DDgQ8DosygNRd8UvKUe
         mznX8C26V0y4W9ZN+TYEjHsTOre+kWeSQ3DYJV0vRpJFF+o2aDP1Up3SC1+Frj7FThBI
         GnirE7KlRk54hmVQqSVdSO3QmyneKDQT1c1N2Rg+yWhLLnbJQ11EKc3Ua+nKN0W8sgPU
         51XuviaSQvbG7MYUMJvMCUu7cY/kO1aFoh5bN7zrgAhqteH2N9srVirfGYWt8b1G+rqU
         8edOAJoPrAcSYs4OVtVpQaCtLFfe8KgTYsWM+y+xiCOdQHhAbZgMu7ZRsFilEFdNW0nL
         0FMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618487; x=1798223287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Of5sJKyAKdiVcdw/588mX1O1Txu9xMacJpcs39m5a10=;
        b=NpW9pYdy225dmwF/tg01eupaClmrhKrHCCjLD8jGMkQwbacrcomz4EFLB8wo8gfynb
         GOXyG7kDGeKxZI+UXx9XP9jyEd2ANlupZBsYOHNZn4HwhoPDImR6RkQ3xiFlgEv57Ryx
         GRI/SzOZlBoeg8s5LFiIHwL4sgUeMWoFK7VCEGNygWM93840xPYC85+Eo1UzJKE2hxc2
         BAE201DrA9PTW7YIqGPxY5RBwGvKVKDIilkqL4vSFG27PPmU6nk+cG6X0V6QxeYl3smd
         s/3cmPb3MQlZM+SRAtB5Bb12ll9VMoUmfJnHTm7kJpgr8ZGFAShiwtNXwa9HCgNNGnfj
         5x2A==
X-Forwarded-Encrypted: i=1; AL+hErEl1zTFWuO4KfT9Mb0a+/e+7hJ3tSqPektCJEY7hELDzfTKMcLv2ugYtwktnvbuYtPMCWYMmjEOmZnOPk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXSs9zsKKxUy6A6+tXObeP9BPjU/w4Bwh4wAUTYgUfzykXpEaP
	FKaI9hXt2e5DbQfzReJb7qjKrfWuUKSJYnGjyOy7u80EoRiyqX4rAovDnb9+BNGiEy0=
X-Gm-Gg: AZFdTZfd5YBMpeKMu4+igR7Nx3Rd/POpIlIH7qskcEiQsnc8H7bArWH2GHl1b9u6qVr
	SmVeNN62qoYZdYqv3smnz+VVis6V5abqpgCQ8NVYK7EN22/4g+lv03fpuTiP2wzkWSenw3qXyqM
	27okIif+vRtjTT6tyXb2uJRBkNe+XrFgHh71p2iWMergVh/65B7bRucmWE0fu9xUFx6h6l3YOxP
	MGl8VrYUgCie/4jhA03zQ55jpSe0Jc7ehBz4fBGz86Jxk8eI+sLj0tA2qfyOUlciYbvQ1Q+SE2t
	aaAWlHgACT86A+utAiLa5ifOnWZ0lMmDsujvjgsUvVQ/w+1Do3UBGtHhf3QkZhYVEDF0XBKW3AU
	JDYDnHpqnSWio0Z45MxOYt6IbjKqm46LoyxOWwVbGOzG33SDUXhSapQwwW5U6Y6niMffQYELEcO
	2vfuKvY7xwoxKq+XMsdfOLBAPSpzcPxVuy5NwHxnAlVKUumGi36KvrFHHS4dYNmdpEHfyNlJB1/
	vK8uM5iQTn5rswXJxXV2yjih1tE5gxenyvLTZF8J02BCbtAZe2LBgRvEY1doh7o46Jtut62iSc2
	TTM1u8jCZbaQoqxx0aQDnes3+f7YYU0kubAw1irg1shi71fVTKJYTROL9D6CgOISSXSrn9QN+rm
	t3VyyHbJu06vw/lbwI92VoKSj
X-Received: by 2002:a05:620a:199e:b0:93e:6c4f:bdf1 with SMTP id af79cd13be357-9504d8f8568mr567702285a.17.1797618486752;
        Fri, 18 Dec 2026 10:28:06 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm703375285a.43.2026.12.18.10.28.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:06 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] NFSD: Advance flush_time and purge the file cache on netlink flush
Date: Fri, 18 Dec 2026 13:28:05 -0500
Message-ID: <20261218182805.61393-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218182805.61393-1-bugs@stellman-greene.com>
References: <20261218182805.61393-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nfsd_nl_cache_flush_doit() doesn't advance flush_time, which
nfsd4_encode_fattr4_change() reads for a V4ROOT export, and an expkey
flush leaves cached files open. Call cache_flush_and_purge(), and purge
the file cache after dropping nfsd_mutex. A netlink expkey flush then
closes cached files, as a procfs flush does.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: 70b7e3526c53 ("nfsd: add NFSD_CMD_CACHE_FLUSH netlink command")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
 fs/nfsd/nfsctl.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index b4411b253ad8..10671e57bd18 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2523,6 +2523,7 @@ int nfsd_nl_cache_flush_doit(struct sk_buff *skb, struct genl_info *info)
 {
 	struct net *net = genl_info_net(info);
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
+	bool purge_file_cache = false;
 	u32 mask = ~0U;
 
 	if (info->attrs[NFSD_A_CACHE_FLUSH_MASK])
@@ -2532,13 +2533,17 @@ int nfsd_nl_cache_flush_doit(struct sk_buff *skb, struct genl_info *info)
 
 	if ((mask & NFSD_CACHE_TYPE_SVC_EXPORT) &&
 	    nn->svc_export_cache)
-		cache_purge(nn->svc_export_cache);
+		cache_flush_and_purge(nn->svc_export_cache);
 
 	if ((mask & NFSD_CACHE_TYPE_EXPKEY) &&
-	    nn->svc_expkey_cache)
-		cache_purge(nn->svc_expkey_cache);
+	    nn->svc_expkey_cache) {
+		cache_flush_and_purge(nn->svc_expkey_cache);
+		purge_file_cache = true;
+	}
 
 	mutex_unlock(&nn->nfsd_mutex);
+	if (purge_file_cache)
+		nfsd_file_cache_purge(net);
 
 	return 0;
 }
-- 
2.53.0

