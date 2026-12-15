Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301310;
	b=4SwB5qWuo/iY/RWFmAkNPMu+kce9S0+kFkp7FhwYsB86n28BvkhFyZ3KEVwOi9ILwlp2
	 FcsJYWN6977JFh+9mfp9geOUjdwKtu7Naikr0zJxN+gfx37lhYoQOyFJvr+48TfYdl+c/
	 S2oSTQ9Qd/5eq5VBZlrvX4bfglIVgqfDQshrOk4JU1zpFJTgoEzgcy0fhPrZJ5igZUnTN
	 ryPL2sYrhFLT3fZX+8Uks6PgTnloK76AWkpRlPJNYYqxqAJxyFd9FZDd9iKdKFEEP1Qc7
	 Cw5oo7RV8p3Wc7X0b+X54fGN2lMB/0gZDvbQXPtYWJLcXjNYE2R9CGWDCTfopg7UIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
	b=Jlw7kErCLLP0e+SBMOFmjUdzwvniSapLiZwHIl9TXflewl3iXxuLWMvtmOBaF4kUEZ1q
	 qsea29Q7xHgeLsvh8GYL0gxEZeR3hV33fGX8un85jMIYkFf2Wm5P8DHmMHeJx8GSw1rFj
	 9517Iqk6ThzMKyC6WiK7pGuj29DXDPkh/Hl9+bQTk5rErkutNfzktJW7nAgxb2415a4nc
	 gXH/kByzNf4yeg6GvGeJcS4kbEkZtETjjWDUtOukhiA+rFaUHEW/YbdjvG464rV0RSgsr
	 YZv8us/3HhQ0VvVobjvocDzc3Un6in+d2zcTiT7l5L2BIzKdlGfauWPfqKLH2vSxUjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFOc9Pqf;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3820606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3820606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFOc9Pqf
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df40991cso2231746d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797301309; x=1797906109; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
        b=bFOc9Pqfyw88/pBtOjSeWmz4G2wqgVIFdYFSAywOS2NxUsoIPFsS5Kg3rg6IfaYo1W
         nghaZjtqPSfr8DL+TfF+4XwBAuss9x+ia4ZB2i4dnWkIJY99GQqjAl3CiYj0Zd/4yo/k
         p80toNaOvGyJgwyXwKOKxSmzCAsHbVYKgBCJekvBXXFEVzZe57yhRVEfU5SfyICFRdH0
         O+YSZYDWuA3t8CssNDkupz0/FFgy7t/HYHZGUCIQbCjRFEjrxSo+G9EUVvUoOBD/UPu8
         uD4bdATMwkIjjJjgXi8lter9Fx0Lnk8Hj9Q8nj2v5JYYFsw7P1NC2IH43PqJlZ78XYFj
         yj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301309; x=1797906109;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
        b=FROd0K7ZOHBv9QZJgxHJ1oEupxjX8c1CZc/Y9qmGg2qMpIttXzAYqInao9S2PX9Iir
         KcnlhdPvlfE0gyHo7DlR7a4RPDFRQvckeli2EUgNTGDIGwAwrAggHQ+3Bchx2gKc+wSu
         LgDIoIcofCKdR2UAOn+ZKrxImWdvFPdB8fp9H8V6NWds66TQRwxDJtydyOf1SUUUpcvC
         G1MlIMlsVvkDeALiOBrote8UwdZ/Fgfq0O3gHwYenXcFtKhtkvtA8Zh0UfX4TN62sqOw
         tdAEAvLJVQW4NhZoQ0bwTTYLWWbR3CWOngH9KohJfd7NYlt2WgPEK2TNJ5ZJSkRWNlZI
         pOhQ==
X-Forwarded-Encrypted: i=1; AL+hErEx76DTDQimBGtHYw355Bk1hCIZ3a1+JjEjkRwsIsjCO/9imOCw7QxuKEtwmWU6QKGWGtm7LIKI3RZYU1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6b+C8qdFdTi8Z0UxjFXAePNnCEAHiiKKmt2oRBEBt6fT/SIDY
	Oti0pqYi0BAFSIiX7sfUZPQejS03K4BMVo03kFiLXGNIGhOQIy3UvnV8ZGa5M3DUxQ1x8S36Jyq
	lDXdBgy3Rew==
X-Received: from qvbme7.prod.google.com ([2002:a05:6214:5d07:b0:923:e1c0:9c26])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:471f:b0:94a:b3de:28b7
 with SMTP id af79cd13be357-94b0027e5dcmr1724473785a.53.1797301308528; Mon, 14
 Dec 2026 18:21:48 -0800 (PST)
Date: Mon, 14 Dec 2026 21:21:47 -0500
In-Reply-To: <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207213652.1989-4-xiexinet@gmail.com> <179693874679.3148.16785131524602559735@kernel.org>
 <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
Message-ID: <willemb.34976ac9d67fe@google.com>
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
From: Willem de Bruijn <willemb@google.com>
To: Xin Xie <xiexinet@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com, 
	qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev, 
	bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com, 
	liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com, 
	lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
Content-Type: text/plain; charset="utf-8"

Xin Xie wrote:
> On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> > Is the order that verify_udp(..., input_order=True) checks here
> > guaranteed by anything other than timing?
> 
> > Is one second enough for the cutoff phase?
> 
> Both are timing margins in the test, not kernel behaviour. I have not
> seen either fail, and the test passes on the netdev CI in the normal
> and in the debug build. 
> 
> -- 
> Xin

These are deterministic test synchronization bugs.

Please make both deterministic in v12 and add
> CONFIG_NET_SCHED=y to the hsr selftest config.

pw-bot: cr

---

- Local batches 1 and 3 are transmitted synchronously in hsr_dev_xmit(),
  whereas SAN batch 2 traverses veth_xmit() -> veth_forward_skb() ->
  __netif_rx() (drivers/net/veth.c:326) onto softnet_data's backlog.

- On CONFIG_PREEMPT_RT (which Patch 2 explicitly supports) or when
  booted with thread_backlog_napi, use_backlog_threads()
  (net/core/dev.c:219-229) is true and draining always happens
  asynchronously in the backlog_napi kthread rather than inline at
  local_bh_enable(). Even on non-RT kernels, ksoftirqd deferral under
  load/debug (especially when gso=True expands 16 aggregates into 512+
  veth frames on one pinned CPU) breaks the 100 ms assumption.

- If batch 2 has not completely drained within lab.observe(0.1), batch 3
  synchronously claims earlier HSR sequence numbers and fails
  verify_udp(..., input_order=True) ("input order differs"), which also
  aborts all subsequent ordered test cases.

- Fixing this is trivial and removes the sleep assumption completely:
  wait for lanes_hold(caps, expected, {5100, 5101}) (bounded by a
  deadline via lab.observe()) after batch 2 before sending batch 3.


---

- On CONFIG_PREEMPT_RT (which Patch 2 explicitly supports) or when
  booted with thread_backlog_napi, use_backlog_threads()
  (net/core/dev.c:219-229) is true and draining always happens
  asynchronously in the backlog_napi kthread rather than inline at
  local_bh_enable(). Even on non-RT kernels, ksoftirqd deferral under
  load/debug (especially when gso=True expands 16 aggregates into 512+
  veth frames on one pinned CPU) breaks the 100 ms assumption.

- If batch 2 has not completely drained within lab.observe(0.1), batch 3
  synchronously claims earlier HSR sequence numbers and fails
  verify_udp(..., input_order=True) ("input order differs"), which also
  aborts all subsequent ordered test cases.

- Fixing this is trivial and removes the sleep assumption completely:
  wait for lanes_hold(caps, expected, {5100, 5101}) (bounded by a
  deadline via lab.observe()) after batch 2 before sending batch 3.




~                                                                                                                                               



