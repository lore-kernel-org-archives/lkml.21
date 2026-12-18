Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580030;
	b=qGmYs6jAJJZSKjzOpWRCh2F+EJqpGY8+KzS1R4yfb4rUKQt02VM3q5wqetfXDoQoyyRJ
	 8l9Ffs4dCRZxocBrxVcwRh40Z3iyEgHtEMn0OOMskdwPgDFtU1ggjt0NnUGnuawtuRM7X
	 lt75xLw9mlEASvRbhlzSEtFtnu00845w5/koqNWrih323Rdm0M79UnnpV2jHTJ58pPgzN
	 Kq0wJdL6JRKg2WBMVA9SvzAY5eCFXPwpPZUDBcEYsy0YTiG9GzFG7j8hd8LesrUlWY6uC
	 A+8vkMJrF3vfSAxZDI06+jHQbe286H6LLHGQ+1Kzs7waiCBu8v2PJ7auXCaseyV7PrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580030;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=KialAAnZ3sLaV4f7tOexxL9TjpytCX4kSNM9EA8h9KE=;
	b=jez4EUY3FcdAUHNrEhZxjAXZFTZopx4d/L71RkRJ8skd3HEjyIlLCE1a8Uhvys4+y6KK
	 wB3KepMzDrUqVb/mIMWEIJ3VYIyD/52364SxiBfaac/WU228Cs7BgQVEr3FjruDcXWo8F
	 0SfTGl6KRqvwpoDaWV3pIyZ3ft6oLoU3SGl6vFpCCjZfWslzox81k766/Llj3xb37mDDU
	 PyfFmXdi/dDcK0ZfgR+tDV/hKqYk43pUntINDZzz+5aVOuyl+PhQguL5Zz6RPV1ORxCqF
	 RgB3n762xNAy8l/19FeZMj84lp/Ndg/y8TCkW5w99ryWBXMUBEmsK9Xw2jZTvULqmvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="jmZX7/ol";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="jmZX7/ol";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E38E606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E38E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jmZX7/ol;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jmZX7/ol
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4D4EC21F88;
	Fri, 18 Dec 2026 07:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797580028; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=KialAAnZ3sLaV4f7tOexxL9TjpytCX4kSNM9EA8h9KE=;
	b=jmZX7/olEVs+E5ghEJkUjmC7jJBb7HccPxexeSDvhbePpWkHmISMb8srWq0nYnXvLGdTDE
	uqrwv++HY4cyE4pzMwTZR6WAcWLYG+zn0NkMUDC5zZaDrEKOlnoj3p03GQl8RJD2eoRN14
	FCaT0HNOk22wAn710CTacy4tDAByZRw=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797580028; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=KialAAnZ3sLaV4f7tOexxL9TjpytCX4kSNM9EA8h9KE=;
	b=jmZX7/olEVs+E5ghEJkUjmC7jJBb7HccPxexeSDvhbePpWkHmISMb8srWq0nYnXvLGdTDE
	uqrwv++HY4cyE4pzMwTZR6WAcWLYG+zn0NkMUDC5zZaDrEKOlnoj3p03GQl8RJD2eoRN14
	FCaT0HNOk22wAn710CTacy4tDAByZRw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BC0241348F;
	Fri, 18 Dec 2026 07:47:07 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id CGD0KfvkJGv3bwAAD6G6ig
	(envelope-from <jgross@suse.com>); Fri, 18 Dec 2026 07:47:07 +0000
Message-ID: <ee91754f-709e-4c4b-98bd-8a473c19d341@suse.com>
Date: Fri, 18 Dec 2026 08:47:07 +0100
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
Subject: Re: [PATCH] xen/grant-table: fix resource leak in gnttab_init()
To: Haoxiang Li <haoxiang_li2024@163.com>, sstabellini@kernel.org,
 linux@armlinux.org.uk, boris.ostrovsky@oracle.com, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, oleksandr_tyshchenko@epam.com
Cc: xen-devel@lists.xenproject.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261117084325.1241735-1-haoxiang_li2024@163.com>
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
In-Reply-To: <20261117084325.1241735-1-haoxiang_li2024@163.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------PjOFq9CgGqKUKEyxLLEIUI0y"
X-Spamd-Result: default: False [-9.86 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.43)[0.979];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	FREEMAIL_TO(0.00)[163.com,kernel.org,armlinux.org.uk,oracle.com,redhat.com,alien8.de,linux.intel.com,zytor.com,epam.com];
	RCPT_COUNT_TWELVE(0.00)[14];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
X-Spam-Score: -9.86
X-Spam-Flag: NO
X-Spam-Level: 

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------PjOFq9CgGqKUKEyxLLEIUI0y
Content-Type: multipart/mixed; boundary="------------czCct6Q8ugltWh45qwwJNAO4";
 protected-headers="v1"; hp="clear"
Message-ID: <ee91754f-709e-4c4b-98bd-8a473c19d341@suse.com>
Date: Fri, 18 Dec 2026 08:47:07 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/grant-table: fix resource leak in gnttab_init()
To: Haoxiang Li <haoxiang_li2024@163.com>, sstabellini@kernel.org,
 linux@armlinux.org.uk, boris.ostrovsky@oracle.com, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, oleksandr_tyshchenko@epam.com
Cc: xen-devel@lists.xenproject.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261117084325.1241735-1-haoxiang_li2024@163.com>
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
In-Reply-To: <20261117084325.1241735-1-haoxiang_li2024@163.com>

--------------czCct6Q8ugltWh45qwwJNAO4
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTcuMTEuMjYgMDk6NDMsIEhhb3hpYW5nIExpIHdyb3RlOg0KPiBGb3IgeDg2IFBWIGd1
ZXN0cywgYXJjaF9nbnR0YWJfaW5pdCgpIGFsbG9jYXRlcyB2aXJ0dWFsIGFkZHJlc3MgYXJl
YXMNCj4gYW5kIFBURSBwb2ludGVyIGFycmF5cyBmb3IgdGhlIHNoYXJlZCBhbmQgc3RhdHVz
IGZyYW1lcy4gVGhlc2UNCj4gcmVzb3VyY2VzIGFyZSBub3QgcmVsZWFzZWQgaWYgdGhlIHN1
YnNlcXVlbnQgZ250dGFiX3NldHVwKCkgY2FsbCBmYWlscy4NCj4gDQo+IEFkZCBhcmNoX2du
dHRhYl9mcmVlKCkgYW5kIGNhbGwgaXQgb24gdGhpcyBmYWlsdXJlIHBhdGggYmVmb3JlIHRo
ZQ0KPiBleGlzdGluZyBjbGVhbnVwLiBQcm92aWRlIGFuIGVtcHR5IGltcGxlbWVudGF0aW9u
IGZvciBBUk0sIHdoaWNoDQo+IGlzIGFsc28gdXNlZCBieSBBUk02NC4NCj4gDQo+IEZpeGVz
OiAxNjJlMzcxNzEyNzYgKCJ4ODYveGVuOiBzYWZlbHkgbWFwIGFuZCB1bm1hcCBncmFudCBm
cmFtZXMgd2hlbiBpbiBhdG9taWMgY29udGV4dCIpDQo+IFNpZ25lZC1vZmYtYnk6IEhhb3hp
YW5nIExpIDxoYW94aWFuZ19saTIwMjRAMTYzLmNvbT4NClJldmlld2VkLWJ5OiBKdWVyZ2Vu
IEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+DQoNCg0KSnVlcmdlbg0K

--------------czCct6Q8ugltWh45qwwJNAO4--

--------------PjOFq9CgGqKUKEyxLLEIUI0y
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsk5PsFAwAAAAAACgkQsN6d1ii/Ey+U
Fgf/d1XZgN8xiqBdwF3R2b2s1nY4PfMDv3/T9excIxczJH6h/soCE7J1lAG6PzPEodTCfxqewaXY
qU07tQaBIkGJCG7Ku9FDpKSRyh7NXRohkdyks4FdJfXk/Hl3P0BC+liWWlbrMxxMH2R+Nk1MSicp
T0ey4acPz+8oncFAGeIGZyzVgUQkPsuUk3rr5sLHAMNdzxYsPw9TMzT6Zu+V0/Kd06yhUkTKWFoS
nKipUIh4h17mYzgRXabwA7MVJzfbsA0E0KOX5/Z/KQFfl/+8Iyx+ie6Dhx91KnrpZ62GEZEsqM06
ZGBKESRBHGXFxKSb0HeSuEyhB8QE1gFK15bqN0zOLg==
=j7IF
-----END PGP SIGNATURE-----

--------------PjOFq9CgGqKUKEyxLLEIUI0y--
