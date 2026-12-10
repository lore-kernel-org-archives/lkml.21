Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872454;
	b=J0ScfZaa9abmpFGF4QkRZOEco3VGUiQJhaLN7Zne14SuJOJRv9l5YokjB2qaYPJanwRM
	 QoqhUHjVijom7jEjga3Ir353DHOVBxjG4LKd513MWSnkw9ArYzv8NNOSRMnWvnsix998B
	 tYcdmRTXiE18PPFwcXT8viBxIvW9bPrNcfsrXeeehNCtYGGD+NLFRY8apO4A/FoRTHGkC
	 IGSVk/Q0w1gEsi8uFARnYDtgAsEMwRLETLL6C3eeB7UK3WoDwh0UEgswAkTeAHLOyOpGS
	 PGWWOCziXFvEW3RKu6ZTuIOHveMaNUCk3jH6wa7zFzB+sMxgLZLaXMA3lt+b6/+9pOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OAA5vvIz/kKdDmPKpU1jSlywjcjekCi1YfNDwg9Frj8=;
	b=5F0E4lDAphQnOSdaLytuIhUWha94OTkyEX4/RU7HMlCGmL0hOKX4uFmGq7M0JvzZZ+lv
	 oVyWwd0iDcnpzPMHNrT8v0LlzjC91qmTr9KoO5KyGe2J5nWdmsA62oIll2hbkWNhlXIQ7
	 BWXAEbpfe/uAk+c60OV7sQHqdtQkYnhX9ABt/4diASvzYf3ijm0LY1jqTR+oRIk2RNuHT
	 dlEACz19rXuYtnUenmga64kQt1nmQfbr9aqE1Pgjgv9j+VS9FpUmCFJ+jZJbQOozooUO7
	 MSEAP54u1w9iDraMYROuiZ/D2oRPtwsp9LhuHqJrOamXcEdMvtcuCmo+Sn9/8D6ybwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Lf7N4yTS;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2928B606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2928B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Lf7N4yTS
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e5a699464so17479651cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872453; x=1797477253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAA5vvIz/kKdDmPKpU1jSlywjcjekCi1YfNDwg9Frj8=;
        b=Lf7N4yTSq5E7MJPzNkol+ZOw2kuuwGNLMWwqJjd60a8U4DrwegTmbM/fIoVjfkHW9e
         qWEM4TJo7chEBwPRzUhYisZsnLkNlsHAJlzVh181RABHPtQ2cnV0TT3DV6IzOX/QBrKn
         ryJljk9ignvvVyXsqLyCHDtPTeLo7FScpDjhuYhuT0Mmyzix8eodG3Z4sbZ9fYD6A/hS
         xKp0GFbMknGhPB6iB2o8Wm4TagOV+tTOtPxRLWdntjDCfJ5jmfN0VYgAuLy1Gn6o5eZE
         9US7ik4WCVFy7l7DobvISj/OI9WR3tER7Bcrdnk2EG3kzQPDnDmIJ1X6BM8XJ2WZVBeP
         ePAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872453; x=1797477253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAA5vvIz/kKdDmPKpU1jSlywjcjekCi1YfNDwg9Frj8=;
        b=SOapHxmS4PqAoLDcV/K2sm7iLXzwoP81Ig0pE2Fgdk/+qS9PJjTFQw6bqb5L7sIUJo
         3oD+4F4tNdrfI2Z5FWHVqNyF1Yclgzi84B2qArNfaDc87zIKgheSQrPU18MTDJZAQ4vv
         eDZh3zPJL8xOHOoSpo1YSoWdk+I0WQcN0Hcf+GY9nLDBk0OyE1mK/LiwQ9I/FbPZ2gj0
         +T6dVLoUb/0P39VhpkqsWPYietYHrOaEpzrGZMMadJXJKi5VRyyE2Y3G8gmoaXwEwnkB
         sDB31NV8vZVlhKhN/WTvBEElGHs/D9yRaabRfCxJCr3yzHBj/+pdFTbgZCUstdu3O90I
         mMJg==
X-Gm-Message-State: APuU4Z+lvB44dDGef8aPHYNRa3THCzbzjofpEjuTDHMRliblc6r2gmig
	e/TxN6cvXX2JeZW8FhFa9a/sdpN6WIavqhJK5vOrg2LRn5Peheg8Snkd3xKMHS862D8=
X-Gm-Gg: AZFdTZfQlu2ITDaU0RLXkOAfLPBwrq87drR/Lqpvm1jfNkdDawVf1391odq+yRv0brS
	vfSWpRLzf/3bd70t+ifDdww0sfVGq1APrIJTdDN2Eud35822XsjOA+tUlHA9plhUIIr64d2n9TI
	Ywg0gQo5IfyxsM+1pWpS4IB5neRNAz/wPpcNEVR4Bx8vuuWHQ9X7g+082ImFD1SEE/gGFIRZcXd
	i75H+Sr2QIydMyC2LPISa8lzMlcrJSejNiJ+uBp2Ln41RfcEsyMcxmP2pR6EH/nmgOBhlBtr0gp
	e+tj9eZZ7Lew3Fl7QteoddRo7M+kd/XrQ48XyF5Q2ZdQ/0joPM8YczE0/uweaCtQpZtEMsRFBTV
	G5pOP0DxLpLqiL/+2u2W7oz1nJDi5EQrRmDwBqgmjKeehlz4h6lE9lSpsQT4baRs6teolUowTqR
	QcX8uOWqWlKEi6DovyT8M44uzb0AxzrkeSnGCxUnJerPa6Iy8IZEfptIF853O/ELE7i4EuOhqkj
	7j772IqzskPHgaFMzNVLsM8AnqbF192bwJ5yqeOFcrfXgisjq46RjON/EH0zipM3adT2Y52owG+
	uNNi0RL5k0Q1JZWQp1H/fc/8LApt2ZUyRJe7dzo6GTJJBhrOSkJN322Jy+FUD+iM4lxrLlJRjg8
	7ByDrrTj3Y0D00AIj/9FJmphi9E1V
X-Received: by 2002:a05:622a:138d:b0:55d:30e6:8d8e with SMTP id d75a77b69052e-55e7da704e6mr75452261cf.62.1796872453224;
        Wed, 09 Dec 2026 19:14:13 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:12 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 03/10] mm/madvise: use the PMD softleaf validity helper
Date: Wed,  9 Dec 2026 22:13:56 -0500
Message-ID: <20261210031403.3567263-4-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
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

A non-present huge PMD must contain a software leaf type supported at
PMD level. The open-coded check names the currently supported migration
and device-private entries instead of expressing that invariant.

Use pmd_is_valid_softleaf() so the validation follows the central
definition of valid PMD softleaf entries.

No functional change intended.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index c45a4945499e..e15d241f646f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -463,8 +463,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 
 		orig_pmd = *pmd;
 		if (unlikely(!pmd_present(orig_pmd))) {
-			VM_WARN_ON_ONCE(!pmd_is_migration_entry(orig_pmd) &&
-					!pmd_is_device_private_entry(orig_pmd));
+			VM_WARN_ON_ONCE(!pmd_is_valid_softleaf(orig_pmd));
 			goto huge_unlock;
 		}
 
-- 
2.56.1

