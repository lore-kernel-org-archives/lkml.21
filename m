Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498134;
	b=ieJjTc5uVk43pDO9+xgd742WU9YTXrNvcNI1pRAsS+k+T9iDJdAzJYUB1FTeNoUjY9gY
	 LYsj10RLCOevVE5VlzpvsaPVP40n2wMhxhzl8n9Afruv0Ug3nH0tVCSks3cC2Ogqq4o8o
	 30nJlfjd9xq8QKE7A6Cs1RiombtlSqnH8MGgZSeVhekpsJe5LMFSBCVoloc4aIStP6xEF
	 riHyZ9OJWGPsC+tBZtmSihZxRtliPL8J/8IAMUqwnLbywwQ5U6RJPtSujK9t/eD9nrjFN
	 3SJCOlEsOS03Ioqn27hhYNKthw/2hStsHdKBqXiQg+nZvcNR2MU28FPpae8yFtRDeKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498134;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=A2R2dlGs8WLkm04v/OLi68NnFxQO9Pb2LhMi6dcP/d0=;
	b=nsGxRVE7DCLP6Wc5IDnrek6Zkb1ARcVbeRck9oQZnujnFtrlKuLaRB0HP2TUWIdIX8lb
	 goy7bzqvHiEZHBT2+If9QgiGw4dYiRmdYG8XLkPi5gELRIUZM715nGC77P2Xigg2ohHmY
	 hYjF4l8Dyp9VwKGn7P7MYZM1nhXf3Qn0MMyDQinWk5+UPAr9afFWDI/20NReAGv77XGLD
	 Eqr74mA7JJIyIDMIMKDzio1XWY0HDZBV1fITR9SXRiXWWI/6Tgucd8hLpti4Uj/bnVfxv
	 eUqVnv1YaeCXRGcugXCEPLElYN4wDC9+p+v9LmVuiz7LTF2N9lqe3wfkEbwrCsoXCvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NlfPE9nO;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E97606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E97606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NlfPE9nO
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38ab58f2d41so13655988eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498131; x=1799102931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A2R2dlGs8WLkm04v/OLi68NnFxQO9Pb2LhMi6dcP/d0=;
        b=W9WEI58TVcodiFwh2mR7xYcVfM6475W3EhrBBQHA+gT77vBQh3jhnl0EhGbyqmjT2/
         FmTaOvA4ZVPVb6Op0HQDeT/EZahtWGxodx6VlDe0tpWUnHPaCdXr3VVQ2m7PFYJG/lPr
         KvlgLRuoiiS3rQ2VN0u713/da6gez/7kxO2ZcBIT5G2dIi0jX9w/6SF030q55R9+NP9l
         OFkx5WZcFFQfFY7v4hD9HCWfyADD2/FT6FpY4AGGA/ANKkM0H8LRILMw1DqQ0S/ZTQlj
         rf9m8PlXA5aNikZvRw/nTz7NDOkAcwR5GW6W+dW2cb2IxucJ8iV7q1YPIX8o169HnOZ5
         GHwg==
X-Forwarded-Encrypted: i=1; AL+hErEHWKgQ0R6B2ZS/fL/fbOwM1246ghGmoE9OFd+vKxThaN+LQRXmYWNhuhcUxE63gf+AyhRamdF8rJ9n7M0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsXzsYf7ugGjjIR3WWy0BRuBnRmPsCUQKV9oJ0bGKjiOGG8Z2h
	P/tSmhVa5NnI39Ca23MICzvfnV5nkypI/28neTKuqPnrKpM9uulb4yZCTSAYnIVqJ3l12kI9y17
	r3MuHWHNY2pAircVJyV2ShdkvsCEvoFtkkRRgppIAu8ZmqAKM9kT/QqHUoQeFO6CLURHsxO4qTa
	MvjJV0pv1ihkQmoaQRNTXul3ojEFCHG+fiI7xg5fv2XkDx2l3DVZeGgX5beAsPkEq68v11m7s5y
	5X55j4q9rzyTtst
X-Gm-Gg: AZFdTZdm62GwjWyCfPjN3tQ12tAaMuqWrvro44JDRR41+SJUo12ZDwlZpeWSub6FXBV
	9tFrAziQs0HrtprwOnV9/XWnf9rFQl4PZGn9iT6ZvwSHP4N12MD284wPSSswxiHEEw2FPBpwkAG
	70Ia+Eak2Fr1juGKC1xY2hQd6RPUxZt75tod7tzzFbkG+FI2TRL2439rnl0foLAGsnUAIvFFbNN
	nC5DbAKDLXZO/0yWxqyd787YaRCZMyUDlfd0debKjg7l1V9ZtdxI06cM7LancLNUMxLeNSStYcN
	53fDKzR/fRU5nkqnERMebMlyzSKaynGhC3Fyr08ojJPDoEIlxrHxUMpjM+eSNeOUFiS2e9JVVMA
	ezYcXSZkusrj5BoeUdcpoI6VU7ByU/jtg1ljp6C38BZoz7PO/9qtrrIoRXrJpW6ClE4ZQj/ZwS1
	2ZkXRV1HrC0yb8bX6qSqEsa0dht95KFD+dJKM82ALif7rDjA==
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id 5a478bee46e88-38d2e62b90bmr17849154eec.24.1798498131140;
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38d3a4fa371sm317266eec.23.2026.12.28.14.48.50
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953314b4437so1117119785a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498130; x=1799102930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2R2dlGs8WLkm04v/OLi68NnFxQO9Pb2LhMi6dcP/d0=;
        b=NlfPE9nOyLaQF8bSUjVp6tIPXK/wcaCT5942/blTw6pQd+1EZIvLPHuyRfKNXlbc7E
         WGD/yM0tDpeV8eJqB79+r588OfwI5xP+dgCw/BYWvQFkBNSp3kSimM7r6Z1ESrdxNa5l
         zKWHIjd6bvtzgyiCwnCPY7iv5zI8DzfJjrlxs=
X-Forwarded-Encrypted: i=1; AL+hErEr0jtzvkh3aj8aHeUVgMWK1ReNWi6pPuOnETcVXNoCjqIArI2rYVVzKhZH0Q5zHKivgKwNrJGYuUH0OnQ=@vger.kernel.org
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr3967831285a.29.1798498129614;
        Mon, 28 Dec 2026 14:48:49 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr3967827585a.29.1798498129046;
        Mon, 28 Dec 2026 14:48:49 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:48:48 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Zack Rusin <zack.rusin@broadcom.com>
Subject: [PATCH 0/2] drm/vmwgfx: Fix disabling several legacy display units at once
Date: Mon, 28 Dec 2026 17:48:44 -0500
Message-ID: <20261228224846.1197321-1-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Disabling several legacy display units in one commit dereferences a
NULL framebuffer, e.g. when a client whose framebuffer is shown on
several units exits (patch 1). vmw_kms_check_implicit() also checks the
wrong plane states, so units can end up with different framebuffers,
after which most commits fail and lds->fb can be used after it's freed
(patch 2).

Zack Rusin (2):
  drm/vmwgfx: Fix a NULL dereference when disabling legacy display units
  drm/vmwgfx: Check the new plane states for the implicit framebuffer

 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 16 ++++++++++------
 drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c | 24 +++++++++++++++++-------
 2 files changed, 27 insertions(+), 13 deletions(-)

-- 
2.53.0

