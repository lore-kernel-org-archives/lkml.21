Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116034;
	b=4bCv85dg5cZX5ePDYZXb2tnaOKOPUm0znRd1jh0LKsCvzErnFrIQczZumX/CPBReQRoL
	 qNmQiqczdKt2okiSUubVlU75keP4RrlQSTE+ye3G+MmU2EYdv9TVbWiwQCyV+saF3Co3P
	 TMTuxNWnUaL2EJHzGNNaCBRt2evOpXJY+jNGdqYhksD3teOssMD9KPtlmD+3/4D9nAWza
	 O5cg3bBKrrO9yObD53+YFhXt7xEmvlesdj0bnbcRysHBASq2Fhwaltlhws4813lGCFHSD
	 Mp8gLh152TRN8C1QXkn6iOmiahQ8XEP4JNsFekmIVUA54kBNtc8u+0AT7gkUrF1oVcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
	b=bfyeoKctSyE+vpcYsjmFI6O7PCs18LGz0JoJW8bU72UHLINQoTyqY792GntDNlxy663I
	 6oWPNHah/4t7Mf8CbGw4FnSsMhWqtKINXnH8y8UIYoqjeY3aeBjAZZtFdHnS/GWIrIMjN
	 3WmR6wFuU0almCShrl71GovYrIJqDRJDFV27Egb4/msbcfvnV1cT9iAQ7q7An6xaPgz+D
	 iv5WPV1mYFqyeqebTgXs30ASfIyP5kLpXxQVnJOst9/WyHXy2komnry2iwJDM+ob/D6J8
	 t2wqZz8mj2x6f5P6PHiLAg7Ue/ryCXD0yarcm8BDnvDMyJpxrcm2uHQLaWpu7nbqowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KCo4DfvN;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC57606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC57606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KCo4DfvN
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3921416a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116033; x=1796720833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
        b=KCo4DfvNX2qgcPtH8wJg70cuxokfl8mrHAfqg0irDkijJ8TOMCxbnrTSSV8W5IHqXL
         Bthxt1HumHmL6IbNf33N0p6BVrPTeYqL5SnOhnGif4xc1N8Gqgd34rBY0n5KcufJbaky
         3TwgxRsEHNDH08WQ4tR7+fSsHcAqXtufuln8w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116033; x=1796720833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNe2RcwqklXx7FJ6QJm5hJxL0tHhip8dBnWfvAl8kmc=;
        b=FB7lfJVlsSvVCOaw0653o2HUWbJ5wugahNkSJzDqU3xCWrr4s/aRleLFOHTFtNz1oM
         zBwqVtqshgZ2LK2ghv8y13xDzfmKTBqkin/9clF66HGAIedw8BT+88H0Qek+AUxVXcAA
         lq1h5Wh8Ix2pERpA0q6v0KKfuzDe9RSzO0+YmjuDghatfCmU4z7GwuC7iSw3MMNWuJRN
         TOp/8qyIeBSN2Rr74ngeL0yDYSDLhopr8RbIjFH1TxQ2Pf/bxgEayD5QPN/+tGDHHrzc
         36iOZzgKWnK9qeoCJXpAGoJhFNOigDS0dyqh8MCZZFSdIDasJbtWsIi8Mc2rSQMF8KMV
         u+fw==
X-Forwarded-Encrypted: i=1; AL+hErEh9rqWiLLea4qwncOHXMI8u/vlMc3WQFA35/vQFEBidLbtVLu1u4ogdJJzZ9aEndM5oICEPl6taW0n3eA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SIhsHgicPIO6bDZI3np9iuCprjd8Q1zvlrNmIHKUW9f6wg9Qd
	w1SQaxJLu+mNdLfUpNKk+9f85eDWSSfdh2xAnKxyB/1PA1g0KS06mRfs0PYgmudGSw==
X-Gm-Gg: AZFdTZdXMLZbwDFADUGjo7E9BjaQ1hIZvvSGtbAkjhPBacv995HN09kGEkNibLitGnT
	hDBQ3p/xt9uIO9I/fo7y+iZqoeeunotA68wMHvH2y8UONAp6wEYQsOMER56TN32y+8ztG0Xm0Ek
	gzJDJxLuRdMbmrcz+5tYMaqsxeYTlEbNEzrhWS/sFBJvSFNRKi7QbDUj9wGBjq/vIT+Fb/TF6aa
	QWjEjODIhYPqBxe4q8uOnUjKDD1PWY7aWlUP2q7dIjBYBe55LARNst+sw6gNtDm8GWCTe3ZHwD6
	I348V8IsRVwN/rVxVvENZ7JlaEvvout/lSkz8z67B0HcwsXv8h1/X+t3v1Pv6TPFAwCfHjEJuvC
	wWvfUH8LWqYb3V/2sSH4f/adGOivy8P7cpYYcBc0LZNLlHOfDKI/Tewvt3KJLWD3wc38nVlb1Q6
	BIdxMQJAyoKTYpbLRGMkB2M31aH+7FjGDNGFX8pXswfMJb59k5Mwzp8SYqCm6ic94GIr1IpZU1h
	LwFYfhQ0bqFnGuYHpTiFJoOpjiub1ZB5eOXc378FFw84n9Jk4Ui2NwR3E5syrU/UIWys6ZlApYG
	7gP5GdTi+NzEgaAG6jvKkMoMJ5+Oq1/mvqEo32zHwhP9Bb2l+KOa8zRv9edVnOulrFKpOodpWRi
	ZWIl81VbJwvj8DvNVLW7lP66uxv67hFPQ1i5rvxg=
X-Received: by 2002:a17:90b:17cd:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b41c95b6bcmr34800299a91.43.1796116033589;
        Tue, 01 Dec 2026 01:07:13 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:13 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 0/7] zram: a set of trivial code cleanups and tweaks
Date: Tue,  1 Dec 2026 18:06:33 +0900
Message-ID: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Trivial cleanups, like allocating memory only after params
validation succeeds, dropping some goto labels, etc.  Most
of these were spotted during recent zcomp redesign work, but
were not critical to the redesign itself, so they are split
out.

Sergey Senozhatsky (7):
  zram: allocate comp only if it is supported
  zram: validate level before allocation in zstd_setup_params()
  zram: defer wb_ctl allocation in writeback_store()
  zram: remove out label in recompress_store()
  zram: create debugfs dir after register_blkdev() in zram_init()
  zram: respect 80-cols limit in zram_meta_alloc()
  zram: rename mark_idle() to mark_slots_idle()

 drivers/block/zram/backend_zstd.c | 24 ++++++-------
 drivers/block/zram/zcomp.c        | 12 +++----
 drivers/block/zram/zram_drv.c     | 57 ++++++++++++++-----------------
 3 files changed, 42 insertions(+), 51 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

