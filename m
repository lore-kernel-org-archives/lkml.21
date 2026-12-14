Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266812;
	b=JsRYoFk2hasjv4ISFwqFzGuvui98lAnSQULSBMJqA7QaJods/C5EdYaTpQz/feJyoMUN
	 YM0klimMRkIK+6+XbMjyBkNre0R9TTQhbS/FQyKqxn0cmiswagcSSLItTDwQayk+yTHKl
	 im+ejI8xo90glSjG1vn1NeX2P8EoPGBw/kqopFmncjO24E3gV1bAoQUdXZR0iO08FWLe5
	 iQTfqgayXjHw/wn9n7pTV3z5k5vGvCj4P/CSWP2qtAQEfDu4sUVw7it/OIf9F/SuWaWfY
	 soIdEfSsTUOSCkaBHMl9c2eDmo4/kRehu80DOVHfAy+9YCHZYFwHpVb++vSftcLcQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266812;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=63VWdUiMTYJU1Q23vKz2HvFuyb1Ot5RtqBCEevojcaw=;
	b=CSNAqjaHIZMaHURBVlgUpYbnTV38sPjnuid5mut7tROV3U2UdCFCDPQjgXiBrjXQOOBd
	 Oq/N10ZW2fQQhZauSE+U3o6m31TEEPLw6M9X8Y9KeTEFIYySxeyAcYSorItbaiRvJDjNF
	 jqLs0bitvWJw2NjIhSjlxLY9AGVU0TAeqmYqOqyYV+tHu8iNX4KRPDSMQMaEI3brJw0TT
	 fxG+U9gEtBPTJjIYh3hYyqOSlX/p5VeNRwbN3W9alzVPoFs0jC7cx6HfGFqMcdAKk8HfL
	 0LijsHoWXtfjX7e6tcXJGKqAMVs+CAlYG2YwfSSG3mT6cAqwRHkCVw6eB3ZgGi6+EHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfPirTCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC28606A691;
	Mon, 14 Dec 2026 16:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfPirTCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1B91F00936;
	Mon, 14 Dec 2026 16:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266812;
	bh=63VWdUiMTYJU1Q23vKz2HvFuyb1Ot5RtqBCEevojcaw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BfPirTCLNXpOv3XGuVsvuW85+4HYG/obEhQ230Ir7N3WSROxwshqiM+NkvGCkNMgF
	 HTBgyOK9D+zzYVV6Y35EM9xC4d8qTP4WUgRpc/e4Km0qeLZCwtXTttSZuEj0u48pAV
	 Jr5yynRxJMkVA6P+80C6soWqGMGZwiKBHEZLA2XQFJh8s+zRv/QaWoza0Wq0BwRCdx
	 sjHXr59vwQutjG1AniIgcAZ29MTmnxVbEeEGqNaGZW62ZaA8B6+njDi6rDzUIMPnw6
	 IzRPgVhAS8UL6/WL2DVE9wtpY9Br//vcwAbKOZELxAymFmsYEusfeGjmx3G1DCUUKk
	 xtf4JW9Kp6fAw==
Subject: Re: [PATCH net v6 2/4] octeontx2-af: Fix channel loop wrap in NIX
 backpressure handlers
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 rkudurumalla@marvell.com, sgoutham@marvell.com, rkannoth@marvell.com,
 gakula@marvell.com, sbhatta@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org
Date: Mon, 14 Dec 2026 16:46:50 +0000
Message-ID: <179726681099.3136.6999481343310829334@kernel.org>
In-Reply-To: <20261210160712.2112829-3-nshettyj@marvell.com>
References: <20261210160712.2112829-3-nshettyj@marvell.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message of "octeontx2-af: Fix channel loop wrap in NIX
  backpressure handlers" says both nix_bp_enable() and nix_bp_disable()…

--

octeontx2-af: Fix channel loop wrap in NIX backpressure handlers

This commit changes the channel loops in nix_bp_enable() and
nix_bp_disable() in rvu_nix.c. The loops now count from 0 to chan_cnt with
an int and compute the u16 channel number from that count. This stops the
u16 loop variable from wrapping when chan_base + chan_cnt crosses 0xFFFF.

> nix_bp_enable() and nix_bp_disable() iterate with a u16 channel number
> up to chan_base + chan_cnt, where the bound is evaluated as an int.
> When the channel range crosses 0xFFFF, the u16 loop variable wraps and
> never reaches the bound, so the mailbox handler loops forever.

[Severity: Low]
Is "loops forever" accurate for nix_bp_enable()? Before this patch, only
the loop in nix_bp_disable() appears to have no way out other than the
wrapping bound.

The old loop in nix_bp_enable() calls rvu_nix_get_bpid() on every
iteration and returns when that call fails:

    for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
        if (bpid < 0) {
            dev_warn(rvu->dev, "Fail to enable backpressure\n");
            return -EINVAL;
        }
        ...
        chan_id++;
        bpid = rvu_nix_get_bpid(rvu, req, type, chan_id);
    }

For CGX and SDP, rvu_nix_get_bpid() rejects any request where
req->chan_base + req->chan_cnt is larger than NIX_BPIDS_PER_LMAC or
bp->sdp_bpid_cnt. The channel range therefore stays inside the 4096
channel space and cannot reach 0xFFFF.

LBK has no range check, so the u16 counter can wrap. However, each
iteration allocates a new BPID from a finite pool:

rvu_nix_get_bpid()->rvu_alloc_rsrc()
    id = find_first_zero_bit(rsrc->bmap, rsrc->max);
    if (id >= rsrc->max)
        return -ENOSPC;

When the pool is empty, the bpid < 0 check returns -EINVAL and the loop
ends.

So with a single requester, a wrapping LBK request does not hang the old
nix_bp_enable(). It seems to use up the shared LBK BPID pool instead. Before
it fails, it also writes the BP enable and BPID bits into wrapped or
foreign NIX_AF_RX_CHANX_CFG registers.

A second LBK VF calling the unchecked nix_bp_disable() at the same time
could keep freeing pool entries and make the enable loop run longer.
One requester on its own cannot make it loop forever.

The code change itself looks fine as hardening. Could the commit message
say the infinite loop only happens in nix_bp_disable(), and describe what
nix_bp_enable() actually did before this patch?

The follow-up patch "octeontx2-af: Validate channel range in NIX
backpressure requests" does not correct this description either.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210160712.2112829-1-nshettyj%40marvell.com
