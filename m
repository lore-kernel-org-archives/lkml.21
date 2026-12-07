Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649929;
	b=ORi+DrmfUoiCz+HWs5dkSpTRI/rlkZH3PR1g1GqbyENJgAeeFl3dLnEm6PEpUDeFqjUx
	 Vs+KH8xi/3CMNYQyHrZQVj+Noz7iDvmvcAK0t0QEXg8drijBp01SPpLD6iBs1mZw2sgkr
	 RDaFZKS1r5oNijw0Eh+Thov4VbFCQ6Xu+iN9HAA92c9hcTA8Lq9ykDD0mhCoN7R74oOjM
	 hhulDo6D42kzeCjKCH7/X8TCc0a8BelfQagC/9THxbeAO6SWEL7Jy+kYyQBkRuwo8OooA
	 lrU8T1z5bB0Vmu1H4RTKJZ3VY7j8ukINyfMt832ljvySS5TWzlAM7klZ1orqwNZr0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649929;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=pjhqS4gpoDRxm3q0kkDop9iEu1O0zsHUtHGzAP9Lh2U=;
	b=w5sezGwLFHb4I9t34IKIHJN6QFW3IkkiN1sZIfSCIRRWWopeDge6FNFtUWalZnvlK3XO
	 LiA+9ADQZa5HMHQPNlmWGGspdGSIt0tTjz/irIJONKfdTm6lntjdU7jh/1SqcHwNS6G3D
	 UdPul5Tke5lqkdX4+0mtcq7IPfTb/C/B/Xn40S2usHqFVEZWGWIYz5GSjKg5QQwthk+Op
	 MgGiCj94CCaOQ1MwHaN2GsvzRiyZd5hV1PI27MTLiBtaf46KfK9DaIsLFK6tR3GGnR3ZB
	 m6o1ceuoAsOdT6eqZVp7XQEx1NXKExEd1M6jKTROECJknbgpscU/L/72cl+PJ1pbgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=LJcQV+a0;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=MNf1tXHd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2FC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=LJcQV+a0;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=MNf1tXHd
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B8AE06124B;
	Mon,  7 Dec 2026 13:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796649927; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pjhqS4gpoDRxm3q0kkDop9iEu1O0zsHUtHGzAP9Lh2U=;
	b=LJcQV+a0SJMQCqqJ/HQWBe/lUxCX+y2u5PXIGZtHhvaOeVpWA9ekuhoIjO+6LjOxrHMz3Y
	bX+Leeqq3d4y8t7GqS5ef3FnmUDtYkGepVVSqdF4gLA6maUDQqCggPw3di7gG4UUE2GG5n
	DozSffrdMLIcb6Da8gHZGl1VZ6ln61s=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796649925; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=pjhqS4gpoDRxm3q0kkDop9iEu1O0zsHUtHGzAP9Lh2U=;
	b=MNf1tXHdq5bTLYErN/q+MD8suKKYV6uA/IYJ1GlWAiSBRcv8Wa6VBg6R2VYP13iGiUN1PL
	JHPoUsZ9HT5i8DUFuUpz2AXH3FLMwgn5Fl1BNG+FnMkLSviUmirZJLeaveMptjiFm8s86E
	iORwydOSA226bgAZqlt8IphzMVaEf2Q=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6E46D13996;
	Mon,  7 Dec 2026 13:25:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id tJ4fEMWzFmtRKgAAD6G6ig
	(envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 13:25:25 +0000
Message-ID: <56f31b6f-31c3-4992-8139-dfc2d9e6601c@suse.com>
Date: Mon, 7 Dec 2026 14:25:24 +0100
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
Subject: Re: [PATCH] xen/pvcalls: return -EINTR from recvmsg when the wait is
 interrupted
To: shyckless@gmail.com, sstabellini@kernel.org
Cc: oleksandr_tyshchenko@epam.com, xen-devel@lists.xenproject.org,
 linux-kernel@vger.kernel.org
References: <20261118-xen-pvcalls-v1-1-5e9d662900a0@gmail.com>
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
In-Reply-To: <20261118-xen-pvcalls-v1-1-5e9d662900a0@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------6UwYNtyorIYXsjR20OmVt9WO"
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-9.82 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.47)[0.991];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[ntu.edu.sg:email,suse.com:email,hust.edu.cn:email,imap1.dmz-prg2.suse.org:helo];
	MID_RHS_MATCH_FROM(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[]
X-Spam-Score: -9.82

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------6UwYNtyorIYXsjR20OmVt9WO
Content-Type: multipart/mixed; boundary="------------U6te4VUsjSCdp9GztJjx2aCr";
 protected-headers="v1"; hp="clear"
Message-ID: <56f31b6f-31c3-4992-8139-dfc2d9e6601c@suse.com>
Date: Mon, 7 Dec 2026 14:25:24 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/pvcalls: return -EINTR from recvmsg when the wait is
 interrupted
To: shyckless@gmail.com, sstabellini@kernel.org
Cc: oleksandr_tyshchenko@epam.com, xen-devel@lists.xenproject.org,
 linux-kernel@vger.kernel.org
References: <20261118-xen-pvcalls-v1-1-5e9d662900a0@gmail.com>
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
In-Reply-To: <20261118-xen-pvcalls-v1-1-5e9d662900a0@gmail.com>

--------------U6te4VUsjSCdp9GztJjx2aCr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTguMTEuMjYgMTU6NTMsIFN1eXVhbiBXYW5nIHZpYSBCNCBSZWxheSB3cm90ZToNCj4g
RnJvbTogU3V5dWFuIFdhbmcgPHN0ZXZld29uZ0BodXN0LmVkdS5jbj4NCj4gDQo+IHB2Y2Fs
bHNfZnJvbnRfcmVjdm1zZygpIHdhaXRzIGZvciBkYXRhIGluIGEgbG9vcCBhbmQgaWdub3Jl
cyB3aGF0DQo+IHdhaXRfZXZlbnRfaW50ZXJydXB0aWJsZSgpIHJldHVybnM6DQo+IA0KPiAg
ICAgIHdoaWxlICghKGZsYWdzICYgTVNHX0RPTlRXQUlUKSAmJiAhcHZjYWxsc19mcm9udF9y
ZWFkX3RvZG8obWFwKSkgew0KPiAgICAgICAgICAgICAgd2FpdF9ldmVudF9pbnRlcnJ1cHRp
YmxlKG1hcC0+YWN0aXZlLmluZmxpZ2h0X2Nvbm5fcmVxLA0KPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHB2Y2FsbHNfZnJvbnRfcmVhZF90b2RvKG1hcCkpOw0K
PiAgICAgIH0NCj4gDQo+IE9uY2UgYSBzaWduYWwgaXMgcGVuZGluZywgd2FpdF9ldmVudF9p
bnRlcnJ1cHRpYmxlKCkgcmV0dXJucw0KPiAtRVJFU1RBUlRTWVMgcmlnaHQgYXdheSB3aXRo
b3V0IHNsZWVwaW5nLCBhbmQgdGhlIGxvb3AgY2FsbHMgaXQgYWdhaW4uDQo+IFRoZSBjYWxs
ZXIgdGhlbiBzcGlucyB3aXRoIG1hcC0+YWN0aXZlLmluX211dGV4IGhlbGQgdW50aWwgZGF0
YSBhcnJpdmVzDQo+IG9yIHRoZSBiYWNrZW5kIHJlcG9ydHMgYW4gZXJyb3IuIFRoZSBzaWdu
YWwgY2FuJ3QgYmUgaGFuZGxlZCB3aGlsZSBpdA0KPiBzcGlucywgc28gdGhlIHRhc2sgY2Fu
J3QgYmUga2lsbGVkIGVpdGhlciwgYW5kIG90aGVyIHJlYWRlcnMgb2YgdGhlDQo+IHNvY2tl
dCBibG9jayBvbiBpbl9tdXRleC4NCj4gDQo+IFJldHVybiAtRUlOVFIgd2hlbiB0aGUgd2Fp
dCBpcyBpbnRlcnJ1cHRlZCwgYXMgcHZjYWxsc19mcm9udF9hY2NlcHQoKQ0KPiBhbHJlYWR5
IGRvZXMgZm9yIGl0cyBpbnRlcnJ1cHRpYmxlIHdhaXRzLiBKdW1wIHRvIHRoZSBlbmQgb2Yg
dGhlDQo+IGZ1bmN0aW9uIHNvIHRoYXQgaW5fbXV0ZXggaXMgcmVsZWFzZWQgYW5kIHB2Y2Fs
bHNfZXhpdF9zb2NrKCkgaXMNCj4gY2FsbGVkLg0KPiANCj4gRm91bmQgd2l0aCBhIHN0YXRp
YyBhbmFseXNpcyB0b29sIGFuZCBjaGVja2VkIGJ5IGhhbmQuDQo+IA0KPiBGaXhlczogYWUw
ZDA0MDUyZTA3ICgieGVuL3B2Y2FsbHM6IGltcGxlbWVudCByZWN2bXNnIikNCj4gQ28tZGV2
ZWxvcGVkLWJ5OiBLYWl4dWFuIExpIDxrYWl4dWFuLmxpQG50dS5lZHUuc2c+DQo+IFNpZ25l
ZC1vZmYtYnk6IEthaXh1YW4gTGkgPGthaXh1YW4ubGlAbnR1LmVkdS5zZz4NCj4gU2lnbmVk
LW9mZi1ieTogU3V5dWFuIFdhbmcgPHN0ZXZld29uZ0BodXN0LmVkdS5jbj4NClJldmlld2Vk
LWJ5OiBKdWVyZ2VuIEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+DQoNCg0KSnVlcmdlbg0K

--------------U6te4VUsjSCdp9GztJjx2aCr--

--------------6UwYNtyorIYXsjR20OmVt9WO
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsWs8UFAwAAAAAACgkQsN6d1ii/Ey/1
Egf/Y8bC3VIbCtCQqK+2iBhbTu/J4bo1oAb0OZUZKHQv9nlQUJ7GFT+NRqEa+qtLwmRa7tUvffT5
w2IERuSkDBi378xDUtKMr0lg2TypfVsZI1qALLqcJin0GwYD5rjqPxPp/c/ZZdbHQ0dvrQblS+u5
TOYh8EBFxTvRmC14jg1k7p8icnAJeHMxNXQ8cd5Fm2RaJ4JpW2KOgumv+9T08qroMRDThbtsv08r
xi/iYi+SaDAskd6HwQ7muUYZalPJRqE7Zxl56ej5nvwj2e7S0O9DnaXX/CLjg0bYZxgOlFZjfeKB
7rnUvNEnxHoF+9QyaRq6xmt68iI6BKUO9B2voV5KAA==
=nW4f
-----END PGP SIGNATURE-----

--------------6UwYNtyorIYXsjR20OmVt9WO--
