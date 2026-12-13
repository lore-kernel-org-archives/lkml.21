Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125429;
	b=PyKQDvsb3DVNkDPiPKb1VHK4zsU/641t/rW32OF3UjJ0RM+/rGIf7ANuPlzEgzgwVHNK
	 4TIqMcs4EiGx4HAx1rt5nSD2XQNBo5lEfbuMQloB5fcOx3Ct1V46g+3MBKX6HB8UfVa/y
	 Fx33jeZU4uXbnytU6qVri1LWfdohQDs4Cvkl4zeV/h9ukLf0WfpGg8/UQSRQMhVxlFKmS
	 FsPUs3ea9MI+kscmEFk8LE+cvsdh57hwKJMsJOO8r2EfOglbOsHnwhiW3cDbQ4r3a7Wme
	 APxnIqVlAzUHGcXOKZ85znw81wICUJo6RSR2qNuCA6DdbpEJqSf714OZ36BB54HJRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JmnmnWV1bXEoxjH90BqgkYHaMAv+iImzWHcsKbUq73g=;
	b=IAimc2Wbuh5y5n5pK6eHEfP8d5cm2781w1X4USU197rSVXXyyi0FeKBRYTPxXXWCUdVC
	 ts5ZxGBrwVipwsvoyFeNzBt+2GRqoyWZfl199R49iyT0DnVd8IRivwIU4s7lo9DP0l5tr
	 +v8Q55nACoS9zrKPddh7uHEYR7tiATp0919hvcrHvrjmjllbajL7a6bnGvEAXY8VYooO+
	 0I4V24+Kuf/m4HUR1Zti8bNvXhFJFDx89hFgkVv788UZgzESxRkswUpOsu7wOYNSng28f
	 Cx4oelFZjMCkbJCfJZ3+kOyGD6v7fikHwGvodZMlAWFwv8Slx1oUdIDppKypCwb2DNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVnVyajL;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B22606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVnVyajL
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1031026a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125428; x=1797730228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmnmnWV1bXEoxjH90BqgkYHaMAv+iImzWHcsKbUq73g=;
        b=fVnVyajLzxDHNHpDHq4rP3wnEf13ljr7ui8hZjdGm2lBjZ9bViCv1VFDa6Y222NgNs
         skQ5ZCMBV9ys/m6P8LAyVkncL+nU0qPgAx74lDeA2B3w3MLHKq6OdaYPRcXflwFtYNvc
         I/4VjXZNo1iOpUwxC96UUI7liX732H/1cKEE1uln4SQCgI8aI4iVeomrag6AT6XVnKK2
         sbKDmdm1WRoZM1I04zhMtf2u3Yq8NgU9gdAZNVHrYz0WVhzQeUgkEpxDp/H1wXhUgzPy
         uTb1slbAkK2LkX8pEdpZx1IeJFWX371zlvCF2E1E41p8pm5CwEhwH0BvckTrNNS9HrsW
         y1nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125428; x=1797730228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmnmnWV1bXEoxjH90BqgkYHaMAv+iImzWHcsKbUq73g=;
        b=aMdw1Uw/+989oKQuaf4E6k2BRnxc6DX/Q5re/2Vovo1pnRxHLu+Zy9a7tvdtDvUJOd
         rWgM+QqxY25sStv7uF5Hf4oxviPiOCCpTPjwcxRzqqKBehJASw+5XtXoSdpeWp/oIcpp
         9u0eDgZ+8Pxo4Fc0og0X/lScJqbuOoDJFkN10BlbZVOPUFvWGqPChOKo37Fu3noDmxXz
         MZ4OSXAMKxGkbmICh2k/PHTnwf1OIqKlIsthsCs9cE/XKZpAC7dClopVqetL1LocCRq5
         4VykWUDJYW9TZEjFw/tEc2Z+unAXfjfDIB+pZ/r9w6FH9dojSvv+N7x6xLmzRCB+U2/r
         oPfg==
X-Forwarded-Encrypted: i=1; AL+hErGP+PQrn4CE4KjdsozuH02NufBX5kui5UAQw1zwMZFH4RVYK9m8D+boSHTAUVhh3o6MwGaQuU1xZKbJpio=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2gql5yvmePjSMI70pGzNW5PEOnQXRSToZjwWEdssILu5vK8ra
	PSAOW8SgPlDBtWSx3sJmLylN629nhHxhSaCddBOvPyaTM9QDkm0nchIA
X-Gm-Gg: AZFdTZez8Jk2S55XGJNMHIX2IOP5NY7z5X686ZD5jhnxn7Fy3ehsEPsMJ72QFNZzODK
	07FBlnaAglbSm6OY51NpeD1EqHQBvqUjoqS5xn0ZwLgqacsHXWlNL7i71LclwS+xyKf8Z+8WMwA
	dvTyOdorP6Ds3rhMqbCpQPpVRsS57dlL+xRwa41Y42MR+Ne3OUduz4AlCprH5RAlJU4zlbLNMGq
	01OwIncjvyRbQO7kF0P0abeod5u7bvnH0Ymhur0t3FfYcg/nOftlFDzer4ztjOqLz6SBK60LK04
	bgk+h044DAbEPL4tU+RjBGYKd4vi3bqgM58XZ2WaZmcKxdtZQWvt+WVqTcn2bJiki/ZtWogNyEP
	gSa5aaw4TfEAjcas8LHtTu5v5r26Z9kwms3VOQN4/lvjVkGciR9QpIC4QLW+XMyrlVxkGuBM208
	fF6X7UAtZQEwMOX2vl7lmzSXCfjc40LoVb70aEwqvGJvkpnMBA9N+pfkqSNP4Zap/R9kCWAQqEe
	qGPi+0CnkSpjrFKNhw3JyQ9iiMBtYny+dUQZg1KSve3+8EiwAitmUdF0ERJgws/f9DrXH9QPQAT
	m/QXB1ETzclCX9yP+nfQZYRIoxwX2JpIC+5d1VtOMTE7fNnQ4FQxXzppUCcrcBLTACbmKKd8u4j
	sOLcwwh2j+XBXcGzN4N+w2cKJGWHGdbncY1MbaSNqxBVgbqeXLfxfBAo=
X-Received: by 2002:a17:90b:568f:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b8ea02f374mr1445542a91.46.1797125427925;
        Sat, 12 Dec 2026 17:30:27 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:27 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH v4 0/2] nvmet-auth: fix use-after-free and out-of-bounds read across queues
Date: Sun, 13 Dec 2026 08:30:07 +0700
Message-ID: <20261213013009.244493-1-ihopenre@gmail.com>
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

The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
and are shared by all queues, but each queue processes AUTH_Send and
AUTH_Receive on its own.

1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
   while a Reply on another queue uses it (KASAN use-after-free read).
2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
   its challenge for SHA-256 and replies with hl=64 after another queue
   negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
   32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).

Changes in v4 (patch 2 only, patch 1 is unchanged):
- Drop the hash check on Success2. nvmet_execute_auth_receive() frees C1,
  C2 and the session key once Success1 has been sent, so Success2 reads
  none of them and a hash change after Success1 must not end the
  transaction. This reverts the Success2 part of the v2 change (Sashiko).
- When building Success1 fails, move the queue to the Failure1 step so the
  challenge values are freed and the controller is torn down, as on the
  other Failure1 paths. Before, the queue stayed in the Success1 step
  after the Failure1 was sent (Sashiko).
- Not changed: Sashiko also suggested keeping the hash per queue instead
  of in ctrl->shash_id. After this series a hash switch between Negotiate
  and Challenge only gives the queue a Challenge for the current hash,
  whose length matches its C1; nothing is read out of bounds. Moving the
  hash into the queue changes how it is shared with secure concatenation,
  so I left it for a separate change if that is preferred.
- Retested modes 1, 3, 4 and 5 of the reproducer with KASAN and lockdep
  (results below). The Success1 failure path is not
  reached by the reproducer, which cannot build a valid Reply.
v3: https://lore.kernel.org/linux-nvme/20261212190417.45849-1-ihopenre@gmail.com/

Changes in v3 (patch 1 only, patch 2 is unchanged):
- Removed sq->auth_lock. In v2 it was only ever held around
  ctrl->auth_lock, so it protected nothing on its own. The transaction
  expiry work, its only other user, now takes ctrl->auth_lock through
  sq->ctrl. sq->ctrl is valid there because the work is only armed by an
  authentication command and nvmet_sq_destroy() cancels it with
  cancel_delayed_work_sync() before it drops the controller reference.
  No caller of nvmet_sq_destroy() holds ctrl->auth_lock (Sashiko).
- Dropped Hannes' Reviewed-by from patch 1 because of this change.
v2: https://lore.kernel.org/linux-nvme/20261212154801.1981-1-ihopenre@gmail.com/

Changes in v2 (patch 2 only):
- A hash change seen on Success2 ends the transaction with Failure2
  instead of setting Failure1 and returning success (Sashiko).
- nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
  of the transaction instead of ctrl->shash_id (Sashiko).
v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/

Tested (v3) in QEMU with KASAN and lockdep (CONFIG_PROVE_LOCKING) over
nvmet-tcp on 007722b8211f. Both KASAN reports from the reproducer are
gone with the series. The in-kernel nvme-tcp host still connects with
dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
the namespace; a wrong secret is still rejected. lockdep reported
nothing in these runs. W=1 is clean.

Tested (v4) the same way with KASAN and lockdep: no report in modes 1
and 3 of the reproducer, the in-kernel host authenticates with and
without bidirectional authentication (so Success1 with C2 and Success2
are exercised) and reads and writes the namespace, a wrong secret is
rejected. W=1 is clean.

Not tested on v3: the expiry work itself (its timeout did not fire in
these runs, so lockdep has not seen it take ctrl->auth_lock), the two
Success1/Success2 cases from v2 (patch 2 is unchanged), DH groups other
than NULL, TLS, RDMA, FC and loop.

Both patches were found and drafted with the help of an AI coding
assistant; this is stated in each commit message.


Lee Seong Hyeon (2):
  nvmet-auth: serialize the controller authentication state
  nvmet-auth: fail the transaction when the hash was changed

 drivers/nvme/target/auth.c             |  2 ++
 drivers/nvme/target/core.c             |  3 ++
 drivers/nvme/target/fabrics-cmd-auth.c | 50 ++++++++++++++++++++------
 drivers/nvme/target/nvmet.h            |  4 ++-
 4 files changed, 47 insertions(+), 12 deletions(-)

-- 
2.53.0

