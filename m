Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514074;
	b=F6Vf4lglqJ6q658N4v5OG2gg25Pzzsyq/r/mCB8dPQ/GHgnioAU8uE7nYHr6kXMcCRUc
	 WiqvkjPB1gelQj1EnpS3HUNpOc9hnWW5Z2dR3srNiOyMYw75CcHwvzxbPr07H2SmvFals
	 uFMcotx39YNl28ZkomM+z2jcU8JEhJhCxNaMQgPyIeyuG0oesHm3I6zAQxrxwRL7wASF1
	 5xsFomeVLcNUN7e0z+VavHPgmEM58BWMlewtZdqBpyLZv5lU35/E1zz9Ls0dnluUYSB3r
	 fnXpQKSExKZ3x9x7VdHMlCBS4lg40Qp49ayqKw4S5CDI3Rjhi5KJqtnSewZgDwHcXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
	b=uDivsLs+/4QUmlRxFAFHSBOSAuRW8j9CK3U/mSHdlXymgFT9FXM/2ZkkKqVv/y1FPZqe
	 5DKBkOtWNTCw2iEBgtFtJu7XZhFsh9UiIs7vsfjzfdgbK1Mu7Rj+CsOLoJyHNV9+LosZI
	 zRPIXbvrOkXafAT+eGQkyhKzfyUEDOtPtxDhihAlR7XXIbVP9GHqReQZFt5eCxMz/5KbM
	 u+zQbxo3w6AH+wdLQXCGxcMnrnJrzBADLlZouaE9rGKkiGtigP03XzqhWS9dzS4XBiR/R
	 RZ97M2VDMrfXTiZXW2cxyjXmrPqr20bJl+0iDKPy9pTAXg2Ti8G0aQPb08QoActCNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc94JMex;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2600606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2600606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc94JMex
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b586179dso3187170a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514073; x=1799118873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
        b=Oc94JMexqx9AbVr4os9JPY0NPuugrOMfANtppd+wd2rDZ4jrUbKlZ7SD95Yiv5ZLIp
         avrppUjFPT25h0MJ0liy1tIQQW+M+s6/3WNbQkFtMuttP1wbMw8TQfxkWhwQrri4tOuB
         yNN7hFM7RDVrZY1V8+EOiKwA2ZN5m9X8sLYLWfqXLSgJlRxVUejdt2WoBnXwsc1Oijnk
         qMaQAp8YVXxI64S1lZw2Z9+Vp1i5DKKolLwwMl5w2eZJ4F5U52VGUgUtl3UHFZZpmV7R
         X/JpUkXe3KTh72tn4Fxlo1Lm58IdVzilqbRn1e0IhBptuDto0o3lMT/cH1lqVa4iaUzE
         qv+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514073; x=1799118873;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIP5lFs1V+DMI2ueUAyJrpFnq1bl6k0rTOOGQGuyQ/8=;
        b=Ew19D7wXTiIs28mJ13E6Z0Kru7hE+tgUGts2v9sznZG7Ue+CjCERlI4+ksZddryrBD
         VtTw0vVmHX0rwrgZp5VvfHrvhZwT989FcWuSQK8kxTjh4HdPLNt9cORb8DAmVVkVA3t4
         P9od233uTWDf90V/5+gXsFlDukqZlTomgYbwi0CBvdTRMcc+TMB0rs0rO/BejYko4VJ6
         pbKUxoS3RKAxNBpC3/OqExsssevLS0Myg27RBCwPMB9lKA0cJ+6yBdTETmK+iYOD4NtN
         /wTIjdIXMwkSMZa3/dc1MbOqpJKGS+1rQnNqYoy+uGMxDz8IzAOh9LtkFVDAGM13osd1
         58Mg==
X-Forwarded-Encrypted: i=1; AL+hErFQ2U6926dDNN16Ev7V3khsbkXI0i4cZxWcPl4v/wU45gWPh72yFlRUaL16u8qYHfqrZT9rCduoRHvCpi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl4l8ttqAMCfcL42+K87fDK+U0qEZC0AObn4FBj7KNVgtFLx2g
	OGiIzeTzMYH3swYPgCILCnZVFT5ihTpBoZWx1EGq/5pxgzZHb5LsNZBW
X-Gm-Gg: AZFdTZdXnG3ObzGZ9NO+ED9ASqbFml8oYQNxWtUcZUAXVb82XwhS4CETZmz6YZChC5e
	IRNrGU4wr9QPZqz/iChqkpkh8jufJwKrjQjOQzkPGAX28sFOpCUpKuAYbnsdi88pUZOhub65q/0
	R8sTr0RnDUbPQSANKt4PIlCBrUznkX27dsnChBvo8VU8uayLIuOGFOaYsU2H6zX6gq6O1qgKzJm
	r/3heAHe4HStF2i1VLqfpnmR/9gP/yxfGinltQznNL6zarn/XO4OUb6XzoTPKNyR/ZARGX2tLYW
	Rt1CzIQNObS2FI6FNt/Qrh8rm7W0jsewBNY8VUiNDta79Mli3DhIn8u8AO1Ecm6h6qPh5Ke70vg
	BkcCBb9C1x9GrmsQm0tH1Lui+4OgjDI9AOADvAnR+h2v/74cduHSfph9QJLfHOSxwW4tvJMy14z
	gvcfO12p5uTiuC0HGRMrW0bz8KqQ+bQSZ7B7lt3v9244s+0UfgCIrF42bnqp8V1DmEgVV1k6g2M
	2zJcKNJPe0Q98x2gNw1SqJeVM+VOZ61ojWaiMpgXSV3W75Qq3R+Tqh0WJufX2b2tP2JER/G11FX
	YoahjFaP4MNK/n53n6hfHULs7pCD8aRIOuCt6bCe8ZZ1FOgXhx0BNLyUsszapEWGap8YOYtR1RE
	u4MgJHe9zEwbk6oOHDg==
X-Received: by 2002:a17:90b:2e8d:b0:3bb:7853:57e2 with SMTP id 98e67ed59e1d1-3bbbb443eeamr11389812a91.11.1798514073053;
        Mon, 28 Dec 2026 19:14:33 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm27532969a91.2.2026.12.28.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:14:32 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: Ram Vegesna <ram.vegesna@broadcom.com>,
	Daniel Wagner <dwagner@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Mike Christie <michael.christie@oracle.com>,
	"James E. J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] scsi: elx: efct: fix target session lifetime against node teardown
In-Reply-To: <20261022234339.3046449-1-yhlee@isslab.korea.ac.kr>
References: <20261021142818.2782104-1-yhlee@isslab.korea.ac.kr> <20261022234339.3046449-1-yhlee@isslab.korea.ac.kr>
Date: Tue, 29 Dec 2026 00:14:28 -0300
Message-ID: <179851406810.2919601.6668913633172254338.efct@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On Thu, Oct 22, 2026, Yehyeong Lee wrote:
> The node use after free it describes is real, [...]

I can confirm it on hardware: LPe31004 target, lpfc initiator (LPe16002B),
point-to-point, kernel 7.3.7-1-pve. efct has other local fixes applied, but
the session setup and removal functions match 7.4-rc6.

I had to inject a delay to hit it. A small kprobe module queues a 4 s
msleep() on the ordered lio_wq ahead of each setup work item, and the
initiator drops its link in the meantime:

  74692.242  setup work queued
  74692.918  link down, "tgt_node is NULL"
  74692.933  node freed
  74696.249  setup work runs on the freed node

  BUG: kernel NULL pointer dereference, address: 0000000000000060
  Workqueue: efct_lio_worker efct_lio_setup_session [efct]
  RIP: 0010:efct_lio_setup_session+0x57/0x290 [efct]

That is the read through node->nport, which efc_node_free() had cleared.
The target then needed a reboot.

Without the delay, 8 link bounces did not trigger it. The session was
registered 39 to 164 us after the work was queued.

> I have a KUnit harness that reproduces the use after free, the session
> leak and the stale lookup entry, and I am happy to write patches or test
> whatever shape you prefer.

If you pick this up again, I can test patches with this reproducer. Could
you also share the KUnit harness?

Ram, do you have a preference on the libefc side, where Yehyeong suggests
exactly one scsi_del_node() before efc_node_free() for each node for which
scsi_new_node() succeeded?

I can post the kprobe module if it is useful.

Thanks,
Ciro
