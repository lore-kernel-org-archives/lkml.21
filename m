Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436384;
	b=2bdig8n60pyK1KbSL7vcOTPz7nE2lKgidAFxZ5GF1zDOJ/TPl5PClwOverZhcw8mM+U+
	 VfjQ0vqafwIpvqp8ss/gcQ6pmb/y4W893UQpe4OSQauYem3JawO+XPG4a4TiUUsF5eBab
	 JfX4PCCpiMQ4sakArhxdpCUAf0ibK1Y4In0wBavQ0qtOyJhCUAm0ZNYo89idGCHjWEBvz
	 gjFUZfhFdfDgPqKtPE9M/8Nt3kuCHssqX+Cw4bF8LSfXTz+0NG+7gujOrFOisqogohSF9
	 QHzEPydM8WeaxYGldZaWPTdL7dVg422y4xwqbRl3L9FDyPf0F02WrROjzGOyY8HWu8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436384;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=ARzkdxBtu+lq9PklBhsqQeHXK1SBParYtn2rO3E94Js=;
	b=YCWyHr/2EUcRuRloPuc3JDl7FZGJADwD278mL9C62+joAic6/rxYA11gB2PwtDTaj8DF
	 trY6208TvMyfUiAWEV55/2HHFT8+r2kAIyUttP4n9e9tckertwJogen3KZcrP8QLaEAVc
	 Ybaxx8uk3CVC46uQxSwl47qPpGlv2uYgthKCUvyo4UYTCSNvL0VlW6WDd23GyKDFAdGqX
	 J3aHWwP4LXwvZ7vwyEG3U0Bu1oCRsgrthaaYZ5OITgK6vuC9Zh5IO9lnibo6DWut4O6X5
	 Bokq0582jP72aX9syw0/xhYD6o1MU75zmoMS8iJIWBPDldD784jMX2tJY6CXePjAVHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=bIRUXKKQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C35606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=bIRUXKKQ
ARC-Seal: i=1; a=rsa-sha256; t=1797436353; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=N32usmCZTIw1uDOF7o0CbxvixtMf13mKY0HjuU2H0ecEpEWPKxo93FBubatnbfVZjXcUclzoAVkD/Wk9Unoe5BjlEukrnFZFvk6c3hMLFvWR7ofwjamSIPOU8jVNaLjGYq0dFBixIpgQAsUGQ/3XjSlmY0M5FvYGv3fXMO9+tGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797436353; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ARzkdxBtu+lq9PklBhsqQeHXK1SBParYtn2rO3E94Js=; 
	b=ApV2FB9Ftu9ZOj5ffQrB1CRDM59dBu9/xUm8dyQcm26ZKKcKHZYQo9Smp6m1299j4S/ru/YV/I2dFjPWxwKdaY3yonIaOI5bMeh9Qy5oZcRArQYdlLPs83vmwhzV4lgK6394g7LMhBXEwMKQXE4cRbMnsfAZYCvrOhudofPGFO8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=bIRUXKKQFgrLP29w5Qg2p9TFWMaBBMmI5fdHgF1LEbZamIKF7KNJVIX/2moMq5FNn0nn6smMrJzpWhP+EpPEHXJVrz11yTNIBNwqYP1Qb1B63VpPwnIUYhbIr8rH01UUF/h24/AoVzTg+gmzGQJipR+UJexrQt9dfa7OLF9LIyI=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=ARzkdxBtu+lq9PklBhsqQeHXK1SBParYtn2rO3E94Js=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797436352906120.68233544964141;
	Wed, 16 Dec 2026 07:52:32 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Date: Wed, 16 Dec 2026 16:51:57 +0100
Subject: [PATCH v2 2/2] drm/xe/guc: Replace direct pause_submit access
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-drm-sched-fini-race-v2-2-ca8319d70f99@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
In-Reply-To: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 kernel@collabora.com, intel-xe@lists.freedesktop.org
X-Mailer: b4 0.15.2

The pause_submit member of the DRM scheduler struct has been removed. Xe
is its only direct user outside of sched_main.c, and needs to be fixed
up.

Replace its current usage with an atomic_dec_if_positive of running,
which will decrease running from 1 to 0 but not affect the special
teardown value of -1 (which a simple atomic_set would).

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 0b231228bde8..f968b3e8a056 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2183,7 +2183,7 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 		INIT_LIST_HEAD(&q->multi_queue.link);
 		mutex_lock(&group->list_lock);
 		if (group->stopped)
-			WRITE_ONCE(q->guc->sched.base.pause_submit, true);
+			atomic_dec_if_positive(&q->guc->sched.base.running);
 		list_add_tail(&q->multi_queue.link, &group->list);
 		mutex_unlock(&group->list_lock);
 	}

-- 
2.56.1

