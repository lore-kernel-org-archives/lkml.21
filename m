Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183822;
	b=vHMoty0WpbE6f3uDhKzeOBLpqzbDviZw7kg9XhZxu4Oj3PU/KucJXTXfR+453RdrTamR
	 rYr0AFKo29xzQ3/5OqzM1jjK+YiyHImU6DRgVCCekbybBiGaN+wNkfTb7GfHh/fDiUgF2
	 Z3YIVqU/IEHqQ+eb9WZB+5TppquxOfi2CfB6eKE3T4smLS8CFmIKXi1iQPddp8s0wZVhk
	 CFaIW8tD7+0gooGVMebS2sLPgjred/IMsTkDUYBROfuRcsxwbKS406CrvS/ewl84zvMBq
	 z9BAdueqOjCP3l4o5H0OHUH/qsyz36TSrlaqBJr7VjoRYmGPXAkasadjrdf1ffQqVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gBmqXFvANIrcaJzs5DjPJGbTJXco1zV3yW6p+Y/Bk4g=;
	b=OqU9GWv5mDuMmm4SfAAHtu7007ql99Sav2cZ4MlHZ+UarZZ7IPEeFki+yDrLKDTqwWbD
	 miZHm46x/97nDQng13nC904IKRiiqg+yRR0O8y4QkhXQFd/l494KgGWQ9lc3Nr2K4ok41
	 i5wzKi75ENrBedlBOiVvg0cuUXCSnQH1WynDmRT1IWAOA1qi7tkMGyvD5Apvbe2utvEfN
	 EFBOvXUdUEKebrdFhL6hZleWwRiOeNePgjDGx6OeMVA4u1aRWRyuHRAb60PUYnX58pver
	 La8J1CWMBGXqKHau0nuZxcTXdqPJhERtM7BBK0jR2snfSQjw84omfmB7wL9h17sSvOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6+HumFD;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5EE606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6+HumFD
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so2387106085a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183820; x=1796788620; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBmqXFvANIrcaJzs5DjPJGbTJXco1zV3yW6p+Y/Bk4g=;
        b=g6+HumFDUCp9GzQjnljpUOEvoA3MBhqmmSbx0axNPah2tB1V009vLoM0XA0WBfQplI
         gn4K29V5/4R1ah38vWg//BjKMDXi6wfLEW/CcjRq9sWCCvAXrS/E0nJu3w5NTQxaOM5Q
         7g6fzZVd0NDOOaPnPSnH4Fpb4LXI4Wa2vXWpDpfU9alFPEsIfBrsNpJ/I5lXpgOGm5si
         j1K1iP5b7thOxxVaxnk2LmF/4uBKypsPPJz7SbHPyhjhHCAsyxxRGf3agoZ+h2X4zrEy
         FdHwFKzE54don0auErycW4O6T4CS/YT4K3Hr3c5eQqWCuFrZsNajB4lPntvdf3FWukp1
         AQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183820; x=1796788620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBmqXFvANIrcaJzs5DjPJGbTJXco1zV3yW6p+Y/Bk4g=;
        b=BF5eehZqFI1Svy0NirbMCBfqY8kgPKhl2EbMjqeXrexxa0GiP06mr1VZr3p3Q3/xtD
         6dTNXyalTQGOE8qTlSarvAm6Iic4ZGC2SdqatnnHyOpAuzJyd1yhe5qg4Xsu2UV41lB5
         w04mSy0l4GcjEtRCtlEbK6ocgDsV6WNSCgJKiUd37Y7XFw6rbaYnaOwwh2hSgP7aw9Tp
         hq/relbvExOYITniodxojygylq/9/oIMaT2w0aqoPFeqwmYvE1knZdilQRwkg5OYItjZ
         h+tuquNUq5Ndq3304SUKwA2aLdt8iUh9beS2M0p4bWgOHZT7aot/872x02mtdohDlNY9
         eiCQ==
X-Forwarded-Encrypted: i=1; AL+hErFYPgSu4JVWj3utbPZ90sADuQ2RKC3LUWHQ0bLoot+zYUBMuu9DZ6UYZA/4o4wb5RC5W/pDqec2umoHta4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gXyOtwyttcjh+1lVZTrBJOZSmaDRjyN3GPdPfLEh3Cqf2Or5O
	kJKMKTFmS7/2t7PZ3bJcQW8BJ0eqhfv6ptXfJnoX16Ra6tSv3XWcF5I+qS/EF9vLIv+vqOSq2V3
	KSZGDLFhm4g==
X-Received: from qkcbr2-n1.prod.google.com ([2002:a05:620a:90c2:10b0:93c:2c1a:736d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:44c2:b0:93e:920c:c00e
 with SMTP id af79cd13be357-949ba95e5b6mr7319435085a.21.1796183820294; Tue, 01
 Dec 2026 19:57:00 -0800 (PST)
Date: Tue, 01 Dec 2026 22:56:59 -0500
In-Reply-To: <20261124161302.4044422-1-dhowells@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124161302.4044422-1-dhowells@redhat.com>
Message-ID: <willemb.28692c2f5394a@google.com>
Subject: Re: [PATCH net v3 00/10] rxrpc: RACK-TLP fixes
From: willemb@google.com
To: David Howells <dhowells@redhat.com>, netdev@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
	Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

David Howells wrote:
> Here are some fixes for AF_RXRPC's RACK-TLP implementation.  It's split
> into a number of patches:

>   (1) Fix a case of incorrect time unit mixing.

>   (2) Fix three cases of integer truncation in time unit conversion.

>   (3) Don't carry the in_flight value across (re-)transmission in
>       rxrpc_tlp_send_probe().

>   (4) Mark reneged ACKs (ie. soft ACK->NAK transition) as lost so that they
>       get retransmitted more quickly.

>   (5) Fix the RTT calculation for an ACK that's marked lost and then gets
>       ACK'd anyway.

>   (6) Do the congestion control retransmission timeout procedure when the
>       RACK-TLP RTO triggers.  This bit got lost when RACK-TLP was
>       implemented.  RXRPC_CALL_RETRANS_TIMEOUT is reduced to providing info
>       in the rxrpc_congest tracepoint.

>   (7) Fix shadowed limit variable in rxrpc_transmit_fresh_data(), thus
>       restricting TLP probes to the number of (sub)packets specified.

>   (8) Fix detection of TLP probe responses in a couple of ways: don't  
> detect
>       a probe by sequence number if one isn't in flight and check dismissed
>       out-of-order ACKs to see if they're TLP probe responses.

>   (9) Count in-flight packets directly by tracking them in the  
> rxrpc_txqueue
>       structure rather than trying to derive the quantity from values that
>       change at different times.  Special handling for TLP probe
>       retransmission of an already-ACK'd packet is added (the ACK parse
>       ignores re-ACKs of already ACK'd packets) as is TLP probe loss
>       handling on RTO expiry.

> (10) Fix a number of things in the RACK-TLP code:

>       - Make the "in fast recovery" flag available to RACK-TLP code after
>         the Reorder timer expires.

>       - Arm the RTO timer if no other timer is running and there is unacked
>         data and update it if already running and new data ACK'd.

>       - Initialise the TLP state in the correct place.

>       - Don't reset the xmit timestamp in rxrpc_rack_mark_lost(), but  
> rather
>         in the callers where appropriate.

>       - Correctly check the flight size.

> David

> The patches can be found here also:

> 	 
> http://git.kernel.org/cgit/linux/kernel/git/dhowells/linux-fs.git/log/?h=rxrpc-fixes-2

> Changes
> =======
> ver #3)
> - Rebased on latest net/main.
> - Dropped Reviewed-by/Tested-by tags.
> - Sent the RFC number fix separately (to net-next) and dropped from this  
> set.
> - Fixed Sashiko-reported bugs[2]:
>    - Fixed a time unit mixing bug (comparing us and ns).
>    - Fixed a time unit conversion integer overflow bug.
>    - Mark reneged ACKs as lost.
>    - In rxrpc_tlp_send_probe(), don't carry old tx_in_flight value across
>      (re-)transmission.
>    - Move the decrementing of tx_in_flight for newly acked packets to
>      rxrpc_input_soft_ack_tq().
>    - Made RTO timeout notify the congestion algo and cause that to change
>      state if appropriate.
>    - In rxrpc_rack_update(), handle a packet being marked lost and having
>      its xmit_ts reset followed by an ACK arriving anyway.
>    - Update the RTO timer if some data is newly acked.
> - Fixed other issues (found by eye and also raised by Claude-opus-5-5 run
>    locally):
>    - Fixed more time unit conversion integer overflow bugs.
>    - In rxrpc_transmit_fresh_data(), fixed shadowed limit.
>    - Pass TLP probe indication down to packet transmission so that all the
>      call->tlp_* bits are set in the same place and so that members aren't
>      left unset.
>    - Don't consider matching packets (by seq) as TLP probe responses if
>      there's no probe in progress.
>    - Add a function to end TLP probing, and make that decrement  
> tx_in_flight
>      for the TLP probe if it involved a forced retransmission of an already
>      acked packet.
>    - Added TLP probe/probe response loss detection on RTO expiry and made  
> it
>      reset the probe state.
>    - Account the in-flight-ness of a TLP probe separately if it's a
>      retransmission of an already ACK'd packet.
>    - Removed call->tx_nr_sent, ->tx_nr_resent and ->tx_last_serial.

> ver #2)
> - Rebased on latest net-next/main.
> - Fixed Sashiko-reported bugs[1]:
>    - When performing TLP_send_probe() [rfc8985 7.3], don't do backoff.   
> Note
>      that backoff may already have been done by rxrpc_resend().
>    - In rxrpc_tlp_calc_pto(), clamp call->peer->pmtud_jumbo to be at least
>      1.
>    - Added a patch to replace the way in which the number of in-flight
>      packets is tracked to avoid estimating using values which aren't all
>      updated at the same time.

> [1]  
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260925191520.2206700-1-dhowells%40redhat.com
> [2]  
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261020201258.290827-1-dhowells%40redhat.com

> David Howells (10):
>    rxrpc: Fix incorrect unit conversion
>    rxrpc: Fix time unit conversion truncation
>    rxrpc: Fix carrying of in-flight calc over retransmission
>    rxrpc: Fix ack parsing to mark reneged ACKs as lost for RACK-TLP
>    rxrpc: Fix RTT processing for a presumed lost packet getting ACK'd
>    rxrpc: Fix lost driving of congestion management retransmission
>      timeout
>    rxrpc: Fix limit on packets to be transmitted in one go
>    rxrpc: Fix detection of TLP probe response
>    rxrpc: Fix counting of in-flight transmitted packets
>    rxrpc: Fix RACK-TLP implementation

>   include/trace/events/rxrpc.h |  11 ++-
>   net/rxrpc/ar-internal.h      |  42 +++++------
>   net/rxrpc/call_event.c       |  54 ++++++++++----
>   net/rxrpc/input.c            |  83 ++++++++++++++-------
>   net/rxrpc/input_rack.c       | 136 +++++++++++++++++++++++++++--------
>   net/rxrpc/output.c           |  22 ++++--
>   6 files changed, 246 insertions(+), 102 deletions(-)

Please review the (medium and high) sashiko findings.

Also appears to have a conflict with pending patches.


