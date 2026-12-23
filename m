Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039590;
	b=dyKJnTla2hQKqmvTHhgpFWHXMY4dQ2ujrn3lOVBaLhJy+znWpNFX3fLHGYGWqjWoohWX
	 MP/fX6vXsxz+t27wZGAJ1G/C8fFFDnsLRbv0M0xox8ZvvOtuFFRpMvEWcGy5JGR9mZtS4
	 z5oz8dRStuLx7xcy6odz5CYTJA9yr/e/PX6cCxOywy3oViO8fTGc1setzcLOR3CJ8LibC
	 Qn/n6NAWfkkXMlAc4dTppAXYTAbnOI+rduq8mTvhO5UWRI49g4TlrDvRboTOp57I/i75O
	 zaExnCZrVwA29o+1ZUQibbKyu1Q4n92FAJtS+rgGmVm9yfsNxKn5yKJS6AvAUJggOSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
	b=iyZjpNPDsxEZqQjlqKoRk7CdbRgI4n4/cGp8oUf7jAwM94d40KU7HmEyXIqNT2/jQfJk
	 NRx0fvVUY+pdzeWzKM/LHrsg9CcumRARAIYYXWg+RTl00RbsQg5wFM07kQjLd7l15UDpy
	 wBcxogqWDgVtmz/ixeCzQmfpb2PtMB7BqHqJjRsG160V5xmn+kedLIeQdtzyDdd4S3GZN
	 Oi3D+MMR7Hs8ZMU2zxVljjtphfwQ5su39a4cQfA1IW9ImMIdL8WsYd+n3FaXEvIBf8daL
	 24jGMye1ppJtfVBQjL/wkZDu3Kw8YyAG23O/Wm1KrQtpxAZacqmbNw9/LxI8NqsWxxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=EbrWRgRF;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF599606A695
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF599606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=EbrWRgRF
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1350030b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798039589; x=1798644389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=EbrWRgRFSUIXZUi0g1QSs3dAyA2+gdwTe+xg7Ob6KJ1JrLwwvI+yaH33FaEiRytGjx
         J83Z+PkqFpiiJho+n9og05rbnXziGRvrskNagT6C5WuSpxolX8lG6fZf/r+dNP5+Xol/
         85fQszFF7JO3h7YiLqD4uX+V2upj9SVuDhVuB+wDz0I94XwgDrnXYKyq1hs1yYP3aXqB
         eMQeStzK1IJKcfSqz7gL1oVktVg0/gVhVZ+lQZMEV/+FCXDVWypwK6gefhhLAd/UgZl9
         jS7Qvko/BZJOWDR0fSUC5XExhzhRBZwaEAzky8jHrFHsorWwlYByrJi+U0CLPHt7myow
         g/YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039589; x=1798644389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=JPdn9aAe703zFN6qn4KPCede3gzoMo/GAqTqrUEqA604x/pJHQIIHgTixcJnI4w5gz
         HFJz6bnLz7UvSQwL2YfJQHPbzAurjG+mj7YbpKdvNXGbvZ6h/Yby6iySaIPR0JMHLsUJ
         +M3z+q6nzHlikMusDlnzCC8so4PynI8vpMACpRqVmF9UnWeLZ8/Okb5A+sxYjgiJWTfb
         48HpX3OdCVNs7/ymaLyjDApjPHPaXzaJOmOMeeYJmQ65MlVcAOvLbKntNNizt5O8F4pZ
         JQkTUkkXjS+RuvuhqwKtd9GmFT2xsweXusjd/lGsAndyzzELinOjsS7fz7F1yWoMqKke
         717w==
X-Forwarded-Encrypted: i=1; AL+hErFqcm0ANjj+PL9Cn5FbZ3lSfW94BB1qHfBXDX2NZBQVr0w6/e13CXa5t77qwe48vC6B6uPUg/XiyRrKo0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuLG4ZGt+Il7fdHmSUqDWGr73RutIgdTAJDQuce3NnB2A9hSSy
	pCQ7bVo33pi5xU1GarqzCqegoYdbMGPkbD0I/5VTnTs2DK8AXlDCELlsj8iaxVU154Ti
X-Gm-Gg: AZFdTZcfTr8RswIh5WNLy/WkAJFL5Ea+lc+2DJZ3YcYZvHjb3fejkGUMA8rHLSy6fU9
	yXPi/+XrcOedy+ompP0ctUrYcIKNGGmRhnyG/yiQhTvEGswGov9jEghLwPqNDVgZUTmeAolYnoM
	ymDzogJ9pu24iq/Zdrk+sHnGNxwfUoQZ5nrR0ALsSB129MVPvxKDxED04nX+iiN7v8TsBGQbbFd
	ISoCeNUz0wFpX2TAZemyWPrQmMgrn9Vmz2lNWAOHoVxuB8imXhopgm6OU4dLGLR3mP5BMZBJyXa
	K6mjBbzmilv+RNsJeKw8HTTmdrUBz3N73Cb1OdtVpbOHCyw1H2bI5+JU/bTMHErj0RcFzZaWALJ
	RXkAqVlSdq82H1XJtD9J1QJV+8rxX69u8kGDhlZ4zlC85zaVmIHuX3oU4rnPwh/IvrXAo1eg8LU
	7N55GgiwAoBfLb4NNYIUJy/QRwNIIM3JfyZ8H/4Umy3CQ6buBwwDy48n/HXZFMqDxHjkOaAbRgE
	I2ojYZKHHLfTF10PTfqa7Y7MeCY4hZSqun6OTwRjMQwxvEiBRfvMFj6XHEYwIQ2RSpM9cYux3OZ
	GdA1/vSINDYBXvcSLDyMpJ1whB6oNLemVLD3FaCFBD159A==
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr2728682a91.10.1798039588947;
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm23151409a91.9.2026.12.23.07.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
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
Subject: Re: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Wed, 23 Dec 2026 15:26:21 +0000
Message-ID: <20261223152621.3044821-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179802811866.179043.3761136736127896438@kernel.org>
References: <20261220091249.1574794-1-piyus@presceralabs.ai> <179802811866.179043.3761136736127896438@kernel.org>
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

On Wed, Dec 23, 2026 at 12:15:18PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this wait_event() hang the shutdown worker if a send-CQ completion is
> never reaped?

Yes.  On rxe, with a debug knob that drops the send CQ events while the
path is disconnecting and a connection drop right after a REG_MR is
posted, v6 hangs in this wait.  v7 waits with the same one-second
timeout as the ring wait below and kicks i_send_work, which reaps the
REG_MR and LOCAL_INV completions.  With the same knob the map returns
after about a second and the connection comes back.

I kept the wait ahead of rds_ib_flush_mrs() rather than folding it into
rds_ib_conn_path_shutdown_check_wait(), so the flush and the ring wait
still see whatever the last registrations left.

The same test also hangs the kernel without this patch, in
rds_ib_flush_mrs(): the flush waits for its LOCAL_INV completion before
the re-kick loop too.  v7 leaves that alone.  If the QP cannot be moved
to the error state, the REG_MR keeps its i_fastreg_wrs slot and the ring
wait waits for it just the same, with or without this patch.

> Can the handler then write fr_inv and take the fr_inv_done waitqueue lock
> inside an ibmr that has been freed?

Yes.  With a delay forced in rds_ib_mr_cqe_handler() after the state
change, KASAN reports a slab-use-after-free write there.  The code is
older than this patch and needs its own fix, which we plan to send
separately.

> Should rds_ib_post_reg_frmr() check for FRMR_IS_STALE after the wait and
> fail the mapping?

I think so.  Our stall test shows the map succeeding with the MR stale,
with and without this patch.  Failing it changes what the map returns,
so I would rather do that separately too.

> Can rdma_read_gids() then read a freed cm_id, or rds_ibdev->max_sge
> dereference NULL?

It looks that way.  This was raised on v2 as well, and Allison noted
then that the info visitors are outside this fix; v7 does not touch
them.

v7: https://lore.kernel.org/all/20261223152349.2630576-1-piyus@presceralabs.ai/

pw-bot: cr
