Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640818;
	b=4HmIll0+/h6sWTVVu4PDR62OureC8v4KLYGQSU9fcwtidi9hXHAPaSdT8oUpj5QR5no5
	 FRd2S8UJOZD2I3gATqWm7d97av8j/7B3yPhWXmwPA8SDtmnaWp2sDWR1A9Ler8ociHPGp
	 rne72nqxkPUycbJLeeTgt3sGImId0qpkwa9y0AxS2mJQdfAHHUmtRgxA4QpqNzjXJI4me
	 tq60AlKBu1Bx5A9ENluD8ZmvTgDdrKCgE5Dil2Kx41wFd3LwsNkTF0rLDyqIrm0i6x+vB
	 HTT34aBNwOpRwB3NPqkCYtTKz9hGfj4oOIJ5bJLwc1fa1uB32PSs98lq2yTgSnP9J4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640818;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=Yso2Xokcd5CRrLYDIH/64O1uYdApUKMxMoEq2bD/prg=;
	b=h72MTXIamXcw18BZu7VtqzqFlO4lnWzP5TjO8t4cl5c9/m8XaIrYh6KgbGwpksvoApv0
	 s6lU+F0sprB2vB7QohOooqwGv39BGggaKuHGP0yqagfFMP1A8s9eklTg2p9k6OqldJABG
	 tuqEjcOWAgae/QlICcC+SYD6lmCflTJA8ptQiWuIDHGlhg79nW92R4J2/4SF5ilEztmCO
	 KpGaVjir0oOeFeJSPQ8Ps3JfILcpO754GwApRGQL6O989ifKg94f5ySrY22C2boSwJLKu
	 sb+sOGwJFobx+PF+eQSSFgh8rfOhhk+hsQwUq/74id97fDZGiKDS5pr7lBqpSEFoAGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="N6/EzH8H";
	arc=none smtp.remote-ip=57.103.75.97
Received: from outbound.ms.icloud.com (ms-2006j-snip4-4.eps.apple.com [57.103.75.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE37606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE37606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=N6/EzH8H
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPS id D52FF1804A0D;
	Wed, 30 Dec 2026 14:26:54 +0000 (UTC)
X-ICL-RepId: 01a2c758-ca70-75dd-b159-0ab3b3c96562
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798640817; x=1830176817; bh=Yso2Xokcd5CRrLYDIH/64O1uYdApUKMxMoEq2bD/prg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=N6/EzH8HegSgibk0be2vcExBhyaoJ9CB95u3XSxZlS40oBXPpeGx8CT80nvfyItpRpreHnZTvWk2TLp6D6MlGfJ7z88f83ob/BlNadTdEemF4wyjHAsFNTKuU4Vd7lnRSoBHtAdSBRfxT+HHmRVDq12NKHSmP/Evx6v3W01Wipnk8C/7j3aXJAZXgaLWDIs+zM2LPeaAZpWVRm5jiat0MA8j4iJTWVpO/mkS+NRWwcJoaGaRHTL6AWsMZ9+nAOV/bLcA1h4brYAiefoB4KHr8wJryu/Go5SHB10Tm+/gRFr3k9rrA+4M1aKRSSH7+FeBaCnHqEJofgxq2nN7z/1GSw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-11 (Postfix) with ESMTPSA id E32EB180584E;
	Wed, 30 Dec 2026 14:26:51 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 19:56:38 +0530
Message-ID: <20261230142640.4846-1-me@ciderboi.xyz>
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
X-Authority-Info-Out: v=2.4 cv=XZYcX455 c=1 sm=1 tr=0 ts=6b3514af
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=x5V6o3jQhs1ZutABD8oB:22 a=6CuZpGk54PXrE_PH9XkA:9
X-Proofpoint-ORIG-GUID: Djw1YZKoX_hUQ_jAzsnM9eWwWRvRyRmm
X-Proofpoint-GUID: Djw1YZKoX_hUQ_jAzsnM9eWwWRvRyRmm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1NSBTYWx0ZWRfX9+qd/LUHUoPF
 UIKDSubNHB1njBv/BzFScbGIJykTL25/eGhuDVDjjPP/JDvxzYZ01lPXxc4musBGnc2xPGOUVyz
 VoV+g+tqhsEbH2PuWHQCxEUTRp1ZXuw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1NSBTYWx0ZWRfXzR3KKm8u3YfD
 77vWbHtJeWPyLFs+U2vMmjkRhzANSFMPxRZIL2i75HE/LJFseyDi3eaqTrqqt9Y8+x9Is5C0jUY
 3xuaRy7TFGJxMVdAqAjscd9h6l5gVFQrfVEXBYoFtYfNel6wy4JpJ950f7jg7mV+HCOTurzk8z6
 gXniPUtIZMWe2ZBV7b4hXeX6Uyyu4JNMUkoCdwOEuoO9HOkrhvOPce6ciaTsFQL/yoYlOPuOYTx
 CN4oCCZhTUu6xr9MF98ljMmtj0V/oRDeBMSAYWrIkEVzegKuEvrihivAzqxH61M4ba8i/NeEYVd
 VRDTJh/XEnT2vP2DUJol8r0NZJ/spFLQ4no9glwvEslg0BcharLX2uv/n6DsOM=
X-JNJ: AAAAAAAB4TEXGYx1HJQ3z3vEsIDCZB6f75TZm7ldE2uO9/eAXinYyy+T7SRonXt7jXuTj2
 Ziw0sEsmabtachc764iyuUJlhdQYNH1PaKIAsFq6+OxNwWlwer21bc0HNTIhO05bd0D4Cn
 q32Xl2KRmC/QqJp8YzzUwSQ7OS304GSRD1gNPhZqO+Rs9jFAs99RcVYr9zbdFOPgwlhB0p
 U6aApZ6Lbn/BU+jebHxzMuB09r80VTCpBDs3frD+wZ1V+wT6kkoyvTeemO0chg9Tj2a8WL
 +17hhw9E03jAwQgdApW0ik95seIaiiX6MUdznjGtecmyuaL3knfAG0lVQWZj9SKIRGYhw1
 OiCmtG4/EiBoCIeKP/7TVLwlgAMdfwnltucXtY+UHiBC+3DPG5U/bwe88YvysG4D2Qsv6F
 JymQNKDkAwSHM7i21uHxO3iWxLQ4V+2wdYNLGi3NCwvez2fk3bA/Mx2aPlKqeLFALQI5MC
 V4+Ooe1AbcNiKGdqb0U3GcmZCGi7KmlHuKcEnFq4Ddt+j+pHmD1Z5RHQ2qmtFBQu7666fO
 huM3XuHfpvnSwTpDXl2T+ZthEpUpGGKTqBNkDWGXwIeKcIk1MUeMARMo3rllzRx0cikXGa
 XC02+MbLYwOnmVPY4VfcmLowHdZ0ej5L5uuyrDtUDKM0pPvAug5gYVA5ojfizSY20uN/5R
 xezbgrg89Tds8NypSOt3q0JAvg/lEwMarItdLjmOjjPpiySl11YLZkbBOZBlOuEVCQa5yW
 cBwE5bjkHpsOkPyOlnfVIHxXdRGrL+pZFSjDpHt2Ktml9K7capLFl0dDV3wqK7pKRLvGsU
 En5iVuo98BU77/UEeX212fNxHJkbnswNSctfJmNWrsMmyHtWCte5Q8RHddyUNdQzJKYm+X
 aQkj/maPfHlTe6xNwCAUWGdseXUCxdprx/Y+u6evHRYpCdh+rRmqPDCbgBmak8tDxmvirm
 DMKB4gawOKj+N6uu8c5mYwofzp7hUycUsgRmK1Ivoen70ojbYlSvJ8zbMl2MW8OccJXk3y
 tnAZaYppPhg1qTCg20IGWJWc1BX+Pf1Zc9bIPscwCUo84vJoStKClK6yqFwF1svKuO0u7D
 mpQGGQ1f7eS4NbtfgPtVtWPxvaWrSBeUJ4sfW3KyKDT9qtPOZPooYabxEp8s7fNzhIRWYi
 RTTuiJlZjBTL6CdJ8DDcmNN1D2QMXWO+8RjoZj1I6G4zY70KUGGpbia/ejSWZOsUQz1dSA
 LllUvssHyXubn5Fvk/lbq217JfbkwtzHT6tiyJGLXVQfAQpHnue25hz+AC5T9AnSxkcZ/w
 ==

Sashiko findings addressed.

Whole-string validation: hp_convert_acpi_string() only calls
hp_convert_hexstr_to_str() when the complete input is a sequence of
0xNN tokens separated by spaces or commas (implicit conversion and
ToHexString, the formats ACPICA emits; the decoder's 5-byte stride
already accepted both). Plain strings like "Enabled" are no longer
partially decoded as hex.

All package string fields now use the wrapper: enumeration possible
values, integer/string values, ordered-list values/elements, password
encodings, and prerequisites. Enumeration compares eloc, skips failed
entries, and compacts possible values with their real count. The same
elem/eloc guard is fixed in ordered-list and password parsing. The
integer VALUE parser no longer leaks its converted string when
kstrtoint() rejects it.

Runtime tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): same 55
attribute directories and values as before; enumeration possible_values
no longer show trailing empty slots.

Nitya Naman (2):
  platform/x86: hp-bioscfg: Skip malformed enumeration and password
    elements
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 102 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   2 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  44 ++++----
 .../x86/hp/hp-bioscfg/int-attributes.c        |  12 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  22 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  33 +++---
 .../x86/hp/hp-bioscfg/string-attributes.c     |  11 +-
 7 files changed, 154 insertions(+), 72 deletions(-)

-- 
2.56.1

