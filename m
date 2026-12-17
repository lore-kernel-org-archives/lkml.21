Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481518;
	b=X69Pgw+2gAfYREemtXdL3T6MMV8iBrPPfBOl+WeLIVUfQf9HwnxjWn/GZbgpUOkPmRVi
	 hPfi4W6WucL9taPykeNj+5AR5WOdOBz1vOtxoYkUAyNfBuAGtHEtlRBRP760LcJFO+CyO
	 g+sTwgGLLaghn2n0BPfder4Y6R2R7frz3gly4F9VuDgrxBwE07QdQuTexSllfGqv7uzZJ
	 W1dQSs+VxvAGC0ING2Nx+5iLB4huDn4Bq+P6clO4+mcNdVHTNhf+G1RZU9OktlaBbqBEb
	 3kAdNu168JQ6AVD8WtEf8jTQnU7fbOoYWGhS3ZGYUOlp9gU6UvoIJPNlMJLDdQBLvkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
	b=rFiS08p/jbcqBdI8rtPjPkOx2I+l3xtFUeiLbb5+YxXkYX+Cj6pIvOGFiClgUGFRbZKy
	 7Zog7hAqgxekpCLg6dICF6oLv1ezgGO0BYRN/ww14IvnRh5fMccrGSFLL9i4lnJ0x6UFp
	 Ns15N8Sotk52aHYA0YtGMSfqIbLSglmT3fb79MgxLTq5006XYkd8eMPAwlrhexmlcuVU3
	 ump4EwtULa9GdJq0j/e2H/jn5VF8QD7xBE3vrZP0a07ftnLd5rLKYCDLsb+KBuKh25aOo
	 doJyy4t2I7NcjtHp/YJGqKB+G6/4/GFkzXW+HLvCce4rAp/52ewMe78IQDzXj/KSlCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGNVCrfv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4A8606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGNVCrfv
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560369c1dbbso165711cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797481517; cv=none;
        d=google.com; s=arc-20260327;
        b=hsh4q4n7oPUBnvqEoGpieK13R7gYNeOT28zzFacq9KxjedsDVxL9GUbyPRjupqc8Sb
         IOs4mDjW8gW3c260eWSiV1aceLnwaUfENGwIj5raOMSlR1uUFAgEU3Dxnb9d7P06f7It
         h7R4+mMwiGOr+ATWMjKPM8y0gKO73OTGqCGhzIWT1voOy9wgot8gtlEXBNGYI88opglK
         03X5iYOZdp6aJdg5ZWmWuMsyqqU1T6OsUvBAB551KF72mr9MjtMNTaksKfBTpUiW0RjV
         eU1h3dILfhRovLKvo66z7wep5MlwY0XPG7aqC4TqrI/rGonuOjisBhYLWYhdCrwAsROH
         mNSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        fh=Tu7NHRGKu7fKTJhZiZICsgKxMdnyN7x8CIcfad/8LtI=;
        b=c7zPxQ1OAoRFaEzrIS2WyPnUpcLla08Khe6O7BGXRpNetxR+yDbKSDYga6zeYtnbBS
         9QOUQWeA5XivGDxD1IYUOJ2SIEewk7uO/2fBHgW2nXJ1mrf6TNsk0a+UCo4bcgK331Mi
         WGp7HPYH4NOvZZdRxpaxDc8Fk2wP8i7fzooDTUFJ8DcGh3OH+4GOjyWs7cKXjoCUIL1S
         kNRoMqY2AE47e6OdADbzkErBnfv5DxRYQO6VAeF6/Q/78LIe+aKnnVfgseF2EtaojhWz
         SgvvUHIPAklK58L/RYzLiNjo6AbCTiQMh/SgP79K7vqF4/RrUYnTju7Fn0NL5qu0I8Mf
         0CxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797481517; x=1798086317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        b=CGNVCrfvICY3r8kYObXq5H+PZuNG8Hm6Rni0wKdJRyFxTcrQACa4vQ+RQ3or7f2mv7
         G0EDq7P4sR1IiZXZAk4iMpMQ+riE0bwYPNirGCplD2rhJQFzG6WNT/ahcGWBFwfOs695
         YYBX/WoFAnjUQNYXTapDlhGjTnBlPGJlFOg5FTCrRGQteR5QHwnr8BASFUANrdgBZkRv
         dB6ASjAfcF4KZsOBDX52Ixvz07LrbDUcSlRN6AkWGGxtuqZEMhbcWxE2niUFk1eVcs9w
         xFCbal5OvRcCv+wYx2NNFTKSTwNMcQrP8R8nYG02iXeXcg17mXY/bxqNccY1YJgmHVZ3
         hy9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481517; x=1798086317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        b=OGn08e8k3fPoJ80rtR2K6cCsSCqeKxWv8770gGws0tZgUmCCRgWdaOfQGlCDqNOMBu
         2nO8RdP6BMWDqxlhwHhKLVFL+icYOqF2xZxo9YAEO9sKh54HC5qmzUAwLBvQGtY+gTOr
         P09DdpBNVn33czaNOXlOU1HJk0EOUna0A+kzySDxdCI1tA9mNYuHMpEBi0tHOMc9bh7j
         egEsPqsOuMjSZ4mzoBzrqHTX/CPoCtyNl+dH2mFud2hofgY6UEMXRs+lg5WfRBY0+rNa
         kRKXH9rsyNfNpMhaSYg0rGz3CxOrnw0wIWgSZeSUQEww2anefQfCDT0wMePIxmnh3i5M
         xl9w==
X-Forwarded-Encrypted: i=1; AL+hErEjJKd7IGxo7Wp11lnU7P0xaM4Bxxzl9nWh1Jz2094/M2zss2ko20kVS7+1xp+rvSAimD3SizypCnfRJio=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSO320bh9h93sOVliGXitg0E4X429ILYdrhipjRaERWU7ngq6W
	EvHfShQceJjVeZNGq64RMv5syKO8pzv6I4sAZt9T6L0SItZcmerS0iSqKYC0qoAnVjb05cE9FLM
	nw4zrGNpF6MJA9tJtpv8TC6Kmv5QmftqQe1luCrLI
X-Gm-Gg: AZFdTZf54fQUD4+WTT3PIPWa8k6QcooEJ0CH4/zbp9HvparAo+S4mTZXI4S3S4dKqTC
	bNzsr2x8ggmSdnKalreHGpv1gkfYrXlgr2Gc0RJOlXilx5n8e9maBKCIlS+UscrV3G97IX3ptyZ
	yF2mPtuiAMcCQ2lCehdInvSSDGw104S+DZeSvQBdW+xaob7bsU01kzmolzqfh9W+g3a90syLc5s
	502oJmLXi7csjbMKtuq0F9HId/h7EBqcaGR6qsK0sjjI5pWCBJOGJtnlKKJdkpu0acg9Bf4/+aa
	Fh6pHg9jsQ3uPuWXaCedzsKABZ8CjadX7tBRPQiMlKSFbp5vgcRkBEH5EpHL4ImdNqfRhOAsCKc
	OWdTMvlZR3dMToTr6lUjjuVaSMvGbcNkB6eueNEv357eqa2fB5ImKR58UZAi6gmHdKlHG4mApJ/
	VB4DxYRluC1uPUnqqajISixU5qSZWUs9b+8aGee41uLocriw/yzPrl8R/UxZT3Q/RJ2M6KyA==
X-Received: by 2002:a05:622a:260d:b0:55b:ab4a:6fad with SMTP id
 d75a77b69052e-5604a1c898dmr7260941cf.9.1797481515948; Wed, 16 Dec 2026
 20:25:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com>
In-Reply-To: <20261217034734.253531-1-jmaxwell37@gmail.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Wed, 16 Dec 2026 23:24:58 -0500
X-Gm-Features: Aa3M54pz7gY59A23AD9eMut4Kvinnbg5E6oyjUKhsokseMoAChP2rAEihTk9IXg
Message-ID: <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Jon Maxwell <jmaxwell37@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.com>=
 wrote:
>
> tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> TCPCB_LOST on every skb in the retransmit queue
> (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> TCPCB_SACKED_RETRANS set and the skb still accounted in
> tp->retrans_out.

Thanks for the report and patch!

It seems bad to do an undo operation while there are retransmits out
in the network. That's because, if some of those retransmits repair
actual sequence holes, then that means there could be real packet loss
that the connection never reacts to with congestion control. That's
why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
bails out if that's the case, rather than actually performing an undo.

Do you have a sense of how the connections are performing an undo
operation while there are retransmits out in the network? Do you
happen to have traces or packetdrill tests for this case?

I am busy with other stuff right now, but will ask an LLM to try to
figure out what might be going on in your scenarios, and write a
packetdrill repro test case.

Thanks,
neal
