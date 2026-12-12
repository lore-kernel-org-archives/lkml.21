Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102272;
	b=Tw9RbQ59+UvAfxVwZSX3JOk+sCspVfx5dPtVn0SpiBRbTPLL0EXCD6nfubo36q801rDt
	 HlXfx7ksApN97Wc/Oxyn77g5dr3a4n0p7DCQHjAZC5mNUSpLgg2qLKmbcvORxiL1JBP9n
	 FxP+W21hUs8xfcoXdU+qnm2OuiiSmHIbdurAbmX8DvUlbTw48f5ueuuAbnEpo/HSbP1Qu
	 65FosNfeE/RckGztT4xfKmcq0BjxUs/GTvAH7NDDgzfv6RbKG20PrjLTj94aQfYqkFJB6
	 c9Y/pQpwwvmanL7OxKxeLeJL2poWzS9LAptsKr61PmHkt0kU3eitTUZKJGnrxvXyK9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0S1IZ8VstC0IySarrMICoEB9OG2LbgX4Y0jTVBPQpeQ=;
	b=Gg3so5eFi6sa+Yav+aUTspym1wXkznFkCeSEXLGdyCvtwLMZWaa8LSN6RhAeDTZsKyCp
	 LvLHFvXRkhIrd6Y5Eybjj4nyjjJUNkqnMNixPBgUwEQTob0Xje4VcOcwtCPMYz1s30TpL
	 TrqKVJn3yeTaFaDaTvoJNr5JpESWnaPJWYouGi7eMJG5J9TsOOll25NYf/k4S8VAtmfl0
	 DJgLHYYBs45LCRTBqJqrbApGIgb0BSbX7mWkAX7siUrZp1EqmaO7VlF0/dwLiXrofMZ0V
	 UwFgg9HwtHrTyve0OWhBCVzHfp90MTOIUWiWMScswjnvqWseMrik1k03TdoU6Aj03/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdiqy6Xx;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCD6606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdiqy6Xx
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387609bc451so1667206eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102271; x=1797707071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0S1IZ8VstC0IySarrMICoEB9OG2LbgX4Y0jTVBPQpeQ=;
        b=tdiqy6XxHxQD32sgv26PU7rG9im6mi+65DIoAZ+tB3WJG321Jzg4pbkQEHGEiJet2U
         yaUgZTAsWI/b1GCI2Sniaj9HCcD8IJ3Iy06T+NrW5KjN8pvXM9hQIICiLmNqtAZoCGmb
         CXUQ8F7o6z0xGm/31S8/o/Cn6kB513ygnbZl6PCQpQQBaR8CNWeknUwqHc+z5OizdLhp
         3mmPE12m+u26z0O8a4E78xaNT2fkmrQeX5B46sOeAFxhAtDJ4GXmkeAvEcWvf0Pram54
         q8zlQ8mLPFt2Gv/CfGUAHHo4BGhP66vZSiYQxrvItZqflxow6iUoYCjW+FKZ9mPeskyO
         QOMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102271; x=1797707071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0S1IZ8VstC0IySarrMICoEB9OG2LbgX4Y0jTVBPQpeQ=;
        b=B11Kk2fsY59xKmADVKgaEdkpJy3vxLJq26dELIxr9fTBlRk0cBBC0thp4MMJwMdXie
         X/GeLPRpxFRKTs00gqcf9EKHOntaMl02/G/KaxnUXBgzJ9okeWCaevxQev8ywHi7uYE1
         KlJHLvwved6nOX0CiezTYQD+qtC4wXVDM7kY9FTfoNQI+fAjj5AWW/1BsINyBC/7pJM/
         YAmtG9gp1hjLV/pcJ7YbshhOF0lh69K9HEx3M9BmESGAKipk1LWrG4izzuAnvB7D1ZVJ
         LKjrKqb0t3w1AcNeFUYVn8sonWH/FeILN/n6grGLQ9DBgkUwnGrq2YmE7tWmQt8I/vtR
         SfaA==
X-Forwarded-Encrypted: i=1; AL+hErEtwH0SHnNDgKjhbxyp6Yagz6xv/NocOaplwN50WVdr9Qk0Gw63GagHoaq3PWUjLjmzNSzGpyIHtIKmLuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj62kTioZ7cCC5agAHJ4pOrDSFWgyvBx3NAfqG6rHnVTaYRHSC
	VS+zQHoNcsOu5dYDejDFq00LYyGfw5WkrA2Uu2VXrvjBbwFomxpdk4Ou
X-Gm-Gg: AZFdTZd08Tg965Os5tNznxZZs7tdR1Y6BJ1jxPQZUSvumPvw1ealA8b9A7pqT/7uDyH
	UmPN/BkSw8RWuoFKWWc7Sl0q6jqqU1ZY2tYPcNYmJTy7F4sYUH/jFGE3wYelLNeqlsLwBSF4Ag9
	p+unTDw0Z+npBfXrDNuh7WX5TOZbKSakEN+33V01lpGjT0VCQLfY3FZeBv0BHVDSfWJ7jYh74rR
	zzfOKSC8RhSVZ+ksLf/EIC8/R0r17O9H3suk8HkKL1g/mMtsAZ+cnhENPzntcdCuONtM8suwDxh
	UzIG/WZgypdIt80RB8TGxzr80OpN078W3zl2sm1HAg1071DxXAitkLrhg2QZEv1VQQIxEnAQBH6
	kX2Si1AjGGrbhSq1ucrdXoi5W4XBbRm/xxEAfwY/AVRPeOunzLkJLrlLMNqQEYpSZ+e/8VoGD0u
	uL/RwyAbM0cMP51yv8/1iQbFYAZ7eIx2/pchzNmE7OrpIfqQYt05RJC5BEWwFe1buB/etf+ilTT
	CTTCuofMOB5c8gLpeV6LqBULnbcuNowLgv7rjM2+Etvd9atfgqTgTzceYYZoxeGjow3eKot5ddk
	D2rlps+aUfkxEKvyt39Az4c9iw8QpAhDiQhmfaJqBuJMj1dKq1h+qLvSNjVIDmATYaJ+35y+M7b
	/dtd/T2bavHLtNXV6Ukb8ElfPV86NoXMLjVv72kRf7yg8njZYrPcKkiI=
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr3300573eec.4.1797102270710;
        Sat, 12 Dec 2026 11:04:30 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm9701414eec.23.2026.12.12.11.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:04:30 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH v3 0/2] nvmet-auth: fix use-after-free and out-of-bounds read across queues
Date: Sun, 13 Dec 2026 02:04:15 +0700
Message-ID: <20261212190417.45849-1-ihopenre@gmail.com>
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

Tested in QEMU with KASAN and lockdep (CONFIG_PROVE_LOCKING) over
nvmet-tcp on 007722b8211f. Both KASAN reports from the reproducer are
gone with the series. The in-kernel nvme-tcp host still connects with
dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
the namespace; a wrong secret is still rejected. lockdep reported
nothing in these runs. W=1 is clean.

Not tested on v3: the expiry work itself (its timeout did not fire in
these runs, so lockdep has not seen it take ctrl->auth_lock), the two
Success1/Success2 cases from v2 (patch 2 is unchanged), DH groups other
than NULL, TLS, RDMA, FC and loop.

Both patches were found and drafted with the help of an AI coding
assistant; this is stated in each commit message.

Lee Seong Hyeon (2):
  nvmet-auth: serialize the controller authentication state
  nvmet-auth: fail the transaction when the hash was changed

 drivers/nvme/target/auth.c             |  2 +
 drivers/nvme/target/core.c             |  3 ++
 drivers/nvme/target/fabrics-cmd-auth.c | 57 +++++++++++++++++++++-----
 drivers/nvme/target/nvmet.h            |  4 +-
 4 files changed, 54 insertions(+), 12 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.53.0

