Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826763;
	b=N66TF11jFegAc+ap//TtKERCYz5mkLnDLK7r2c/a/Tf3ZEVF8vzQkvP33uvHzQu5YYcZ
	 3h/wo9C+UH2Xw3iJwg4o576IyhBL6SnjXsp/icNqRqS+VwTzvK/gs1Oz2bGVTgkYC+UxA
	 qWn0Z+DLj3JSDeBqJorXk6M4y0ggQwjgUWa5s9NWA9ex0CZlywuKwxtBgrJBYFRPKIuzL
	 +fwZXFNiPHH2mGLpldtGjAn/uNKK6isQJG61pai1JwikWzLDd17HlYz5OvsJjpnQ5AGEY
	 ir2Tv9nKP8KWgtbuxObxYL4Qow0u3NLVF5y8XH2gtrFKtfygFTcYgxR/vL+SbifykjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826763;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=Aq6OMHAz+WQo6tl7o3OdwqONnrUp0G/jARwBI6h2vrw=;
	b=lrhRBF+Bon/b8HM/Y3Mklf9g8zGZ/XlxQg2tv2ig4uAI6hJ7Ypm1QYvnRcq+QhpeoKR3
	 vpN1dbtxXY0iF7O76QZu08XHbNcYMeK/YzwaKrEA5h+Y7xusIA6VhRKSdL3w2zjllg8Td
	 ar6NjOl+4VDT5rx16ggd6IqGrQ9fJInuDIc33y025PRTLRac5G1WAKiT+0ninEQB8UCd7
	 1XOa7ta5Yl9Mg3q7aqE9lSkXpq2aijeUeu6ERLt95O8+ufMx3vet/4tXTqmBYkxLFh+pm
	 VgT5BuppseQj1u0j3w+4cNs58whwgqapEb2TtAOnuiU7RXFHqWLRO8cHpopxlAo+awg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tawheed.cc;
	spf=pass smtp.mailfrom=tawheed.cc;
	dkim=pass header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=chhWHsRR;
	arc=none smtp.remote-ip=57.103.75.83
Received: from outbound.ms.icloud.com (ms-2006b-snip4-11.eps.apple.com [57.103.75.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70D1606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70D1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=chhWHsRR
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-4 (Postfix) with ESMTPS id 53F881800700;
	Wed, 09 Dec 2026 14:32:40 +0000 (UTC)
X-ICL-RepId: 01a25b38-83f7-7961-b792-b59e687a68bb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tawheed.cc; s=sig1; t=1796826762; x=1828362762; bh=Aq6OMHAz+WQo6tl7o3OdwqONnrUp0G/jARwBI6h2vrw=; h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type:x-icloud-hme; b=chhWHsRR7uJEHsVc1zG2GChqjGop5tUQVeVnBJIpzmOjHnyj7KPocLcDgZjaERUwQotgb31wJJbyGU3vmZmvAYJMXn1dSy/Wf1P2JmkVTvByJHWZ5pWu3tho+n66KSd638FXH9b5Pb3W7nuSsSnr2ghVMseKlJ1zuTinhKLEtlmxcTPYkcyH2m5hs6OAQRBdkrNge5VVAvDgViJ6C2BSrIuTh/KOVgF6f2pcX13zmq9yPuUmTG1sQHB4aZqk8ZeGNnBO0vw7NK306TfVY0tVCSA2ZzerdpdaacJOM+KQoVFJE15iIRApDRewcIUkADCs5PYZ/YxIB3aaGPAN2pRYMQ==
mail-alias-created-date: 1711150425226
Received: from [10.0.0.97] (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-60-percent-4 (Postfix) with ESMTPSA id 10F891800198;
	Wed, 09 Dec 2026 14:32:38 +0000 (UTC)
Message-ID: <4450f60d-c8a8-482c-bb4b-7713bd70c0c2@tawheed.cc>
Date: Wed, 9 Dec 2026 09:32:37 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tawheed Makhdoomi <_@tawheed.cc>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on
 WCN3990
To: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Conn O'Griofa <connogriofa@gmail.com>, Jeff Johnson <jjohnson@kernel.org>,
 David Heidelberg <david@ixit.cz>, Fabricio Akio <fabricioakio@gmail.com>,
 linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com>
 <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com>
 <20261113205533.3021-1-_@tawheed.cc>
 <CACB3TCLn+S9G77Vj03KzVw48rrFh77R5fTACaaZGhav+Y-zmDg@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CACB3TCLn+S9G77Vj03KzVw48rrFh77R5fTACaaZGhav+Y-zmDg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mtkm-QcdNnl5UisSSUlsuYHHEOO9zEhP
X-Authority-Info-Out: v=2.4 cv=OMyyTiaB c=1 sm=1 tr=0 ts=6b196688
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=NgfRCG-l0BRthvRCMbIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: mtkm-QcdNnl5UisSSUlsuYHHEOO9zEhP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2chEBU9UNxlt
 ttDMr5+eWwlHPi8d1WWJbbt7+egTR1s7SnNAY/47g8uMxfMHGr+i64ZF05Bxm1381ZalHGDvtSk
 sigxakNIL6k27wxOxJ8QErWlz/1r8Y+ZP0JqK4zSuke/X0MCN3EeXqgLlRGU4vejDjAFCIaVqiE
 b+ZGTcFRN6jJEJx2k4FvGJ3XhAz5KuWtaVIanf38T8PbFLrqoD6lS99jJ1HVCRhzrEU26lvHakt
 KeXtZfMSSv1d32hBGssGXnnP0cQvZG1mPNy0SCxqvGCKQNRaSy91DGrKix4xJz7daWOSKlcEXQy
 XR6GygD+eXKQrq5asIZ+e9/yxU8Of3wyreUbHwZQpaJqw7YrHuZ2WwrL8CMhc8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX9+eOyvB27jJn
 jd1XR3ZqlPmIXaBYGpruGWEepCadmLljUbURwDigluQO8NHr6mtJUW545vDuDKZDnpOgkUSpXS4
 jcbfADdWtsxSykAW2N4fYjoS2SVooTo=
X-JNJ: AAAAAAABop6FW2VZ3RY6szOWODq7TzUMX8Gvuo8M6oWL9/qaK0YMIIvUVSYjjgIBjaC213
 CLDNaoDal9J2gFlrTlCeWsIsQ7OJ2M7dOgrsfJIHc6QrjBVJ0c273GKP3N9Gdtsbi7TgBQ
 xpNPXnyB0JLEldc/c+koBW/x25U4dANTg/6PqsLX9tThQty+Dbg1UD4mvOAmm2yPgK0Ut2
 m57PNs38Acn9iNGwUhvrE3HXwERis/R+NXwyGkr3p0bmAv7BOI/q4OAcmyK4pN4Whk5mWj
 zKGOIut2xerspEVuPWfhzY5xKglZPnA+cjSVBbRB1DVt2yIk7fOBX4WS61JnVvPg49eya7
 1gyg4RYxyH/2EqPPVC09Y2V5wiH4mj7AE7hAbPvOGInbI3Q/QQSEp3uzZrNxQQunu/Gehv
 TrIXCEVtXnB8Od251V57v32TChTX52FNmAfmtCjaYEOQLc+r4TD+b1Mg6s6Hv0rIbmIMmi
 T5C54mbVjIIrEVxXPiFt6KTm0z11uxP3W6Hn16hDq6A7mTBgZjWQRu/4KQBubbom86ldH5
 YG8JHebbElsmDO4U+PrPci5NyZUIPY8EYzOFnIfAsudaZ44ZsHKv79idgk5mHKxCl9vM6z
 FsIT62KFI4z6IvcH2VXOhaQQEd/QrrWjmrq7tWCKETLn94jc7KYcG+h2de259V52HKl9UV
 ZlW0Tfs4JlaRb+Lj7J76podCWz4CjVphDhfdE5N67rsJzMlqmPoBunFdkfLmXNC6rqyNZv
 zONsbiZXZTH26Q/oGJMUXopsTPlHRjrrS+5ctATGYI9mh+9FmFDMvHFGIPa8+3kwlW8OVc
 DtXFk8jT/rjA4WMpTYGvwvu5zG0JWiqIV+zD88JxfjxEWES9EeCT4X+qpdUDCeTnzrGea1
 g/aGk+Ajw0spMfBRq9VTOBQ5l72+CPcnCx5100oUh7x203XmgYqXIEJgMC8SIonZ35izMT
 q0Ng/BpOWACRxi4wx24PFbjDkeQLSjYLZwas0tfVk3+cHg0eEWnxpePbh69q9K5l48Urbj
 BUbWozQK5ORJ5qkB70KgSRb3vymnBaadQYxZw6IgjoCQXZpCjZenW0GWsfMMFgfba3rYSR
 G4hXcEDgjcOV8e2JgzYzoeLC3gNQexZHMDupXwu+jWpzonNPsXold79MehQopN5nR8TqWo
 1ysum6IzitaQwi5vHcS7rgllLVluiT0TQ8Sha1E1yZXuP7HjLsGYqTYobd4RX39hvZZ25k
 gdiWpyY2tGn80Rt1L1sBYdIz2d1uKIkVIWL1pqIz+2FZj4QYh2hpKG6tZ8DCZAWE6VJgrq
 lz+PFwYJgO7LsvYnHgnWI0/A2a6BB0H5qtLBSmUUe1F3+FRKs/cM2p2BsQ3FiLmzqxIw==

Hi Shunsuke,

On Wed, Dec 9, 2026 at 6:25 AM Nagashima, Shunsuke wrote:
> If your edited file already has this md5sum, it is the same file, and
> your earlier numbers count for it too; then only the remaining steps
> are needed.

It does: the file installed here has md5sum
7218bcced78fedb354472ea6c6510539, so it is the one you would send. I
ran the remaining steps today on the same laptop (SC8180X,
WLAN.HL.3.2.0.c8-00428, board b46, kernel 7.4.0-rc2-next-20261109 with
local patches; ath10k logs "features wowlan,mfp,mgmt-tx-by-reference,
non-bmi").

iperf3, 20 s per direction, to a wired server on the same LAN, two
runs per AP a few minutes apart:

  AP                key_mgmt  MFP  up (Mbit/s)  down, -R (Mbit/s)
  WPA3-SAE + PMF    SAE       yes  124, 96      168, 305
  WPA2-PSK, no PMF  WPA2-PSK  no   46, 43       68, 79

The WPA2 AP is a mesh node with a wireless backhaul. It topped out at
about 70 Mbit/s before the change too, so its numbers show that the
non-PMF case still works, not the radio's limit.

Reconnects: 10 to the WPA3-SAE AP (BSSID pinned; nmcli device
disconnect, then connection up). All 10 associated with SAE and MFP,
and the gateway answered ping after each. Time from "connection up" to
activated, DHCP included: 2.64 to 2.81 s. (The activation before them,
which moved the laptop over from the other AP, took 10.1 s.)

dmesg: no "firmware crashed", neither during these tests nor in any
logged boot since mid-November (33 boots, daily use with this file).
The only ath10k warnings are "chan info: invalid frequency 0 (idx 41
out of bounds)" during scans; they appear in every boot I have logs
for and I have not looked into them.

WLAN.HL.2.0-01387: I can't run that here. On SC8180X the wlanmdsp
image is loaded through the modem, and this machine only has the
OEM-signed HL.3.2 build. I don't expect the SDM845 image from
linux-firmware to load on it, so the 01387 result will have to come
from an SDM845 device.

For ath10k/WCN3990/hw1.0/firmware-5.bin with mfp-support (md5sum
7218bcced78fedb354472ea6c6510539), on WLAN.HL.3.2.0.c8:

Tested-by: Tawheed Makhdoomi <_@tawheed.cc>

Thanks,
Tawheed
