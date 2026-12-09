Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809002;
	b=P7lJKVZ7TFONjPLBS/uwdJRFt4YIdguu+zPQsOaf9rtdEnfrUrDC97Z3eSFWZ4Zrou6k
	 iUUSQkJZVfbIGkrlcupLhRtt9LHPL5/tJdr9r+ztbbaxTxOPwHtOWkKv3QvnO/Vl2phF5
	 IfQ+zvGzEqJnt1NbzkY9jWKBIfeZgBqI/F2CAxpqXqJZmMYbLTYacxQjc58Q3EEkKMYCj
	 adBiOKAyLnJoFdn/5IzFAwFXWHcPEb94PUXAS79L032TAwViwAfB1cQaf/wkbG2VjUpQ/
	 FKrW+e87nY4n0GOnaYB31hQhK1xdmYlM8ldoYqjLt00bi+Z3jcdWHAbMMIHsvYU+W0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809002;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=azPG8FdowGz2bqBYMoyg+MMwSsvEB1nZnpTJmzd5KOU=;
	b=GWQ4JdPCnNz2D5PMsxNDWnrH99IL0DbpEPH4Lf39knvlmR7PfWx2h5v9HuF2HzrOgOau
	 T4FtlofLsiGlYCyKCLrbZDCPWpb3iQA5p+02qsGhRKrOzgtH5zLHGU8nG3BMaTUnPZx/U
	 uvfYTXTuLAP8D+mYGi/R9o6Ti7XBpg/avCjGGrDa4sQiicQR7WsUUlmQ5TDHLC7eQ18bC
	 PWxmWm2rhk6km8SVwh89266/rKYD+vBAo+HfKMrayceWATmL/ju6XsMizcEtaT22B+sUL
	 97Ij46DJn8eOi87YOd1RPCnOo+JN3PpI/iyS7+XKwANrPIe6RBBtM0LalmqkkH4gQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY7PxYFF;
	arc=none smtp.remote-ip=91.218.175.238
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65D5606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65D5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY7PxYFF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fN0WBoMkGrnDZOVeAl15v1CQczrsCMv2seRM+q/W4ZU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808998; v=1; x=1797413798;
 b=kY7PxYFFCIZ2MvQGrsePAlTHGNHz0ctOxTxdyoBdKob++T/X6Hbo4pHDewuOtQT9RyL6E2Pj
 31/Z4CBMn9uXwQ8pA96fULnv0Ht0bRzUyyf7b3CXeBQh88gFwdrpYdflwZK9RTmEL1B/XJMTfJp
 2CF8ke5WKpyjTMZmN3xL8FdQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 30c50ef54fc95f03;
	Wed, 09 Dec 2026 09:36:38 +0000
X-Mizu-Trace-ID: 30c50ef54fc95f03
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next RFC 0/2] Add SRv6 OAM packet mirroring
Date: Wed, 09 Dec 2026 17:35:59 +0800
Message-Id: <20261209-seg6_oam-v1-0-90b99b311215@kylinos.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDA0MT3eLUdLP4/MRcXTPTVFNTQzMjQ/NkUyWg8oKi1LTMCrBR0Up5qSW
 6eakVJSCJIDdnpdjaWgAefmkuawAAAA==
X-Change-ID: 20261014-seg6_oam-65e5516217c5
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
 Ido Schimmel <idosch@nvidia.com>, Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

RFC 9259 defines the OAM flag in the IPv6 Segment Routing Header
(SRH) to let segment endpoints export selected packets for telemetry.
This series adds receive-side support for that flag at Linux
seg6local endpoints.

When OAM is enabled on the ingress interface, the kernel mirrors
packets with the OAM flag set to psample listeners in the packet's
network namespace before executing the local SID action. Each sample
includes the packet, ingress ifindex, and timestamp. A configurable
per-interface token bucket controls the mirroring rate and burst.
OAM is disabled by default and requires CONFIG_PSAMPLE=y and
CONFIG_IPV6_SEG6_LWTUNNEL=y.

Disscuss:
  * Should we also mirror the packet on egress?
  * Should we support user setting psample group? Maybe store it
    in `struct seg6_local_lwt` via netlink?
  * Any other suggestion?

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
Hangbin Liu (2):
      seg6: add seg6 oam support
      selftests: net: add SRv6 OAM psample test

 Documentation/networking/seg6-sysctl.rst        |  30 +++
 include/linux/ipv6.h                            |   3 +
 include/net/if_inet6.h                          |   5 +
 include/uapi/linux/ipv6.h                       |   3 +
 include/uapi/linux/seg6.h                       |   1 +
 net/ipv6/addrconf.c                             |  35 +++
 net/ipv6/seg6_local.c                           |  79 +++++++
 tools/include/uapi/linux/seg6.h                 |   1 +
 tools/testing/selftests/net/.gitignore          |   1 +
 tools/testing/selftests/net/Makefile            |   2 +
 tools/testing/selftests/net/config              |   2 +-
 tools/testing/selftests/net/srv6_oam_listener.c | 278 ++++++++++++++++++++++++
 tools/testing/selftests/net/srv6_oam_test.sh    | 134 ++++++++++++
 13 files changed, 573 insertions(+), 1 deletion(-)
---
base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
change-id: 20261014-seg6_oam-65e5516217c5

Best regards,
--  
Hangbin Liu <liuhangbin@kylinos.cn>

