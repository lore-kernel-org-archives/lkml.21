Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765842;
	b=EaGcU9esWylVniAiuF7bw0T1a8D/qJkuaQuIdFA/l15c3IBatYbr0ujMoRoazKezTZ8m
	 UxUGXmiPv9k0GfZm3YI933iDpSUX7YWOp80P5YmcUZCzNDs/Y6agloVCn+TCk7Tr9QGtW
	 IfeJX4NC2S99r8UVxgyF4/filYvzRvRpUa/beoWpbXVt+pGfAlp7TVy/LKbGSdr2sMF7g
	 Xxm61vM7X7thjdGmLIrDsUGE67RDzadSl/LyJE+DXuX+FofWo3Lv6trdqlK7eItAL3mh3
	 BjlDdabqeWT4fjQVWRz/ecD+65yCNwSmJ8naiB1MgFTouTRPKvbMB0l6n3bjYJ9yxPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
	b=4UVR14jUYPBoFk7+Ie0OUhfbzAraJhsSZU9ZNzTj4zQd9uhtXCQA+rSHU35mRYmu+iPb
	 C+dQQn6EieSW8ArehPuKZscIk5BqeVvo4y6g5oSINQag/i9ctdIRWZ8TqPTIR7Rz1j7Mr
	 0hWM5Sxjg0y+GWaP7Vqp0N90a2bw+HrbO8f3b03pMdhH7eVAf94H3IwYNmi92YMbC7rCo
	 rAQ1Dg9x6BXxPArIT08YwJ/QcaZXocMd0Te9w4TNDYaImwEpWiqDlgLA88CiurPQUSEik
	 SY2cbRSknSidgGEEsCbx/hsdUS8ZjlQcf5dk5tSX3ORBoLijsajTGgxkwmYhDInVpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aEKHdKSC;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A050606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A050606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aEKHdKSC
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so225001b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:37:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765841; x=1797370641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
        b=DcKGsinh18CSemAIYQXvX5oNi4Nw9SNhomecHoBrCSZAOp9aFF6R98WQtkEPnYpRAi
         C8udfD8Y2f/QoSvhk9EGqJQJpRksjCJuBoz5mZq0Ag6oobxvYNPX75RuZAAVUU9N5j8n
         U+VbC/5cG5hYr7N0rLyfl/Z7gINRkCHyWfujYmPkOtVoDGJfsC3G9orqj6ao0Xg26Vrz
         KU4RmTSlQnuHexl6w1TYbphzy0dA54cVtpxDbLm0/ddDumamISgeNsKnzhGYJTkR2WMS
         pLrd3cES7LKGrsmTxHSseyOsweKqUUVbtSs6XD8xTkuEMyvLj4WCS7PpxT7lUOKZgVXz
         zaQQ==
X-Forwarded-Encrypted: i=1; AL+hErEPBKeC859t9w3BcEuYpID9Kq6VamEzX5ZC191xCZdyrQivoFKQRIxSLoLZkB4HgzZ01x3tjH9masWSNqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9IcLjY9tdlXOD2P8bAWicfhqu54Az7dM+RJH6BM4b7xKf1DxK
	5eqHE6rpdcWDUr18Qr5/O3emtUADqoj5Icafhm2Lmyxp6F2nvqM2VZvyOtN5k1rg4DeL8ekjDFN
	b0CGvfIfALtN7PItNKCNOolI6wv/55huDys6WJvNigFZW0DH06cEV7f7qQEg5RJ5ORRXp+m7XR6
	ViyIKfg+BCA6Qlw71HN+R27df3wEZ56JmNI8XFvg0hr7aeXqAN1YewaFhGF1VKfGRMrL7dvdMqy
	80nBEUcQxTHLtgvWKxHnLtI
X-Gm-Gg: AZFdTZfsd2sf/StHLakb77eawnTjWIfyrDpS2COHd63AIbwD/8qvWQJZNnjbzia3nNB
	4TuX73n96P55XvqOQm6C/NJ0f+Kocnd6/JSRzdMneIL4aO9vTM61vQJf7o88aezyZ1RmRYo0GxR
	2O4Dkn+YFF4xagMFB3rQ3/rtD/5LW6awzJy0a47zMNf8/wCWxIvwlChiz7VbaC77o058E/2kywt
	fvsGAQLqlba57+p3Hp3YyjvGzZBH78r/6+rnC5hqzptjQs2qEe1t2diWHJdwonX+UN87rDeLjFO
	Nk8KW1CDRv5/V+T2QSJ07qX22Iwq2dpFzuG3RUVXLy51aLftdNy+mRm0dJQINzf8shvyY3RLL4D
	vd3i8PsYIxxeQVn5H+Vq1+ClTdIMDV/SgsUUjh0hG3mDMTlq6k6S6vX/H0SERP8BRxmb6QW1lRC
	2th7MNizLlk2UHzXtMPtXKLwgXP23cAVQROGN+FBaD
X-Received: by 2002:a17:90a:dfc4:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b86f3cc9eemr884522a91.15.1796765840763;
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8731e3263sm72815a91.4.2026.12.08.13.37.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so348792c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796765839; x=1797370639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
        b=aEKHdKSCnntIFGTpG5Vam94B57fPBgw1No7LdV0N3pXZamMjb+hytYeGKtmwvAvYh1
         RYO4DE1z/lrqCKLEJbpmLZEvyuShPlohDKHIgoe1kPo0UciTZdD11R8jfYmpr3Dak2qn
         Zju1+V1REgP8Yr7Cu4+IE5a4borq7PaArw3Bw=
X-Forwarded-Encrypted: i=1; AL+hErFmUh2CU8WZRyk7vsxmCY4ixdihiduxq5GyZU4GT8KJ7aj8EOxtl4kroQIX4mGOUyrc42QUWXk1hMGuW80=@vger.kernel.org
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:665b with SMTP id a92af1059eb24-1b5fe88d9aemr308589c88.40.1796765838638;
        Tue, 08 Dec 2026 13:37:18 -0800 (PST)
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:665b with SMTP id a92af1059eb24-1b5fe88d9aemr308571c88.40.1796765837983;
        Tue, 08 Dec 2026 13:37:17 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm1135430c88.13.2026.12.08.13.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:37:17 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next v2 0/2] net: ipv6: add strict RFC 4861 6.3.6 default router selection
Date: Tue,  8 Dec 2026 13:36:58 -0800
Message-ID: <cover.1796431651.git.florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for strict RFC 4861 section 6.3.6 default
router selection along with a self test to exercise the newly added
sysctl knob.

Changes in v2:

- Patch 1: rework the commit message, the code comment and
  ip-sysctl.rst. The mode is now described as RFC 4861 host behaviour
  with the RFC 4191 "assume reachable" rule turned off, and value 0 is
  described directly instead of as "upstream behaviour"
- Patch 1: document the scope (every route with a gateway, gateway-less
  routes are not ranked), that INCOMPLETE ranks below VALID, that
  router preference only breaks ties, and that ECMP siblings are
  selected by flow hash without ranking or preference
- Patch 1: document that probing is suppressed in strict mode, so a
  failed router is used again only after an RA with a SLLA option or
  an NS from it
- Patch 1: sample the sysctl once in ip6_pol_route() and pass it down
  as RT6_LOOKUP_F_STRICT_RTR, drop the per-candidate dev_net() lookups
  and the early return in rt6_probe()
- Patch 2: the test was silently skipped in CI because the link-local
  address check could not match; fix it and print the reason when
  setup is skipped
- Patch 2: use nexthop objects so that the two default routes are not
  merged into a single ECMP route, and write the out-of-range value
  through /proc/sys
- Patch 2: add a VALID versus INCOMPLETE check, skip the preference
  and probing tests only when CONFIG_IPV6_ROUTER_PREF is missing, and
  fail rather than skip when the positive control does not see an NS

v1: https://lore.kernel.org/netdev/

Angus Peng (1):
  net: ipv6: add strict RFC 4861 6.3.6 default router selection

Florian Fainelli (1):
  selftests: net: add test for ipv6 strict_router_selection

 Documentation/networking/ip-sysctl.rst        |  46 ++
 include/net/ip6_route.h                       |   2 +
 include/net/netns/ipv6.h                      |   1 +
 net/ipv6/route.c                              | 120 +++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/ipv6_strict_router_select.sh          | 551 ++++++++++++++++++
 6 files changed, 718 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/ipv6_strict_router_select.sh

-- 
2.56.1

