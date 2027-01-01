Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835995;
	b=MnaWFeAV5XXP4gwTmXc0pC2NZyJ+TpJeTVBwNc7moBgUBMQsQq1VtYpaZFjUdHy34xH9
	 biIY2wL60E9rrzMYQNhHOhdefGYHb7mIFogzypKDnWGLqHJDrfxz7ILuqkK/vj+jGeL4+
	 GEXuRYDan9H8+thZTVdDxXxGUn3ZMPPng82xrmC/NRKYQd4iNPrSpswaE92BYF+KuuvEr
	 l07y1v6FxPU08fi1D3Xmp6F9ykRcJmXmgWbd/8k5v5YOmWaDbO0czeQewcGo4L4otsakP
	 KEOaVxUdKAZYnTbqlq+IyohpZyjwN1NBSRbBe8nCCytL7ZTu8UX40WtHhdk0tPKDrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
	b=VDyE3f5hLOfYKckYhwRaBA9GeQOfs1i7SLOze/UmysKA3Kdw8U4z9NJ/Mi3nkP4xOzqU
	 Zjvni4OcRWHKzcO0oRcSO0jpzwco356NpN/PVAdAKNH/kLhH5sKIOf/FKbB12k9ULKKQr
	 obqGpNALxZh3q/z6poiPNWWAGuP8Lvlj1Tj+i+vF8Ye/STb9vxzAXcLYXAkge0wW3o8G6
	 qt8kka4yWmkcwhACK3tLBfhskD9jjzEZO6duX0AzUmJTWfzyYvyDxN78sN1d4habNd8Sd
	 nugHu9TobFU2FWAoxWYrI+nJpBbyxmoe5DG/A6hfe93d7Oi3BhBt53jE0ORx2m02OCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zomp.com;
	spf=pass smtp.mailfrom=zomp.com;
	dkim=pass header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=SKYR21M4;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593FB606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593FB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zomp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zomp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=SKYR21M4
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952e8420bdbso946353085a.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798835994; x=1799440794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
        b=SKYR21M4ssMDHedwTz2oBXSrGPRXzOCHJhLCNEtnfHwvH091MGUcjMQISORZpQ8FOF
         MjrV3uYbrIMov8p/lI6A5xQoztoVmAPa5yLmO1DNL+LY2QmAv7AsUUy0i4tsBwBHIN8l
         dXSp1daTXJ9rbLp78exNL+PaxlSM+gLYaWSeuI7mc/f8+pqVIOZ1C1Ns7s/L0Gnvi/cW
         pUTdFUj5ri1iSr506gUFede8HGTRaEm1uCA7dd0/LD+CE/qhYGWWeweYfapPoIL1DiQ0
         GOWnt/ReixMGT7g5Lo8/+nqwoEgZ+bb2NWv4nR4bh2fhfsCtxj2Iuv6RYDM14dvf6vwt
         8HVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835994; x=1799440794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
        b=zGicQD63nWVrbq2Csqa6TekywYX5W3rpZ5E4L5ZyL8rplEctyL9YoTNjJszFSIIcn+
         DK13O46e7Ab8vy6IVt4/x6lJ00sUg9YeC8uMOy7J7v0PNnPJCrDX+P4uCgIa2DSQZ9St
         JjDb2a/Z338X1VOOPWdmCdkBHbxom00yC0+3CSZGonMn6XusGGBIWl0I6Q+BxeVtCBWO
         Bj9VINEL/10cddvq9HiT0HAbTaIo1fDS1CgIV1FKGSZHokmZHnCqPcEIWu3Qswk7FpcM
         VfoKoGi0KkqQBlWwnPAO3BzU/4yOerm0hkDd1p1/Th+bx+zO85PebNk4Uxl690At0IDt
         5/HA==
X-Forwarded-Encrypted: i=1; AL+hErEeQGvatCbWYMQh6AdYrck4alihG8KiWaWOfN3SaIxAUhh13PDsuBoJnlN3k6knUA2WF5dcPscISCKYG1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+EewuBLtEntuRjgvtVajd1vFDB7vBBwBjXvziyFbcGxN8c5y7
	zFR4DWPizVBpsBtjq5Qae1LvuAZM6gH45cgsaE7/daU2fCx7izJMcVebYjwSigGOrPipLxV+2w3
	iR4Uahis=
X-Gm-Gg: AZFdTZf3C2LtmbVsgZ/SCVk6u9MUZS3O+84zK3jghwZvCcR61Tagx2ONI0UER9eKdgE
	GEDYz45oKNTudHh03020Mw+EFSPf0gXf2nok4nSjwoNtInovaLo6qAloit5MpssjemCIGwOhvP4
	Wu6AxjdbmtHQZ2LCHpeiERZtEZSKY17/PH2GK2cPhP+QcMw0D+PTzOmr9o3kXQlzmFph7i+yoBJ
	gilkaR9fvnHuf7/c37NTGGtFQIlNUR/msz9+iw+kw6eOFOM3C6DQh0qdJUxl5B5QwXAR0NFGZ5n
	VvYxD2CkbgYhyOVWzXCva29EXf71tM66B5KKmBHmp+GRne7Bp4lH7IsYuurA/gwao196gHXs8B4
	cSiKF4BEuUIenTy+J06SWhNUkzOqnPBM2ntUwq84SkkefDeVz+eEwPUhVU77eKoIJiOKJclfP64
	D5oP+zcizGgxOG67dJLMzWSsbb97VIGSsNl+xz0/ih13td0xdCHFJTF/gz64tJqLSW09XmH5Iri
	LBaieCw9wQSRaYQLqvGX1KmDixf0d3ll6ND1BaibT5acWu3f6U3cPBiabO6GgSPWhdRWmupnpHB
	CtXx+VXyNwmKrJJu22KEDiYyZpHj3y7bUaIuZWnLiNyO/3KhHyQb54SW9otb/30HEqoZz9Hxtwv
	amqUKnNPHI8GAUw2xv3yqQFEgnRiO0vnP59nOkVxBt8YYhLCagEPDVqIpokaD88yQhn3YwkqxSp
	T8lk+ZJhjdqklW
X-Received: by 2002:a05:620a:4456:b0:96a:37fa:75e1 with SMTP id af79cd13be357-96a37fa7998mr1922447185a.27.1798835994219;
        Fri, 01 Jan 2027 12:39:54 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net (bras-base-toroon0648w-grc-95-70-49-188-60.dsl.bell.ca. [70.49.188.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm3094622485a.16.2027.01.01.12.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:39:53 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: Sebastian Salmhofer <sebastian.salmhofer@salmtek.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	jjohnson@kernel.org
Cc: Christopher Griffin <christophergriffin05@gmail.com>,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: flush REO queue extension descriptors before freeing the qdesc
Date: Fri,  1 Jan 2027 15:39:31 -0500
Message-ID: <20270101203931.191360-1-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <376dbf6f-ecda-49ca-a7c0-af2a4077e945@salmtek.com>
References: <376dbf6f-ecda-49ca-a7c0-af2a4077e945@salmtek.com>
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

Independent reproduction on a host without an IOMMU, where the late
writes land in freed memory, and a data point on the open question
about FLUSH_QUEUE_1K_DESC.

QCN9274 hw2.0 PCI WLAN.WBE.1.4-01734-QCAHKSWPL_SILICONZ-1 on an
IPQ9574 board (TP-Link Archer GE800), OpenWrt, backports 7.2. After a
few days of normal use we got a kmalloc-2k oops. With
slub_debug=FZPU,kmalloc-2k it was caught as "Poison overwritten" at
0x100-0x1ff of a freed object: "94 ef be bd 00 ..." at 0x100 and
"94 ef be cd 00 ..." at 0x180, the headers qdesc_setup writes for
ext_desc[1] and ext_desc[2].

To measure it, I kept each retired qdesc DMA-mapped for 30 s, filled
with a poison pattern, and logged any 128-byte line that changed.
Load: one station deauthenticated every 20 s, with large ICMP echo
replies in between to generate uplink aggregates.

- stock (single flush with FLUSH_QUEUE_1K_DESC): 2 of ~1500 retired
  qdescs written to, 2.5 s to 12.6 s after the FLUSH_CACHE status.
  One got 0x100 and 0x180, then 0x200 in a later burst; the other got
  0x200-0x300 and 0x400-0x580. Never 0x000 or 0x080.
- this patch as posted (per-line flushes, flag kept on the base
  flush): 0 of ~2000, 135 deauth cycles, no FLUSH_CACHE send failures.
- per-line flushes with the flag dropped from the base flush (the
  pre-b706fb4e580b sequence): 0 of ~2300.

So on WBE.1.4 no late writes were seen with either variant; the flag
made no visible difference.

Christopher's patch [1] looks like the same problem and holds the
buffer for 5 s instead. The latest write here came 12.6 s after the
flush status, so that hold would not have covered it. The per-line
flush may also answer the question there about a sequence that covers
the extension descriptors.

The test code and this report were prepared with Claude, an AI
assistant.

[1] https://lore.kernel.org/r/20261207-b235-reoq-v1-1-464bd0e2ff6a@gmail.com

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.4-01734-QCAHKSWPL_SILICONZ-1
Tested-by: Victor Irzak <victor.irzak@zomp.com>
