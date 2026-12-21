Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839586;
	b=GpDI7ltOimeZR0m+Z9cRRRBrbFXjQiFPMdGdhndQfmtWm9Ud6IyV5arFeFhwqx42OTTc
	 WfWxyraDtdhOXxY4VqQzW9jyKR7/dGKr8JWdFzSoBuu9g1weY8AnLUyEfmN97wfvlvKjB
	 t/A1fk+llvzXOwV62lKgaqJAuwit6JlSLNBehGtxjDV89LrRZG5SUYF5FNqX3RrSEzEHs
	 A7B/6iGXdtCKdlUdnY+OkyKh+K3+7bnN6Bi1TX9G4wJ+zdq0Ci7FqT5E9Iuimz139S05V
	 5AJu8XZUyQD7Zokmctjm9t+yfK4BIRivqcYNqpgZqi4XisdmoxYiQKyapiDp2gaVuBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
	b=d7+QnDFs1nS5vieZojgt4PBgANpHNgO+m92EcKT5Joyz6xEYxrpr8kv+DDa4LHwPX7xP
	 fubcwyYq3WeRA2UmdlMc4Wo+b6Fhm48tliC4ih3McWpXLLJZ3nap6pA6zlL5NyI7dwc7m
	 ewBqs+BEaeT65MIuR6g2gHf10NI215SUaDSMpkjHovjETKrmL6CrPArfkW/0WOL12D81b
	 uoEEXkMmVxEb4yHyZgIjRN/o7ba0SKf8X6pcxso4NeH6pHEYDS4cxXaSz/Ghhz0LS5NQe
	 rQjZMMwb2Qn3Y9frsNzTXAlyJt2cl4v/+v3BTHlat//JyVtW5Q7YF+TkpSZZyRiicMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LibwKelf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36916606B429
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36916606B429
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LibwKelf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693494f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839585; x=1798444385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
        b=LibwKelfDZC6SSVLFIDKCYKq25ZzZ7+C/9fGDGzAVEe31+TnJr6yyJpkri/0ofXIgZ
         Z7wi6yOSw1Sd6H+1oAbcXY0BpEZCbwvL2sgNWDhS7d96w9V0DQUrrR8X90uqmPjZVn1L
         DsznP4EyQBhoOmS/J20iIiXWjUkHz1RCYS/teNdyTHVuJpvAfZUleEWQVedpa332/nXV
         gatKk91828coAVgOKhSuw6XAx9FXhyDyMU86dIGc1HxUH38o+kMGAJp5R/HZiL/EVF2Y
         A/8Abra7V71tP7jiPPL2kUy5iogbDVoZnl5VnXbFRhSguNUXuRJvvX3lCSu7SvhEEfdp
         U5JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839585; x=1798444385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPC26Ev7woi/kOwhKC6On4dbR4a4O6iIdi9/vyEOQCI=;
        b=1nPG3M1x5lpri5MQ14l6+2+zwR7kgFcfxWVSbn4R6t+4ZDFqQKRP8BFepGPL9HTLyf
         w6u0xCgQpobF4rYN9fHycKPuJ/+3aTecz3DRWiNAhgmRdh83nVOh60nya11SUlWl0OzC
         fkkiojMoPI8/YtfOgNMRgQnJMmRAxu71juhTvn83TE1BPhPxpDBlXdAQWOuGEfvgpUEt
         5KWn2AR+tRaYnZXeVoQGASYflstNrwPetIQGQOnE7FwuEN48PVq5bSpBW2cQgL5rzkaa
         Wah6Lco4ZaiM9UlJ2cAigEgvBM86lKBCRynvas1GhCQnCyHQr2bXLpWqwXPlnv/SSktj
         lK4Q==
X-Forwarded-Encrypted: i=1; AL+hErFdn48F5mJ1PpzcKO+zDWPDNdD2l+/DcZres6Acg+Nl7/SCE7mwpFtrtX3JFeZ8KJHRimG3Re/kI8AoELk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYFr0VNLstkIhdToaKf6rnoH/C7Xl353EYFahicdRP+RwUKjUy
	4nnGlSWjKGzohNqkobdIC2DQgQEFY8VzKyCb1Wyz6iP1RJ4htLuIQm8o8/PHITL4Mxo=
X-Gm-Gg: AZFdTZeJB84ZhCXtnPMHqr4K4r0Woc+hYzhjLkzL1wGEn5xijjIWURn06fG3nP3wSXU
	5XYK2byOwXuHrJZDRhR+NgScBpXclNw8fvRuh7/aM+0tmrjb3JZ0fQkSxO8D3jC+mAbcuzGMDR4
	t5eFMvQvBZTtrMbI0zfe0XFIcIKTQsYqmS++Z2ew0TsEyo/4TG3U9BSKG0G1eMyGIfxPOP0zS8O
	ZGtZPcixMTW7TmVtBdgF1amns90nLCAcGSpqlAodenVFEGAoh3479mwsbbuyTK66CS943yku+zM
	dpRWDnMs9VeGEVuEM2V3vg86IzAVcoWEddmoAg4/fugyTfUrn77OynI16ERUM9OsRZ8fQ44jNOt
	k8ROYxDd2wIfahJ7/ONq4BekFY9f/OIyx2tOEnuyyP+P1XeT+4r2aCO3av4wFDhgtKmbaQOFKbh
	ao3zWF1hKtIWI1YMWJ9lXGaU23XHnzn24U7sQJ4CNv4xwDB7Ij+B4nrrBHoP+ImI0Xt/1Ter+BL
	GJt/wdqCawVgBJTQNpAu17hd4yCrNndFd/IFnNP8btFWHS63UD0taz9GClLuTBw7WssHS2f8R6c
	LI/9wfzL/BHLLzRxLWITK129uUR/pun1B2wHlj+h0+c6k81SLImxcjG59xMCiu0Rb+lvJOE0ZJ0
	mu7AW6l5xs/HVuu4zDcISDgqMXwSAz97Uc09/P4DodAcIbVL+4g==
X-Received: by 2002:a05:6000:40e0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4eee2c2fdf7mr8631358f8f.26.1797839584647;
        Sun, 20 Dec 2026 23:53:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 55/64] ceph: don't open sessions after a forced unmount
Date: Mon, 21 Dec 2026 08:52:00 +0100
Message-ID: <20261221075220.308494-56-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

register_session() and __open_session() refuse to open a session if
the client is fenced, but not after a forced unmount, which sets
CEPH_MOUNT_SHUTDOWN (overwriting CEPH_MOUNT_FENCE_IO).  A cap EXPORT,
for example, may then open a session while the sessions are torn down.

Check for both states.

Fixes: 48fec5d0a504 ("ceph: EIO all operations after forced umount")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dc87f1d2a925..174a30367832 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1140,7 +1140,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *s;
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+	if (ceph_sessions_torn_down(mdsc->fsc))
 		return ERR_PTR(-EIO);
 
 	if (mds >= mdsc->mdsmap->possible_max_rank)
@@ -1855,7 +1855,7 @@ static int __open_session(struct ceph_mds_client *mdsc,
 	int mstate;
 	int mds = session->s_mds;
 
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO)
+	if (ceph_sessions_torn_down(mdsc->fsc))
 		return -EIO;
 
 	/* wait for mds to go active? */
-- 
2.53.0

