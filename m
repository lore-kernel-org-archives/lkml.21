Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109224;
	b=xr9Om//ctvHDjAT6CRgWPdAkVTifU3RoMmbOfkIDl4fgriayGCxBCPkEjbECAJZs25zR
	 djupZsAKOJiUWKNgUZeiDbUzrtidFwp8lRHlL+uBm2zEXlD3ZZFQEqLiBX0AZJzRSbbnA
	 w3PXqS2FdkkyuZE3pG5QCJrLSJs8/yXKe54j4rv1oIb/vghc7yNRjGOfLJGCs5RAODIOP
	 9TPE7nAC1ZVB9rArlBZYKGM7cG8TFzhPJLoamUP8iegH50p5wpzqDCr6C8fhv7CfnHfG4
	 /v2Uegtt0QO15T9tOVqFJw1VPSxlGwBv2qCz+OLGJLaQAEFFVrbWqy1LfdZ7ejN/tdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109224;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:CC:Subject:User-Agent:
	 Reply-to:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=r1z2i8UROfHmAK4TV1CtVnnUozu7wMMZOcc3F6VV5Nc=;
	b=lx/DV3MY7HLvqLgqrbKRPowos4iOIHqtwaB9ZG1mob9uV36hNEdOnlPZy/CZFH96+Ng9
	 l6dp7YYBdGzL6aUy1iZCNzvzE8MtbfoObCcpcUH/iOLpsRASSdteK2rNm1vrt0cYvaAH4
	 z58ftYbAKKSfKDstWcGvm5iCowY8WoE4QoicobgcI9wHsMSRmnve1Z0lMjL8itJgo/dkc
	 FRP4A7k2TZmNmgbLNIRIqO/lbsO/WWJkroKm493L6pf19NXw0uI0nrbL0bpqsZeTDwid1
	 Bso43AE4jrDOyGIcwUOtTlURgur5UismzEwHKLfKT/zqUO2mqu5n9kSFNQayPzNMSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=public-files.de;
	spf=pass smtp.mailfrom=public-files.de;
	dkim=pass header.d=public-files.de header.i=frank-w@public-files.de header.a=rsa-sha256 header.s=s31663417 header.b=PN7Lqo6w;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDD0606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDD0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=public-files.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=public-files.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=public-files.de header.i=frank-w@public-files.de header.a=rsa-sha256 header.s=s31663417 header.b=PN7Lqo6w
DKIM2-Signature:  i=1; m=1; t=1796109221;
 mf=PGZyYW5rLXdAcHVibGljLWZpbGVzLmRlPg==;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=public-files.de;
 s=s31663417:rsa-sha256:i/1xhzNUtasgaMxXaVuJdcOKaDwN
   uhooJ/FoIbg9WkFLGaW7EBN3j7Wts2DwEZer24qrMShYSphFWs5e8uiUqhDw1Hs//Z1+X7lUBrs
   k7P5rANvE1jhHL5wjeBgC0yRvupgx345CHn2z7khjd2ggygBKsJEHAhsQEyFdsHWX2S/I/eSApK
   +MSM8kJfXtMkR8jLJFF7hi5/EBMdYGWJsCtGfjPZWh4PlgfHQiO/0bSnmS8WRuWWHw3yF/LhVEc
   61EOPKcxfO1UM8gMDFJ/U/sUm7pjIQNbzFFzaREJcWnxFkpl1/yddcnZ6FkV4AAT1lkoiQrsc2r
   cVDCG6YKZXT0Ig==;
Message-Instance:  m=1;
 h=sha256:
   I0gt9DihE9Y51dGU0YG8cH8880KiSPc84yr7eOdBbuA=:
   EwGT7wRToFfMZjQpTOl+2mtZN1nhd5Xd55Hs68dY+ig=,
  sha512:
   e7lj+P+o51m3rOOkQVQCjziOEM1VgYI2aiM+6EQvuzcCc7m5yrXI0Nidf4HXG03fl5djUtK1bJKxYHf0oB20hQ==:
   0ZdBjseJhTMavXm4uACG7w2y1C6XnFITLEezghC6LKILsH40GirgTPTJ//uFsD/91M5DeqACKure/EfiJ2CPLw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=public-files.de;
	s=s31663417; t=1796109161; x=1796713961; i=frank-w@public-files.de;
	bh=r1z2i8UROfHmAK4TV1CtVnnUozu7wMMZOcc3F6VV5Nc=;
	h=X-UI-Sender-Class:Date:From:To:CC:Subject:Reply-to:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=PN7Lqo6w59lmYfUVJ3Ok6Avrzi+xh81unOvTMXIWhG0X0TbqFrIh1Fg0glCo8ZV2
	 nWP2z1xmVi/mvqgSY9lH7fXj4wrnUJDqX4Q4UESNgN+aYm7x28RcdU7ydKPvpzdHx
	 dSsmwBkJK45JFW2hPP7D9kVN7J7mqi2/Z6o7QBCjFauzl/HQXjRFmAUoTRhed1Evc
	 9wjN9VGmfxZbMCwVaoIXbSGJhSPSSUJCc5dKIf6/VrD0fxEMX9gfDWJSddB5GzNqw
	 SYsvrLblb5JTMj5OkoJkrhqTwFlZXsBcxYmPef+YeTVWT1mSnhw43G0QOI5YNrT8l
	 LsXTRA8ZKc6SVZiV3g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N33ET-1yUuKS1VMb-00ugmP; Tue, 01
 Dec 2026 08:12:41 +0100
Date: Tue, 01 Dec 2026 08:12:31 +0100
From: Frank Wunderlich <frank-w@public-files.de>
To: Sandeep Haemoon <sandeeph@loljews.com>, netdev@vger.kernel.org
CC: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Russell King <linux@armlinux.org.uk>, Daniel Golle <daniel@makrotopia.org>,
 Mason Chang <mason-cw.chang@mediatek.com>,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_net-next_v9_0/2=5D_net=3A_ethern?=
 =?US-ASCII?Q?et=3A_mtk=5Feth=5Fsoc=3A_9K_jumbo_frame_support?=
User-Agent: K-9 Mail for Android
Reply-to: frank-w@public-files.de
In-Reply-To: <patch-957a473dc4caca415acb95d2d6cfa1ab@loljews.com>
References: <patch-957a473dc4caca415acb95d2d6cfa1ab@loljews.com>
Message-ID: <7B3495E1-AF06-42B3-BB62-20EBEB88727F@public-files.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:d0aEmZhcIDFRwjDfIy7gnM+5mjikSAQrBbnURy4pxfBrRZW1nOS
 VktDLZLCC2kz1Qj3A/nVj3Q8PXnCSqRGAzONgiIqfepHzzNH1M7Sizm97DyrkZpQgCQYFW1
 J9JJ9WkFE70RNm4qTArCu7lEv8XQtqVaI+/Y60JPt5MaXdbYYBF1RliWloqlxwWFxt4ldpN
 tX9DIWsi5cO8LF5APGj+g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:EspPm+kIzXU=;qFAb+cuKIEJGy3OG/iFwVXhF+Nd
 pWWG7BGWLt5rdTASf6ZRUe/zWQrhzBFtFDTpkxvAoQpVZxvdEWchvVTV0LyOHfXflfP2fe3Ut
 TwR/I651F/+XyHb2VSIzTDzjloXYPCYFMXkXh1F8IelwAoW8a4IntTahjsOVPT1hqwvNxzzWM
 hHo9WdO8bIpbn0JC4Gdn3LfmntyOJYIlCQPca9CIutBoATuBwOw0YPL5jP+7m3AJnLmSp69NT
 3SKIiUTKsqhaW+VqWi/N/AhocU98IPobEk85VEic7Lu79zVUv9pwxZlkDm4xW8Si+ZKlqHO7G
 JqU3cwx78FMN/BBuEHQwDQwxpZ/jCKPdbanVQOjzIuT1e4Sidw0x8IgxtQ7h0WNyeuRYWS68X
 IT/HGGRLwxTnCGPhdhRdCJVCQpuYax0kUUnSIRxftZqCvhBqDmYfryr3AygAKTrOnjnmQsrYB
 dfuH9qF4BAwkr1M0Z0cJwAKoaaSl5YsNnaztw2SJbT820RHM+NlQJcHcjX84vXhFv3h33en+U
 LFSpvoOVTauxEwWDGuMEmBH2/ohBzIanZJtyAWNurahrssS0+iKc6NIFlBwLKscO05x0No+4h
 Y4k9xjL+TSgwsmFmKngVnsDBRp/Bdp8IrFPkd8IJAf8T0DK8BXzDsvxlMprBdmQ2XIqC8NUbP
 EYm3YnJo0Z6gxuw2w82KE+am0pg73l5kXDzdGuXNHYe40VuqTtOfgcelh1jWQrSV/JdOyoCsp
 yjc8I4E6J2Rxv0EjOd4La7P63mZLf3QssCP49qUIKgTERCgKHw7dc7oP/5pPuB9qwIk+AdiIr
 We0hycBTF1oAUUb6XX7ftmgq7FN8CDoB7TEEalGkvHigpLIAYzXdYgLuRaX5jpY/rpyNp7z+Y
 0fxt5/s1UOj0uIcLBAtSPFJvwLVcwW4RW+wz7oE/2Ah5fJr/W/ocr3db01866zA7rNhHxXy8C
 IwhCm1lZeZI/k9vNokFv9SB6CNxWLy9MK1IajVjuK/LKztlfE5PS7NJPRgALUnucY2U8bwm1W
 0hzTkiM05B4yX+x5KMYJPHbDqxdeRidUJ6hgH0vxSn4viEk7A3BvMIE+0RHE1EghudjWLVnH7
 6pzVXYZmqCrer/VHxKpMu8OQDRUzI3u5GuU93BGvBF2QIdEwfzL6aZf6RttRLr1EbfFGggi+P
 DyfHE6qstYBFoP0Et2PTjQxbfdJEgitNG6l7Uvtt3E7dz0yBTt285ZHi0/vIq7gdDL1QB5zFB
 txAVRyIOJWqNcRncePtscYLJbizWMrj/nuaXYwiNKmjQwVC1/8DdZQWwO0Cgtmg8b91CPnmHB
 ZjzcmaUs35D+QOVr2KBDpjBy4HWExNKhPa4n5dcwl2+mYNGWgsTsoQie3wbp8E/w7HXOsE0ev
 f/OvSr+zW31O2wXkA322k4aNCfzlbs0CwaOl7u1TE/sTdO+/Oz8UyQsjq0WjiUQFXQUjog3RN
 10+QW2V5/nozb80t1pjEjqcAXNZ+v5w2NAwYDMAgoDA35T394qLj9HU8wqGV7DKsQHZBczSqd
 HmMdwisKzFt2xUbgWDvyM47VEsl6MQlrS8CK5pPXdGxUvo5DJM7K2myzDv8qb0tApdRnPZotM
 JolDYHNI7iguju6gogLGdXjlFFGMIaDgJcHbkI89wDIuRLzbeKuztwgije34DA52JEpPne9Wd
 q6TaZI7G4xZ9O6nmHd0Ggh8nk/rwEilVgXvvWyuQiUq0V5idgDYABS7ewtHd2cJvLdRZ76sZz
 Low4pJrkEpCx/bxXdiGds+YNUGLBYU2fA4BM6GzpHGo/dAmoQIC7iANNhlo5jdS5xKK+mzsLA
 TyUW9mhJolQmM6iyFSPQWUZ6u5S2rRnVown0fq4TgNO73Bca5TL2+af+f/DIODZHYxOw2BImf
 obvGWAlQObakYVK8J2sf0nRucow0qE58Lli4hk4W2k8CrZjY1PqRJiOXJcIuKBLGzjANxXWFr
 zqTpHBdrvmqOL8tFlkHAHbiI11fRZKe8peq9ZeRJypQbCIHcUg7JxxaIE7cq5z5OsHiZblHUM
 6GXHzjGiU5UHnu2f5LxmllBmTYtcdU4/l0luvPJqAUikvpSLIr2Ad4h+Wr9KUVMjqFPH3EPvd
 IxJx6OVajwQ4w12YpepSqqvI2B0TUzjWHx4hcwGydxQ9G/xExL/SYwxKSD16i5D9gy75kBhCy
 j20mt4y9vHHF/vyNYSGNYdkMEGHWGh0V2NXv1LCZ0odMrK7SAEO+yCX04VPdgPOE3wlDrhDrF
 Hq/doQ505HmQGOoEG0YmhhXYtzzeGzmhqAsi2vPlbe/GHXo+sWKawE+1bpb7hWo71W+Z+PTVX
 yeQTr6dmzgxa7dC9BOun1Z5KjedM1T4emoWUcC5zcA6AuVXYM/lfMSaERLnwiKXPzp1/RKe51
 MRreYWrThxeMMnBHp5NCt7CSU/0owT/80r9Zij/s6+xbduH76oqKrAleGSpVRBx/bPPzxthim
 a1XHLOOXMqETC/A43RSGNFouJgEBp6h1PXc7NcyxkrQ5lKIpRdf8LXaD3KlrzX280vXmNJtLe
 7Z0ldsf8xjgUWpDoBnt4UBDbTeLpSAdnMgHg0cu1rrkbc3Umud3EY4Er48qWcJLI2/moS1bg9
 shv+sf3aEqJ7qwCb7i7QUUy3ekXlhBnAIfRoAikSk8CecVH0Tl+D6TLkieDVV8brQD4VzoktX
 bofchcBDIhu229W9lXV4NR/m1YuApDTsTGG7cTWE77fzuNvxh5fS3Ecce17IjuK/WfnCOOUOO
 c/HWLbt2ayC3SQtmrhbw5LtdZj9qieGoo2OdrlInviPM8NfQpmdSOnDW3+9KYyIs7oFi7Y/Kg
 HUNgayf+viUu1Td+1OLP/aThe2y0GP1ZET5g/SEDCyhcwvY88np0jdODRyDc/4hCMZS0nJcZu
 imyNuVvqiUMdrT9YPcDhJQ+jFepzqlE//lDt0+Ll1UfFMRK7aUef+I0IWaKlBIrFkR6yfp2aB
 ChIdtIBdYesJiCQA/y6TNZ2Os8I9r9jeZJ8e6iMhaG9Zu7WNleqsm9rCgGtiquAHOqdu2/sf/
 F6+j9mlTJOBKL4HM/BM8fNWmP9fMatcyn+jjmckiUJ1qifYvTu1AaMPRNoHMWe7xZ3LAzZ2dk
 PUL2Vbo0sQ/1WEcU6OQ1UxqQhb3yTzO7GQz/brlt/C1mQ7PyUszt3j5CWqhEeDO/G/i2jtzv6
 +i23TwdxG6rUiRMhXEYg5Y9OQFEZ01FTGSvLXlvs78Clh8/WQaoG/MmnU7eKUliKs0Gkopjmw
 CRxJzFUeGU92E15Pkw+9HjOpDJbiP45v5j2B6jmHvtumwOCxwdQHZGpfKA8/QVCLuUntiv5N/
 sz0Ak/cjMsbUxFYkr8soxr7mwscU4sh69X8sXqWkvIZTRbbjH/EkLvuIS/Mx3mdKtCujaxv9g
 HlkpVwccZTlb8MvZi89Do6mj6txcqdKlwfzKqo85+xX+5ksIpC+uvZyDq1w/K+2nouIZpkm+n
 YCWS7jSGbQ3qJJ7/yvilA/fUgUaFynP8wUeLTaXeAWYkVwV7dHWrOHCNsRgwlXfKGYj50L5LD
 /FegC2gbnlTTx9wg9LF0Uz0g9k14Uhg/sFfT28ACZ+MtdAlmNpSEoXMF/XGZ5F9wjYmOaQQsI
 b/HyJG5p+PwAbsNZgt+LQxCMg/0LLwkVhPm5CdpYncImsEug5RY5k2t0eJ+TPHd7fAWfFFTbO
 ySHp9LMZ3CYpVn7tXUDESlJTYPC91zMmePFwZrro+HHic6QUWa+nporVcAubqSmlAdoXdRwol
 SHGJ69UDlv+ohsUrGBYSiABZBSS+xDhqZErNL9+Zm6KlqhaNjBURChXKPm9XMq1de9cY7hT2y
 nxy/FmIfLtPy6JK1zhin0dkptCyqr4QrRpyniovlEAp3cbfF8cMWRKu0/PXlihHN61qPOS6Ql
 1XYPHtGQsSTek4dYvItmbkJ4nsf2m/IqQZfr4QLWrmfUDsc7zux0a3CCwFNpAssm0LEwSE8wJ
 GM+/UrWuC3v0E4nfIoWLDuPRXWg8tGCpn1m3mbo1Z9HMafFSvoLy6QhazP104fGnqv74q8bic
 Qh/RN41FK4xcWe5LgnXyvRUuZdc0MCiIhQIJ65Eu8yYVJ0BtiDZy2DP1wicSpW6UiXpKwnkKN
 GWfioxFzBvlqoyvAL/11J2wTKbQTrXnwMKOB4biCwtcB3+ZfXdqGOoR+ag2Q2oIuqF1vQ6BQy
 d1q8Mj0GWSzZOsLpY9XdcQe1Fz2nQGMwr4hCidOk2ajTJkAgBk002ecS7M75dT5Kx+SmW5zxm
 JXl2z7HMW4PJdjTnVL+Pnh+ls0VuBDPLVDfOS6kGshGJuy8lxZTiqjGorGkbFKtmIpsrydueC
 7zK0RNW9EzEsbfHq1JZzAQIG4RT1mxwrZDR0+4OZEdP5I/iOU//7Tkth8mkSdfzZenv0RDyBK
 AEoMPJXrEP8BlWyQIKRQ+q+X38cPXAu37DDLxAXTABtmA7pA+WRYq6aR5yudZwMqIB4u3qcmW
 Hpk99RPTm8rkXbgyh6OFLfBepGQ+arrS9ewilzvtATvR8zsD+WL9HkIpNM7fHBxowVNtM9Uh9
 sV1jgl0mKkDeRP++Cs+ufa56CyLa6Ki2/ELWOuM3uYsfDu2/2ft0XxiFbW33lC/Tfih6oj0N7
 K7qvi9rUXzB8AZCqs01E7BihqtJN0F2sV+s/ut7AKm6HOSaGPBFHudh9J1ilotlVsKWoexFBJ
 Hi7/Q/b2d8SJyqU7ptTH/w2rBND5IHGHfsVnfb8QBuKXCGE7yrMmyA5YneasLssZP70TOU4xB
 Kh+2oN6MlezmIleh5Dgx2+pVUgh3iZrxXxTSv2w3fUsRsu7QR8fxVAZDXG31Q38QW4Gh7lvC4
 SSrQKEPxd4hgchlOlOZZfR5Wupax7NL+h4vwNImpc6mU70vrAZPUeiMrmun4KCmoLB9C1cAGD
 16FCoY2k+BIXvkYQh95+L+RUlA1MbUM7Xczj6E2jSN0jAFR9wahytNv8Id7DdThx+3pVcF2/t
 uAS/HqdG4ag8zjhVL3H2F1CF0wMUr3PIXjksTZK6iYmuXvXtmJMfLCYGt7fVGifaF8VBrfsM1
 RjFNiRxPjetq4APXd46KhPJGUIhrRz9rDWirmyzsa5Tgn4ckr6pE1rwaALQY674yTmVrgpbsx
 4d24z0zN3Mf8J9vZsQAdVPZh/20ne/NUBljiK8T1Rgq0dWaDrV3dr5BT3qoouxNS2cMx7G6EP
 ngrabv0Edgou0OSrLEU113+QnAUg+Ngy3Uz6GS55GiqQjW+cmIcUrVUQ9E3jA6yVDV/u9HJ9M
 X5uOXpGQosB1FY1X6mKxRoGCCkJ0TZBUIO5eMUjEclc+FT5tnIpIV3xd+L0jDmsUw1DMFi8Zh
 DgovhF9m5Vsz5oK+PW1InScgGKUr6NgQxGfPPgEBa7moYL5RlM6FMmRZZFho95qvfokYOdt9H
 HU52c+cf7609Wkt6gOBlyxFlLFGfwWXjwE03dgP+pFzsnbphX149VXBpx3wgHLTyD9HsHWMsA
 a3Ba7z+ePwSIUn/iEubn+JuKCIzZSfPNRa6hc8vuj5SPD7dxLQma7aDfcSjSOaIEKsq1qq/JZ
 KSS11bV5xCrp/xeS8ScLnMPKmgCEMNyh7W9w+JQdfesSGRNPR+tkDa1vQvW6jWsQIyBpmuCbo
 olZPp2nLSEDNnmoLfnHkpe2yVNs7WmDpDPWNLfrngla6jonQPO3ydFr9S/Jmtxq5/Op7oQ6XM
 nWya86meYMX+Dddzewv47/4hgbYEj6mkf5Z1kaS79QmhCEaZrYjNj0r3ddl3bjJUgqwOKhqMZ
 9Wpg5I5NOKg8D5qDBw8iotqZ8bwqCB3JRSwRD7D2vK5CU6CBZLqEI8KkVM6cYz8nST4zAB/vT
 C1oAX65KM+osiss36fmtwlOClpugYKwbUBEemk+ZujLgZEn+wYdQUwSfHlFEe9xNhL+t9M4e2
 HNcmPpRmekVvZr65zDDbaKcRy7agoDkhdcwP4+lo6gtfdSulFoQe9A6B90RoX35ew56uPhHaE
 1Cqz3kjsZ5TJmZRTOavQ9YRjGz2sEyyzCq+o9xzDijSUHVtT2mrnh85GTZMzjqTHQmQKWd8d7
 AjVDK9XP+AbwQGIYEp/wc0VjeDxCGx+FeetOhjdCdTXdpY/Hiun3+z7Ab0gt2BOnVCIZPXc85
 GWn565I68T4zTCSnxf1SUVJX3wH0Zf0eK0nPKMypo5Xt7JQHdhxK3j0VQn4SS2QExsaPPM/dF
 2pcDr6k0usyrTe6zG3O5itXzQfhc/eYEZzJ4OmjenKQARAnZTkN1mXwyBRi+j7MH1G2OwtFPV
 xHKBgMpmUMPaTcSVMk0dD8H2DcwsYaTFvW7YntMJqA7s6GAq4sKJ0YXgteATfBxxi26EhzArU
 11JckhFqf5W6oPX+KqcQTN2spsVrTwLVShldJ5Nq73TXELpprUewp9SBKQk5M3oPc2oI4TtaX
 wMoSTzRuxQRIGOt8zCIpE08MrGpQrHnjjPBS4jMljo7kSR3EHtGBObj3/MZvcp8lJU706kWPr
 rbbIMcrrlO1ldwesWkBh78165uGMLf3VvBwzlAUaXiYtb8WUjX9bZgrW76mmbVgmVA+6YJ4qY
 EUHmbV998urbes0ksxc8KvWQkO3ABDpeazqRmAhHAfVFsaJkCK/jpCUOW0saau1yB8e4IYSTF
 8wqAHcemu1w96d0zb3fgsZ6VCr1HsUU2fBzvXpvfB6/kSCtFLYySXEtBkGA0xQe27y5N2E/HU
 rLpahds12lHRC4h0f9FHA3UzThNAZz4JVTwTs8yK++D7LcR6VeLF1JrGHIlJ8dqJJ7UVa/kaH
 hmYQSFG/L0hKj6PcLsngorgQWjDrDVSJ5GGuajkXIT8ULxs55rHLD/Bq/shMLumj01CiO2hIk
 jhYoFDfDWWWQZ6FlgaeWCdlm7tFuqy0JjMbw1s5XSgqJqiOrzdxQ8zrvuqAmkUO6vkUku0GD0
 sQE7xWOMz+fIeiMZi871v2/CqrURB8sH8GkYDQVCvT0M/d44JmgwdUdU3/hGdy7YyE7eBApZB
 z/LhDMg+GrlhOheF/44f9NKrrlyK5rbboTBPV80oMw/YcscsqsGjG/XZHUBAeF/ny2x/miCQd
 gdY9ankK4Oiz8dVMBaJeCUSwLxs8JMyrVUzy48LUaY0tuGyBd3zeot6QVfPEE2JhOkrDkXem0
 Qgrfs6Ubpw251waB5iI4sAcuVxX6SyBfOo1wNOGH5GECvf7qPOQA6MWRRB9PJCRytbZIjkdCa
 74DoF59vPKK/rsyem1Vw8snz4XIus1iCiM/lJhEtPF7nmc1VscKDubVqyYhwdmi2Zjq3/Q1T3
 wTYwIDQM1/u7f0cSaelwAsYx+AhkOGGOAL3ur3qhh734wgykXF/fjMcze7v1FKZyzm0jxBYWs
 wAOGAcysILUvlwg

Hi

Thank you very much for working on it=2E

Am 1=2E Dezember 2026 00:16:10 MEZ schrieb Sandeep Haemoon <sandeeph@lolje=
ws=2Ecom>:
>This series makes the MediaTek SoC ethernet driver support 9K jumbo
>frames on the 10G XGMII MACs (MT7988)=2E  The driver advertises a
>2030-byte max_mtu and programs the MAC max-rx field for at most 2048
>bytes, so an MTU above 2030 is rejected and 9K frames are not usable=2E
>
>The 36-bit DMA fix that was patch 1 of the previous revisions has been
>split out and sent to net on its own, with Cc: stable and a field
>Tested-by, after a report of real memory corruption on an MT7988 board
>with 8 GiB of RAM=2E  It is not part of this series=2E

Thanks again for fixing this=2E

>Patch 1 gates the page_pool on the ring's descriptor length: the pool
>hands out order-0 pages and maps at most MTK_PP_MAX_BUF_SIZE, so a
>ring whose descriptor length is larger has to use the
>netdev_alloc_frag()/mtk_max_buf_alloc() path=2E
>
>Patch 2 adds the MTK_NETSYS_RX_9K capability, advertises a 9194-byte
>max_mtu on the XGMII MACs (from the DT phy_mode at probe, so DSA can
>raise the conduit MTU before the netdev is opened), programs
>XMAC_RX_CFG2 and the PDMA RX SDL, derives the shared RX buffer length
>from the largest MTU (802=2E1Q headroom included) and sizes the RX rings
>from it, keeping the never-polled QDMA ring at its 2K buffers=2E  The
>MAC max-rx limits stay in sync with that shared length, including
>GMAC1's MCR jumbo field=2E  A runtime MTU change that needs larger
>buffers is rejected with -EBUSY while DMA is running; shrinking is
>allowed=2E  GMAC1, the built-in switch port, keeps its MCR programming
>(bucket plus the jumbo field in 1024-byte units), written after the
>MAC_MCR_FORCE_LINK_DOWN reset so it survives every mac_config(); only
>GMAC1 is given the jumbo length, and whether the internal switch path
>decodes it is a hardware property the commit message documents=2E

Sounds like it is still needed to bring down macs like in SDK to increase =
MTU or always use 9K on mac/dma layer=2E See below comment for possible sol=
ution=2E

>This work is a forward-port of the MediaTek downstream jumbo work:
>Mason Chang's "change default rx buffer length" and "add 9k jumbo
>frame support" (MediaTek OpenWrt feed 999-eth-30/31, carried in
>frank-w/BPI-Router-Linux), plus Frank Wunderlich's "try to fix crash
>the right way"=2E  The runtime reallocation of Mason's "dynamic rx
>buffer adjustment" (feed 999-eth-33) is not included and will be sent
>separately=2E  Attribution is prose plus Link: tags: Co-developed-by
>requires the original authors' own Signed-off-by lines, which we do
>not have, and the port diverges from the downstream implementation
>(2K buffer floor, per-ring pool gate, the -EBUSY rule, the XDP checks
>and the truesize fix are not in the downstream patches)=2E

Have you seen Mihai Ordean change to prevent the needed down-up configurat=
ion of MACs needed by SDK code?

https://github=2Ecom/frank-w/BPI-Router-Linux/commit/f2d6ce7925c7111e2241a=
88c9158c15aa97d4452

Or have you found/thinking of an alternative solution?

>The equivalent change was tested on a BPI-R4 Pro 8X (MT7988, 10G
>lan6 / MxL86252) on the 6=2E18=2E60 backport: with both ends at MTU 9000,
>8K ICMP passes and iperf3 with MSS 8900 reaches ~9=2E87 Gbit/s (vs
>~2=2E57 Gbit/s at MSS 1460); the DSA conduit (GMAC1, the internal switch
>port) is raised to 9004 at boot, so that test exercised the MCR jumbo
>path=2E
>This series is compile-tested with CONFIG_NET_MEDIATEK_SOC=3Dy and
>COMPILE_TEST=3Dy; no hardware run of this exact tree yet=2E
>
>With the 1 KiB rounding the RX buffer length is order-1 (8 KiB) for
>rx_buf_len 4096=2E=2E7168 and order-2 (16 KiB) from rx_buf_len 8192 up;
>at the 9K ring size the 16 KiB buffers pin about 32 MiB in the polled
>ring while DMA is up (the 2K QDMA ring adds about 8 MiB) and make the
>refill a high-order GFP_ATOMIC allocation=2E  That cost
>is inherent to the downstream design; skb->truesize now reports the
>allocation that was actually made=2E
>

>Tested on a BPI-R4 Pro 8X (MT7988, 10G port) on a 6=2E18=2E60 backport:
>8K ICMP passes and iperf3 with MSS 8900 at MTU 9000 reaches about
>9=2E87 Gbit/s=2E  This series is compile-tested with
>CONFIG_NET_MEDIATEK_SOC=3Dy and COMPILE_TEST=3Dy=2E

Do you need to bring down macs when changing (increasing) the mtu?

regards Frank
