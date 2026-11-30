Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041575;
	b=UDF35dpWmdzoL/JirGbR1UiXI8z0WzPh7t4ET0uLE79acWj/RZBjSth8J0ikdBPOd1Hz
	 y3vGTgiR1qNGf9vLRG/vg+FdwLglxf5zJnH2H/5hXtEJy42yscacGw3PGvpg+VmrTXSxR
	 t6zcf1CeF3Q7HkrzMmRfQkeAGbZOAM1wP8kkpEoKDtjcu6M3MrINrFh1t8CtnRwfisClP
	 ZS8zR7pJqBpfjzaih4pkbmoz/+4Hdj3pcZlwAIN1y23GDX3j6dwxPUJtqcjCPGww2YTpd
	 MMfJwP7o1e+NLTasaGn0sbtOz+EZIoBCzysIrLnU+KOZiLkNZpWfOiDY6wWpd+LOhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041575;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=HRHBBGckELnDSRneAKS4d999/Jnhc1hx9UgzR2Z84Cs=;
	b=FyUfmdPaLstd91mEnK3QXpojxL2SUlCXuHTuceRXme4mqzbneFVhpQWIpy6Br/1gdLsf
	 nQ6c/LMcj4wIPlV8T1tR4LemFe7g7VyphF2bPPsU0GfLiBMJaCOv4a08jeNzmQU/gBbIY
	 GNfQ/crKHKk7PN2fgQfTOdPyBvZ8UOd6evyiXtnK4DQMUdR4CNVVF3tnPxV2zoEBnNIXU
	 oAPODy92EiAwVhK6sMvLeFA49FN55xKc/igZybyTZh1T6CcvngCjgzmqKXgB7RzbX//x7
	 OSdfkc+S6N+R4RlpZCWAiRWVq7Oa/+ZlAuwD8otwB2DmBbSpDT17pmUHL7nvwmGto2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mary.zone;
	spf=pass smtp.mailfrom=mary.zone;
	dkim=pass header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=zun39AgO;
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E54606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E54606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mary.zone
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mary.zone
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=zun39AgO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fh4YkUgloKBF0lA7LdWR6HfwI8SXbldPfo3J6DdcvNM=;
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041571; v=1; x=1796646371;
 b=zun39AgO44VL1l9U2OZXXFTNzSol6A84Tr+1FtVs/+NeVOriDL4wYGcC2Zx7gh2lQ8VjIdtH
 jcyungA3Z3O5qtTeXckPGua1e6AkamA5NuXvLQifAwyPLFNyuAeLjp6TA+L7R+61AGQneUuk4oL
 Pa332Px8dzRVMTwz8MsqUBg7hvhDmDt9k3xDqUNR0NBr2H4BPAXMuPI+hdqIFMFWYNfOsv4NMDN
 6vF8RSCzetnkuxHLg7Cau6WtYUoxHZGGqqrzx9TGXsxvs5gcKvvlxMpwFqTtpH3ZvL5baCQHII4
 jnx7uj+jHAV8X7/q9vrz6BNFIX1/8H2iqVUX+/IK+lTYQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 03dba98bf0d43601;
	Mon, 30 Nov 2026 12:26:10 +0000
X-Mizu-Trace-ID: 03dba98bf0d43601
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Subject: [PATCH 0/3] drm/nouveau: Support larger GPFIFO ring buffer size on
 Maxwell+
Date: Mon, 30 Nov 2026 13:26:09 +0100
Message-Id: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AtLTUXKV0MZgfO5tEEpSCe
 PdC3wHeic7m7IhyovHw7rUgyjgIlo+VleoJUTCF6RHGMGup+0Hbdd2y56pelkbr1GQ3zva8M6e
 EQbA1Zv/+59f7un6kw0PraQAAAA==
X-Change-ID: 20260109-nouveau-gpfifo-increase-da3e9a85efdd
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Mary Guillemard <mary@mary.zone>
X-Mailer: b4 0.14.3

This series increases the limit of the GPFIFO ring buffer to 32768
entries on Maxwell and later.

This allows up to 16382 entries to be used by userspace instead of
the previously 510 entries and should help having more pushbuffers in
flight.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
Mary Guillemard (3):
      drm/nouveau/chan: Store channel allocation details in nouveau_channel
      drm/nouveau: Unify GPFIFO ring buffer max count query
      drm/nouveau: Increase GPFIFO ring buffer size on Maxwell+

 drivers/gpu/drm/nouveau/nouveau_abi16.c | 37 +++++++++++++++++++++++++++------
 drivers/gpu/drm/nouveau/nouveau_chan.c  | 23 ++++++++++++--------
 drivers/gpu/drm/nouveau/nouveau_chan.h  | 19 +++++++++++++++++
 drivers/gpu/drm/nouveau/nouveau_dma.h   |  3 ---
 4 files changed, 64 insertions(+), 18 deletions(-)
---
base-commit: a3146757147e62a0385ec22d3b9006a46f9d888a
change-id: 20260109-nouveau-gpfifo-increase-da3e9a85efdd

Best regards,
-- 
Mary Guillemard <mary@mary.zone>

