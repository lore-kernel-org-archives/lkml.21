Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262454;
	b=oSurdtO/qPfQTrL/CC8ie9gEWVlDoG9xE0V5TSc30gVx/IBPe+VvaNq+y7Nrahf6vAW4
	 vpKh4TAdipi3XMoPdE/FTlSscC9hKWNqqREIu9mM7pDjC7i3GfjyHcD+AO5rlr3CBs5GX
	 mCjdO44t2KIXDp60jkzQkd9xV6SjYfX+AWMnoFg82vu9eSwd8TxTfsEgRlxHAZjuE5Zvg
	 Uq+/WKqErC4uodZ4PHZRidNV7qogTjBvCED3Vci9XGOj3ep4IIRPWxuRVinH3kLZC1Oej
	 xau84D5qOxrYP0hd3Sn9XelulsD37xsrubkZKlbDjf4aOjh4+Z5qkOrD0CphCsyyiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262454;
	h=DMARC-Filter:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 X-HE-Tag:X-HE-Meta;
	bh=5VOYbj8vmcRlgI5KLbPzxIXQw1HRaZvycwlIA6UJNOk=;
	b=WV8nr+lhebngx5cIIrr6WaBJNOloISNU0IXYxsIqhIGYoeOTpOstnLWYRn5Ojhf1EPJO
	 le4t0sLhCDlhtvqLOcG7ilVdtTZlWOZ5ZfsEfBupx9IIrKC4i1x6xYRTMstehLVd4ihBv
	 BKYxDUlzuHSscG1TCh2A4JGs8zOTN8rt4lLh7vB+ISU6gfPgLa8pjW8Tpc2oJ1ZuZgBuc
	 SumEOzxKGsv2VKseXYJmxuRQozcZaG24rQvr0wSF2nRrfI62kKgEbY/H5BA1XWagAvISP
	 omaIwNcxhR/OsyCs2nSFCaotqqB8PU9l8Pl9/nmrnUBj9NGbgWAwucLGB+UYiEX3K2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=perches.com;
	spf=pass smtp.mailfrom=perches.com;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5740F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5740F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=perches.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=perches.com
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7003C120240;
	Thu,  3 Dec 2026 01:47:27 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: joe@perches.com) by omf20.hostedemail.com (Postfix) with ESMTPA id 8F4EB20025;
	Thu,  3 Dec 2026 01:47:25 +0000 (UTC)
Message-ID: <6f4a4a91ec455a8b833a5341a54f6b011a6e3492.camel@perches.com>
Subject: Re: [PATCH 01/10] checkpatch: pre-filter obsolete MAINTAINERS
 checks and gate on OBSOLETE
From: Joe Perches <joe@perches.com>
To: Bart Van Assche <bvanassche@acm.org>, Andy Whitcroft <apw@canonical.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Date: Wed, 02 Dec 2026 17:47:24 -0800
In-Reply-To: <059159036efcda969eb16477ae36266b4feab5ce.1796165270.git.bvanassche@acm.org>
References: <cover.1796165270.git.bvanassche@acm.org>
	 <059159036efcda969eb16477ae36266b4feab5ce.1796165270.git.bvanassche@acm.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Stat-Signature: n87uh7ibss7ahq4tmrw539imkkwx6777
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 8F4EB20025
X-Session-Marker: 6A6F6540706572636865732E636F6D
X-Session-ID: U2FsdGVkX19LvheBb7gpzEk6RGW8vRi2TPs68/IREpA=
X-HE-Tag: 1796262445-57939
X-HE-Meta: U2FsdGVkX1+FPiVQtpr5CToQdsfpW5Lp/zydxHvzgAiNtjuJBqU+icecjIAEr1p4ajth5q4ThibAx98afoTLkw/T0h0Dc0F5+wuDbZXp3ANORy7+/zTufR0xzAb2xtymMbYTx+Ice53ldTpuzJgfgaHhD+lIq/cy0oeVbPnxoFKgRYBE1/N5RyEMXr5al6jhnnjbdAS8vW7DmAh6wElZMNByrcqzQ+jqLMqQ8/dkXWlNMkxVbCwEZd1kn/LKw0eIDGgmFaQDJWYksRLWzW/KjVyKjWCu9y6gM8qejht5cv1G61NsIBThbtkRDp5PC8Dj1x/UBsakiTCvheli/poCSbvONHVo6bG9

On Tue, 2026-12-01 at 14:53 -0800, Bart Van Assche wrote:
> Pre-filter candidate paths in is_maintained_obsolete() by scanning
> MAINTAINERS once via load_obsolete_candidates() for sections whose S: lin=
e
> matches obsolete, and gate the call site in process() on
> show_type("OBSOLETE").

I have a hard type believing this useful.
It basically duplicates a bit of get_maintainer.

> Avoid spawning perl scripts/get_maintainer.pl (~210 ms per unique file)
> for paths that cannot match any obsolete F: or N: entry and when OBSOLETE
> warnings are suppressed via --ignore or --types. Fall back to invoking
> scripts/get_maintainer.pl whenever MAINTAINERS is not a regular file, a
> .get_maintainer.conf file is present, an obsolete section contains K: or
> bracket/brace globs, or an N: regex fails to compile.
