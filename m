Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974468;
	b=w3Y28FJQxG554sITQ3Dp1AvIwK4NBWcCWfIcruB/R/qkMJR0HTPSlc3gcsQg5Y+hhbAH
	 8VvB1KLD2C0eDoRefOGxUVqrvyDQdRiRtVDyZzVTzABtPyplkj9hz/C9UYL6v3PfRUAD+
	 8R/XRjpgL3SqPm+PPLLIJkBozNdT5MVg0iO0MPQTenAHrb2jzy9BPvTao3w5YpW8ntkis
	 6m66PF57qZVC19fdVAeor3EWfOWBG4ojgh6cspjNWdcpFcFGhk5RV2JUpPKMXCxcvG2ts
	 Hvot9JtHO6FCiUzNvKR/eD5fbA5ev2M6tyhF+tcWyE8IKIU+FG5JkfugZ5KXKd3+/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
	b=VzWBd/droXwnmX61bppQVaMX85MM+l4AERcl+lZwNRbjU8AgI/gA+6Z5to9aQyME+4TP
	 FgqXn3vNjtMoSghdGKZM9t0PFsCx82N3X8zkXGjWsWHBQZDXtsiamv1IW9c36xNQy6Cb4
	 DlETlYHbvIUzTwrda/eSx3+QeOOWGZrmg5TE3JumyE6gXotP35luZQTy+sKDNxAg/fBix
	 bEjGOqS8UfetrJWqQ++laxfuSPbybuJSG3HOTjIlFnvsVy8VlZkyCd4v/jRpH24g7KaMV
	 uT/WPvaRu70Jms2/Pqf5TSUTZrcUQGwPVbAJSrlyOTTMD2AfZFQSVULe2U410A/Q1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX6vZXA2;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EE3606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EE3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX6vZXA2
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92106d5371dso15070616d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974467; x=1798579267; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
        b=CX6vZXA2tA+gRp0ePFul+XUMTmZJ/dZ+yroXyxuDZELXYUmzl9S4j7O0EDX9Fi1jab
         +wNxu3NEyh+/KAar6fuxmTJV/g+k5b35ugGfbDpAjW7SSxqDHk44xvYCs5IttgZ77Mk7
         FIth60JTGDribc9UYr42+FmmDNS9o0N2aYblXkqa39M2K9Kv18zlHogz08/smNF2mW0D
         8jZ8bwv12B1aHUVNyS7qw2Gq2RK1Q1CSfg6cMzPQJgJzPd1Rxnwnr0U7BaMlT035shOI
         Y78fnemyLyF6UXBa3UCg5QictJ35NalO7XuJklialIg7e3MROeFWG/Y24A/4t0tVa9bp
         B5xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974467; x=1798579267;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
        b=THorZR4ycmkx+bpLW8RuqP6Ln0CFBOUqe/RA0RB3gy/tjBZ1Jwp42OsUjB7oQdzQlR
         pNVnIoAExUsNDgGIkMwkYrrBo8ucPPvabTipBOc6MI8Shrqo5U4cLqmKAg1VJYtW4pz+
         MnBDCi4oWLvbxe5wM2pta4v/KXstR/9IH/jkqjEr+FWtgUlSsq1t62nWJgPUoZcfum9H
         BwlYmV9BpcQ41ssCI7/GuNXF3ZgYi5MYzslxIs2w+fWq9kNAIKCathiHI3mRB42KGL9A
         3k7en+0I15MoZNok/Ucx6Wdc4lDm9+NZrCaZ13ja6fHjNzrMhuIHiR7h5HdVMlWYNxjI
         HbCw==
X-Forwarded-Encrypted: i=1; AL+hErHBvtJeGe6MYFmpjSNSM6cms/yHnPZ7zfb7fCgVAm9N3nfWDc/eL+Sp1Moc8xu5UHigaYrBD3oGuY2JDDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgLtpLcAAFhe1u6L1Twrgcl0PW2n8focOfkbFjBCDZTZaLcNHw
	EjUl/RqkyOauxekrzVj/rUE/jUiEKvxcYZcJza0fST9+SZ/una+wDEjq
X-Gm-Gg: AZFdTZcyHgtw/UX2xjuSOvM9RIKC/IZT6mT+hohW8m29y+Ij00gRCA3nXqIdiCXBKns
	eDUkN11uTx5iEVYCxZ10Gl2qRh7TRxclRBmaNsYmZWJxbroOzV+/xIe/Wr8ojFhtuXG/r14CJrx
	8gLQ5OJXb2fQBr9dVxTERs11RJ/m68iARSnXzUHdSm/mSfWeBON6bbrNnFCmBFGr2AuB7ifOZLO
	C0py8fT0j9SnmG4oCp3JztsBaS7+FOVN6eCdl+fEtPlMZ+sO68UmeWaihFKgoLUpdokvvh6CYJR
	3MoeqJAyqQ5nybIBvwLCuhHdcVcVchYACGr+KQCXo6R+EbUXzUrQqI3igml+t/va9EfrBlAGRbm
	ZZJyRcnxOm1x67NZfLCcUNS3hcYKpCbLJVE3Np3sOPbmPuNxPjDAcXG5RgNxpXe+S4raSbmng9g
	X8yO7FSShq6IIj7pPXnZpljs5i71riVY66esd9twAEuonoCQ7yflvqNKXOYL63cipqdQyF7OsZC
	GuvnipZuEKRiSk8PuE2e7ZUCpuax6Po/diuMor1wN4RWaX6dRIkn2xKdt01aTbIxQH7/6vtuP02
	pooCAxSNaBv0b0e+1UHg9Eq8jBFXlRE8Dn1r
X-Received: by 2002:a05:6214:509b:b0:924:96fc:b148 with SMTP id 6a1803df08f44-9249d048c6dmr80774836d6.29.1797974467091;
        Tue, 22 Dec 2026 13:21:07 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm85426626d6.14.2026.12.22.13.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:21:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:21:05 -0500
Message-Id: <DNRKR6RLQVSH.KNPWAUBROKCG@gmail.com>
Subject: Re: [PATCH iwl-next v2 11/14] idpf: psp: add support for psp tx key
 deletion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-12-stani@google.com>
In-Reply-To: <20261216102331.1525250-12-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for deleting TX keys from the SADB:
> - Introduce VIRTCHNL2_OP_PSP_DELETE_KEYS (562) and
>   struct virtchnl2_psp_delete_keys_request/_response.
> - Add the delete queue, filled by idpf_psp_queue_delete(): a list of
>   the TX keys whose SA index (hw_idx) must be deleted, which holds a
>   reference on them. No deletion is queued during a reset or remove,
>   as the SADB is flushed then.
> - Implement idpf_send_delete_psp_keys(), which deletes up to
>   IDPF_PSP_DELETE_KEYS_MAX (1018) SA indexes per request:
>   - the SA indexes of a request the CP failed, e.g. because of an
>     invalid SA index, are retried once each on their own;
>   - only the num_sa_indexes_deleted SA indexes of the reply are
>     removed, the others are counted as lost;
>   - a request that timed out is not sent again, as the CP may have
>     processed it: its SA indexes are counted as lost. A late reply,
>     passed by libie to idpf_recv_event_msg(), moves the deleted ones
>     to removed, at most the SA indexes counted as lost. A late reply
>     received while a request is in flight may be the reply of that
>     request once it timed out: the SA indexes beyond the ones counted
>     as lost are held back, and counted once the request settled if it
>     timed out. The counters are reset under del_lock, as the mailbox
>     task runs during the core init;
>   - a request that couldn't be sent is queued again.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  44 ++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |   3 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  30 +++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 240 +++++++++++++++++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |  17 ++
>  include/linux/net/intel/virtchnl2.h           |  30 +++
>  7 files changed, 364 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def=
.h
