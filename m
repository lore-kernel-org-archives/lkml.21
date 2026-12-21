Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834363;
	b=wsCCwgF0LXkYerSkBO+FIw2/XC/o2X3M+ZUugPDDkJyqlCISM8bGz1OkAtUhGD/Bqv+w
	 cRcKvlQdtPTKB3rYcGpqiuPfg/iv5E8/vjpaDJ2q0S+Z8fvHC6B36hDUr9gX3iurRgD4T
	 PBRLsAw5GPc36Xtz0XzGEpGnMch+0C6JnshKDmp01g9dPwxmBoVyU2F6w919dVxA4muGz
	 /qb/pf96y9puwDu3YHHesGogRfwkFz6FFN/s5XgNM6+dnD1y2ac07VffBQeOMyp/DW0p2
	 EfyUaKKxRp+witbwAENLT5fMj+z6U5c44Lra3RkuQJhlf3UbiQi1BsGPF6oBuHQ6e0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QsgdTWL3jMtSmQcw4EORrOWaifVO+OcoE9RZ6GGtvWA=;
	b=JE3qdjb1NrqmSw/a4CBc0YGkKa4Rii+qvkQtgOAxzpsOl4fSjQ3SzHXC2juxyqbnlSGV
	 xlue8Zw+4AvQSyl5nQcLNsihRODj6HLAKr+df8ahZ7P0iW6iJG+7ckv4BVwRyPmcW6ElC
	 RfNpDIfX9xEIsdzs4uqnRUouzuSh+ZyisMVNDFnAhv7fj/UWyo/dcTNMX97YVPDU+kmDo
	 Not9DUTnAg4jCOYhiqYYSDz9/kK/o7EXHgH5BVxirCSmwH/FW6HXcXYgyT9UZR7ssW+nT
	 fPMGwm8/T9TzLstttt+qsoYUR8DQI6bFp4IoU+owRzDmzc2r2iFRReHD/g7AONyYH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmS99qJQ;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE7B606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmS99qJQ
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1c4e1dfc432so191005c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834362; x=1798439162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsgdTWL3jMtSmQcw4EORrOWaifVO+OcoE9RZ6GGtvWA=;
        b=hmS99qJQ/+qczt3DBOMA4sDz6zpa2xWx4Vo5cn8ZD5XW8Sg8VoVFtVThcTuQrQDblB
         Uln0Uh+yLFZd+qeesHcjTiLmaUPD8/wAN+PE2TeTfG8+11QIrQPbHd5M8NGFieZqnILz
         O6x09WIp6Ge7GDM+7GDdZCMQITNHI0wIx6u6+CIAaW+EUnPMa1nnRvgkJZOrpyuTJCEm
         4qUoCIubdU4+ScbXYxYn8DONs9Ftm7XAm2DbfjZhvXN/gBmHaENai9bBUD5Yz0WtszHs
         tGtvIVwrRKroLOPKZg50OxMa+Y7cKr+VryIX1b48FUg4hwErnWT/kcXLf1fPRhsAp9or
         svhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834362; x=1798439162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsgdTWL3jMtSmQcw4EORrOWaifVO+OcoE9RZ6GGtvWA=;
        b=lUcFrLzr3iDJqln/3rZwRFbQsX5pZVih8P+3Mhs8BpnfnGvJXl23PCTgieLbCyVSk9
         k/3eDKv9B+pQqceU6mlEy8s8ZeI/jj+mRucI05prmf1io05qAgm9tHLbW6S4vQ0A8f4H
         qm7QDIrX0CSYp6+T/MogwUaM+8I/1OAt+HTwl3oUsEPnlsxuZyNIlKEh/UAgCTh1iKim
         9EYPWulpZCBpmP4g2DPXvgrugkshojtyrGTW2188Q+atxcX5QrS1J09nY845IibfFJn2
         K4K3Y9Ojjqcw8nWvg6cOnTNeQvh116gL0OXm1/WEkX2TuZbBZcyDi+55a+nStLWV35m0
         ryVQ==
X-Forwarded-Encrypted: i=1; AL+hErGOZ1vQ8M6T98FeFyql8U6Sd0MHNesLW5a30m3xc8qkb9t1oNV5v3UMl66JDAdyzzIkXN4XgahQOkeKSz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWR9OzB6rG/+DDaK4CqA/3hngH18lMAe8re/A9JYIyjQ5aPEp5
	4EbRCvyNsM9JITjIeusm35L7SlHtSnoh73YY5GWxu39KZvIPT9K6kugd
X-Gm-Gg: AZFdTZfsWnhhrr0/OIZrd+Y9wIz1pO93D3QClVG0Jx8ZYOXoO11oTiwawJrxHD0mUHY
	aIkBdLCsjY35HP7yDnlETS0p5eEqMdmQkXr6n6UbXIgKZLE+DkhFDIDSUjqs93KI6NheYgTXzuC
	BXaXDoRdS4VqAPMzVRklzGdZSE7uKGgNbj1Jr9Xu6h0bC1XgqtgsTo93LWRxYd5sXs5NtDMEGct
	Udgw+ZwDD4WDuRrAp686ACeLa4r6p7A0nUKhGLjnNKrkPHx95VOepKu6Bhn5ozdvWWa/uH5tpjM
	JJGofTQsqW9w4ZD645Nadnd6E7+RSbzgRincXn5JfFQEA45jndJ1LU8fqvjV5ngF9aA/BsLv3Al
	wyXiUsG0z26NfvWxUialRGNUETCusy55YtP64zmdRKaHBB8JV7RZDL01tdM3/Rh8GdsLyX6yDut
	gjfGY0jw/AU9M9lw8itG3k6u7EcuqRWkwuLt5sbHBiRanHa2scCd5zhqG0ITd9Wr1liaKly16vl
	wwEmBGu+AR7leQAsPbJtbmDV0zExLB96gi3JalGQKFLLOIdP4BzHKtu85cGlBt9jVshUgr01e5m
	nn7yXE8HBfaFO2ydjKVvfxuVK+bfNe4UyveUHFqfvpF/zGXGgHDa5dyVX6sscz2KXgdSqHNc3BK
	9rg==
X-Received: by 2002:a05:701a:814c:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c1c1a16d30mr5743289c88.9.1797834361677;
        Sun, 20 Dec 2026 22:26:01 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm20819715c88.13.2026.12.20.22.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:26:01 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Mon, 21 Dec 2026 06:25:47 +0000
Message-ID: <20261221062547.894540-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217123922.GU32164@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com> <20261217123922.GU32164@unreal>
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

On Thu, Dec 17, 2026 at 02:39:22PM +0200, Leon Romanovsky wrote:
> On Mon, Dec 14, 2026 at 05:06:57PM +0000, Jiayi Zhang wrote:
> > When an RDMA device is removed, ib_mad_port_close() destroys the MAD
> > QPs before it frees the CQ. The CQ work is only stopped in ib_free_cq(),
> > so a receive completion can still be handled in ib_mad_recv_done() at
> > that point.
[...]
> Why is this a MAD-layer fix rather than an RXE fix? RXE was expected to stop all
> activity at that point.

rxe does stop new work: rxe_flush_qps() moves the QPs to the error
state when the netdev goes away. The problem is a receive completion
that was polled before that. ib_mad_recv_done() handles it in the
core's CQ work, and at the end it reposts the receive buffer with
ib_post_recv() on the same QP. ib_mad_port_close() can destroy that QP
at the same time:

  CQ work                         ib_mad_port_close()
  ib_mad_recv_done()
    (successful completion)
                                  destroy_mad_qp()   /* frees the QP */
    ib_mad_post_receive_mads()
      ib_post_recv()              /* uses the freed QP */
                                  ib_free_cq()       /* stops the CQ work */

The flushed completions are not a problem, because ib_mad_recv_done()
returns early for them.

This is not specific to rxe. ib_destroy_qp_user() frees the ib_qp in
the core, so the same handler uses freed memory with any driver. On
rxe, WARN_ON_ONCE(!qp->valid) in rxe_post_recv() only makes it
visible. Commit 770b7d96cfff ("IB/mad: Fix use-after-free in ib mad
completion handling") fixed the same ordering problem for the PD in
2019. Its KASAN report, on mlx4, was also in
ib_mad_post_receive_mads(): CQ work was still running when the PD was
freed.

ib_free_cq() cannot simply be moved before destroy_mad_qp(), because it
warns and returns while QPs still use the CQ. So the patch cancels the
CQ work before the QPs are destroyed. If a helper in cq.c is preferred
over using cq->work in mad.c, a v2 can add one.

thanks,
Jiayi
