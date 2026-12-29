Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576704;
	b=AA6hNf0MlF9FNWh3Y1rAnCj+PQyeNk/gG2vk64w4DTc8+jIqsBTFCxOPWQfJ0inaRBRD
	 7DWf9AzR5ZCR5GGw+OTqRLAQsqXWLtFLINdJkjNOIPVnZ+E4oFDSwjKt+zpB3qVHupXz/
	 uHSR0gSN+eTiui3G826B0E+8zpBw0/ugHYJbWX/R7UkzkiCJCPYXtcEV01t51OhfhbovT
	 TMjLIv8wq13gBShBcNT9g9daSGkKBBAkkTZwE3/8n7PmvQ3j0Eap1FrLeAPiZnpoRnLQr
	 WPckqPu0FHh34GuUD3QsKKUNMeujdiyDct+aaj2yiumAM490RXcJIwCUxlTobQTepig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576704;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kuYfZ4Rrk4xDAL/RSm5pOgiiAHFuDBCtCyN8qhB9NYU=;
	b=p7A9CvRIM0thtH5pTMvTe02fFQ+jDCjQ48AsAsZy0yvvjkVoSsMUVuqBT1p383yELoaB
	 mH2gPbKchztu84TP+geWBFzXqyjpFm2WvmDcJV5CXIQd1xxgwPaFBXJMuC6OBz1LZE/GL
	 BwOM6yIiD6zdaxQ6S0X9+oVTT7oTh9guyOgFgB+RvVD4Podx0/Cqwt5aK9K2eHeTtHev2
	 Nn/gYnZLtCAuvcNCAXE8D4QzhrHQjeCsN9Ckrc1YtcSEgUf34WLN3UcMDekyZzbglbH5a
	 ZsN5Twe1Ngh8a+o5mBbVt2TK9ws//2h0a21rDoSfepAz3T1yfAjeMxCBtVRVeNRyV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=oVI7IAn9;
	arc=none smtp.remote-ip=66.163.184.43
Received: from sonic317-32.consmr.mail.ne1.yahoo.com (sonic317-32.consmr.mail.ne1.yahoo.com [66.163.184.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3945606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3945606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=oVI7IAn9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798576702; bh=kuYfZ4Rrk4xDAL/RSm5pOgiiAHFuDBCtCyN8qhB9NYU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=oVI7IAn9fuPX+czRWuQreLlSrZ7haimo+JB8WooNESdcH3oipB1iYnldrS0tbX6WIZnl21ldHGq
 3a6yxu03ljvr3tlBzCXBf9gNNX/6hNIcmr7lT77OFPX5QJ/DzBYOfSsuqh06VhQqDOB7xKZNNw2Hv
 SQTSZAoItDuBBcbtDGvAgE56hChiXSHC1CEmnxmeDUG8vbeOgn55hgV6zXMbFzcOPBB1uodwQWu9f
 b/0EErb/ml3xIfVwLiJQb7bPUMs1F7YrUAkeuohVExBIOrpjJprN8nDqNAqogeFTvxDpd21Mpbs9V
 cS54LZqO8x7d9GdGvfUwWugmP9OQ88I5+Kgw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798576702; bh=kACyqy18yGx8bXJX+T/Ozcq+WIjoDbUhswHDj8rFzMO=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=CJRLlUZoxhp6uTDOsP27Xgn0keQ
 vgU9To36J3s2uwLDmL9VosGM+qJBs78k5HCq2x6gtPZ/PXkJ0pvq57fahxYieG/P0qJi7Di+0k3ag
 5Ku8SsntjhcQMDkGB1l+oOCJAqYZAoghBH0uVenhvYoqO8xuTpsyjQs8TYFrMMDQYL5M3xnAx2Ug0
 ZqZdsH4KJhsHPidqMkOtMeI2JFL7276Sxk/89zEzUQwAwcep2MFLMDteMpE228gFvVVXk6etSwxgt
 l1SFHPMG6k9deei83qM31sQsd9RjbsiTcZEHQATsDQO0nVS8eCtRJ0orZ/YowUziTU3KycWlGIW1F
 FtYyA3Q==
X-YMail-OSG: r.ImZVYVM1kUESwoEkzsIKbczzTx5CfnMUejuIA23KUUnWHoHdEqZVN7lWSb8BT
 1n9S21jZclIb_n3JSnK1YiU947EJCqSBq49ShZ6Mda4dDUKaFzbUb5IVwRyoR.dc8gTfaMQYih2C
 zqBsd.gtpi4yIOz3o9K.N9iPtau79TXxya1Z8dL_HFc49E.cvz9dK.jzp8GGwSLXCSvGBpJbUc_e
 ZPO1J.aqUEIc5UFgRRF2cppWjThcOgvb9rDAivWFIP9vIWIjJJFmXGZjGvzn8ezbsAd0jZK3W3yO
 vOZ1DDBH.H9yPHCmulolgQBiLZefjNp2pXkpXFjgN0SZCNI1W23ZePul_5bmxBiCbNno6D1oubBm
 .OFjWpYZICMRB1et.y7YsHdG..WTagQ0vfT9Vup2is1balHJ5KtfEhe8EdsnQwm7OkElGkpw6Smm
 Xz9UoMvC8zjfSsQoQWn1aK5SidZPE2pRlPJVonU4sdsFFjghjYEg0G4dAmQ2VtugTiTD4L0vHYz6
 HhOYh9CDO7Y7wkcToKN9rprDBlyHAySPsOyhXqesFMXCRzAZ0h8ZYfVS.HuCwWq.Q0TszXk8oKCM
 eoRw9YjnUBLIO21XxZp3ZfI7UWYxryCC1FLf8Cno1FcmwAHVGFY8wkEzwMvwDcJBVI2qH10SBi7J
 mn_.4ruV5k6vuJ7ihg2LSvM8j9E5azPyqSKIj6frIQ9LE80IstNXOFOdXcclgKQ2vmrL5t7OQtWl
 du88f1muyxfOaHb_Q1h38VvAODjJAzJoqGoYQXF5Elqon_MhX6vZK1TZUVHMzdKs6hhx3_M..rWh
 soa9NzVXzZGXZ2kwAqdqcGRI6YIqNw3Moh15NfoeHCo6uXd_c4PA0MnMUcG7ToOyGaWXCeDKA9iS
 hxvBzdfbeQEDum0fuuFcc1eoyvqEICsjkc20kNmW2PSWGYIau6SuStni0A9TAu6QK3jLMf6Lsmkg
 khEK0PHWYJW0WnDVZKzlFKb0mTXp0dxOK.ynvrAwW16iVDU9IfFlNUvVQ576suz6lW4UKYLfbaI6
 AOKJj00dzFfJoHPLLSOwG4KNucF_F01OyiMQL2XkOtIyknXN7s2TVviBxNZTncmGBeSRIs3iPrxm
 8HGvRn3gYgld8kwhFXwAMySn0Pt4EfwI0YxbvPUnhKHaq5qfctgjfWTCrw_UK9rbJ651Y3CbcW9B
 OIJS_IuUwrz0.7leOWtivNHoxbeLS8RpoLzv4kY7XGVZR7CsBWZrCWmVoD_ONFRlQ3gS7a2iacyK
 jUCUPP4Vvjw1LDSF3ojUZExG8SVkwTiXvTrMW2Bq6yHWvCloQkAPHy3Hls6OM.sU5znxo.5qQhyO
 4D7aqcRPwCge3pKA8HaT.BBCq6Dw6Hgq1IkAzbYyStvgB2OR9TJx4S0QnlpkRzJ80tvc6rkLAHE4
 Y2dZ4UHzt7ZLXuQppKTLx5eUjrPsWfocjK9fhbUXvcHi0hlhrkgaUH2mSHy4gxu_Tm7U3o2wiOES
 20mStJrNB80PwndOkVyNQecZO40d7L2IhV9q0xyyq2VYOjINBUvz8w4p9SLwuHsBDn_piktc8nQk
 aJ9BY.RQ0wTlhra1_AthbVxlD00Ma.0ZJgB2AEwBk0OzEezuTB1K1pVXF.muqUr6jnJ5zSn3fQCp
 8UEoVYd1kmDaXGWW5lv.hK8wPMyrbJwPlfaAq.JSDYM.OpPkQsJF3hKrlggLFxYVXHfbYFfzL.m3
 X8puw3qNUI6_Vb.JwFkJLoi4gAh62eT.I5yqo7Yzsh8DJx96.fr_IlI52Twgz.5bUNayHbrS6g1A
 5mIEctemlzlbkxTKK62LtAaRLZChuW.gYJQTeMDaCOzFHUB9PruokRPd9LYUK4T7hXtom8.ovrJE
 QXJmiUAVVq7VF8fjXXyzrc7r474McBm0pK2mxxQFjsZepyY_8fcu5jV7ThaR_Wai9uhJwrD20pJU
 S7wxz8PhPZiTIbL2X4M8cZTC9qvab87UGEnbW7xjcjaVWNuxOSGA9isnf4hdVtoyU.8_H4JNRvRH
 mNdOKsCYO8npR3lCwjrV_kphbG9aLOWLsoXACZFI6p57O03YS0dBwPB0B8dYG6L2u9Md8_PqpPpj
 U1Y435DFt4joqHie6AWVkbEW0yaF3NGFfZdXAwS7gdRSaUioSswg5gGJNiueXMHaag7K59e0REug
 DJuw6JLkycsPvKmbA9yrkVhpNgI5Kw6ulZCCf1p3oJVw6CdhwrP_T494AkDDkfc25kz7hv.PfIEY
 z.nrrkYsDx4kmCp0awm9MgAJ2bt_5Hf_JjD993LTs4_X3VDsV4R_7KOJ4ucrV7YTFRHHUiv.IRph
 VkwATT0FyjfJC30eS8mgmDEuXLpgpeif423go2X4-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 0baad743-82ef-4b14-91b9-f8694234ed60
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Tue, 29 Dec 2026 20:38:22 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 81264e18cb43ec58006d0d4dd463dc61;
          Tue, 29 Dec 2026 20:38:20 +0000 (UTC)
Message-ID: <8420d72b-d98b-4233-ad6b-43a974f9eb7a@yahoo.com>
Date: Tue, 29 Dec 2026 21:38:16 +0100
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
Subject: Re: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
 <CAJq09z6Bw23C7TckoUTo6LJ8BYzEu6Rr9YHMLnL=HPHY+MSr3Q@mail.gmail.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <CAJq09z6Bw23C7TckoUTo6LJ8BYzEu6Rr9YHMLnL=HPHY+MSr3Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/29/2026 9:06 PM, Luiz Angelo Daros de Luca wrote:
>> Add enum rtl8365mb_family and struct rtl8365mb_family_info, which holds
>> the data shared by all chips of one family: the family id and the init
>> jam table. Fold rtl8365mb_init_jam_common into the family C init jam
>> table (renamed to rtl8365mb_c_init_jam) and drop the separate common
>> jam loop from rtl8365mb_switch_init(), as family D does not use these
>> writes. struct rtl8365mb_chip_info now points to the family info through
>> a family_info member, and all existing chips use the RTL8365MB_FAMILY_C
>> instance. rtl8365mb_get_family_info() and rtl8365mb_is_d() are declared
>> in a new rtl8365mb.h so that the VLAN code can use them too.
> 
> Merging both jam tables makes sense, as we've never had chips in the same
> family needing different device jam tables (and I also never understood why
> the device-specific table came before the common one). Please just keep a
> comment at the boundary indicating where the old device-specific values
> start.
> 

Agreed, I will add comments clearly marking the device-specific and
common sections in rtl8365mb_c_init_jam.

> I still don't think rtl8365mb_is_d() is the right abstraction.
> rtl8365mb_get_family_info() and rtl8365mb_get_family() are fine,
> whereas every rtl8365mb_is_d() call risks becoming churn/deprecation bait
> as soon as a family E device shows up.
> 
> I'd also double-check every family conditional to make sure we aren't
> forcing a shared helper where a per-family function (or op) would be
> cleaner. Some of the places mentioned in the commit message changelog
> already point
> in that direction.
> 
> Where a small per-family difference is needed, I prefer switch over
> boolean helpers so grouping families stays obvious:
> 

Right now only two families (C and D) are supported in the driver, so a
simple boolean check keeps the diff smaller and easier to follow across the
already tested patches. Converting those call sites to switch
(rtl8365mb_get_family(priv)) is completely mechanical and can be easily
done whenever a third family is actually introduced. Unless you consider
this a blocker for landing the series, I would prefer to keep
rtl8365mb_is_d() for now to avoid unnecessary churn at v25.

> Also, I've lost count of how many times I started reviewing this series and
> had to stop because a new version arrived. Large, fast-moving revisions
> make it hard to keep track of open feedback and force restarting from
> scratch. Splitting this into smaller series (or standalone patches where
> possible) would go a long way toward landing things with less churn.
> 
I understand how frustrating the rapid respins have been, and I appreciate
your patience. However, since this series is already at v25, thoroughly
tested on real hardware, and very close to being ready, I would prefer to
keep it as a single 15-patch series and see it through to completion rather
than splitting it up and starting the review cycle over again. Functional
support for the new chip family only becomes usable once the final patch
enables it, so keeping the series together makes testing and history
cleaner.
I will not send v26 until after January 4th, so v25 will remain stable
while you review the remaining patches. If you have any further comments on
the rest of the series before then, I will incorporate them into v26.

Best regards,
Mieczyslaw
