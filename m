Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467887;
	b=KkxAqeqfzOON213kZqdjiUYucqsO55e9uuJHGsYEARAfBFTdcOwWF2LKXqUu7S0uUmnB
	 rO2D5WHe8IYYpWdupjpazLqm3Ec/uvsmwDExcWCgi0TNd1nmV284O2OCKxvnHX+CCg/Uk
	 YDJh5vczTfajwN0ML2MXYi/Q7vbBDRy0vFBIC+i5rYUKbEZEeDoGUPz+SDrjjl6fUnJLO
	 NFnyxHsETDGFhmiKngbQG3dREMh1IPqcHaCaGH4XMnxaYt1YKFh5Wpe0Zlns/V3fkqKKs
	 TphNp2+gPwLg6yQHgN9mHq7GbD/JW95CETy0PtqAQsOoT/Z2ifg1rFGMLgk5OmNe4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
	b=h/8LBD498E7E+CfltlNFMasOB0GXcn6nhe2K9keN/Wabs9ShBay4DIT8EyA7Xvc29dFK
	 jbJXGwGcKIyceKUC79CuSPiOFLXwLlxAnT1gB4y7sQjr5LMXxT51ovnd4/eneEvLyVj9M
	 oTDo3CMyR4XyX78OyBveoD6q95cg1IFc+jPvICAVVWQ34jTG96bP/+5L0rknAsFdUy8fN
	 UVBj1Ll5XX1Iz7Cf+2Y8guGLR5oML6wBFJoG5or2GkTXSqjNmUZs91e/Bs3sTMYe/wYAZ
	 mEKuS2/ZHD28KkDqb9z5PgJymYmZWJjRkr6kuCuKqHHb3dVhYGU+GV4C6vqkQd4uTjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kLRe1lgb;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ACA606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80ACA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kLRe1lgb
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so5630731a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467885; x=1799072685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=kLRe1lgb+pqDRtHfe//qSy89h3xNuYNLtCxs1UVY+HO1mxrE16yrnRh6WtTnnlD3R/
         PBTHMikDBNcEg6I4/IYwSlmsSdbIbmRfqUCC5q6V2icPoruPjS2PG8ld8d9veHDlnMpB
         H6Jpl7BXVIsymZa+EKEWaOeqrg+emeqVsn9um+QgBFJfbVoKp0kFqeFI4jZCWlhuV/t4
         Qr8OV7yR0Vzd8TNvb0ck5o5bJiaacIllBynMx150MG+eU9a3NC3MFozuTdzeWJjcoTx+
         W0bDLPLq/lKAuKDnu+AZnj8O0YbOoNh5+xYzQFj2JB8/rYQDzznHEw+eL6pNpIoqkfYO
         tUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467885; x=1799072685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=CMWTtCq05RwsR8sBZiELIETQMvUa8Uad6eKFGAFJkuEKh/8xxeNsi14u+WpBeIWRmp
         I6KKmaC56Rw9iruaJhM75YuyF0C45SNxTEXhlXR9MMlkAEromQgaRRPjBnmPJaPoCWS0
         p/5yzHkgUQjPyBX0gmqua0OXP/BJBIBP0PqRITHdm3ORURSzf43MTm2U9R32DX+ptEeO
         lflVraEM19y5wFwUAk8NgOE3MtQbjyiZEEdOElictYK5U64gQi6xno3fopdA3bmE8my0
         aoVpYST95LIctLg/asIuGysRnbWHqjLlfswn1AMzy4oVxp8SRg9EhuWSC3712q971OQs
         TDGg==
X-Forwarded-Encrypted: i=1; AL+hErH5SIZGoVa+MsiPhm6X6gVbLWASezX2n1JsF/wHjhmAP1MbLS2Smg7jCA+oslxboZx0J3pSxY4h1M8TkzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHATscEcceqHaZMd3WcrJW/lCpVxC7j4YX6a5qu76gqLKuG8lAX
	zHvF6+kAaknyOj7IFXBPdUE+oI2H1RFX1pnP2BR4CS5hmV6if8u7Sbm9kZC1Ghkudw==
X-Gm-Gg: AZFdTZf+cZ9KATYvdlwcZQLN5l7h8PAXd9kek9i6O+TAoKzmcYDGphy84ODw/yVyUrH
	SeNilReEYLAnfwX05sbsyFrzHfdaWoyETaAA0TqlAMJ+KOKnJMrrA5U+B871t26lHqIfu4DLBpT
	9Cegi4qvUJ1eMmRoET+pVc1VfDFFjgcyJMdm2bOTdy16fq37O/QuIRxDzILE1eiIR9RhqwpYHBQ
	4j1SNZ1gZW03SW0eiEbiTe6AHaOBv3WqS7ll7d4VAxW4LwMEudi49BLt9OOSXSoH2KZL8oaIly6
	Aq4ExC/TdyrOOGFwIea3LPBuncAxqdj7Lnl1vLQ+4IWetm796EzIjiza/L9Ul/9CsL5DH4Waf/l
	Qj+p6jrPmPoPlS8YUsC0QD0t9o1PASVYzIgERuSzyjmxE5WDRrHaDuWs2sjXAdNTE11qQTo8fa3
	SQcDqwx/UU3XmUyAphtTw8OUo2HbzQ9FLE0g89DFePGPfDFaqIowRPC53E6bpSLyKVA9lOleoL7
	ML/Wi51C90kkTqxF8sr1tBcnrYatH6RSepLm9bUK1S4V7YpP/nxeeteVwINhhZutMSwa1SELY9V
	bzjuygtwNO3x3/NqoAmT9GQZ7OEwLeaBXFQOTFusvlrXctLygKNbh1PGKuQWysTpwFrelBRK7E3
	FNgb6Ehwequd12Pkjy7ITpIeJu+z0YV6qAVPfpaI09wlds7DERrBMbbJslP/D1nsFsG/cNjrTNO
	6bOqJrgBPb1DJ1XrhKyLKHkz2B0D2IVOAqZpO2+5KfAc5vYGkNWPcfEG/cRvd/txeHcSBsLlw66
	fj4mST2MEeSuFCNHO9t87XHffKXRubz0gHgVbxP6YWrnaAdKdY4/uMIbQJ8SOXMdfN8P/bASqkh
	TcHcDTC3pIXjDnQCTMaomcv938lHOZmm7XNj0n7wJW9+jMN8npBV8xyigegAdkc=
X-Received: by 2002:a05:6402:c9f0:b0:6d0:340d:307a with SMTP id 4fb4d7f45d1cf-6d2ff20bd9bmr10230944a12.17.1798467884730;
        Mon, 28 Dec 2026 06:24:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 0/3] xfrm: fixes for forwarded packets on the output path
Date: Mon, 28 Dec 2026 15:24:38 +0100
Message-ID: <cover.1798466594.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Two independent fixes for GSO packets that an IPsec gateway forwards.

Patch 1: a BEET SA drops every forwarded TCP GSO packet that takes the
ESP GSO path, with an offload device and also in software once
esp4_offload or esp6_offload is registered.

Patch 2: a GSO packet that came out of a VXLAN tunnel is segmented before
ESP when it is forwarded into a tunnel mode SA, as if it still were
encapsulated. Up to v8 [1] this was part of my net-next series "net: keep
the TCP fixed-ID flags on the header they describe"; it is moved here.

Patch 3 adds IPv4 and IPv6 cases for both to xfrm_state.sh.

The BEET bug was found while chasing GSO drops on forwarded tunnel
traffic, the other one by the hosted Sashiko AI review of the net-next
series.

Tested in QEMU (KVM, no hardware) on ipsec-next 4d12fa4df5c15, 3 runs
each: the four new cases of xfrm_state.sh fail without the series, and
all 14 cases pass with it.

The inner transport header in patch 1 comes from skb_transport_offset(),
as in transport and tunnel mode. For forwarded IPv6 with a Destination
Options or Routing header that offset is the extension header, which plain
IPv6 forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

"xfrm: make the head private in xfrm_output_one()" [2] for ipsec changes
the same file; the two merge without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/netdev/20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de/

Changes in v4:
- Patch 2 is new here, from the net-next series.
- Patch 3: add the VXLAN cases; every case checks that the SA counted GSO
  packets.
- Patches 1 and 3: place the additions clear of the BEET check and the
  test case that ipsec has added since.
- New title; v3 was "xfrm: set the inner transport header in BEET mode".
v3: https://lore.kernel.org/all/cover.1797588978.git.julius@bairaktaris.de/

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Selftest: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (3):
  xfrm: set the inner transport header in BEET mode
  xfrm: do not take a decapsulated packet for an encapsulated one
  selftests: net: xfrm_state: test TCP GSO forwarded into an SA

 net/xfrm/xfrm_output.c                    |  11 ++
 tools/testing/selftests/net/config        |   2 +
 tools/testing/selftests/net/xfrm_state.sh | 127 ++++++++++++++++++++++
 3 files changed, 140 insertions(+)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

