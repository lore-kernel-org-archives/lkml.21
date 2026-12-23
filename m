Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005119;
	b=mpkIx6jVb7LoNTHPk8q25YYtpZB1CtaM8+WDSJ9/S0KFI9n0W4BxxyOGlomGXpBLa5mP
	 184zNjNKySd2UQf9dokzQvtp5qVueHms2iJxtfRDdBlFbzMw+3xVR+PSDjB4EdHwVvVR7
	 VX3iXaaNLAyviHWPsplLpEi6Ri7EQzhWVOGxOkbEqi9UlV1Hwv5apD0pKeZlGpISGSshV
	 VYydF8cP4otYGNbaTvVdzmxrRu7158Tn/UvEfztXJtQD3zjTCO9emUCmkQe0efeLDNBqb
	 C8UvAjg9V2vFMgmHuc1MDcZvGkDO6ZOk73Q65F43TFy8OMLGHnA65bScmqf/7B61TLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
	b=eT6stNlZM9Lmtz974T/pJ0aLkMrj8YO2fQh6De3bPglCCGLMed87ZNGhUUBqmeMoMmTu
	 As4QAicyDzimul2ifcIhXWUNNQ/DmuAikAaX0E4CmGggIEquCwCpPQpW56u2xw2FRzUE4
	 q716YIeMWp1JUqkcmNsKqfLOlU5ysf0sRMC2XIqOYTiFddP9qfcJf7qmnTI/4zmpvSUo0
	 MLNNrt2XyjQxNM93cqOVchXdPvhHwld1YFDr78xPP13ciZFbQNuAt93zGQ3tBy+tuCdeQ
	 mA4Bfm6/bs97HyydvITjhslg79zv433CYNIIq2nu6saP1BD6qXl4XUEgN9Z3hnGna8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764DC606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764DC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so966601a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005119; x=1798609919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=bFGmdVZnx7FSn6d1Eqv8hAqNo3dZgXIAYp/Bm2X7z0UFTrNI9KpXAQTYUDWcmrmfmn
         tAOkeJPdVDTtgAK+t+5co+Fsjodz2Bef4gblXIOl1gbzujozTbSHBdTTc/mt9Ecu483i
         ptQEMG43hL/6B8XY9i0Fm9j4b6cjSAJtbtOGTBgxZ4XpEvTDV566nNAdY0lSpwqnPa+/
         Ywbw0oRVgcVYGJoIATxoK07rx7sgXLSq4G/Qe95bFVo9XAst5/Lp0ZWV+xjKolrt0pGv
         drLvw70JyaescFpWBaFT3d5FW0097foQM85Ke2B4F7VHmbJYfXVzBHDzTQFPzp1tIov5
         Pr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005119; x=1798609919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=QsAs7ghEvGzbCHQgu3xxnjfTo1R2HZVAopA+u364kVmp0KUUwa8u1bTN5jsgB7ig6l
         opzZfjafs4QygzvGhNZiZl8DHFwd/S7RYo+RUl6Av+TuerItA4Id+u7MTqX2cGD9BD1e
         MSfGMPwczR8DfIjGM5KQ8pS+y7m8/bLp92Tm0r1lB8lmPjrwQGs6GA7fQbLryLvqHO6L
         KAaiTN4+lhOxLdHfyX7GTcP/u1P9V3GefxUPCnxn9qQRn6SG39qez5iZM7M46lihwMqn
         uIhk9HFOMmMx4SZrLocDkuvCy/QsHLiVw9i3wPMl7Hg4zw4TFE9krRfJLSzExm1rPKYh
         LMZg==
X-Forwarded-Encrypted: i=1; AL+hErG6LRG+2nSnQxlBQAnttwCdEVrft2JFMTLbXAJlRLsDkgNi8B8W0GPik4Cm6g3Q0a812e9cBPbuJoGZqTY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqnkF9hzSciF+8K/b+GRLi0SEuTyIPTJLk55TS1SVATFaWwsq8
	gP74dBbFYPU8PrkA/cXiu8/iTOxUpXdYUSBV8l2sy+vPA87NzrPNd3xd
X-Gm-Gg: AZFdTZcERSm8PBa473S+8shReWymwIuT7n818xaB93X4VSu61wGhr65ioBhIHfbZWsC
	4HWt1FX4aMNAOyED+3VdqyQg9JKjbV3b4obLbdShbpNGz/rnAts9szqV3OoRSDXbZxCv3P1svue
	i3CYgoQUNTxn4WFZDDq4D4cxYVtplYTZysHTl22Yh/0Q9cQpjLneZG+eEsXQf4YKxYaolde6iv6
	K8e0fvrgom6LkNK5OAfzISD3F0+1223XcyuxNDdMgxiqbiIgut9kFxO1iPo5JQwZDadyck9MmKQ
	q/07gUxB+q18nfFwVMQlbRUi28VQuEfkYx4kGjKd32MTZXQtopbwAoIdx9Tz9rvOxmEb2FVeS1C
	Z6KYYoN4sTxvB2spaFnBuouFBwFzlkuVSRbg01w8YJy9nWKxBv6FgFgpIosnsAY7va9VjKwjn+R
	StxDHn1I5fExcMP8U80OneoxBRRkPJolAxB451bDOSYpT7roFCb23xOPN44/HqqaTqwoOInUtmm
	fvDdMLWge+Ya3RAOoiAPlskdQ0myiPGseaMURnqb79W/8a3IAIlmbDiCks5Fpi9LU1Pk5rykdeN
	2ery2DAzpEisF0QvZ6WWVd88988ks3rnK9jb/XDHVfOnhsuBm31ubbUGmt1HRA==
X-Received: by 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3739444a91.44.1798005118651;
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm3713107a91.11.2026.12.22.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Wed, 23 Dec 2026 13:51:37 +0800
Message-ID: <20261223055137.2751746-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.256c4de5afa9@google.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org> <willemb.256c4de5afa9@google.com>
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

On Sat, Dec 19, 2026 at 03:48:02PM -0500, Willem de Bruijn wrote:
> Both medium points look valid.
>
> The series also does not apply to net-next currently.
>
> Please address or respond to these medium comments and rebase.

Agreed on both.  They have the same cause: the queues are allocated
because packets arrive, so they are charged in softirq to a cgroup that
did not send them and cannot reclaim them.  A GFP_NOWAIT charge then
drops fragments for a container that sits at memory.max with page
cache, and whoever created the netns pays for its traffic.

The problem I set out to fix is narrower: the owner of a user namespace
can raise ipfrag_high_thresh, ip6frag_high_thresh and
nf_conntrack_frag6_high_thresh without an upper bound.  Instead of
charging the queues, v2 would not let a netns owned by a non-initial
user namespace set these above the current init_net values.  Such a
netns could still lower them, or raise them up to the host's values,
and could still hold that much outside of its memory cgroup, as it can
today with the defaults.  6LoWPAN already does not expose its
thresholds to such a netns.

This partly goes back on 52a773d645e9 ("net: Export ip fragment sysctl
to unprivileged users") and 18dcbe12fe9f ("ipv6: export ip6 fragments
sysctl to unprivileged users"): writes above the cap would fail with
EINVAL.  Would that be acceptable?  If you would rather keep the memcg
charge, I could charge only the queues of a netns whose thresholds are
above the init_net values.  That avoids both points with the default
settings, but needs to track per fragment what was charged.

The patch still applies to net-next as of 73726e7bf8e6; the contest
failure was a conflict with the pending net patches of 13 Dec.  Either
way, v2 will be based on net-next after it reopens.

Thanks,
Yingjie
