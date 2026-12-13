Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178461;
	b=EitTLMFhFkhP0zQlEcXbuTcyjY5RPofoKMl0gmmlfnddoP26ojlLAQwNlzk8gyqnlkmw
	 CfctUKyYgjPwN7iyWjCEttZp5uOFlHOgEoXyhwNS1l37HDuG/BJrW0UxrgOubkWb8bnZj
	 fefnnTeBiO4n5hvl67GHLAm45JNLQEQB782pah/IOg5ZG/wn2BSV0oXNSU2q5NgPyCE4u
	 wDc6LqosNiEOMvseB3JVC9VJz2qJ9zB8+2o55ZDad22eEExfMqs4aroIpnCTBo2qKqPj/
	 X+ptwoTdgaV/WGhvd+hlO7+us+F82pfo0nY1akGMhaCAuH5a/Ls7tlNjk64x2uen0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=juq8qC84nVbIlRPb3ZRJXx3h+ngoBd7DDgyFao2JmbI=;
	b=z2eKt+bV6xpQYt9BBzSwTDOjt9F3NRoZcc0DyV7Un2eV6JW2nrRQbjU3LKnH8wTA1rxO
	 xcr0LpJpQBNNJ4kL3gAaZ6wOpp286+pp786qkOKbrAh0NPJFhyGkMMjeS4JJoAjSKwa6j
	 x8fvvEQKiNORgaUzjFM6a+7kFVjP3y0Ro5JRNnI2YLfKJ5cKTKY7Dj1PxSI/8pWePoaUP
	 4sfJE7z5walWofhCEfOEyACdYfFiR2r3SZ0/8XumZtDsUMxZ0vVhj3ZipNCfdMBomG32K
	 S/qzol4RDBsOU7tVoNC/EEmaWwzOaQiNcXNVpxNLcMP5hPn3K1lEwc30kXgAUcJ2SWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=kwaLMCes;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055EC606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055EC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=kwaLMCes
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1454080f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797178459; x=1797783259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=juq8qC84nVbIlRPb3ZRJXx3h+ngoBd7DDgyFao2JmbI=;
        b=kwaLMCesC42EQ6bpSMVUs0vdz61Z8e+wjquSYaM3vrpxvU08v3srfg7pQx9FELBzSv
         M6ol2j8EdNRSYMBDh2xEtFgZJoJWTHXEA+5Stcj5kthQXkulxnuNlVCPFvs4rKpUKUIP
         XTFFp5uG+lVUkM++SCZt7mOWENYLlvqtSB/1abX3H7gbqD5IpsNkTWdrYxOUMaSHPbBw
         wa1Z+466YOpXbrrBdAqYc5u4OM9flpKchn6j/b0E+29wlEjWkez61/J09kmTcmxtQvx8
         STDqzMyUKJiD76ekdXUNo/pvJooVsxvjYw4Rim9vRqbsjAIai/sU322k4pEgRF/Ef6vn
         JBxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178459; x=1797783259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juq8qC84nVbIlRPb3ZRJXx3h+ngoBd7DDgyFao2JmbI=;
        b=pGHHVWRAyw0jxLyvCgeVJmLD/g+PSZJm/Ve7FimYxyChVY1vF66bor6vcCzYQer87X
         taIBxJWMKpJsYgK0LVyaEUx/wMIeKFKzoKRtm0xDlUB7FqDZG7t7gpdhxmnHvDc2KC9z
         18mJOby2Xn/KKD/4EaNgACkmPcJm9TPZLAIJmOrQWDd2VD8whe4+eHkVOru269ePyDcj
         2tu5FxDyl1sC+x4H4NGiP9kDvIUu57yHXrq2Il0mf2+eNXsZmxzEMgZ68GiZkmB00xu8
         B49AEy6T2EcXbP2FP2s+5HIZr18tBLxEJhUDroKEkJMJBT12e+a1YWZ54yd2T8WIgrmC
         UHLQ==
X-Forwarded-Encrypted: i=1; AL+hErFBcU/CenTwNMlB9j6od1qezoVjwnH63IqKkCDk/CLoF6cyds3UGDqYz38AQ3tUIuHFsraSSm8clceyvzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELckEXRKbQwgT0ZVsmrHkCHk8YbiK1x2r2l2sTM9WfEtQceH+J
	IjISHx5BTsUQCgdqI5QA9k0TOQm7ITiyT5kO/RO3f90OeLufzggWPB4IHGq81REJgA==
X-Gm-Gg: AZFdTZdox0rGyrGc+LKXwQjykFhYIrnrAxHPHUxtd43VNl9raCGOw0zLvjQ6Udf1VZ2
	qfzwNK3aMRgJR0faFv787xcga9BN1Piy1BbQUWqQX4zajSVa3ZPkrBy4agDyLxhiOHVamw6093S
	Euc+7MFNo68H9uc731Xhw4XEkBxUMRTiQMAITtm0YJb9cqGf6d8tVHsaQ3EK7M8m4sVWiLAbgqG
	XcZUljsF3Ee8CNtSzWDGqqnEiMJBs/3fe2EfFazmH4x98GHhg5JGrN9hlCR+JJXsZbPPtLX7cwB
	JDgyu4kUXxBwWjyl5FSl1h/N3K1uVv92XadhcxxPoaN36O6FNcNRiRRgTDOoD7N7oXyfoIYzZXL
	uKcVO2s2Z8mgjJZkreSV00MzF0sFk9Zd6ARmg2UDSSOSVe1BO4p7fgbOFiqlqk2uEmyk68ecUvr
	NaK4y5S18JBJOEA/hiQoG6UiFT6dynOkfj8165o6yJELJjBQacZ3GO00+RsXrLH+yDtr7HK235K
	0U8RczP0z8pa4TOBoPGdPyfeHdMikyo+PFLpwyzwDyfLiXAwltuLjqu5aau5n+IFVkjc3QSpRXz
	KG0zHCTV/pF1tHUvyTbRLypdIHwtF9ymN+XOitg=
X-Received: by 2002:adf:f9d0:0:b0:4e4:878f:b094 with SMTP id ffacd0b85a97d-4e4b805bd0amr7358798f8f.14.1797178459332;
        Sun, 13 Dec 2026 08:14:19 -0800 (PST)
Received: from ai-pc ([194.158.71.76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm4601408f8f.24.2026.12.13.08.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:14:18 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Corey Hickey <bugfood-c@fatooh.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] md/md-bitmap: keep dirty bits when starting a degraded array
Date: Sun, 13 Dec 2026 17:14:04 +0100
Message-ID: <20261213161404.488349-1-mykola@meshstor.io>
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

If a raid1 or raid10 array with a bitmap loses power during writes
and is then started with one device of each mirror, the devices
re-added later can be marked in sync although they differ.

While the array is complete, events_cleared catches up with events
within seconds of writing. After the power loss the array starts with
one copy of the data, so there is nothing to resync and resync_offset
is MaxSector. bitmap_load() then drops all dirty bits: on a degraded
array it keeps them only if events_cleared differs from events, and
otherwise drops those below resync_offset. The re-add skips the
regions that were being written.

raid1 has always set MaxSector in this case; raid10 only since
commit 7cc75c4252e8 ("md/raid10: avoid resync when there is no room
for redundancy").

Remove the events_cleared check. It was added for a new or out-of-date
bitmap, whose bits are all set; these bits now stay set until the
array is complete. The missing devices need a full recovery anyway.
The cost: if the array crashes before then, the mirrors that still
have two copies are resynced in full.

Fixes: 7cc75c4252e8 ("md/raid10: avoid resync when there is no room for redundancy")
Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
7cc75c4252e8 is only in md-7.5 so far. raid1 has had the same problem
since 2.6.14. md-llbitmap does not have it.

Tested in VMs on loop devices; a power cut switches all devices to
the dm error target at once:
 - power cut during writes, start with one device per mirror, re-add
   the others; raid1 and raid10 (near, far, offset): the devices
   differ in 55 of 175 runs before the patch, in 0 of 238 after
 - the same, with dm-delay holding back the last write to the
   devices re-added later: 20 of 20 runs before, 0 of 20 after
 - raid10 created with 2 of 4 devices: still no resync, as that
   commit intends
 - mdadm test suite: same results before and after

The reproducer script is available on request. The patch and the
tests were prepared with the help of an LLM.

 drivers/md/md-bitmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/md/md-bitmap.c b/drivers/md/md-bitmap.c
index 4ba934de186c..79c903cc2a94 100644
--- a/drivers/md/md-bitmap.c
+++ b/drivers/md/md-bitmap.c
@@ -2237,8 +2237,7 @@ static int bitmap_load(struct mddev *mddev)
 	}
 	bitmap_close_sync(mddev);
 
-	if (mddev->degraded == 0
-	    || bitmap->events_cleared == mddev->events)
+	if (mddev->degraded == 0)
 		/* no need to keep dirty bits to optimise a
 		 * re-add of a missing device */
 		start = mddev->resync_offset;

base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0

