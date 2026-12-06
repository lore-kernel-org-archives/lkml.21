Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551595;
	b=I/Ge7sPcLjN10jUfGG0QyqSLii/ei1LU/8s1F1d4x9D4BFv+OlPtVKN74W2vlyog9E7t
	 BHwTMsQeEvXm0GIPa8LfawTg3Wa3sKfR3GoHVNdtHB25wOVldb+DJcN84/3WxQJCNdgGW
	 VQ9tvRTVBj7D1lkF72fmDQJLlsMqonZzg6KLENIhQ1rTFEYLDuz5eFv/LvrjA5w0Xvu0+
	 D4P1PNfJeyEyXTPPPR0IJMrHK/hcE04kumI0+Dwme1Z9xEFuUxkWhNLoW0Rh1nrzLcpCd
	 hdZYSNCaJBBFR9e+puqedd+cAd93jP/2Ru05mACDtuAhY5nVOYbKyZYZ8WuV2fvYYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wS8L2DiBeM4GcsSyhzq7dcOvW/dkMTslzSjmcDD6jxo=;
	b=zUemfHVxvaFAa879r54MYGQ29XjUPw/ssEFWz9gAP6NP5Wjk7RC7e8OFY60y4bVnJebt
	 Qfe0h1GkJLeSC1bhPxVjf0Srx0xXpLQZbvOB79L/L3s+NfGNtj07bR7Uz7MfwtXPO/qsp
	 RCYeSS9V/R45olhEsy34l429SFW6uCNn7L9Glszq7PQAFR/TLgWrYJRSb+O7LSz5rldJk
	 8do8dvNlfYUEctjGMd+murIJsJz1qL5TsMOA1mfeov+7EA1o/cX+emgkY7iXESFVwX6mt
	 Hz3Qb5zy39NWMgKbiBJeJAnCZm8nMQlUKuDVwBUre3lY9ExDh3tqq5M8RXNNpASk3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwrTKGma;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60D3606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60D3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rwrTKGma
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2413827a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551593; x=1797156393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wS8L2DiBeM4GcsSyhzq7dcOvW/dkMTslzSjmcDD6jxo=;
        b=rwrTKGma7kvtJ22v/Tf3jvNecKwrSvsvIgD2Vxk60URJzgV2u/4sF7YqdFR7DBkpOR
         h5MzoaID37hNH0XQVlK208N/vhr4YNJosn4wmegiyio84jklNgM/+mXMuugfleTpsB/X
         b8DnMKTq+RCujyFMg8qftEVd9xaHEgbPpXW9sMpxav7Rcz1Hy54vhax5/DibE6hRBSFm
         +p2bHjKmLFCzcln2r9Q3FkEt+VSE7k+lOvZ8AMbePenBOMBbvx2EnL6SYix5CboXtTQL
         DFJBEwKZX5VsBp1OYxAePzNxWO69AgnVZg10KmF8Nj7xNFAMTdR/ordQnNXndPbTHNlA
         oE1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551593; x=1797156393;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS8L2DiBeM4GcsSyhzq7dcOvW/dkMTslzSjmcDD6jxo=;
        b=V5tW/8EmVAxVjUfdSr3OThB6oucunrLfAj3vl7RWeg4nRdrljeQi7xGOxfpuGY02O2
         58cX1EKwvkvIFL2eTMja48Cnhd4LBazEsyE24PzTQVmg+sl8tLhzp3+kAZH3KSxMqQNY
         uBVutpGhqkF7IAIcHXI0zjLyKbuHJEdScmMGAJfVtSAshijqVTeXqFtfgj15+z23ts9b
         oHGsDSLHjXrNAH/Sqzlw5fvFZg9evcnUsxrGUWmAAQgleG+s5VvLoV7W2861bIwMf2bS
         iKhgzKZ/0eUkCpNkMbTvPAzJhf1hpEsjBOhozveIqJs+P+4x65wjYitH8nZffskBl2J1
         c+Xg==
X-Forwarded-Encrypted: i=1; AL+hErFbHYtt8kVxSJuIYuDu7geEUk2JwdQ/Kq1mxfFjSC3rNvrS277tXXjo4Zs+ETn6Dq/dN19Z0+3sv/L2d1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiYOoTVC5RT8UDG5rtLp++saERthpoMmOr+B+DCfnTk7ACmZXc
	oICYfj5HWmSSINP4qcf1kBxdkvXo8z39Q93ds5et/Ez3nR2VFqz49/gsAzT5rdEZYcQYCp/IDWt
	awf0PElqQ
X-Gm-Gg: AZFdTZdO1N0SNTeMHXqtSQadFORR+HeTD0ar0Zj1mm9R82EL/Fob1eNrRYqkMoaTK3o
	CROgBMW/ZqaHMzNGMamhDiHhD1VYetGrROcqDP0DoSaDGWEUHamIEf3BErh9+Z+D3/KdB57haqg
	4SnzSfrgyd13FF0qsU1AAGKItiWjvHKurb4Tdv+hCgPpl3lSDXy1QrfnBNcBCRZ/qOPObGM7Mmp
	T03hR58Mk9+dR+MvWdJVirNZzwPKM4xvkUZkq9nqJmOu/RAobXy86w7QhuPpubcgVStQk1IEsSe
	slL/oJ8kCUNW3m5owTO3h19gcwsDV2bRIIKi+iAGRMPI7/c75JkZJ6/DBBpDNe76SuoEYg5hLvg
	mmhdBIelZtodebzAKmLYU4aRzmDIC0eyOKnHalcpNSPOzTFePJEOkgljyay9W7Lvc/dztjHcdRS
	VMFtGxL0baOBrbf8LXGa63X7u/a3HPz63BPxanY/E1rUg9sp0PiEehNd9XNfEjMyE2OQ85PJ04H
	WVQjbhbgOOr95QdrjXIMqdyOK07snX+2z1ltTjmcTRTcTTy3tpa57ZnpcIx4KLa4OgXCGDWJvjf
	Ikx44LeMNJRFsncRJa+xYFe6nkcZbv8/pC/UZ6EV3uRfbzncFLEFLp5bUQ1QN+5UN/Ul6r/oqep
	4yh6NjzoB7AsbOTRfTYNQy1bTjFXNqpjxHs8qVpDLABCCcvmBlJLyHvepklCCL9hzbktl7vJKRm
	rMNkyk+d/FTNEd7ziPS7nPJ3xqiLbMziy8YDe+OaoChXbx4uzL/fJvUIuXkXPjQBi8NymG0Pt8d
	o6IgYr0030atY5+zo7I9EAL93CGvbr6ADiZ9RV5Z5Z+uaq02b1QMrSEN7s70MOI5uhcZOEb+o+D
	0BBh+X2SXE2UD/39AehPVjRNN7YMwM+kVCCtDSvz8R8V2AC4ddXtmrB2mN/4VUKt
X-Received: by 2002:a05:6402:13d2:b0:6ba:7eb0:a289 with SMTP id 4fb4d7f45d1cf-6bcc13563ebmr3962851a12.12.1796551593225;
        Sun, 06 Dec 2026 02:06:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm325708966b.28.2026.12.06.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	alvin.sipraga@analog.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	paweldembicki@gmail.com,
	tobias@waldekranz.com,
	daniel@makrotopia.org,
	linux@armlinux.org.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/6] net: dsa: offload_fwd_mark on unbridged ports, bridge numbers across switches
Date: Sun,  6 Dec 2026 11:06:31 +0100
Message-ID: <20261206100631.1490006-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.2b0286434221c@google.com>
References: <20261128165206.3248835-1-julius@bairaktaris.de> <willemb.2b0286434221c@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

willemb@google.com wrote:
> However, the series is NOT ready to merge: [...] and bundling of two
> unrelated DSA topics targeting post-rc4 net.

The two topics are now separate. Patches 1-3 are superseded by "net: dsa:
FDB events and tagging after a port left its bridge", whose v4 has the
RCU free, one read of dp->bridge and the bridge number check in all
three taggers:
https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
Patches 4-6 are in v2 of "net: dsa: bridge numbers across switches":
https://lore.kernel.org/all/20261206100504.1409651-1-julius@bairaktaris.de/

On 2/6:
> bypassing sja1105_is_link_local(skb) in both sja1105_xmit() [...] and
> sja1110_xmit()

In that v4, sja1105_xmit() and sja1110_xmit() take the bridge path only
for a marked frame on a port in a bridge with a number; every other
frame reaches the link-local and control-header handling as before.

On 3/6:
> it fails to check bridge->tx_fwd_offload (or bridge->num != 0)

It checks bridge->num. tx_fwd_offload is shared by the switches of the
tree and written by each join, so it does not tell whether this port's
switch forwards for the bridge. The bridge marks frames for a port only
after switchdev_bridge_port_offload(), which runs once the switch has
mapped the bridge, so the join window is reached only by a stale mark.

> Clearing skb->offload_fwd_mark on egress redirect [...] fixes the root
> cause rather than only standalone targets.

Clearing it in act_mirred or nft breaks ingress shaping through ifb on a
bridged switch port: ifb hands the redirected frame back to the port it
came from, and the bridge needs the mark there to skip the ports the
switch has already forwarded it to. The redirect into a port of a
numbered bridge stays open, and the v4 3/3 message says so.

On 4/6 and 6/6:
> Fixing dsa_bridge_num_find() to check `if (bridge && bridge->num)`
> fixes both Patch 4/6 and Patch 6/6.

Patch 1 of the bridge-number v2 does that, with Fixes: d3eed0e57d5d,
which patch 4 there now cites too.

> dsa_tree_list and dst->ports are mutated under dsa2_mutex without
> rtnl_lock()

Patch 7 there takes rtnl_lock() around those changes and around the
registration of the switch notifiers, inside dsa2_mutex, the order the
drivers' setup already uses.

Julius
