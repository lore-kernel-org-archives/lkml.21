Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230328;
	b=bJ2tqEVV0ZvSAlacXOKHwK1t98OQpH4ZXfBp90MR9X1qy+BC/YVhH8fBD95sjPaFHafY
	 bIn1N138cZDbXZGYZ/r5ipiNLEOvfYOd3Cvt6FNDNxJwgXAom8q7Um66dnTwWGiO0UqK6
	 LzDIT/keQu5Qv2SO4HUddvvtWQLPP3rYn6hLZDVO4w4m7WOyleKG3kB80MsBy14EmI4CD
	 p9jV2rybxEpBIwILjiPYLSeLPtcVLa9hB9Rfv+EPM2NB9VsuWzZRy09Gt56//zTfkl0Zb
	 duksocAZoLxzimezuULAr2eRF+0ygb7/xOksrelvTiCeuW8w2j+MZ+okAw0/ruk3vKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230328;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=up7fjKwl0qz/RSMHIePspnN5UipsckQdZ/hvhlvX6Ls=;
	b=I/cUzV1n/4lngH68z5YIx8TgDSW2lj3b8F8U+YVBjLC3dNUyZwytb8r1wDHk5CiVXx48
	 Yg/Nxp0IMUtXoYaK8bLNRIEd76zKDqI34WR6AA+FzANX/j5CYF4RjNdG2NsBxBz9eYmMb
	 /HwHeabJAJLnAy1zNoPttVIX0o5N/qqc1rgy43nJkPIC6wiAl+cPf/IFD5ozfXFx9+zer
	 7AlIntKEzLPaqGCQKstY8LkaowfaE5xBEgZHfE/danNTTGn2jgjGB+uYjAojKTdJipznz
	 1Ft1AyKUUsae3IPncmBXQ+86X/a9kZCwFbSV/KoOh5VT79jclDR/AwQvdIHx1oagU3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HaediPid;
	arc=none smtp.remote-ip=91.218.175.160
Received: from mta0.migadu.com (out-160.mta0.migadu.com [91.218.175.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2AC606A6AA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2AC606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HaediPid
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DsTDeT8NhtLJpak3ss7JLMztbMI3qTanI5nb9oxFJvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797230324; v=1; x=1797835124;
 b=HaediPidqP2AiDDzotIh3VYkBjYrQHT4yQYxtURY8dCz6Dfv37xDbhqw4AfoBmGPz6DnDzLY
 ardAvr/Jct5wCWQYM+DD9mKUO6xymCMttFsJr2UTKwJp5HDfQ1+xGocCDtrHcbdZIhNTQeFQ99l
 gJvDmyiqwUOUA9Sb4uWDX9ww=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 87af1b486e053e20;
	Mon, 14 Dec 2026 06:38:44 +0000
X-Mizu-Trace-ID: 87af1b486e053e20
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH 0/2] scsi: avoid an RCU barrier on every SCSI host release
Date: Mon, 14 Dec 2026 01:38:35 -0500
Message-Id: <20261214-feat-scsi-host-release-barrier-v1-0-439a35c3899f@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAOuOH2sC/x3NQQqDQAxG4atI1gbMtAzYq4iL0fnVgGhJRATx7
 h26fJvv3eQwhdOnuslwquu+lZC6onFJ2wzWXJpCE6IEefOEdLCPrrzsfrBhRXLwkKw4xllibFv
 IkF8NFeRrmPT6D7r+eX5tQ4RkcAAAAA==
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Releasing a SCSI host waits for an RCU barrier, even though only hosts
that ran error handling have a callback to wait for. This makes every
host removal slower, for example an iSCSI logout or a virtio-scsi
unplug.

Patch 1 makes scsi_debug wait for its own RCU callbacks on module exit,
which it currently gets only through the host release barrier. Patch 2
calls rcu_barrier() only for hosts that queued an error handling
callback.

Removing one scsi_debug host gets 31% faster and removing sixteen
hosts in one write 33% faster.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      scsi: scsi_debug: wait for error injection RCU callbacks on exit
      scsi: core: skip rcu_barrier() for hosts that never ran error handling

 drivers/scsi/hosts.c      | 3 ++-
 drivers/scsi/scsi_debug.c | 3 +++
 drivers/scsi/scsi_error.c | 1 +
 include/scsi/scsi_host.h  | 3 +++
 4 files changed, 9 insertions(+), 1 deletion(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-scsi-host-release-barrier-d16699e1bd30

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

