Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646436;
	b=buAJsmD7MeJG7I59qdV42bOvtMwhKerHo2Qqp1XfwCJc34dE7VHAmFWUyvwKPDJfAZxr
	 grjYMysKTiXhAjVbR/jseO1lzY6BjxA2MGr6OkTx203g/6BBF+3ZfezO9JkAU/DzkGAhC
	 6H5X8ryJajQia4aUChC7f9WyRqy7CjJoQzGyPBYQkGFz4BaeLzdoOxY4GbpCRF1S6gJ80
	 T6nzIlaOH+IXIHpTwldeO7xdvfyJuZhzBYATO4n51yA7qv8kd/Z/WFDnoF/Hr4xkuhw9d
	 KM1ATcvAuxSofdAgHnCC6133ngTmBdp4Zb/y5tLvPRnCYScTrfjc/MKkcf/3ZZdc0ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646436;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=mU61Z9RmYn8bHtwhyad8ijCwUsJZLQsDh4Lbi75tCqA=;
	b=GafRzFkt+nGtEZ7peR6/B9qdc+sVIWcb00OgS26MBrtnEdUihZ/fSRP1Kyn6G5dfa6dq
	 T/zprgwjPbZFWzj7rXfSRIViYLehhiEstMS3+jj0vQZTtUtWVt7OQ/uatTwXK6j6DBEiS
	 Sqyvn8FdVizy6Ie86cHMDgY15G9W8c0qclBYqGEzJRhaap4GYYNv2XNiDpI4tfIe0eFYP
	 PzfT7fvrVTQr213Gkt8enE4kYP92T6cy2xO9Bws6FSS+xtERlJR+qARalzjb58c8SNncG
	 JZL4Hk/4Ug5XpJn+6ZZz219QMZyCbl6cRSfyeRPow0iKuO+eLkmLxdHXad78QtX3A5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=EYPL+DW4;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832A6606A321;
	Mon,  7 Dec 2026 12:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832A6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=EYPL+DW4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=mU61Z9RmYn8bHtwhyad8ijCwUsJZLQsDh4Lbi75tCqA=; b=EYPL+DW4ZqOB/oS88Pm2lvngew
	7P/hEcnTYuNfVxCLAjkcKBvuGdo9n+wdEG1Q75Ia+TOMcc4JS/S+2vb8A1J+qVL3Kc9xw63kHHfu1
	UPO4ECWJjwyyeseZQAoiZMcN2Amp1BwFSahrg7LlZ0x3NdcZ3OUTwcPxwpaz20BBzD02hWQC9bFxU
	+ucP630CcKzpZJfj+YcCLod60L71ZgajnKUA4cD2Wohhc/XEY6PlBefHUJV4BOVUhWLYmYoH5UKPe
	P7UK3ZK6+FZM+n+GNO/mqkrXBhK61uA6yk0pRqqgeBihL8EkPNo6vcrUCDpk4et6D9P6jRLCsC0FQ
	7CCMo+Hg==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaXoH-0005xJ-19;
	Mon, 07 Dec 2026 13:27:13 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaXoG-000Bh0-2t;
	Mon, 07 Dec 2026 13:27:12 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
 UNGLinuxDriver@microchip.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Richard Cochran <richardcochran@gmail.com>, netdev@vger.kernel.org,
 Jens Emil Schulz =?UTF-8?B?w5hzdGVyZ2FhcmQ=?=
 <jensemil.schulzostergaard@microchip.com>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org,
 Jens Emil Schulz =?UTF-8?B?w5hzdGVyZ2FhcmQ=?=
 <jensemil.schulzostergaard@microchip.com>
Subject:
 Re: [PATCH v2 3/5] dt-bindings: mfd: Add the Microchip LAN9645x switch family
Date: Mon, 07 Dec 2026 13:27:11 +0100
Message-ID: <6332899.lOV4Wx5bFT@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <DNEFNDZ21EP6.1EJ4JX4RARREB@microchip.com>
References:
 <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <2863005.mvXUDI8C0e@steina-w> <DNEFNDZ21EP6.1EJ4JX4RARREB@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28204/Mon Dec  7 07:25:44 2026)

Hi Emil,

Am Montag, 7. Dezember 2026, 11:36:22 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Jens Emil Schulz =C3=98stergaard:
> Hi Alexander,
>=20
> On Mon Dec 7, 2026 at 8:37 AM CET, Alexander Stein wrote:
>=20
> [...]
>=20
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  "#address-cells":
> >> +    const: 1
> >> +
> >> +  "#size-cells":
> >> +    const: 1
> >
> > These switches have a nRESET pin. Should a 'reset-gpios' property added=
 here as well?
>=20
> The chips do have an nRESET pin. On the boards I have, nRESET is driven
> by a reset supervisor on the board reset line, so I cannot test driving
> it from a host GPIO.

I suspected already something like this.

> I can add an optional reset-gpios, even without driver support. Support
> in the driver can follow when tested, so the delay after releasing
> nRESET before the first SPI access is verified.

Please do so. Thanks

Best regards
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


