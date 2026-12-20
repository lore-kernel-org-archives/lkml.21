Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769644;
	b=mWM7xC2ILlLETMs3dJ6gNAwDlOQLi58q5P2tmKb3lZatopJs9zmDSeRi1FYJB5a9goh2
	 /R1blDdTNCkrFzizyBNoqUgcra9zkdEW5Xw+4/sD/AlwpzHNSiYj8uE5OkxijWY/Pi+NM
	 7HUkOw8dxNRuoWs1BpAOG6aGjyBMoj9hXjWHxo8gtU+aJ+aLyKqQBgJ9cRQYy19fEfSCX
	 YBpw2hQk4tpmrreuhrHabe1g0nwk+16qSj5V3EAYVarTlxy4rjI6K58gm01sWBHpPCixz
	 d3VPPa6J1yLYh+n6FJU2DDnuuLEbXsW6MxbZsgsM/+7VLmXMZTBQ/Bq8v5q58NJVWsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WR/fkiYQrrHIcu3mFokv7IOK+/7N5Fq/Ej03OTTPGgY=;
	b=lDzPrxkv9btgjzeuAXnEQryLS9K/iwsJv5daf96gBVAFkK5y4XiNN78paNvwLsO/sZF3
	 o9EQ0kq+tl0l+RLqVoHzTul/dPiRRehrAZXp1PVKZ5bNpEgRP73MNzQ/6N/db+hxWsYFY
	 Ga5yjt2AHOPn+NfRS/71qiVn5k4HXrwvTnOqoVhy3rmqnGrzVZ+GA2bkg+kvf0y44LF3D
	 ycYjX7yZA297ugnT+QY8BcbDAJV6x1vaZLF6qxbCpGGjvgAQsXkpXvx+/Y8+iqIbkRlxM
	 Ee6PKNaYASGqPU/XkfDLK2RasHScdpvxgP2auR6blMxJwkMfiZOX2Yut1Vu1hjE+Kfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=pl1VIZfu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3953606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3953606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=pl1VIZfu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso364895e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769642; x=1798374442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WR/fkiYQrrHIcu3mFokv7IOK+/7N5Fq/Ej03OTTPGgY=;
        b=pl1VIZfukh7ZndTLGCLM2LPeHXURLypGWopmxnaO3GNbwZCra3ZEmu+GfHlgtjBh4J
         RKmRUOoya0ef8cEIFFSPEeXFIH5VqYIc1iSzH+fvhtzH8bpXSm5YWWzhbAS5Vuz/5Ago
         P23SapIcrIOEzLvq+aC1ou0wem+YD9PEBpse9+PsuVxNUB+hhXyf6PCXEp4WWOoSOLv7
         2WH+5+PYDdCM9pJSesf56vxPUxCpw9fHHARYgKzyt31wuyqJbRy1Ig/2DbhDCLDqRbDk
         zZ8hGV2sfxZQfohTojK1rBdusQG66JcPRi47UvRAsVPlHH/Z3kfT9RWZ0dd+fBmNOon9
         vMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769642; x=1798374442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WR/fkiYQrrHIcu3mFokv7IOK+/7N5Fq/Ej03OTTPGgY=;
        b=vCEu6CH3pzPsX4Q6dewxmahz5xCZJItD2596IvbU5sYerHQTcfbyXz0djbFd78HJxm
         iE3WzaxmbwnqT9AU2C8F/TV7OpWu6xVC+abaNpKAY46F4ve+Uiwyehev7SoB0h6r58oT
         68mErvZMyGHsMZH9eW3+2Jh/BBaVoKdxZR8v/F+Tr6DF/jLG/xCA2TFFGmEgPTTht3Nv
         8Af8T2pqwWqpcEOLZYBpyfNQXX2+tC/72miu06nTO5EHwUMtK7BpHXO6sUakY8deWgfD
         xMu5ZaDiVJACQuXw2UB5B1m40kJcvj3DAOtnyZtvVNduQq68ZwfbbM8Ga6Y0EHIVO5Zk
         PnLQ==
X-Forwarded-Encrypted: i=1; AL+hErEAQmUzewrQiawnTNR6JbAWjeZJKEihoM8bRu4nibws+3bAFm397RhJAjM1c3lcwNDhvufwy898HFM1FpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uENcXUJZz/9TZOIvlNgY47xH8P3ou/wXvIpQmFpIDOsw5vBModo
	uSmIwDrfIxKnQg8/UOJf6z/9qGAjlvHCFZ/13ZlSPhazaX+uR4Xm5kA7b1Toz3vz6A==
X-Gm-Gg: AZFdTZeXFm8mBr5lQ4jOfFLKuRHyB99IsNR6y3rID3P5eGbvFgJxTqhCdM48B4xnhll
	QERmTqwOTU87FZzt4fT3CTLBBMO0pCORVjDcr0eb/fLJsqwLkJYqUlJ2H2s1auHtkRJYp8dQ9B8
	tKbYWde+03eOkJ3JoYPSdapNihsf2YCTkkQaudvXtZqDKBrMVPPyZGV4bnNdyoopOvFtyH3LKdP
	ZRuWFUCkB4EhGdpkvbDMe4OMWKnBXvXTxCH+FNxi0MJCK2bKAsiFNZjDGvJ8dCZh9jRfbCWTos5
	xMhrYSzZBwvcSAcd3V4nEH2D2V/EF+Vu/8H02UTkjPbZeokEFnxNs5BQyjqkiHntV0KLX5yxnEy
	qXTcIMYBOnKRExVUM1hgiMuWVJFQ2RGevrcPKwAgZo+mmJXy8a7EwGX+k9sqtzoId4dOmSuy0qR
	EGG5Zd+k759pab9qbZ9DfgOBFfK/5yh9p8V0CZEU8f1JDXBFKWx5SSArtCcYd9iHJXJUSrVI21d
	exqrE8drEDtk+Thzm7mMO9G0K+vurdXtFfDvt2rKvvPbHWtTzWaG0uclQuhV995EyCnpDzc+lb1
	Km+cSkp6wb6CERPeLhPKJrdpWQgXkY4NnO5z59ub
X-Received: by 2002:a05:600c:37c9:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdb2568c02mr63533515e9.25.1797769641678;
        Sun, 20 Dec 2026 04:27:21 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm139018455e9.7.2026.12.20.04.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:27:21 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Miroslav Cimerman <mc@raidlab.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] md/raid10: fix deadlock between resize and a failed write
Date: Sun, 20 Dec 2026 13:27:01 +0100
Message-ID: <20261220122702.238346-2-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220122702.238346-1-mykola@meshstor.io>
References: <20261220122702.238346-1-mykola@meshstor.io>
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

Resizing a raid10 array can deadlock with a write that fails on one
rdev:

  size_store()
   mddev_lock()
   update_size()
    raid10_resize()
     __bitmap_resize()
      raid10_quiesce()
       raise_barrier()    // waits until nr_pending is zero

The failed write stays in nr_pending until the superblock is updated,
and the update needs reconfig_mutex, which the resize holds.

Use freeze_array() instead, as raid1_quiesce() does. It does not wait
for writes that are queued for the superblock update. It also submits
the writes on pending_bio_list, which the next patch needs.

Reproduced on md-7.5 in a VM: one write error during a resize hangs both
the write and the resize. With this patch both complete.

Fixes: 95af587e95aa ("md/raid10: ensure device failure recorded before write request returns.")
Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
Not fixed here, raid1 already has it: the resize loses the bitmap count
of the failed write, and a later write to the same chunk can hang.

 drivers/md/raid10.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..01edde931cb0 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4093,9 +4093,9 @@ static void raid10_quiesce(struct mddev *mddev, int quiesce)
 	struct r10conf *conf = mddev->private;
 
 	if (quiesce)
-		raise_barrier(conf, 0);
+		freeze_array(conf, 0);
 	else
-		lower_barrier(conf);
+		unfreeze_array(conf);
 }
 
 static int raid10_resize(struct mddev *mddev, sector_t sectors)
-- 
2.53.0

