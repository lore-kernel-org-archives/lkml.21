Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008873;
	b=YVCmyydQquyIXSkdqyg2+OeOhSQx+/Nwnh7HNhWX40ehiiSkOptpZoQCR3U1WsAwSnaV
	 KJ1e6l4hloZwfr9Aa+gVRuT4JbaEoVz0H0co2nvkWk2XC1OmQBrZ1KUkDRiZU4HksEh7j
	 Kwzc+zTfQwceKU308U1xivBhF9bAzuKPZXfd0SaeH3A/fpdtDG9WSXy0TAvJW7yh603M1
	 zvNRgzqYFm6TuWduECNzbP93k2cgYSe4iuY3tDrEj/+csSqWEciwBEmtoqiZb424xPpET
	 bSfItVqPpJxgg+4h/laZHhbTZ7fGsca5ax3wLQebz0wtdX/Lc+WSaFEk0LZ2pDd1R8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008873;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=f19uvZw0YkwfifsrMJbucHNRgmZGxoRh5yE7YHSrQU0=;
	b=M8zOOzu0TqLLr5rF3x2NYh7+clK2ENn4lmzO6TxV5tSBmtZRhuqpM9VDx/JPxVugKOnn
	 LPod97kllqOVYVmlfGiHzi4rbbQi+Zuuo3lRyPIptON4SjnOcm2Xm1FGl1WX0Y5CM7Tz/
	 h2UBc2IcZEimu+Dp7b/GZOpwCCJgl+9Bw5WPJraz88EZopdqa1Ift17ivs0PlGDl2DpdA
	 UCm4popU+2IOxKyU4uT5lHpp5vURJmWrpLkrbxkcC6ue0HXjo4bTrZkGjeYEChagD8UhP
	 jaFCsg2RXkapwDM30u3Hyha15HwsmzU7TTMQlNbawqefcugYapwX7G+B9LdeR7n5c3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=iLtufrIs;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B58606A31C;
	Mon, 30 Nov 2026 03:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B58606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=iLtufrIs
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU3KNlK43019648, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796008823; bh=f19uvZw0YkwfifsrMJbucHNRgmZGxoRh5yE7YHSrQU0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=iLtufrIspX2LRkukV+KBHLx8hfFxGrre9RwealVnPB3xdDelWW8BxkhpydTWWTZMe
	 tYEmTFXSFQWxQ+oWfb7SaV5KwI4mb3LgXqrYvGr9qZ3sINtrS1tgh5mmscU3jFz4tc
	 oXlIO/DqCN9sGnJ6+/vQYf6z967LRS7ix86OQSqbHPOM0wkXwBieO6T17c0v9xWJxn
	 iW1oGsP7w6OZqgqzZRMAHl0VSYa8z38NgugYaBs0PtfAyJO377cO/KZdwJ7HyRpdVA
	 nSLNj/8BO0Czt5i19Gmumg3jqwDOH+agVmCrkhvHCfc4/Z7uo3Xh5/B3KQ6q+1koo5
	 NS6IssPqoqRkg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU3KNlK43019648
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 11:20:23 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:20:23 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 11:20:22 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 11:20:22 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Ahmet Zeren <niko3x@proton.me>, "martin@rfdeck.de" <martin@rfdeck.de>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "Luka
 Gejak" <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries and
 bandwidth of injected frames
Thread-Topic: [PATCH RFT rtw-next v2 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
Thread-Index: AQHdfk25B6ewGEvUEUSxnJ2Up3ARJbdBgr2AgAA8iACAAZrspoACnCBA
Date: Mon, 30 Nov 2026 03:20:22 +0000
Message-ID: <ad2dab1f2ce44ffcabf9d5e831d47d73@realtek.com>
References: <20261127161943.Horde.JkGhYA0aQ3kFZkRWztLNi5H@mail.your-server.de>
 <semDCz-DacL4vKeB_8iKu6ZwI8pQDusEK2fvgerTJWRkQ1MAxvs0nX-lSJviX_LDplBuBKniLMaMy9FtGH2_EkckFD-LR2YY6pPSPwrTCk0=@proton.me>
 <20261128113304.Horde.AlVGhIssVk0T26G9XwXTpD-@mail.your-server.de>
 <VlXplLX5apZBM3LPGxqkM1o7u2AvhUYD8YHGKQVhZo2aZhE5oLqDDEAP1nheF3fmtNHE3TCLvFSMhnFddrGV7PBF2z9h_kXHMHxX0BlLyBA=@proton.me>
In-Reply-To: <VlXplLX5apZBM3LPGxqkM1o7u2AvhUYD8YHGKQVhZo2aZhE5oLqDDEAP1nheF3fmtNHE3TCLvFSMhnFddrGV7PBF2z9h_kXHMHxX0BlLyBA=@proton.me>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

QWhtZXQgWmVyZW4gPG5pa28zeEBwcm90b24ubWU+IHdyb3RlOg0KPiBQaW5nLUtlLCBkbyB5b3Ug
a25vdyB3aGV0aGVyIHRoZSA4ODEyQSBuZWVkcyBhIFZIVCByYXRlIElEIHRvIHNlbmQgVkhUDQo+
IE1DUzgvOSB3aGVuIHRoZSByYXRlIGlzIHNldCB3aXRoIFVTRV9SQVRFPw0KDQpJIHRoaW5rIHNv
LiBEb24ndCB0aGVzZSB3b3JrPw0KDQoJREVTQ19SQVRFVkhUMVNTX01DUzgJPSAweDM0LA0KCURF
U0NfUkFURVZIVDFTU19NQ1M5CT0gMHgzNSwNCg0KCURFU0NfUkFURVZIVDJTU19NQ1M4CT0gMHgz
ZSwNCglERVNDX1JBVEVWSFQyU1NfTUNTOQk9IDB4M2YsDQoNCkJ5IHRoZSB3YXksIHlvdSBjYW4g
dHJ5ICdmaXhfcmF0ZScgZW50cnkgaW4gZGVidWdmcyB0byBjaGVjayBpZiBpdCB3b3Jrcy4NCg0K
UGluZy1LZQ0KDQo=
