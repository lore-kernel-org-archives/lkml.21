Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355326;
	b=oT40iTpENdZiDthtm2euKeGKpsf8HCR7BycICnt7od00NQmo5bCP9lcKGTv7aMM6vhS7
	 ztU7fI8/2zJAedqs6Qoc0MEQ294RBRCUXL4ojbJzFgMugDrPrmPl+Yh8gjH9Y4yeZ3aUQ
	 70rHQx5yznPH9dt+FBOH8vgi4uTZYbYEBxLHaoL6lhWuXSOYnpXF5uhQcFxUwQbRG7y7H
	 Cr2PFKVEqxcHmBoMYG36kUeKI3gXS8pI3q2gODHCilwedLfWUGYZu4b0+WDwca+fV56a3
	 Z4Wo2MGq8wCDYeV6VyXhh8YwoYS760kLKoxo/US9JgZAB4X+lMgl1yJWEEQUyok4zJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355326;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wOqa0y7mL2dt0eXMmTsjgbmE7FgA607iVKzxVwEApUg=;
	b=ix9gEPJsMI3yBdJDP5iLgmgoAk0bkqO0JDninxBjaYxFC0WFW2/AnvIBnItq+zDnfO1T
	 fZ5xAnNxA9G8CHS4WUv5h4w3rb/ZukcPSWeI6vWOPXCza7+mruEaKzK4OQE46D8560cXm
	 iaLSh82qBtJDA44GnNDgg1wvctqlsCwrBp5SRJnrFuFmwsoDRVwGH+8+sjvyb4JfzGIip
	 OSmfvMV8PlpaDh+FI583OsbRlDNEyK7+/8Tj64uBGMz/xKYFbkzdlJ3xzj77kCphue1ve
	 RYeujEwB8WKZM+BMp58zSd3pgYCa+ehiHFRXU/dKeDyLUhh+7ugAbQfwMscvnLNb6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UDvxMC/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352FA606A31A;
	Sun, 27 Dec 2026 07:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDvxMC/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758A31F000D9;
	Sun, 27 Dec 2026 07:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355326;
	bh=wOqa0y7mL2dt0eXMmTsjgbmE7FgA607iVKzxVwEApUg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UDvxMC/Eto6taXkjvilaEQEAQdEb2Bm+nwksHEp0ryhIQBxf0D4ifrydidkOe/rQZ
	 ViwKeieAhNa7E5k8qsxtcQPp1mHUUCgdFw0+SYIqfx0S07yoAYhLjYhldOqGfh6hdW
	 hkvyyiNTj+h9E6xDprq2dRr41Y+08SqbLeeUsUSoU0S9v+/jtA1jYhU5CBaUPh5KJ6
	 fYAlZYeteeJsNWynOUnjD8EgiBQll6GC+7ytE7fKnuQWjg3I5w8rgnIuDug7VgnZ57
	 DK+0thp+Gpr6bOon+XJt+YYdHgf0WMlJ7/uPKyGdtZ08zjt5dtHYL1YVwi/YuhgQ1Z
	 NziVoIZWj+Cjw==
Subject: Re: [PATCH net v2 1/2] net: mscc: ocelot: set the entry type in
 ocelot_mact_read()
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: vladimir.oltean@nxp.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alexandre.belloni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 07:08:44 +0000
Message-ID: <179835532498.179043.8623507892591544472@kernel.org>
In-Reply-To: <179800881489.3073250.9549582078165736940@gmail.com>
References: <179800881489.3073250.9549582078165736940@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The bug described in the commit message does not exist in the
  tree this patch applies to.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  ocelot_fdb_dump() in drivers/net/ethernet/mscc/ocelot.c loses errors,…
- [Medium] This problem wasn't introduced by this patch, but a failed
  register read on an SPI-attached Ocelot switch is treated as valid…

--

net: mscc: ocelot: set the entry type in ocelot_mact_read()

This commit assigns entry->type from the ENTRYTYPE field of
ANA_TABLES_MACACCESS at the end of ocelot_mact_read(). The stated goal is to
stop ocelot_fdb_dump() from deriving is_static from uninitialized stack
memory.

> diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
> index 90d57eb6e4198..f28b95cd16dec 100644
> --- a/drivers/net/ethernet/mscc/ocelot.c
> +++ b/drivers/net/ethernet/mscc/ocelot.c
> @@ -1572,6 +1572,7 @@ static int ocelot_mact_read(struct ocelot *ocelot, int port, int row, int col,
>  
>  	entry->vid = (mach >> 16) & 0xfff;
>  	ether_addr_copy(entry->mac, mac);
> +	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);

[Severity: Medium]
Is this assignment still needed in this tree? ocelot_mact_read() already
sets entry->type from the same val, right after the valid check:

drivers/net/ethernet/mscc/ocelot.c:ocelot_mact_read() {
    ...
	val = ocelot_read(ocelot, ANA_TABLES_MACACCESS);
	if (!(val & ANA_TABLES_MACACCESS_VALID))
		return -EINVAL;

	entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
    ...
	if (entry->type == ENTRYTYPE_MACv4 || entry->type == ENTRYTYPE_MACv6)
		return -EINVAL;
    ...
}

That came in with commit e6e28890172d ("net: mscc: ocelot: hide IP multicast
entries from FDB dump"), which is already in the baseline.

val isn't modified between the two assignments, so the new line stores the
same value again. ocelot_fdb_dump() only looks at entry.type after
ocelot_mact_read() has returned 0, when the field is already set.

The commit message says:

  "ocelot_mact_read() only fills in the MAC address and the VLAN of the
  entry"

and that the static flag "depends on leftover stack contents". Neither
statement seems to hold for this tree.

Can this patch be dropped? If stable trees without e6e28890172d need the
fix, would a backport of that commit, or a stable-specific patch explaining
the situation, work instead?

>  
>  	return 0;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can ocelot_fdb_dump(), the
caller of ocelot_mact_read() in drivers/net/ethernet/mscc/ocelot.c, lose
errors and leave entries out of "bridge fdb show"?

Both error breaks leave only the inner bucket loop:

drivers/net/ethernet/mscc/ocelot.c:ocelot_fdb_dump() {
    ...
	for (i = 0; i < ocelot->num_mact_rows; i++) {
		for (j = 0; j < 4; j++) {
    ...
			err = ocelot_mact_read(ocelot, port, i, j, &entry);
    ...
			if (err == -EINVAL)
				continue;
			else if (err)
				break;
    ...
			err = cb(entry.mac, entry.vid, is_static, data);
			if (err)
				break;
		}
	}
    ...
	return err;
}

When the netlink skb fills up, the callback returns -EMSGSIZE. The row loop
then carries on, and the next ocelot_mact_read() overwrites err. Unless the
failure happens in the last row, the function returns the status of a later
bucket, typically -EINVAL for an empty bucket or another port's entry.

rtnl_fdb_dump() only stops for a later resume on -EMSGSIZE:

net/core/rtnetlink.c:rtnl_fdb_dump() {
    ...
		if (err == -EMSGSIZE)
			break;
    ...
		/* reset fdb offset to 0 for rest of the interfaces */
		ctx->fdb_idx = 0;
		fidx = 0;
    ...
}

With any other value it moves on to the next netdev, so aren't the port's
remaining entries silently dropped?

An -ETIMEDOUT from ocelot_mact_read() is lost the same way. The walk then
issues a new read command for every remaining row, to a MAC table engine that
was never seen to go idle, with mact_lock held throughout.

This appears to date from commit 2468346c5677 ("net: mscc: ocelot: serialize
access to the MAC table"), which replaced "return ret" with "break" when it
added mact_lock.

Could both error paths use a goto to the unlock instead, without returning
the -EINVAL that is only used to skip entries?

[Severity: Medium]
This is a pre-existing issue, but what does ocelot_mact_read() decode if a
register read fails on an SPI-attached switch?

The register accessor ignores the return value of regmap_read() and returns
an uninitialized local:

drivers/net/ethernet/mscc/ocelot_io.c:__ocelot_read_ix() {
    ...
	u32 addr, val;
    ...
	regmap_read(ocelot->targets[target], addr + offset, &val);
	return val;
}

ocelot_spi_regmap_bus_read() in drivers/mfd/ocelot-spi.c can return an error
from spi_sync_transfer(). In that case _regmap_bus_read() doesn't write to
val.

ocelot_mact_read() then treats the indeterminate value as register contents:

drivers/net/ethernet/mscc/ocelot.c:ocelot_mact_read() {
    ...
	val = ocelot_read(ocelot, ANA_TABLES_MACACCESS);
	if (!(val & ANA_TABLES_MACACCESS_VALID))
		return -EINVAL;
    ...
	macl = ocelot_read(ocelot, ANA_TABLES_MACLDATA);
	mach = ocelot_read(ocelot, ANA_TABLES_MACHDATA);
    ...
}

If an SPI transfer fails during an FDB dump, can ocelot_fdb_dump() report a
type, MAC address or VLAN that the switch never returned, or skip a valid
entry, with no error reported?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179800881488.3073250.1300029679272127517%40gmail.com
