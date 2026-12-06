Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594044;
	b=n9+AE330UohRJ8CtRPVauWexgfGbpXVRbKs5GRS3AMJ96YwSv0pTwUr0COJ6uXSb9Gae
	 umzxrgqNQJeGxG4J71MwHX2bbi/BnQX5pjcvqBXTxi3HH6kssj4EUEFmVCjuxnN/M+slM
	 BMB0i8TOvY46Mm5xMtpqyJbpiDTrtY3lvZM326xFqrT0xdDvYVW4pU81sQx6SozVeLEEt
	 9pIhcqqS13Ra9hFEqdHiETUeTriKzP5qiZEqOc3qVCbgA9ilF0P/1tUnOKxfithbZzVfh
	 5SMfVJc9yexv3gaSwG6FYQsqinzkHSMYfgQmqqjaDi7wfEs6FADxEvTjTRYpux4EH4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
	b=YHpueB1tnkqJ7JIhYMEv/bxnzVmUwxEecNwuksCTAyHCPaH7o3p7jlfkNrvEIyk9F70k
	 mP0c2XyQciL7+WO7gUWqjIMG0vhpPDrsJhdMC+qVGxiwHztLn8bOwiPVfzFMHce+HjnqA
	 VRnlwpACzNNua7thXnIyY1IQ/QneyqZ+GrdeLkn8kQiHAtLogzjAhw3hxGWDZHRBPVpoL
	 RUpsPYWdvdvVpWHp3/pg36Z9DerskclELv34v5Juq9WD8IZa6ZOUAad/ZMtlYwcgeZW/U
	 7UTV1uqaH0AJ2gwMCPtP4yCzRi9MsWV0PWYazENcBo31KxKznub5a6fu3ydbf4Mf0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPG+5YbM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C7C606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPG+5YbM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so24310305e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594043; x=1797198843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=hPG+5YbMMK5ZlfJFedT/ZPVax1PWRUrNri/28ZogEuoP1Q/cKrBRoylY4X3F2trspk
         R6AcsDmMDlIIXuKdWmBVXv3uF8Rffm9L+21+aURril8fZDTH+ZEB3jX/nnRA3WF9qPSh
         zfJ/gYw76G1iCZ6ZY0N7eyfj4RQguEfeCANXPB06zjOJfKJLPFYIaXcAPXoMXOZG6EHn
         8a0IgNMk4AFFXcShuncOA2kkhc3iDEr3ez6RzEbyuJdjuIZFvJzgEKWp1AlK7vB8FY8I
         qfGe0pkNqlkOsYdGPC9bLkMiwPc4Ae2ZFDWEzCEleZnI2j7BnqFe5IONCvh9Lfy6u8dj
         r8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594043; x=1797198843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro7RstoRtd61wHS62Oq049aEPUqUj2q5JuQqL9CKnXw=;
        b=L+ulX2urI+2v8n2uXhtZKtMNxjS+XgTv/3VYUqSJlMMvchWHwYfFZFjp9PVru6LmiF
         AgrmUTwEQV9BbGuqsx0eowI8zWxHACgEOO8jULuCrfkM0xABv5asM3Y7kb0RJnDJ+5tG
         2OryM49bw8vG7vztRizyjNcLG1a/AB/UWA72c+aPzN5NElp85vf/+dGHHePEs+sI4Wqz
         pKxDtvKI33CwCSLl0WCAAGOTu6p4K4azlFyWJYgQ+oFk4f3P+TdVnYbMc8/6a3nFXG8i
         bjE42aZLTxQJUQv7nRs0B8T4PQLO+95/2MRtAevphYDVdQDDk7TtxKJ961yj0A3XRIx1
         FWMA==
X-Forwarded-Encrypted: i=1; AL+hErGL+1faCdG9mcUhgoqGUFUsavkiz4itGecmRysp5ccm79o+9ECYzzCbTyp4ftSu5EGfxJsnLFGPSEnA94U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rr9la8F3EissOL3PmlhAQXrJ3lLmtpWZK/E+yRP3WPhWNc9T+
	1hItBpVnNgkDUVIvVgZw7sG+db9rMSyPuXDxXe4FAnQhQpRK5lITIoSe
X-Gm-Gg: AZFdTZfaMePSSQoKCEyMOv0wdKv7kl6sFGoGU0hJiHGEXG4DtDQ04xIKLi43xrPfwdC
	lX4TgS6n7tzFnS5Zgf1TMJJdOa7WbToZZMuCEH+U6n2NyxVhlskBTc30+HI0Z7q/r38jHCbikFg
	cys0t6RlfD8bazSjCTDd+9OZqR4Z06ZkZfwp2POMJPHXUZOw6vpDzfSzPAdfg9scT3MD1giWdlr
	XuLcQzABuvEA7LJmcr0afw6tVSPZx1cf9k0sV6GXnch1DGtV2luHeRMkCS7hCq7M+rzdGmtpXeR
	DREw8GK2YOTDeQw+LeK1dyEyFp6jXyKKCKMjo7iEHhm/tvZVYxs6pEWtnQvr/J8vrF0jCbpShlV
	mz8n5mMVTsxWCnJ5o3cEMsWGWUBfGNGWvKwZrfg2f53Uixr0RSbZRL5gG1LvzLe7z6b7RW9IB1d
	Gu+1lLuXbklHj2g0TFc27sgRCRZrXWWVvL4ihx+Q7HqW7oOsyyX+In5uTKIk1jKulFOPC+3lW1S
	uFQL7dldk3TOLQEaLavcXfDlPzvEhm0S0St93aHGNFk57o8d0+vDm3SLiJki4un6z4fLW27kxwS
	k+KUoJlgXxzTr6TkUmWv9LQYcG1++nlQkzCevgbdOT/NiPw3P3VDtyN1Q3J5wnNSEZZuiBjAQ+5
	C
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr173854105e9.28.1796594042752;
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm372300585e9.2.2026.12.06.13.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:54:02 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Thomas Walsh <thwalsh@redhat.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bernhard Thaler <bernhard.thaler@wvnet.at>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag on refragmented packets
Date: Sun,  6 Dec 2026 22:53:54 +0100
Message-ID: <20261206215355.93487-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206193504.256703-1-thwalsh@redhat.com>
References: <20261004212429.3648-1-parri.andrea@gmail.com> <20261004212429.3648-3-parri.andrea@gmail.com> <20261206193504.256703-1-thwalsh@redhat.com>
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

On Sun, Dec 06, 2026 at 02:35:04PM -0500, Thomas Walsh wrote:
> Prior to this potential commit, when bridge-nf-call-iptables=1 and
> bridge-nf-filter-vlan-tagged=1 are set, the first returning fragment
> was untagged, while subsequent fragments contained an 802.1Q tag.

[...]

> Tested-by: Thomas Walsh <thwalsh@redhat.com>

Thanks for testing, and for the report.  That is the pattern my
reproducer shows on an untagged port.

Pablo, Florian: the series still applies cleanly to nf/main, where my
test still fails without it and passes with it.  Is there anything you
would like changed?  If a resend helps, I can post a v3 with Thomas's tag.

Thanks,
  Andrea
