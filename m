Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220834;
	b=bE8YQyMfwGDpYKxg6f/J4ppRe91gH3qaaBC/M4poTAeZAIVwg/F9+lkEoYbljySgixdX
	 K5yfIr0964tiVYTXztHmtA0SVcSnC3QTxOLYxJBFm5fN391Au77WK6cMREZQr8JldTtDg
	 RBGtXHETsFrZZDV7jy6vCtRLSb3H54QlSICwt/AcopMsKpTak6vd8sdNE2KbfDNAgSpks
	 fPhxDSL2NIcTCTXA5qnOgYfksl5MLUsAHo9EIJG5mf7pQledS+NImG7i4AalAW7CaYvKc
	 Yz63OeHqb0VUY2bZZmXs9Q8mkDLiO7IUvxXlcJz1M6DKiZ/TaO0f7LTPmVWjsy0nE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
	b=rIP9nFuZflyqbL8ZUCkqbPLhJvqoMtkh4eS7/OwQqOo0yMoQhOiZmr3Hk7JGW4QTQqJG
	 5PSAHQAuuA5uEOJBtGWUL7qCVPT/jebeCWXAwHZH82+hmqyij2/eOeHUADROW8T9m/ZG3
	 T+kt19EhBU42JUyrBSBPspWesPeoH0auCcI/t5jDu58vxd503Fc92GwAAqIKqexr6HrCn
	 bi6qo0JlQ3JOD4KGbQFotQqXK/IZ7+BPmwhb5kYnICUnd5nFsMa1gpx4Zgkt8iME+RqIE
	 zwmYDUqEsuJW5Nr1yeN678jamb3DRaW/btySebWkCkIJmDCTjRW0/ZyhpfrOMqPk2uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BBMewTli;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C49606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C49606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BBMewTli
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efdb556955so1860980f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220832; x=1798825632; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=BBMewTlizsaFMmb7WiJYDw9EI8xHHi3U5PUHzo9xg8lr5SeOfEJnwFpGQSGuFYKzzL
         4ZFDIWcLIgY/EzxcBx6Mch+x0yDikobBWYfHbGCR/BGuxqs3cPzQHCjBz+FDGGAl/Eh0
         NRCvkmWzsm7YAIAkfIqMXcC3dakZ7cy441K3nEC53wZqEIPgsCfyWgHUtt1gU0cRLqmi
         znnbCQv/tGvnFj67jutA2PqttWqYAoHIzP/Xb6C5cARnKHiRwqjTzoxe65UQrhUgwOtW
         RIRkjKKqIvRpYJNmwzEvHuVBNWXNoR1vcxmcax75zBg+oYW13ORTaN/9X9TA07Cr5may
         2rDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220832; x=1798825632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=rg1amoAXopDHARb/7ZNnXotXjILQ85AD6r+LuVF8g89oWdZo1+x/8G/Vxf9U6skyyY
         zsesIt1l/fwc5rUN7lrjLPIrqoUCuJrPgG+ZnReb7+pNmcy9LMR1Xs/EN9Eiwhf7WgVB
         LQjQQTDvNpGBawQA3d63zRbtP9oGyy/QzRvixdbiZ2Fd8avSd/o/AAq/Pfn+gInDQQH5
         vESN55rtubuE7ecKgbACaxykj9WCLzObZyj9xouxFHhGJG76JygRwwS79kNbIYGDI8rE
         FFvUBB6nlgIc30TjQPUJAinNgIcH81thoogG37dDz1C13b0JTKcEyXxmZWM4MH7CSrBX
         sLjg==
X-Forwarded-Encrypted: i=1; AL+hErGcqHmbxzhTnTU4uupf921AXfxbH1pe/8qmYN9GXOnHtDjLvx3aeLlyfuzbD/ioCNg4DIvvdYb7meZpZLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd7cF05jB2C7JLqAFo4avty7zx23z0L5Ex1YTecYS+wpQ6hVNb
	mm/p2wfC3CYaHDnL4ga3Kk6rSEBcQVP2HVWhiAjqihXUmKk/fCwbNanryUtGUIqCgEk=
X-Gm-Gg: AZFdTZf5s8VP/msb2x72QUJDKGqwaF7XKETFLNLCvpK4iG2jci19tQoKACOL+rQ0g2/
	kYw5lDuEI0b1khWKIyFxlTzyZvb2Rs0i4o75cdgtJWYwQ2rbdRsriy45jLru+9gCHA9ROUxC1fM
	SBObEkcrG6MybCc0CdQqfk313FYVCXKdrBGYa5wsOHoh0Ee2hJ5Ns1nL0wR735Tv+mWkFl0eC8v
	72eBRDqXYqe54auIvRdG38nUNcaq5ucECN4OJxi5VjLE0LG0t2aQIRf81C2ezDVvtuXyk0YAQvX
	hWpWZhpVuM2LwXXocol4IfKd9fdF8pLo+JjZFwubfCgcSb5kGH1RlIRWetom0/gfrl3slNKWoy5
	6kTcpPC95QsCxHm8tqw34lcMyYdvmcbbBqsLdBH/2O9uuy8zy74vjGNklnHKsQeinfBfIbAg/T6
	fQOhGF3C/gFLNnvDrgipoCJTX6bXpO5BWUnL+FCs2PQmu2lmypUeuGwb97qh5fNBF2FHvTf0ddl
	B94N3rzYOuwR9+wRSKhjq/3qjL1i9D/fWveWr37f6oO1nSPYKJ38VqdEvI/GwxN5UOGZN6uLAGU
	4Ty6tmVBpLY/XwhGBKlMatqjc8NNop/xrlbtabPPR+PpE8vqxoSkEeUEF+agOJc7g5muutax8q+
	nesQmoC79eYV9mFw29lKquNQ/Sy7KnxVqSekv5J/Bfl0=
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr220896025e9.26.1798220831604;
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm523576015e9.7.2026.12.25.09.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:10 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 5/9] dm-zero: report the target as a hole with SEEK_DATA
 and SEEK_HOLE
Message-ID: <91d7d2d276fde0174e6ab57785ab632d20f0879d.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

The zero target reads as zeroes and has no storage, but lseek() on a
device that contains it reports its range as data.

Implement ->seek_hole_data(): SEEK_DATA finds no data, and SEEK_HOLE
finds a hole at the given offset. Writes are dropped, so a range still
reads as zeroes after a completed write.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-zero.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-zero.c b/drivers/md/dm-zero.c
index 9a0bb623e823..edfd0b857468 100644
--- a/drivers/md/dm-zero.c
+++ b/drivers/md/dm-zero.c
@@ -59,6 +59,13 @@ static int zero_map(struct dm_target *ti, struct bio *bio)
 	return DM_MAPIO_SUBMITTED;
 }
 
+/* Reads return zeroes and nothing is stored: the whole target is a hole. */
+static loff_t zero_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	return whence == SEEK_DATA ? LLONG_MAX : offset;
+}
+
 static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 {
 	limits->max_hw_discard_sectors = UINT_MAX;
@@ -67,12 +74,13 @@ static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 
 static struct target_type zero_target = {
 	.name   = "zero",
-	.version = {1, 2, 0},
+	.version = {1, 3, 0},
 	.features = DM_TARGET_NOWAIT,
 	.module = THIS_MODULE,
 	.ctr    = zero_ctr,
 	.map    = zero_map,
 	.io_hints = zero_io_hints,
+	.seek_hole_data = zero_seek_hole_data,
 };
 module_dm(zero);
 
-- 
2.53.0

