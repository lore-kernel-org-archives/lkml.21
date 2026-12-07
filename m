Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657805;
	b=kshJHMhMz6Z4Tv30I1/N+W/GQo9PsEG1YgQvJ0tyqC0ibOERJf9NkwPzBiFHIXrXSfD5
	 fMiuoRc9RKrqWGT3cGYpkXjHPBrQrF8U2Pvy3O+EwnhkHKjLwaLFLDmonHm82aHH5xf7X
	 2gfaUpz5WiRe0U7JtCNfY1zO/khI8IKbnu/RX3bzPxrUqZJWJQZqjL5bLqXZn3itLcBH6
	 zWyQtQuSd1n7bVdZ73FSVRI1YytsjspXFZ+cOwaHAP3XfufcRN6yO5+sSHrtkddfewIb3
	 aQDblfkboIIjKkppf+vRdF/8TX9JQUc8j0pkexTpLhjOafqFRo4WQNSV03CORc8FpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=2tAWyb4XDoove0I7gjvbL/5md8YCNNP9rZuaz3+h8l/YA41SZJA59SlgqrI9Lz9aFDu6
	 9656E2XnuQ7QrThVYQxDyyRtSqlKw/LjTA1K+coJ7ld5LYQKIRJsmxnKvo1aoOYIMsexK
	 Xx3Dfd7PXa++7R46ZTILh5JZu+x0SVfDHsGHaGaVcdHFRNgNGWOkOqcW5wG4qQOI23V2I
	 w8FVlnf/tYMI8t7N5n1lM/58HgjDYw/clKQJGeBkrJqY2q8QvOF6mIJ+FH1I8wWK19qQI
	 7HwDgrX9CIE5BKxfNSGGryL/JD4b28wdEIzXyj+2/12p0yQHRl2gl0ziE4t3Hvy+cdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBea6ib+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59401606A686;
	Mon,  7 Dec 2026 15:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBea6ib+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4D91F0093B;
	Mon,  7 Dec 2026 15:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657805;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oBea6ib+M6gPAYPI8KQXzda/pAHx66yEpOYjd8KX+0nO2uXYdEAC9a5PPpRifVMCa
	 WAbqBLnE/3CGwv2I19N+CaQBGefZ/D01mmQIaE/H9Hfl34qspJF3RWkGUehXso7ahx
	 Tpwe9/dJ1pqrOmNwWH2TYVUIJDrwmflgcV4AK+3WiU/KX4tHCnrq6hhFYBEe8VjxY5
	 ngd7GhyZ2Bn2lYVB2ba0OugWb9zhfkjGgQkPuDGubX2cuFmaCWrLLbZHYMARfhVq3Y
	 v4IvR89Hi2Rur6olVLecF6HijPPwpBQkouaZ7yBbHaaQZwoXBIKEU7ViXQ++ga5HMe
	 P7fsGIphiV0NA==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
Date: Mon, 07 Dec 2026 15:36:43 +0000
Message-ID: <179665780395.3307.17913588641013912058@kernel.org>
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
References: <179665763555.1182088.8020433850367911296@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
