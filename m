Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141975;
	b=HHyAocCNsrgmKBRZceYk2nXdx1UrFH3djZA7zeWwJ97hOhpwqqx5aiZ741wijFrsnvzE
	 Jf7GIgLqDXh1mHmx+Cta5NA6L8+Q8bhp5R2S4kpHIj+gGX5UKA1fioZBvruD4s7tvEi1k
	 HVsSBlYtlnK+pl/ED+jt487lPl3OL1M2yBozsXV9HFxxFaoMo28S8N8+HoJggHHpbJ7GO
	 hUPkHRFzSRtcNZB+ZHY7Py9U8Aqv4RDiEXQL90/ctZ4Fo71IbPaKp1TaicDGyyHWnPjcR
	 bT4IAK88FNQrw21a7j2QUIxjy/k1UHYkBH72zmee0jyvMBXFexTHNTenr4jl7YglOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
	b=z6sbaQUN3k8g6VtOvOZrX2OcZWOIq5PunuqJuOa3hX26yPDQTuIQV2cPOJaZ+W1hlrZo
	 I4A/ZxTGSA23qDq4xBgyFaWUyd0kHCVWeV2eh+fxvVUdeXLlqi8tHYBeQZnQjjCQSbX0W
	 gXsfqx8IGhj1u3Qxc40ZUMEnvubbnrrnpoEtZEEzF7xAlTzKew4FbIdLxmPiEF8jjcCY9
	 fky7NpcC5eOpCAPmpt0AWRySLn/qLcHFWF06WsJsmGHdrHTyZH/oCnN78CZ5tWoQbUP4e
	 oI+XrDgxz8VM5+jOgAkH1174awvCLu/VeyxME7kKlPRQnRlV67icDqUDU52AgqCk4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mB3be0lM;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEC260A3838
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEC260A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mB3be0lM
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so17973679eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141974; x=1796746774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
        b=mB3be0lMU0XMDcHjpLSiwSU82+uqesHfxkwDZfqQ7/vDD4XRwOtqhDYBxdAxnJ1qoN
         aGxqwG7VYSpPxCndyxVqOjxlqQaC5CckZQ0Ln3pgm6IRjEtpMJXjJ8Pzn4i8ZcXMx+DH
         HKlp7uPqqDr30TWukh/lm0z4jFb44ejqw5uD8s6QQ/0LAU29CuR+pC6zF2+unZWfdCPh
         UKVzjjbkoZd+TmZ1zfendvngQYV9bn/vDKxmvmmXYhmJJ6hErQKUsd7ZknDyNMHwDKNN
         iH1rUQYIJAo9bZ5TWz7hiFyhuakoWrlk8F9F6qEX3zhdx5aIm6tbzGBFYFpBYQtP8ugK
         UTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141974; x=1796746774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
        b=xR63sZSitScoKIB7jEELv65EJhFIenljd1vhfwmWQlTGp5JDp3I2WR4+xpy3g5F1H3
         wLRviTpTD5H/SFe0sq9ySp3f/6oR95qZJLd4q4ihw0Y5bU+rOH7MmqV0+x5YHpt+X6cy
         IIcKeWTc4g7/SO3z0giRfIJF+H5v4E2AAi7VuUhBpeAQZQZlJTSA0ZZ5yGCYT+DW9BgO
         VhsABPJlapxxj8ZecZL5vDaENjJ5Dx4BTbhQQLTi1Ef8XaryI5y5kPLFZ4uZ9F9yCwsz
         frE+rUjKF6YZYWEWJj4Si9VAyenvnO3z/39+qXbLSp0sgtaPQ3p6rCblQyuZHpjguDTA
         lCrA==
X-Forwarded-Encrypted: i=1; AL+hErHIvF6gRk6BZYGBRqZOlvmeF8RD4twcnJrSO/sSZXlH21CcGEBrqjt+FD/rp0Gwt6Kk9tCXXT1CHNqn3cE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eQYvt7PZuuWK4htxAxyFdd8dR7aM4tPJkFLZKouStQiDZnptk
	TaQs8YPNwggN1Wa6/o4Trp7IwQzcFo9AKCRGobAIndr//p5+xXsHMkKK
X-Gm-Gg: AZFdTZeQSlYcoi1S63fPGx5LxlZe7TnrMW+VtjknFyr2i16U7jxm45/s1zIirwMrqvT
	yq5U0LaEqgHFWC84T2jaP0HcJ8n548AinvfnFu3Tj0PhhZ3EMa1XUrrse+HxqfNP9gdwHvZetBb
	021k8phmtSjCB5yv1QYTIaXYPArqSPTfZx3AC9E0Y6ydUj/Glm7YUR76bBj7Lkt3jIXS5OJZn08
	eCzAwRVt0/gZ5IRu7Htb1eerB6Ks3B7aw1KJ6n/rimGoy5l23A5qzImEqeni20+vVGB7PGhVzom
	EkkUVdISzvg+jSHbZ5DRUOVi1Vub5M/JUhUqRlhd1hSp62jC6QgnYdsaz9e9EY0/nDSenq1OXv2
	wnLK/NJt3hvFRXhkim6benW9Wn+pji1ceXLfZHbwXQf+fE8JeclP7LJG8EHmNeSABahGI1W3Di3
	JTongbaMGnsHPWbjq0oLoKI0UGiCD41rZU4XtsSVpb0PHXvIFSeoP2WiuZFIgqXZ+NvOEZ9TPaz
	3PH+aOBo3WJT/xg9WeiEvBLRqRwYMOFn6G8UtSU8sWa/BQRKmNHiCevsRvJLniyipaW5OojHaTy
	r24+CSusXgMx2/gNJRD6vxu4Xc/llkqEwJ3oHEkaC/iTh2S76Vqp/ei8+LOx21maagwQfmBtd6p
	0VBATFH0=
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39622618eec.23.1796141973282;
        Tue, 01 Dec 2026 08:19:33 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:32 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 08/17] rcutorture: Emit the version with the statistics prefix
Date: Wed,  2 Dec 2026 00:18:06 +0800
Message-ID: <20261201161815.1637481-9-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc10..397220ed7064 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3342,16 +3342,15 @@ rcu_torture_stats_print(void)
 			break;
 	} // Same for "j", for the readers in NMI.
 
-	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_cont("rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
-		rtcp,
-		rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		rcu_torture_current_version,
-		list_empty(&rcu_torture_freelist),
-		atomic_read(&n_rcu_torture_alloc),
-		atomic_read(&n_rcu_torture_alloc_fail),
-		atomic_read(&n_rcu_torture_free));
+	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+		 torture_type, TORTURE_FLAG, rtcp,
+		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
+		 rcu_torture_current_version,
+		 list_empty(&rcu_torture_freelist),
+		 atomic_read(&n_rcu_torture_alloc),
+		 atomic_read(&n_rcu_torture_alloc_fail),
+		 atomic_read(&n_rcu_torture_free));
 	pr_cont("rtmbe: %d rtmbkf: %d/%d rtbe: %ld rtbke: %ld ",
 		atomic_read(&n_rcu_torture_mberror),
 		atomic_read(&n_rcu_torture_mbchk_fail), atomic_read(&n_rcu_torture_mbchk_tries),
-- 
2.43.0

