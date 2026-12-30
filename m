Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643484;
	b=Ed3XTYnlQaPxwTYGeZUCgvg7Ryhx7nemOVp/5mGTueYEcEXBJfRfBRGShjdQBfl6T7I8
	 h0K1hRFC20v2H7ZS837LcG3xea0Da6p2zz2SdVXxCvCLTrRyN4TY/erfOyX8XZWdp4MBc
	 A3UkRgOmSiXyVhOosHw8g0CoJzU5nfPOldY0yM3OGP9a/4UL6STCL3mafSmu6ed+b+WN7
	 qIBKtyh0fpf2gAANzQ0jJcUcUmZFJDc4YytYkAH4AIMBG4Ucx8zZagM1JXUbg5JDLhC7/
	 5H4evDSC13fAuy96ErvAWIcjoZS+H3g7bOQUxX1SLjPZon6DskJIiY4Wl7/fp2GQQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643484;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=HYgoMdwfKXr2UXHbNcWsX5aH5t6PCGPC6fyrFMyYl4E=;
	b=Van5IUu9hE36uiD0V2VgrUjdNoIW+kwhSGhA8RdwrABYh7Xn6MtAINZ/46Ofh5Flupw2
	 oRACteZDoOEYnTq15kCgHHNfodTAlV8CrxgYeusYsUTik2TCvE4lh1zyjy7sNaFPBg6IP
	 FiTmYyyK79/Dx+Q6HwG4MqYewpwFjmCOmHAJpbm9JlpKABpvx0j1EJxI0bCZhjA2IzLOt
	 cVKcPdHXDpZaa2i4qNZwh22Hm/MVZd2eNY2RZs0INgQNQyreTZIsc0u6eVaRy0z2uLMFj
	 AtCWRBPyOLLZt9g6TWoR7/kGdikPAUsjhyfJYafTdVJ7uyrQJjSuw02bGkykmgzM8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=jOl06ZtG;
	arc=none smtp.remote-ip=57.103.75.13
Received: from outbound.ms.icloud.com (ms-2006c-snip4-11.eps.apple.com [57.103.75.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5A7606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5A7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=jOl06ZtG
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id 670211800119;
	Wed, 30 Dec 2026 15:11:21 +0000 (UTC)
X-ICL-RepId: 01a2c781-7ad7-7598-851a-980f36d16a27
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798643482; x=1830179482; bh=HYgoMdwfKXr2UXHbNcWsX5aH5t6PCGPC6fyrFMyYl4E=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=jOl06ZtGjNRdPpXwwqrJI/5URoci/nQN4szzK1UOIYpuHC0L5nHhomCwG5HPT2BBey9GmSEEfduPy5+OR7nER2Ml/JE45oueWkSFKVlQ3fYWCh0mY50xW93eahNyNxr8ChFBUQOQ1+5aUP9haTmi39kWIuHPrppmzOAAx5sR+b2Jn/cER7U2Dofie5JL3R+6CCBdfJKA/CCJ744HV6h5NmvU+ErM9rss7pcCkBzDRfEtTOzAoapjOunblUM0yP+tnShREIBVAHjfZIFPdrHk3xVkRYpSkyByUL+ZCtthOJLfePsTUBpPIQXYTC9jnyQqcylY9GN6Wi9tbxKwdsJO9A==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id 7EA1B1800111;
	Wed, 30 Dec 2026 15:11:18 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 20:41:04 +0530
Message-ID: <20261230151106.6320-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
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
X-Proofpoint-GUID: CP5QSfQoPAaXjz6y-KRea71vzVYnbQYn
X-Proofpoint-ORIG-GUID: CP5QSfQoPAaXjz6y-KRea71vzVYnbQYn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1OCBTYWx0ZWRfXwxXXzx57kTyP
 ZmMOVkI9pKUJ8YMJcYBOSnjHL/rTzO1NPYfWXGwN0gA7dawgUBK5Vz1byGsklpZWZtNkNUFSZTn
 RoRtxDJMB3GxWlaH6HxuIH87gEa75Pm3VPPkn8f+XjCysI93YH0Q+PINl+4Er8Dq1U749ZP1LmB
 GiUwQeVnfBkvxNs+m86/nh7yR4fJTZqIT41SwZqItnQ96IcsUaWZIghsKM56pyefLh8ZMUgGgE9
 f+m7B04atIvRJX6ZLdEJ7gwXgn8ZOsLMTv9n4YGQ050qTXFz5MEIS7pp7xIiLvfelIOo0LMyWos
 PDDm1n9IDMyek6leuK1g+/L8D9QcuwjxEfASP62oCyzeAQrtKm+gIs/h1quNjA=
X-Authority-Info-Out: v=2.4 cv=Pb9qFShd c=1 sm=1 tr=0 ts=6b351f19
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22
 a=6laR_-oMeDcjUe7MFTkt:22 a=evtCtq-qffWXvkCcWlMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1OCBTYWx0ZWRfX1Mxd+svTJ4J9
 trWEDQLqcNM2Ja+mDTN29N+M2qn7vxH9FXvmeAKFbMhMd0JeQPLcutNMC0cxCx04eMkWhK1ZcKP
 B0UKb/wdcXKGsr04EU+AZXmQNiZ3pY0=
X-JNJ: AAAAAAAB00KlefKuP5P7VR/jD8XoYeG9xmIbjTQEogwCMkdZil2fKld8baAqa7RKHUySgX
 pNXNRLKrF8H8rVJ7n6du0RzdJVC1lX4x0Xnp5/PvQ5IzAcjMMz2dD/PVCyp4nnRkXc39py
 sDF/uozZ1doXoSHrZgjFyIl5liIwl1Six+ukrKu8K91dUjrwtqtFQtxjSQbf1NQPNTqtAp
 9eBSHUCRP0b9Wum8RWcR3FJNXq94/ZqwlVQodzrkGqnA52OPSYu7v4sP3qJUblPXBzKRX1
 CIaaTy7pGL24BqN6GQzfJzW1k3j3L/9g0kmKNEkRksZBzkobQWmOTuN3r4/GKqMOapJ9JF
 jhxU1bNaw9964xQeXNnRJgBe3b2Vi22+ECZhJa65qqrAI+Kj2dIBFRk4NRTc5c93e0X+s4
 GTe6mQtOTsf5SgDbYGmvv+/Z3j6GH1vxua3bcd3cUQlC191LXQgXHkS67oV2/U5AMC/iKX
 5SoZ5/8DPUsgpwd2G6ueW928AF+5JXVL5D7ZqYdMl2hkQq+gJRVgPynQrFCa55MB1FCmLH
 VxvghJMjUIlW6ErZuzIDzz5vOVy7G45wnG5pCY5KwBYqvcQ9n0/Sz6IpgTKBdzIks/C6SA
 trTVFAVNtM1i41kZhs9yIMGAHhb96nmx9gIBgD4vEEzh0zU55iiK2A2h8ajHpovl4ZnrHe
 bzQvN9CNksX/onkAXCdh0znixFuT5ifuC41lewZ+K0Fn19aVNFtcMg8hquseSpElYqbBrZ
 pTSLbCP7BMbI0ywSMhFnzrOeqI25GgLqL0LS83TldPBefp5igjtsfBxcn34gWOLlfeSQjc
 uP/eptHB73udUXMglGz3LSr5m39G3HJr3brUoiumbC45+Fwe9nW4I6gGFMP4443eC0Mjjo
 iosHomPrDSRpyJ1yIB9Piwf5Dnp+/VMtO0pR9w56nB+uKRBrasORIpRtALWMGFtok03kaW
 cVM3+sP5ExH7REpULJSyHYJbnM0eBrgWnFZ9o6WWVSrQkkCeP1uB/Yi8RKb1MLk8JlkFhM
 X4lf3m2MvmQNIFCg8GFIYKL8Il6bn8Y9Yaw7QS2yAywKio5tiMD/aQVOGyTNZ1LpgKwk8H
 p0+g2MtZf6hhLsKNcpSj7pebc+Bw9m3prf6DbLDwxxWA0vzPMFTWfsj2bADa6VONPywNNB
 NXmeCtbsEjsfp4etkLIbOGv7mUwV0v7Kh/djL9ohNCACDeRJKUbaZ55AXU8u23hPmYsN+V
 uwVa3qWrGkfaBtcosMRqQESVQozVw4cZ6RYPwcoeF3ybeQaKFfU=

v6: added the two remaining Fixes trailers (enum-attributes and
string-attributes) reported by Sashiko; no code changes from v5.

Password parser: dropped the mismatched-type skip because it could
desync eloc; the original pr_err()-and-return -EIO behavior is restored
and patch 1 is enumeration-only.

hp_is_hexstr() now requires one consistent separator (spaces or commas)
and no trailing separator. hp_convert_acpi_string() escapes plain
strings for backslash/control characters with string_escape_mem(), same
as the buffer and hex-token paths. The common parser's @str_value
kernel-doc is fixed and the parameter is now const char *.

The multi-element string loops check ACPI_TYPE_STRING before reading
string fields, and the int/string string guards compare eloc like the
other three parsers. Patch 2 has the applicable Fixes trailers.

Runtime tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): same 55
attribute directories and values as before; enumeration possible_values
no longer show trailing empty slots.

Nitya Naman (2):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 125 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  47 ++++---
 .../x86/hp/hp-bioscfg/int-attributes.c        |  16 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  24 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  31 +++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  15 +--
 7 files changed, 182 insertions(+), 80 deletions(-)

-- 
2.56.1

