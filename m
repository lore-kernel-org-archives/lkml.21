Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205301;
	b=FDX+0APdr54WQDR2li4zjw5wsN8Szyx/8wZwzA54PmvVPZXRqTNNhe+kgvJInxl12JJL
	 5cn25UTwwXq1CwOn2xCaZAElrJAa27Lkfl7vEpW7qe4uDhSpwv2tihsTNRmOcNCYrTsMJ
	 3DQ2OrGugWc0yFLfpMPDumjEIQ+XX+Zw2LZC1KQIhacOJkiPPB2KvrsU1FdNBfdGu6vSc
	 JjIh7JUC37IAxv8/TSgIBxEW7Wrf5nrKN/zFUWsWwi5rgXWxOIwjgy5yFQtu0MfBZ6No/
	 RdShoB36as0IvvT+gMkXxNDbcX9OZiIJpQczaxmruC/Xd51eQb2UR7uYVMlijvIdRlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205301;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gOw+ez3FKc8BIHZHb6RmJVg5vTPgZ/hXoAJCSmb5DxU=;
	b=ptFE5A/ZJsWtQKzPxmELuSkmPmzhgAH3IDG5b/tP6b3bTMH5cUzcQ4O138UXN0tuWDCu
	 jrpFMmyiySZ5joHP+7wrku4IHYFdLrVlAdnPTbkVvOZs02b13bVcpyYrKOQddPfAEVfcr
	 JfSuA7IZc8S2tT4sbCMH48ew8X+3+FALABedogpB9DkSd8GrH0L9j7EAO5agI/ERrDx/D
	 NM3Buqix0K1QC+3b4VPotvnQ5A9H+5y8cazmsH7dESg5K47B5Yj/pogdZunXrKNm7654y
	 pwVvu+OuheHyOo2ZLRuGFO5dKugFj+dLkLj0q29bow4aV2cECDoCQRiWdqKoVdjcLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6361606A682
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6361606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117676895e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:55:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205299; x=1796810099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOw+ez3FKc8BIHZHb6RmJVg5vTPgZ/hXoAJCSmb5DxU=;
        b=OXXILUgdBCoyANXNK1rYlrFLp5FErtepuJaM4auqdz31sHcQ+UoxyOGAusozIFmRmj
         oZbo8L3N6OP88AY9xCefNM89G9E5+24heGUrutLAkiI6kzr6rzxyTTydFvYcM4pohXcy
         h+f417zqxOk6gEpBWS91lySne0Apdm3b5AR1f6QfpE1NKq4CJd9UerAcE3rP/lZ5nLLq
         a1FUX+jz0GjqHZs+SpjpM2v5hezpYtpUrgSREjdgDyu9rAxGY9Tku8K+KOlzLKijRHy7
         vlhSir1dumfnZgWh8w0rdyx34fiv6BjZ/9xflETDyOblutZVxr26T1t/9+5NNSk1TUgQ
         vX4A==
X-Forwarded-Encrypted: i=1; AL+hErG7n5IGEDyGuaaHFu5bNNjKdYPbF8RqHyZUOWPPO3UgNuMSW1BO7oUhO3+gG9SwZaA+1TK/MgYCRW8n3zI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A9hMFIx6hHaygKBhNBjl5oYgdqoIhfOPTrBuj2CGIen8qz2jp
	VMX/gJgJAjX4qNF/HHaBu+X4ENvM5FlKgijjv78V161wie0O3hZUtt28
X-Gm-Gg: AZFdTZeHs/yqXPaSFbYvk8lqmFFRd7i/nGMcbWk49+AeetfQ9IP4RhVzFWE1TTocFM9
	ELKGiPxN11wpCM7nf9QRTnNH4T9l9B9yk74JhgL5hD3v8qBjKt2iIKeF3ukUQ+bEkJ4qGu7gpsJ
	M5Li3gM4Hy57A3x81TBil0+64BrzQh1iMcE9ZKMOMoaK4+dXIkuPmNR0iix+M01BkZEMkCDDCAy
	RqmPeEDVNIhOCw+DGnXnhrA/Mnc154EIo+XJ/34Z/j2uWKxHHV5FjJcxgepgqfXdgo1s2KRvAP2
	aM6tAJ/2y+x+heMA4PhH4XgvVEsEIHywH6frKkKocf2QSeIB8yciaQlpdeSeBcXXx8y6mj/IPYk
	kqRjQBsugZXEB9SYxSzEkhHGc1dvAugMy7AZTLnDtbbwtUmZNEyesQGJxph5/0CFfXMQwuG8/54
	ybg6xe5SHZTKIZ+QB9/tEiqIS7BP0CKAOhats8bz0CaJvJGxamtp8v91oA/H3N9qke7zCX+svZT
	Grh3g2pSl4SnHUgBmuilw8wkB6700+GXoiKUAJltLr+QR6fKKe4oF8NLaJXMYLMY631o8V126Ka
	2GIaEXmzToma87oxiwmj49uHO8ozEIhQTiwGN1vYppTYlk2H8uvY46L0Scgx
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr725990395e9.9.1796205299243;
        Wed, 02 Dec 2026 01:54:59 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:54:59 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 05/10] mm, oom: thaw tasks sharing the mm with the oom victim
Date: Wed,  2 Dec 2026 10:53:58 +0100
Message-ID: <20261202095450.296675-6-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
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

From: Michal Hocko <mhocko@suse.com>

If an OOM victim shares its mm with another process, a global OOM can
panic the kernel if no other process is killable. Otherwise it can
needlessly kill further processes. Both need a victim with much memory
that the OOM reaper cannot free, such as page tables. They can happen if
the other process is frozen by the cgroup v1 freezer.

Thaw tasks that are killed because they are sharing mm with the oom
victim to address that.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/oom_kill.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 7c97f788501d..6dc9424e6a05 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -990,6 +990,7 @@ static void __oom_kill_process(struct task_struct *victim, const char *message)
 		if (unlikely(p->flags & PF_KTHREAD))
 			continue;
 		do_send_sig_info(SIGKILL, SEND_SIG_PRIV, p, PIDTYPE_TGID);
+		thaw_process(p);
 	}
 	rcu_read_unlock();
 
-- 
2.56.1

