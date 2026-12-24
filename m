Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094310;
	b=sgOwns2cUtoy0rn00OHtudqqbdqgl0CuTIl9S/cQwte8XaSp10fbZbCwOjraOexfduzT
	 neYxTHPlXB8GiovjPW1/8teFyajOBAXsh7PVvainuEzUM1po6VVoKvEhDoWWEokA+M14N
	 sotr6O1bPgKDiqyVZdMVr93oELGf6bj+O+A/h46CfssbBHy9LNhBQ3QP2FTcPhsAQADqf
	 bbpLAi0TKUMr7Pp1nQCDXa30peynCNR+YH5Xf9vpTghgTDuaU7MIZIWKuY42E4IQEWPL1
	 oPX9VVy87FsGM2Hp0w7iXNXxIlEswtWxUa3ThvIC8M37KHAF8udD5ezY2eTbk2Tzz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094310;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=pEWT0eBFRtiB+UwKKjM/FcGNIyB6tzhzKa1QmmokTPo=;
	b=A4DZX3QAmUw9Z+6tEKxEsqT1JeisVNoirnrlg8YE/3hhEBLgIR3JoRRHknGHzqB/MkYA
	 dymrd9nUU4Dv/p6pgUi2y2Q/9Kqss/r7VujdrnPvwmEyarkOFOl2pW0ANSy0rAM1rQ34G
	 uYmAbcaWe/xVTXqQF8apXr8Q82Z/g4aYH7/3C1C5AhvZ7fyy0tTxp2fpQq3reXfkSF/Lo
	 VEyy0X+afvv7nk5cn1X3srn8v0o+TyDM58g4cUw0nauXE+plJyR3s38js0QimGTs0sxCP
	 qzUo5G4UdnXGHg/CxoJBbkvb0JLmlBOqdoukLy1tcnULYgAH2riHXyzRtTRWFKLtEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fyEd40NQ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fyEd40NQ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9AB606A31A;
	Thu, 24 Dec 2026 06:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fyEd40NQ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fyEd40NQ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id AFF9D21CF1;
	Thu, 24 Dec 2026 06:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798094300; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pEWT0eBFRtiB+UwKKjM/FcGNIyB6tzhzKa1QmmokTPo=;
	b=fyEd40NQxYGoXYrBx2GYpi9L1ugOx54AQqGvMw5AGjJGh8vzRqYfn35/M0VEZbjSSBy/eI
	jvLydoK4sJwT9vFCqgmwsbqRHQcfYp4QWlt3339Ip6h4UZsV6rapegsmCymYXUdL6bU24c
	U1UJhtlIKPFf+ey9onsu7N9On9YWLRc=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=fyEd40NQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798094300; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pEWT0eBFRtiB+UwKKjM/FcGNIyB6tzhzKa1QmmokTPo=;
	b=fyEd40NQxYGoXYrBx2GYpi9L1ugOx54AQqGvMw5AGjJGh8vzRqYfn35/M0VEZbjSSBy/eI
	jvLydoK4sJwT9vFCqgmwsbqRHQcfYp4QWlt3339Ip6h4UZsV6rapegsmCymYXUdL6bU24c
	U1UJhtlIKPFf+ey9onsu7N9On9YWLRc=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 200E6133F6;
	Thu, 24 Dec 2026 06:38:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vqEhA9y9LGvaWwAAD6G6ig
	(envelope-from <jgross@suse.com>); Thu, 24 Dec 2026 06:38:20 +0000
Message-ID: <d41d6839-6d01-4c89-8745-28a79fe20f27@suse.com>
Date: Thu, 24 Dec 2026 07:38:19 +0100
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
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu
 and Paul Durrant to CREDITS
To: chunjie.zhu@citrix.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 jbeulich@aol.com, kuba@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com, paul@xen.org,
 sstabellini@kernel.org, wei.liu@kernel.org, xen-devel@lists.xenproject.org
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
 <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
 <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
 <20261224042422.143180-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224042422.143180-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------C6zwPOPJnhFzPO67XjS2Nxxo"
X-Rspamd-Queue-Id: AFF9D21CF1
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.61 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	SUSPICIOUS_RECIPS(1.50)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	NEURAL_HAM_LONG(-0.61)[-0.609];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	RCPT_COUNT_TWELVE(0.00)[13];
	FREEMAIL_ENVRCPT(0.00)[aol.com];
	FREEMAIL_CC(0.00)[lunn.ch,davemloft.net,kernel.org,aol.com,vger.kernel.org,redhat.com,xen.org,lists.xenproject.org];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	TO_DN_NONE(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[netdev];
	DKIM_TRACE(0.00)[suse.com:+];
	HAS_ATTACHMENT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.61

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------C6zwPOPJnhFzPO67XjS2Nxxo
Content-Type: multipart/mixed; boundary="------------NlvvMwxCKSnx4YxLzgkUG9X0";
 protected-headers="v1"; hp="clear"
Message-ID: <d41d6839-6d01-4c89-8745-28a79fe20f27@suse.com>
Date: Thu, 24 Dec 2026 07:38:19 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu
 and Paul Durrant to CREDITS
To: chunjie.zhu@citrix.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 jbeulich@aol.com, kuba@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com, paul@xen.org,
 sstabellini@kernel.org, wei.liu@kernel.org, xen-devel@lists.xenproject.org
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
 <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
 <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
 <20261224042422.143180-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224042422.143180-1-chunjie.zhu@citrix.com>

--------------NlvvMwxCKSnx4YxLzgkUG9X0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjQuMTIuMjYgMDU6MjQsIGNodW5qaWUuemh1QGNpdHJpeC5jb20gd3JvdGU6DQo+IEZy
b206IENodW5qaWUgWmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KPiANCj4gT24gMjMu
MTIuMjYgMTk6NTcsIEp1ZXJnZW4gR3Jvc3Mgd3JvdGU6DQo+PiBPbiAyMy4xMi4yNiAxNzo1
NywgSmFuIEJldWxpY2ggd3JvdGU6DQo+Pj4gLi4uIG1hcmtpbmcgdGhlIGRyaXZlciBvcnBo
YW4gaXMgaW1vIGEgbm8tZ28uIEl0J3MgYSBjcnVjaWFsIGNvbXBvbmVudA0KPj4+IGZvciBY
ZW4uIEEgbmV3IG1haW50YWluZXIgbmVlZHMgdG8gYmUgZm91bmQgaWYgdGhlIHR3byBwcmVz
ZW50IG9uZXMNCj4+PiBjYW4ndCBmaWxsIHRoYXQgcm9sZSBhbnltb3JlLg0KPj4gSSBhZ3Jl
ZS4NCj4+DQo+PiBBcyBJIGhhdmUgcmV2aWV3ZWQgcXVpdGUgc29tZSBwYXRjaGVzIGZvciB4
ZW4tbmV0YmFjayBhbmQgZG9uZSBzZXZlcmFsDQo+PiBmaXhlcywgSSdkIGJlIGZpbmUgdG8g
YWN0IGFzIGEgbWFpbnRhaW5lci4NCj4gDQo+IFRoYW5rcyBKYW4sIGZhaXIgcG9pbnQsIGFu
ZCB0aGFua3MgSnVlcmdlbiBmb3Igc3RlcHBpbmcgdXAuDQo+IA0KPiBJIHdvdWxkIGFsc28g
bGlrZSB0byBoZWxwIGFzIGEgY28tbWFpbnRhaW5lci4gSSB3b3JrIG9uIFhlbiBmdWxsIHRp
bWUNCj4gYXQgWGVuU2VydmVyLCB3aGVyZSB4ZW4tbmV0YmFjayBjYXJyaWVzIGFsbCBndWVz
dCBuZXR3b3JrIHRyYWZmaWMsIHNvDQo+IEkgZGVhbCB3aXRoIG5ldGJhY2sgaXNzdWVzIGZy
b20gcHJvZHVjdGlvbiBhbmQgdGVzdCByZWd1bGFybHkuIEkgaGF2ZQ0KPiBhbHNvIGJlZW4g
cmV2aWV3aW5nIHRoZSByZWNlbnQgbmV0YmFjayBwYXRjaGVzIG9uIHRoZSBsaXN0IGFuZCB3
aWxsDQo+IGtlZXAgZG9pbmcgc28uDQo+IA0KPiBJZiB0aGlzIGlzIGZpbmUgd2l0aCBldmVy
eW9uZSwgSSB3aWxsIHNlbmQgYSB2MiB0aGF0IGxpc3RzIEp1ZXJnZW4gYW5kDQo+IG1lIGFz
IG1haW50YWluZXJzLCBrZWVwcyBTOiBTdXBwb3J0ZWQsIGFuZCBzdGlsbCBtb3ZlcyBXZWkg
YW5kIFBhdWwgdG8NCj4gQ1JFRElUUy4gSWYgeW91IHdvdWxkIHJhdGhlciBzdGFydCB3aXRo
IG1lIGFzIFI6IGZpcnN0LCB0aGF0IHdvcmtzIGZvcg0KPiBtZSB0b28uDQpJIHRoaW5rIGFk
ZGluZyB5b3Ugd2l0aCAiUjoiIGlzIHRoZSB3YXkgdG8gZ28gcmlnaHQgbm93Lg0KDQoNCkp1
ZXJnZW4NCg==

--------------NlvvMwxCKSnx4YxLzgkUG9X0--

--------------C6zwPOPJnhFzPO67XjS2Nxxo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmssvdsFAwAAAAAACgkQsN6d1ii/Ey//
1wf8Cv4X1ofHm0TYtzNTMtXPyRAzEg7cl0FmCyPWcOL6U8NULzY4te4KSARuHFQ64xMaHulrdesR
sEfb94ZWajVP1/+m0lStgpJjuUHW0wZa0hbctyI2clGerfykUqctML5NZ3hJe8VWdgVZOPc38Zvs
qNFznc4cmz0fJIY66WFetB8LuINvlBJAcMy2VBwbf+Kq96KkCoQ0uoOAwdDwXaw0rf99ukYhvHdw
smYY+cZ93wGSh2JtS933yUHbyweJIvK5qdAAfqe8qUENgYCTaPhcZEOJmjJtBLrKU3HCKhpKvqOU
yNsPT59Ofb+bzXvc2VHq+iBkNLt3l9oe+umvb3qDeQ==
=tpD5
-----END PGP SIGNATURE-----

--------------C6zwPOPJnhFzPO67XjS2Nxxo--
