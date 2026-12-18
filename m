Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579825;
	b=i1WvO4yUVvme7kJGKjGz+jfdd30Fsnm6JbfDXqCKo297Zi8iOqbNh5aJWddeScr8tsGq
	 eNccuY3jHzAyOj6Ah67zzL8RSdWPrF8P5iHPWWAz4BPX7YMYAwSTLxHoUvFMWvR861ZaH
	 gJbD62KiSipUrZvCbtEdzz3qQPEnrmV+sgZfoq6AYs92eMwwblBU0ED3BOv6YfD5RBf06
	 5DWCUzMvTB4AY1rNkqZ5qYtxts7quW83TalUj698Zr0s7lGPxptv7n9iLanmQ169rNUbB
	 /w9KeKtqG4ZshPYNnsnrcBFsn2sVEEqni4UGN47rPwOIULncdA/UnZpOUu4wlVr9maw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579825;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=Eb5ydG9pLTThQ9ngVAp/PC8dnwWkizPm0wxa5GOnk8Y=;
	b=B4x5Xw/GOfSy48Q5wryUarH9fTObNvZnqFvQG8fyi0Y8lgI9eomiu+gFR7PePjuWAHJl
	 9SU+Eyp6xBxUEIcitN8B88ScM0jIr25T6Yk/Pm+NEzXX1NtVpQs6um8nA7mVoG0s0pfyf
	 GI+8fPcFeurJoN6w1fMgKGIsJDG07otkxLQpjx1i6/GxMYvfVP8wmAGAKQGdhIg9qD8wH
	 lKwGOhog1uPNDFvaP0w21qBB2NMFeS3uqR9JQiXxLN8zRqyhWngAmRhnx1Y3IiSB0Yf+8
	 /E5l/ssZ73u08WcHyvWiQBw0XBlXB+Jssny7oCmHRAgqAA0pgatmKa1glojMoB3RfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tttUmOAz;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tttUmOAz;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA04606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tttUmOAz;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tttUmOAz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 87E6521F8A;
	Fri, 18 Dec 2026 07:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797579821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=Eb5ydG9pLTThQ9ngVAp/PC8dnwWkizPm0wxa5GOnk8Y=;
	b=tttUmOAz4Y1vCh/tRVpOxT6kCRD8C1/aeW4e8jVgK08mgumezZa3+X+WcilsMa/cvgtMx/
	jQI0OdGFmOTydGTEU2n2971oe7zNiCDEOK5B/pT6BBi2PogMGuRCSEut7UvLH7pSvuJ1SG
	tDYIVnFp4uUtl7aFsXSHzoZepyVB4n0=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=tttUmOAz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797579821; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=Eb5ydG9pLTThQ9ngVAp/PC8dnwWkizPm0wxa5GOnk8Y=;
	b=tttUmOAz4Y1vCh/tRVpOxT6kCRD8C1/aeW4e8jVgK08mgumezZa3+X+WcilsMa/cvgtMx/
	jQI0OdGFmOTydGTEU2n2971oe7zNiCDEOK5B/pT6BBi2PogMGuRCSEut7UvLH7pSvuJ1SG
	tDYIVnFp4uUtl7aFsXSHzoZepyVB4n0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 360F81348F;
	Fri, 18 Dec 2026 07:43:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /pwiCS3kJGtpbAAAD6G6ig
	(envelope-from <jgross@suse.com>); Fri, 18 Dec 2026 07:43:41 +0000
Message-ID: <df19e68f-7fec-470f-9eb2-e003b9326826@suse.com>
Date: Fri, 18 Dec 2026 08:43:40 +0100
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
Subject: Re: [PATCH] xen/virtio: Fix use-after-free of grant DMA data after
 rebind
To: Changyul Lee <lcy8047@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
References: <20261119011149.534095-1-lcy8047@gmail.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261119011149.534095-1-lcy8047@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------KE4B0YJoACViWqKKhUDzpFbr"
X-Rspamd-Queue-Id: 87E6521F8A
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.71 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	NEURAL_SPAM_LONG(1.79)[0.513];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim]
X-Spam-Level: 
X-Spam-Score: -11.71

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------KE4B0YJoACViWqKKhUDzpFbr
Content-Type: multipart/mixed; boundary="------------zWWTX0hlllhZHo5QkGE7DYHN";
 protected-headers="v1"; hp="clear"
Message-ID: <df19e68f-7fec-470f-9eb2-e003b9326826@suse.com>
Date: Fri, 18 Dec 2026 08:43:40 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/virtio: Fix use-after-free of grant DMA data after
 rebind
To: Changyul Lee <lcy8047@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
References: <20261119011149.534095-1-lcy8047@gmail.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261119011149.534095-1-lcy8047@gmail.com>

--------------zWWTX0hlllhZHo5QkGE7DYHN
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTkuMTEuMjYgMDI6MTEsIENoYW5neXVsIExlZSB3cm90ZToNCj4gV2hlbiB0aGUgZGV2
aWNlIGlzIHVuYm91bmQsIGRldnJlcyBmcmVlcyBpdHMgZ3JhbnQgRE1BIGRhdGEgYnV0IGxl
YXZlcw0KPiB0aGUgZW50cnkgaW4geGVuX2dyYW50X2RtYV9kZXZpY2VzLiBPbiByZWJpbmQs
IHRoZSByZW1haW5pbmcgZW50cnkNCj4gY2F1c2VzIHhlbl9ncmFudF9zZXR1cF9kbWFfb3Bz
KCkgdG8gc2tpcCBzZXR1cC4gU2luY2UgeDg2IHJldGFpbnMNCj4gZGV2LT5kbWFfb3BzIGFj
cm9zcyB1bmJpbmQsIHN1YnNlcXVlbnQgRE1BIG9wZXJhdGlvbnMgYWNjZXNzIHRoZSBmcmVl
ZA0KPiBkYXRhLg0KPiANCj4gUmVnaXN0ZXIgYSBkZXZyZXMgYWN0aW9uIHRvIGVyYXNlIHRo
ZSBlbnRyeSBiZWZvcmUgZnJlZWluZyB0aGUgZGF0YS4NCj4gDQo+IEZpeGVzOiA2MTM2NzY4
OGYxZmIgKCJ4ZW4vdmlydGlvOiBlbmFibGUgZ3JhbnQgYmFzZWQgdmlydGlvIG9uIHg4NiIp
DQo+IFNpZ25lZC1vZmYtYnk6IENoYW5neXVsIExlZSA8bGN5ODA0N0BnbWFpbC5jb20+DQpS
ZXZpZXdlZC1ieTogSnVlcmdlbiBHcm9zcyA8amdyb3NzQHN1c2UuY29tPg0KDQoNCkp1ZXJn
ZW4NCg==

--------------zWWTX0hlllhZHo5QkGE7DYHN--

--------------KE4B0YJoACViWqKKhUDzpFbr
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsk5CwFAwAAAAAACgkQsN6d1ii/Ey86
uAf/UD0M15Rsf/kIC0pFsr2dnZLBgDAmrqXj3A3Xd8eOhfZp3isvjOJDaM/FOEn3r3rZ5wiP8Izu
C3MGK7TDdyk94gW1meiUWA/83LNsfxeAWxZiXxRXre9W8035mmmPqst4Qj7+hEv+3Ab11bZ4Ck05
WOiYl+L+JdK+J97eRKxhSQz4MISpjQc6vWlsm6W5LGu59BKRVXSQwe0Qfb/Bt/FsfaW7/E+jnH4b
2VeUnXaAEm3pErX0GfEIZloC18H5VZk3+BQuXkgmtKne3bYL8Oh49KhzHrpie/HreiEgy3mKCmlj
2SjfsqmnyjO5QRsDRd9876uoJXVk7ivjJAnMzi4Dog==
=jPoW
-----END PGP SIGNATURE-----

--------------KE4B0YJoACViWqKKhUDzpFbr--
