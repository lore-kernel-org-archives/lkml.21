Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587763;
	b=vnjoY3J0dbVvXiIjpj8UHTvTPGUeCIb2m8cSi83H+a4agVeih0DlxxknnDc0Rh9HpkgM
	 3/B32DHPX3uSj16/wxNfm5tfAj7TKR3jcRkrD5fn8gjiNZOxPis+0X7Syi5LVZw3pQycl
	 6ghqZqpxsEExBvMyaVESkp3vfHEPQmzK+TZGJHIgbVt6WP6Cwh0IkjyzEAhA6HEKaMMMd
	 0+oOmtlf0QVWJIFXnCx3ClpqH2Hq+T2T1JTFJ6a942FO7kZZketS0xgEpOrOMR5rSz5kW
	 vtEoYTTmBvFwbyoQciKCExDG7edL89U7j/qWAHxVdlT28XlkAEWZaxqaMjuXmf5QdMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587763;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RFtg8VL9+FVAcNWTR8bxGgrjY3KQ6QfoBnVzjOvGKFA=;
	b=1puaL+KkKd5Qqip6qJNv+szBmeZMLl30v/YVscVM70vvf6/RqdTJS8JmYGn/g2WvzsGb
	 h0Ev5N5UnrB7j2x4fl0sm3JOM5l31EPeSdwOIBuGAo7ktI90gwonej955QBeejqY9zPRp
	 QO5RcJ/mGb5kQpBEUgtdTcNkI1cLX4jRR34nPSm5uV1THbqMWrIlRpAijw/cWkIFdPFVC
	 ipe5QHk4es3oRU8B++WYz9hCJLcf35eg7Ffiw8uL5rnwALyFgy4/w9Pqag99XlhGXU2hf
	 H4LW+7p4AdCiIwU+tdgSzH3+LnO++HonBbibwHrYM5gbfi3uix84GjajNLh00qy3PKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=rkngM4tw;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B7A8606A32D;
	Fri, 18 Dec 2026 09:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=rkngM4tw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=rkngM4twA1ExzOYGRmTEYtaopP80OHJfx4huAzH7EQarNYud5DHDg/NWMAqula0laBYfGlD/k3LXi
	 FL8MKqHCw1S82cX8o0GSxTsGfjL5ocnVAG5ZzU7n3n0uxVIEZbz+CyobVW28RpQ4kHvguaTL2T0+T4
	 qdD+hzv++NWJQx4o=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b25032cec4-f3470;
	Fri, 18 Dec 2026 17:55:57 +0800 (CST)
X-RM-TRANSID:2ee66b25032cec4-f3470
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b250319938-d92e8;
	Fri, 18 Dec 2026 17:55:57 +0800 (CST)
X-RM-TRANSID:2ee36b250319938-d92e8
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Jon Maloy <jmaloy@redhat.com>,
	Ying Xue <ying.xue@windriver.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tipc: validate header and payload length in tipc_disc_rcv()
Date: Fri, 18 Dec 2026 01:55:37 -0800
Message-ID: <20261218095538.3687-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DU0P189MB23696650CCBABB148DC4C375C65D2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com> <DU0P189MB23696650CCBABB148DC4C375C65D2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 17, 2026, Tung Quang Nguyen wrote:
> On  the sender:
> tipc_disc_create()
> {
> ...
> d->skb = tipc_buf_acquire(MAX_H_SIZE + NODE_ID_LEN, GFP_ATOMIC);
> tipc_disc_init_msg()
>  tipc_msg_init(tn->trial_addr, hdr, LINK_CONFIG, mtyp,
>  msg_set_size(hdr, MAX_H_SIZE + NODE_ID_LEN);
>  msg_set_node_id(hdr, tipc_own_id(net));
> ...
> }
>
> Can you explain how the receiver could receive "messages with header size
> smaller than MAX_H_SIZE or missing the 16-byte node ID when TIPC_NODE_ID128 is set." ?

You're right that a current Linux sender always builds a 60-byte
header with the 16-byte node ID, so this never happens between peers
on this code. Two cases still reach tipc_disc_rcv() with less:

- A peer running v4.0 or earlier sends a 40-byte (INT_H_SIZE) LINK_CONFIG
  header. tipc_disc_init_msg() only switched to MAX_H_SIZE in v4.1
  (25b0b9c4e835). These peers are legitimate.

- A hand-crafted frame. On receive, tipc_msg_validate() only checks
  msg_hdr_sz() >= MIN_H_SIZE and skb->len >= msg_size(), so anyone able
  to send on an enabled bearer (same L2 segment, or the UDP bearer port;
  no neighbor relationship is needed for discovery) can send a 60-byte
  header with TIPC_NODE_ID128 set and no payload. tipc_disc_rcv() then
  reads 16 bytes of node ID past msg_size().

So you're right that v1 was too strict: dropping everything below
MAX_H_SIZE would break the legacy 40-byte peers. For v2 I'd instead
drop only messages shorter than INT_H_SIZE or, when TIPC_NODE_ID128 is
set, those without the 16-byte node ID, and read the net-hash/
suggested-address words (13-14) only when the header is actually 60
bytes. Does that direction look right to you?

> Do you observe it via any reproduction ?

Yes. In a QEMU VM I enabled an Ethernet bearer on one end of a veth
pair and sent raw ETH_P_TIPC discovery frames from the other end:

  A) forged: 60-byte header, TIPC_NODE_ID128, 0-byte payload
  B) legacy: 40-byte header, caps 0
  C) normal: 60-byte header, TIPC_NODE_ID128, 16-byte node ID

Before the fix, "tipc node list" shows all three, including A with an
all-garbage identity read from beyond the message:

  Node Identity                    Hash     State
                                   01001002 down   <- A, OOB
  1001003                          01001003 down   <- B
  goodnode-id-0004                 01001004 down   <- C

With the fix, A is dropped while B and C still form links:

  Node Identity                    Hash     State
  1001003                          01001003 down   <- B
  goodnode-id-0004                 01001004 down   <- C

Thanks,
Haishuang


