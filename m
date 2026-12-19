Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668255;
	b=ESWzr2y8sDHSnRIArstE2Qtrx6wtYZavkEEsKcgnLrTcZz3QBI6eid9c9rVpSGu1wzI6
	 1Tbs9CBdIIwvG9RXRt1YveFECAn5NWVpaWJEarc/UT/YvquJyLs2SatPuNZ4siH8QIiJz
	 Xmu9RTDXVwEQQkBkoybI6Sn6f7OvglPsIZtUgfy81eekq1kUKHUodfENRt8m/eOdv9bQu
	 itfB9Kag1itRlNU7L4ieExnfj+oQ+a55+OQk9ZbRHtDqJqJxCr2Iarp7GcGJhddQapUqm
	 IrODwUaL10szSWvvb2kRF+3QpiSjt7j7hypkDTNrRrGwnDZD8N+19msBVAQ1UeUx1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668255;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=LrgK09a+HaeMe/BN35AKfJzqjZN5s94u/m8LHqiI2yo=;
	b=H+4myhkywYTute2FlAPyLKtGVPF9d3Kq5iwhXrAXytfyOgDZcPpGwDNYPxrBQn6I7/Es
	 mLeMSiLRqLeYwVcN/knnFZyyaZyrLcjcgDzxoalHKeiSE3ftQUOXVqQhJDv0ZaWwE4P0T
	 MD7ld9nKx0F2R2UTtJ8OlAkNqPgpTgpOIYmovl62xl82pW7uGyxqz3RvGIzK/8V0NgRn0
	 2Z0CteP986BhkuFuzlnIzTk4szs6X2TQo+52F9kwUeGJMATpqykb74ttahPuHSwZCDmyy
	 bFjyEDueTQhhe6n/y1TaKUy/s+GJomE/wIcrdaAgIc59QxX00X/N3tY+9edYFNQC7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425F5606A680
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425F5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=dneccb76ynfzbjmqai4itjjutq.protonmail2; t=1797668252;
	x=1797927452; bh=LrgK09a+HaeMe/BN35AKfJzqjZN5s94u/m8LHqiI2yo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=rdDtYCHt3FacbE/iok825iZ6pxsYTSHo2m1y0+rUjsXgJuLfr8l2XwfBI5DfkH6Sz
	 sxXpa9U17u04ExPyaoW78Oriip7lj+XwjgFiOJmTKhKWgQBWCPYAZOwfRUB4E3+IUs
	 sXsh/vxe2Mrn1u1ShJ8Dg2nrvHnSAlwTvVZb26EQWnDU803Pwi11HuZ5B3iyF6SNFv
	 DxPN8hIGY4vzAkzHTBIgyLLCKXAknt2gnAjdI553SQienVl92+zcoXU7t9DRbcbefI
	 m2ZeakYt8PIFtbDkpFDu8dC2Hwa7xGhA3Ex7VKd5JjKCRLUMP8ZLt0Y6oJouNTSqjZ
	 cULsbXf7hSDMw==
Date: Sat, 19 Dec 2026 08:17:27 +0000
To: Alexandra Winter <wintera@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Thorsten Winkler <twinkler@linux.ibm.com>, "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-s390@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2 2/2] net/iucv: do not count the SHT frame against the receive window
Message-ID: <20261219081720.3814278-1-hexlabsecurity@proton.me>
In-Reply-To: <0551c1e6-f456-42d1-b3ea-ce22fd9bd5ee@linux.ibm.com>
References: <20261028-b4-disp-dd3e4ebb-v2-0-3747658d59bd@proton.me> <20261028-b4-disp-dd3e4ebb-v2-2-3747658d59bd@proton.me> <0551c1e6-f456-42d1-b3ea-ce22fd9bd5ee@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 418e42f9d00a949ac588de16c5fb9023cfbbd299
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
Content-Transfer-Encoding: quoted-printable

Alexandra,

On Wed, 4 Nov 2026 18:13:48 +0100, Alexandra Winter wrote:
> I agree with the ananlysis, at least the WARN_ON needs to go away.
> I will try to reproduce it.

All my numbers are from QEMU TCG with an emulated HiperSockets
adapter, not from hardware. The shortest repro I have: the reader sets
SO_MSGLIMIT 2 and the minimum SO_RCVBUF, the peer sends 1 byte twice
and then calls shutdown(SHUT_WR) 32 times, and the reader starts once
all of it has arrived. On net the third read takes the WARN and
returns -EFAULT; with 2/2 it returns 0. With one SHT, both return 0.

> I understand that after this patch this path can only be reached /
> reproduced by a modified sender?

From the network, yes, by inspection: once only frames with data are
counted, a peer that keeps to its window can't push msg_recv past
msglimit. My tests forge the frames over the window from a tap. One
local way is left on net: SO_MSGLIMIT lowered after connect() sent the
SYN. Hidayath's msglimit_rcvbuf hits that on net-next: 472 -EFAULT in
the 535 cycles where the option was accepted [1]. 1/10 of the locking
series refuses the option once the SYN is out. With 2/2 it is -EFAULT,
no WARN.

> Shouldn't the 'HiperSockets receive path with the socket lock'
> prevent this?

No, it isn't a race: the read comes after the close over the window
has returned. That close purges backlog_skb_q but not
sk_receive_queue, and msg_recv stays past msglimit. Once an empty
frame is not counted, its read skips the -EFAULT branch and reaches
the window update with hs_dev cleared: on v1, one iucv_send_ctrl()
attempt after the close, and no frame out of the adapter. With 2/2's
state check, none. The locking series doesn't change this, by
inspection: its 4/10 runs the same close under the lock.

> without the socket lock, this can be false the next cycle, right?

Right. On net at 9287b6bb221d with v2, a test-only delay held reader
A between the check and iucv_send_ctrl(), and reader B read over the
window during the hold. A's update then runs after B's close and finds
hs_dev NULL, with no fault here. The close left sk_err set, so
sock_alloc_send_skb() gives A -ECONNRESET before afiucv_hs_send()
runs; if B reads SO_ERROR first, A gets -ENODEV. Either way nothing
goes out, and recvmsg() sets IUCV_DISCONN on the closed socket. net is
the same, plus the WARN. Your iucv_sock_kill() idea keeps hs_dev set,
but the race stays: A gets -ECONNRESET, or, if B reads SO_ERROR
first, sends a window update after the FIN. RFC v5 closes the race
with recvmsg() under lock_sock() (4/10): B's read waits for A's.

2/2 doesn't depend on the locking series, and the v5 cover counts on
it for two of its tests. Would you take it before the locking series,
or after? On top of 4/10 it needs one context change (by inspection).

[1] https://lore.kernel.org/netdev/859f6817-c7a5-414c-a394-62829c6666bc@lin=
ux.ibm.com/

Thanks,
Bryam

