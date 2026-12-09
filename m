Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777982;
	b=YtaHqD+bfAshaPz3Ikq0h03Qu7+19sXk53LWxAgrlvpHpGSfS27VutqQ0q8N6mSkaUmF
	 asyuO6yhvERAjvF1j+RrtiB72CGJ8+kCOWeeliSgx18cwdpFcpLFXdVqO8wkaSjVwN2tT
	 3xGm62bBrH+A0C46g30uVdg0kT0UBHyMl5tWEFHpcGeZIr0qUUWGE5AtNZuNHUUjRZw9+
	 kBAwJJEFHUk4lZmScjK9FQfORq7pqCPFpNaPUnnDI4Pqg/2DvPycpV1XdkhxScR7WI40n
	 SsOdZK9E9nJudqKTSOQDKhjaVwkNfxjD9N/Q0jOtQ7VBcefm/3gS7VUgU+8v0xe1cuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777982;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mLJ4xLM36emdLt4OsWKSqMD67CuExOX9rSSlK8YtKvA=;
	b=4ppGcM2renLkcmR1KerZj3s0OfGypWistVWFrzEMNbIU0KlH7/HPMJoJ6rlBeliKxqZK
	 8XNPFiVgJoUtyFJDM2iNF6v3af4nYhBZMIFY//E+M0Jnz5YovLLEX/KDfb2azqjzdIxBW
	 JuGt02HGMl61FFElJaiFmQpJztup6T3VDlhSCA3v2fTt2gGiw33U79b5HLptSGKnL+NAx
	 cGih2rlmgmVg3KAYC3aN++LgqHYEz9ZpwxmBT3y/ffy8M7pmITzV7xhozvkqf09dKEWj3
	 NvmjIYyNnadTXbBe4lKFLalT1O93mTf3xRPQBkBUy/2g2KoCMR4GfukbTovOWVIqH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RhO08N0J;
	arc=none smtp.remote-ip=95.215.58.104
Received: from mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8B1606A333
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RhO08N0J
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PZt7opmv+GM8/CnSnm0Kd5V0VFEjZz/kK7+brE0APTI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796777979; v=1; x=1797382779;
 b=RhO08N0JlKnTFcq8g6vMbBoyEHDXEorsNNIIrNJ69TX75KedhZN8TlmPZda6Tl10e1cc1x+0
 +FqxDIy7urqbKaRpPF90ELJIKmy1SUPp553+y1V/seyOFzOdPgK44PMq5o2NKn2KD9kVw5TU9nN
 IWciNPFgrQFrVclSGtZ6Y5Jk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dcc8da2d9bf9c558;
	Wed, 09 Dec 2026 00:59:39 +0000
X-Mizu-Trace-ID: dcc8da2d9bf9c558
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 16:59:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <axikwmKE7NPXTaYl@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-12-shakeel.butt@linux.dev>
 <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>

On Tue, Dec 08, 2026 at 08:14:03AM -1000, Tejun Heo wrote:
> Hello,
> 
[...]
> 
> 	/* cgroup_kill() */
> 	do {
> 		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
> 		/* walk the subtree */
> 	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));

After thinking some more, the above loop has no limit. Is that ok? Any move
inside the subtree during a walk causes another walk. A killed task stuck in D
state can still be moved, so someone can keep moving such a task and cause the
cgroup.kill caller to never return.

I don't want to fallback to cgroup_mutex here. One option to avoid retries is
when a task moves from one cgroup to another inside a subtree that is being
killed, kill it at the move. However we will need to force the kill otherwise a
pid namespace init can avoid a kill (this was identified by your review on v1).

Which one do you prefer? Keep re-walking or the kill at the move?
