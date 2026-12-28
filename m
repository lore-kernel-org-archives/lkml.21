Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443945;
	b=HSQWSzeT28KnF9bVqIxYyM8TxZWGf8Sy0/37/Q0H81jL0tWOEdC5v5xLp/RlMDTpQuD5
	 kmjmlWzjuD5O8ASCVFT3eyp86OFjfyDFAniTh8emL72O5v0o3IvMnE27Ir0FfULEiCWvg
	 3HBO3Y1ylad7yNMRAEkDmsJBSr466pRYZgvLArKdSsfiB8X/yhkCmqCFvahJ5GKdv5exM
	 eDdgWP11natlnJqZBry2C5F029qaiBxsfxKcZ1izWNDNKfJRbiYAYkYArWENhvzY7Pz8Q
	 cY1CNGblpOKy4yQllDQObgkHHyU7YCEEpPStccCWAYfjmcctj5PRJWsuhlDqVMU7ZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
	b=Xz7qHyoVMGJOtUHKQF0rAMuraE22lbAMu6QsG4X4zT3+JHfOs5fcHbylm1WqgeH/jbI5
	 rA6yVUPXfI03HWh3R0SFczYpIwLTY45xl+9lrOi6HJmjkWGFjJXlEZGOcfsxb7yU8TAoD
	 bZULca8guCwc5tKOo4JfCXIAEu0z8w2xaGIgP41bGDF42DNdvwkbVrVA9yNTAscFGlZ3V
	 OjiVpx9l1neLTeGNEw+PV02veqG1uOU5PbLM8pxx6vxHuiKdm55SpSGbPLh5CwxR5ALgt
	 ij22CorWyhLeFcQKmMVT48UryGExxwOav4zYAruDaqiQ6oqSJDPEvP5pxZnKiDkfzHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=sknnfXNw;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E52606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=sknnfXNw
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e647b688a3so2817039b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798443944; x=1799048744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=sknnfXNwp/t5fNEeuBBHmViMR74cOMDw+T6P9w5rDkSoZRzrZhllWSmalxRn8enOqG
         ZdgrKQLITbqfT0xP4VVtZalpdPHVfJYnDfkN5Q0HOS308x7OhsdTuGF8nNFd+Jo7gT4s
         vZjDeJ102f9j5BGXU5mnUsjNxR80ynW+G/s+Nc4P00QWfqh1htemoVh1AA9hn6ImUZ7F
         LhSJ5JwLZoLcKuaJLHyQY+aL7AESL9Uc1p9CCh4oUeuA4Sr1AwEYe4iLnWo8sQlzJG0g
         OTVKFuwlbBzUlyGACTYkLvZZcqPS5Ijz+CGekmD6h3TdPPQVipYmb32NUdwTRMoA7kPP
         c8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443944; x=1799048744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=BBQyAPJS+JFPZwUNn5NvgRLEZZh2JlsQ7WDz5eJlFurV6ZC97EH5ymDfHhhs9yAuNR
         0MSMhKEvr1Zr6uYQp/NpSnjvHZZCKdS/l+4aRpdLgHPRhzLZ6bIWVyjBGWUIJXogEDsu
         ZD7y8HKCMUwO0Ujt5GWSVdla16VYSFnn9n6HsEf/bnMsY2yibT7cIxQzWjTMUUw6xCiE
         5xPi2EVOOzilPIaB14ofxMiaxzlCZSF1W/ysj+v5fNrgczbQcamK81nWXscgS22TzSGl
         g//ZJzWc3pjr2D55PNzBXOiWFX+a1uc7ZFiXRYxisPhuWfr2WXcwT5rkI8ef3eOcovkV
         U2iw==
X-Forwarded-Encrypted: i=1; AL+hErHZcxAMh3onUHXvCo0kf2sAGJpgTa/Q26bS+dkTnxXc3016L27pS7iKncuUcirnPpxe4BU5bm03DMWbEEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj7YThyPuQDPdmQL7dcQ1mSvsaS1KY8sbHusRPgXfnjiL9mFSi
	Hk19+9w5U26Ln56jbXfcE8V26mdVaFaMH4gUpI3+OfliO8Ua8KNdsOq2hO+qIhntTMFD
X-Gm-Gg: AZFdTZcCHdSDdRl1YAzf25x+0uwA0iqsDgb/RlLZ7BDFD1X0Oa/jkVnttLxEJnOwWiW
	XfSUGNE4Ps+uwkGDETt4k6wufx05Tvw30Pkw69+t3/DgQASSY4zMG+W5VAVXVT2LNNuq9Tzjhfs
	ZN+YmYfsLgA6bC81/z7bBYUBmsWcK7WOioyBbBz3NawXGHrVyASK4MqcIak/jhl2az++YQZ0FV/
	NG4FJ1rlpnSDkeaZMwesIlJ1biWcDWli9Y7JHEwW+vENLjysYowe539J66Z+sCOliq5TqyMOU1h
	Iefrjtpn6YFRvddQuujowA/znn5R0MJv1jVv2100NXMlJGhyi0/HJGL19vM++pVUbAZEgRm+B2f
	2m7L2GlMT0gHlFDz+I6Osn0TSjmlBxzCTNyLDGA9+FGmQCPlBN2bgLI/Ky3hIPdQiEsqZXHqvnC
	xnIwUF9RcTW0I6M/QcsTMkOvq1eV6soyWY+uGOT9D4RSRrYJzsncIGwnQEZa55jBhL15fy+ygBa
	6+bgNRIj/ThubceKmWxKPsd8049zyeB2nCLbH4ZnNH+getu8KwYJsS1xS4lJU47FyPvJ8fUyj45
	549QYYVUMKiriNkkE+1Ny5WC8I5qDIZ42VZUxJPyVZqC2ZA=
X-Received: by 2002:a17:90a:e642:b0:3bb:eabd:ec8d with SMTP id 98e67ed59e1d1-3bbeabdfc4emr7373241a91.40.1798443944407;
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm19848622b3a.26.2026.12.27.23.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: sashiko-reviews@lists.linux.dev,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Mon, 28 Dec 2026 07:45:37 +0000
Message-ID: <20261228074537.3194725-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179838587471.179043.1913617289223448032@kernel.org>
References: <20261223152349.2630576-1-piyus@presceralabs.ai> <179838587471.179043.1913617289223448032@kernel.org>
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

On Sun, Dec 27, 2026 at 03:37:54PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this queue_work() in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) lead to
> a NULL pointer dereference when the send CQ was never created?

Yes.  With a debug delay after the increment and a first connection to an
address that does not answer, v7 crashes in poll_scq().  v8 queues the
work only if there is a send CQ.

> Would reading ibmr->ic before the cmpxchg(), or passing in the ic that the CQE
> handler already has, avoid this?

Yes, v8 reads it before.  With that window widened, v7 ended with one
connection's count at 1 and the other's at -1, and neither came back.
The same test does not do this on v8.

> Would it make sense to also check cp_state before the atomic_inc(), and
> fail with -ENODEV without touching the count if the path is not up?

Yes, v8 does that and keeps the check after the barrier.  With eight tasks
retrying and a 100 ms debug delay after the increment, the shutdown waited
21 seconds on v7, until the tasks were killed, and 90 ms on v8.

> Should this loop retry the QP transition, or at
> least warn or have a way out?

Not in this patch.  The stuck REG_MR also keeps its i_fastreg_wrs slot, so
without this patch the ring wait below never ends either in that case.
And leaving the wait early would free the QP while the request may still
be using it.  This is from reading the code; I have not tested it.

The other points are older than this patch and v8 does not change them.
The use of the MR in rds_ib_mr_cqe_handler() after the state change, and
the map that succeeds after a flushed REG_MR, need their own fixes, as I
said for v6.  The ring wait that does not end while an MR is held also
shows up in our stress runs, with and without this patch.  I have not
looked into the stale MR unmap order or the ODP device reference yet.

v8: https://lore.kernel.org/all/20261228074504.3189928-1-piyus@presceralabs.ai/

pw-bot: cr
