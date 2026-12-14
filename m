Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259127;
	b=JFOIcyBgWZ3Hru3yjPDwmwRWAE9PRGkU2qZtm6Wc5JHnoIMgq8YoZqgIvX1jBmkrPsjz
	 w9QqQNWV+pSEeFK1ROWtwAo1zvCODxkxttfrNmnad+D/QHXoSWT+9fDm/5i7FLqf26hMw
	 EkqSrEoNA7Nmd7B+v0EWC9INjcXVPBboAFz+YdprlQ0Dt9i0Pz9I9OtwCwA69PgupnyAL
	 +Szbtj/H7CkssEXsaCUNee9fybnOiL1h6vetrLNP6sYEQZ5VBZAP2QSgh/ne4A7GHXlkV
	 QO+2n4ZhGJOdwWlqNnPX6lbDLnCy0biS0Pd03b2E1GTYiRNJbCthlmx45FVVt1iyrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=btJZoqyjjvnu9TTzmllpVxC6X+4wLqZBwl0SnoFwGp0=;
	b=piJnfxsiutHifcCbHY7RkH6xXccq9M2J5Zk/SBRTsipxo3EHI1erY368DXtD/p4otOpW
	 kb3uy5MW8uMfPoXGSu9zT3UZ4J3EtcIOKNKlSEYGK4IZMQjoE7iJ3SPcUWXHWCaLMaJcK
	 iaqTjVu2yN4+QlBYU21oWl4pk0AI8Viino3wcIK+0sTGim/PEe+qtPZiNW5dg9GGzjf07
	 fVlTX0CTCGLAXOFEyETQHTAZfIdIEjIFB0GDeVBhEBxT15m4k70FUn48O5Dyvei0Ka76i
	 8MeUQpe3xF/K0xmz1BDXLzyt7urGOQQR8KzGfF5DjOGbJig2sEoJf6CZeAK2U8DzBIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ORupQKzw;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750A3606A69E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 750A3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=ORupQKzw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259119;
	bh=btJZoqyjjvnu9TTzmllpVxC6X+4wLqZBwl0SnoFwGp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ORupQKzwLIb5zrgREVNPVbThGUx5bbwUYkVZCUbQtW1Z6uhGgO0TypAhJ8wYqiiwy
	 CXZ+VwXdCiL7Vx1KnNJezSQl6+wtQCGhYQdnfTJ6BrtrkitlUxBOj6k2hzgJD12WFg
	 xrZxbN7UM/vcmHMrdsmzZfsV7NZJmn3K1QFO5kS1ZhX2tsS36yYNiT8AF6UpVwp8vp
	 GsyFf4OoWpITNvMzEs/pn1OT+TzmatKZSiNtCnm/pxpWThXIwB9exeLJKseLAmgDY+
	 v2J0B2G4SMk85/O6AYlgmyZtoMZmvgoKR95r+vUXNUV13ypLHNUXTDaMpdkhxyzLGH
	 8UM7FNzuwDOyw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2qM5FgPzfZD;
	Mon, 14 Dec 2026 09:38:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 22/58] cgroup/cpuset: Wait for an attach before rebuilding the sched domains
Date: Mon, 14 Dec 2026 09:38:11 -0500
Message-ID: <20261214143837.763930-10-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-264150@kernel.org>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com> <816f204b3d3491943873c081697d2a23504bb7f6.1797008330.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-264150@kernel.org>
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

> Should cpuset_full_lock() carry __acquires(&cpuset_top_mutex) and
> __acquires(&cpuset_mutex), with matching __releases() annotations on
> cpuset_full_unlock()?

Yes. Before this patch, the two callers took cpuset_mutex through
wait_attach_done_lock(), which carries __acquires(). cpuset_full_lock()
carries none, so the analysis now sees these callers release locks they
did not take. cpuset.c does not opt in to the analysis. The warnings
show only with WARN_CONTEXT_ANALYSIS_ALL. v16 does not change this.

Thanks,

Mathieu
