Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355327;
	b=KGDjpoCnRv5npd2HSTvy4w6LguX3DXC6QC+NSjQ0NaKO4Z3L2ut9vc0TnlApKyWRPo5a
	 EV3jyMsvDMMrVKCm/W9E+ywk2remNi+mt1/ZoUEKFKiD92ZoE00YH8Wa+R8Ijcrz4T85Z
	 Mq+AIElHvUeYndB5gklngJhJDGMJ+c2Y3f3HA5XZVx3EhunoGK8XD0pJFM4AmaZCYD5+1
	 jmkKeMQ+DOeAT93rT6up6o/YRlAR6q0YTqnAcMOekO5qP7YuYkqTSRF3OOWTMredoBUBM
	 kKgrgfT1L4xAptjizR3UPWc/jNYtvCns9PReVvUY8z6kMJ9ADi4QzYp1qJ7rsnysoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355327;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ROZy7+zctzif4rf3nV0TTlELOltwZiOqh6ReQ8icwUM=;
	b=b49qf8YK/QwbFBTe9MfIq8nAR0ihu613hKY+PwPItzvIq0wYT6eQ0hwx9pdtAXGqwQHz
	 Rib6zj0PonrIY1pXzyQMr2eP9nMdzGCEucgQDN9BuuIKWFoRUpNXg5SVKN5f8lHoBLUVt
	 Btn09pBry0gw8XQmOodc6EeEZkyKGhMuHX3/6/JdRJ4SQYnPCu9vvFnvFsZMOW9kLvEMH
	 HCFsnQEuSdQUK8BUzh0GamTUxccAeYZXZJy36oKaiyCF2lLUZVG6zuSSU018oBwhMdktl
	 wXLl+tSL2jo8sLDzHuRdtT3hcDGdZ9RB+NVraxkR6ttta9ZdGZ3uJ3yKxF0lp9tedhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY4Q0MxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91085606A331;
	Sun, 27 Dec 2026 07:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY4Q0MxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A341F000DC;
	Sun, 27 Dec 2026 07:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355327;
	bh=ROZy7+zctzif4rf3nV0TTlELOltwZiOqh6ReQ8icwUM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RY4Q0MxUQ+f8ktzNqluekPXiWLps+TXOm/hf3kWuHVWK4GJLS+gIQCw2ojtBIarm8
	 +Pw1mVKA7jNlGxyhIw5oHHqJG86J746x80dgx3RQWuOhlCxAPedHXwnAYBYmKM1gUt
	 tey5QZY0xCbRPXMhI6JhUITP7jYuXxhcze8gROOv3UhKD/515mf0/biTezQg0aa2xP
	 V9RavfKxIKc9rAUPmEpwM8dFvo8tP1NIwl1e4PUeGsihUPy7oBxh21GtegYjqV2uDO
	 mz6mnkuzfmDaR+mz3Mjz52YvSgLS1j+SPqGCLw1sW4884dkB/n29M2pUErD1vlrWk6
	 cZw2G08GqkxgA==
Subject: Re: [PATCH net v2 2/2] net: mscc: ocelot: hide IP multicast entries
 from "bridge fdb show"
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alexandre.belloni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 07:08:46 +0000
Message-ID: <179835532624.179043.17202435580086753853@kernel.org>
In-Reply-To: <179800881489.3073250.1422136417813565207@gmail.com>
References: <179800881489.3073250.1422136417813565207@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The bug this patch claims to fix is already fixed in the tree
  it is applied to, so the new check in ocelot_fdb_dump() is dead code.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_fdb_dump() loses errors because its `break` statements only…

--

net: mscc: ocelot: hide IP multicast entries from "bridge fdb show"

This patch makes ocelot_fdb_dump() skip ENTRYTYPE_MACv4 and ENTRYTYPE_MACv6
entries, which belong to the MDB. The commit message says that these entries
are currently reported as FDB entries of port 0, with a mangled address.

> diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
> index f28b95cd16dec..12b10665fa859 100644
> --- a/drivers/net/ethernet/mscc/ocelot.c
> +++ b/drivers/net/ethernet/mscc/ocelot.c
> @@ -1640,6 +1640,14 @@ int ocelot_fdb_dump(struct ocelot *ocelot, int port,
>  			else if (err)
>  				break;
>  
> +			/* IP multicast entries belong to the MDB. They encode
> +			 * the destination ports in the MAC address and have a
> +			 * DEST_IDX of 0, which is not a reference to port 0.
> +			 */
> +			if (entry.type == ENTRYTYPE_MACv4 ||
> +			    entry.type == ENTRYTYPE_MACv6)
> +				continue;
> +

[Severity: Medium]
Can this condition ever be true in the tree the patch is applied to?

It looks like v1 of this change was already merged as e6e28890172d ("net:
mscc: ocelot: hide IP multicast entries from FDB dump"), so
ocelot_mact_read() already filters these entry types:

drivers/net/ethernet/mscc/ocelot.c:ocelot_mact_read() {
    ...
	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
    ...
	if (entry->type == ENTRYTYPE_MACv4 || entry->type == ENTRYTYPE_MACv6)
		return -EINVAL;
    ...
}

ocelot_fdb_dump() then skips them before reaching the new check:

	if (err == -EINVAL)
		continue;

The commit message says:

  "ocelot_fdb_dump() reports every valid entry whose DEST_IDX matches the
  port, so all IP multicast groups show up as FDB entries of port 0"

Is that still accurate with e6e28890172d applied?

The v2 changelog also says the entries are skipped here "instead of returning
an error from ocelot_mact_read()", but that return is still present, so the
same filter now exists in both functions.

The preceding patch, "net: mscc: ocelot: set the entry type in
ocelot_mact_read()", seems to have the same stale base. It adds a second,
identical entry->type assignment to ocelot_mact_read().

Should this patch be dropped, or respun on top of e6e28890172d? A respin could
remove the filter from ocelot_mact_read(), keep a single entry->type
assignment, and describe the change as moving the existing filter.

>  			is_static = (entry.type == ENTRYTYPE_LOCKED);
>  
>  			/* Hide the reserved VLANs used for

[Severity: High]
This is a pre-existing issue that was not introduced by this patch, but can
ocelot_fdb_dump() lose errors from the dump callback and from
ocelot_mact_read()?

The break statements only leave the inner bucket loop, and the outer row loop
does not test err:

drivers/net/ethernet/mscc/ocelot.c:ocelot_fdb_dump() {
    ...
	for (i = 0; i < ocelot->num_mact_rows; i++) {
		for (j = 0; j < 4; j++) {
    ...
			err = ocelot_mact_read(ocelot, port, i, j, &entry);
    ...
			err = cb(entry.mac, entry.vid, is_static, data);
			if (err)
				break;
		}
	}
    ...
	return err;
}

When the netlink skb is full, dsa_user_port_fdb_do_dump() or
ocelot_port_fdb_do_dump() returns -EMSGSIZE. The walk then moves to the next
row, where ocelot_mact_read() overwrites err. Unless the callback also fails
in the last row, -EMSGSIZE never reaches the caller.

rtnl_fdb_dump() only resumes a partial dump on -EMSGSIZE:

net/core/rtnetlink.c:rtnl_fdb_dump() {
    ...
		if (err == -EMSGSIZE)
			break;

		cops = NULL;

		/* reset fdb offset to 0 for rest of the interfaces */
		ctx->fdb_idx = 0;
		fidx = 0;
    ...
}

For a port with more entries than fit in one skb, would the remaining FDB
entries then be silently missing from "bridge fdb show"?

The same flow applies to -ETIMEDOUT from ocelot_mact_read(). The walk
continues with the next row and issues a new read command without checking
that the MAC table engine is idle, and the timeout is usually lost. If the
engine stays stuck, each remaining row can wait for the full timeout with
mact_lock held.

A successful dump can also return -EINVAL when the last bucket is invalid or
belongs to another port, because the skip path leaves the stale value in err.

This seems to date from 2468346c5677 ("net: mscc: ocelot: serialize access to
the MAC table"), which replaced the returns inside the nested loops with
break, and the final return 0 with return err.

Could both loops be left on error, for example with a goto to the unlock, and
err be cleared when an entry is skipped?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179800881488.3073250.1300029679272127517%40gmail.com
