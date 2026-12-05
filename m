Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434611;
	b=AP57sr0xl5ZZ7z8jb1elm63sqA+tFKvdsSsquvt9+X0XLff+Fp7eznawLWNV/GMZ2TGA
	 K4CLT0xOvZX/lOXmNjPGIkb9xb3hh8HMzXwjbVaI9MSabRJySObctR3OdtcoteFbyN0Ht
	 aOBz7WkVPhVU+nDBESn93lpxYVo7Wsu+XeESa1fG9y15lhtC5Ex731uATf6pwo4gyHFIZ
	 L8zxuwbLAX+5gxZK/tACXiGUUoM9KdpzX6/GVFcDp4kB5lkWdm3S5Lr3N68Fn5ns1v2UV
	 iLl7uWPBZ9QPNMiGKg70J0Vo+FbLb1BlHu4eqaDpCDEXkhP3PgF5nBsTpXsjuh/Dcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
	b=dgBxQwSJiuq+9mjKC4MK+k/ReudQRKgAy5cSeWjdaoW2IOqPoqi5WP9HUWMwbc8JArT+
	 APiqG9o69vJIs0XTLYo6MVtgGJ7vqKFbtfk4FVnMgfPCHxrvzhAk8eGql/J55vgsHlp/3
	 MbdWNfYrixXt/BpY11uKN3yaRX4VP1Y9mPqGizGmvIl7k8AZf64h3UfHtc02MH1jlDg6w
	 yQo+27SdMwrpnD3bTBWj2+HI+DHCS+O8EIgOWo+HtCwkiNLL/N7wmCBUdJdAy9gsaE5xd
	 EvC6gLkBvKiHG4pskyfvnqPvGvVB+kJsMIRVTJNxEa07Omk7fUWnbzno1Xdsa1qjSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9y3G+8v;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB73606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB73606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9y3G+8v
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05bc71e01so10710945ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434611; x=1797039411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
        b=p9y3G+8vV2PG8ptnYROl+ynvt+JhZVblWEAJpCFAiY4yCBf7iyFN4ZN3yuki5tGDY7
         bzbpaWuUdCFMBWM+eLF+1UxP/b1uzEDdVIiUs+rcxaDg6E9Mbnv2d1xpHFNTaFTURXCA
         tiEZzhTU4J5vvtjkVS7w52ylvkSLBBEoNAMUTD6rDOD0rdbkqrCAnvb4Xbmxj82IBRCR
         if6wUTsggop48okXRaBF82LYolO3jWoPrFr6uXX/vHKh4xlLEWCSWD8XxhBppdZHEtQo
         1GvF6GkiqsYBAnPJmrSX13KbxFFVD2UNUdq+FYM4IBGp9f+ye55iBJ2DEj3DDZRch+/x
         Gn+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434611; x=1797039411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iHXNd36C3Ua2f2bNZN8FnGjvNVcJ20OLQn8c5kp4p8=;
        b=U0B3zKvKk9e4asiwlRUztUMyoJp02XwZp2wumqn4M4+OAJEHI1xJAtvIdZpN3cQ80h
         I8mx47cyb5wUGx5qwwzoOIPAklRV035PJIgFG6I6jN3Vz2IRct+X290+rkuZx6321I6O
         WfM1hgDt9H6Bt3WFwBsbsFVhhcgoUzsuWV7/oOU/b1ecJut3vh0QpZEDn7e0S+VrjIO3
         WIDNsj4u8v1EVGY840sMCSIswfhC2SZfM/hlBAl68kHc26nzwiJPdXUXaGlj8tpDK7Cy
         OMcCOXWwxaFWdUCzB7IauRb08T5kCHp7aoAeebLpmb2TpChbIcrtPIsl+486SwvUtEDQ
         MoJg==
X-Forwarded-Encrypted: i=1; AL+hErHuczIr74cUdQ2TxLz8L8gJE5Or3HCJ7r5u0jkEnNfnSTBEcjKIzphCWprN8VJI48LU6ZaQBxjgAZZue5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nkslB0JKE5hPUx9XDiUQINZbKdkpV1Irs0OmmiNGCeNl9kCcq
	6s+OGP6Qnhx3hPFrY25cdm3wRUS1LPvn4ocSYnKoJvgw7xWmEptScCPS
X-Gm-Gg: AZFdTZepokEcIyy6CWo330LFHLRotG1QOUoM3aEYUl52t5HErXAsJtAg4pbHFpcYSpY
	6DCO0PBK0Utt0BnddUbS1EVnigZ72Dh6Qzb4djmJWH99zS1ijLeTf6d6FY/4g6AJJnDDP8nBH64
	dgkt5COBoHh/a2ROhs39lXX05T4OY+otD9peliVTWIFPKZBsDRQWaiY0QozkpD2xQXbEpxKX8Z5
	/xUyWkEr3S+HtcyCJAtO8NJz+1e8BBNTOCZeD53FiOCDCtqR9NyhIQeEWR1CJLxK/5txPLzvMdq
	pnBpd51M+aIm4y4FfWAoainWNRgHUdGbm9H7ZcmueeBId3RmepCBn8ycSjbJRlP30qVmpyHmLEr
	o6ZVN+f92NHh2tp3Poe1z14FSeG1ReUGit7na7y2sD5MM5HMPmw1h525AFLZFsktQ61fC8MrlKA
	9AzBH/mOXuKvVsHXGRfSCCCjcKvPIXPu/RoVW50GylL7pvTkfWCJcos4XyM63Qeevcr+EOKoC9v
	679pNQkvun5C93AQI7Gt8ALBOdztg9ZjsANpx83VfMpegjt/iikNkV/zf2KD6D0HJ+AEGUKUXpn
	Orrvyof0Rb8JNrKYrOvjV5ohyk/IqG46NQDmpEw99ud2YeP62qdZH7r4VjtSpyEyCyS/vD+3EHi
	wcGYZe3GmUb1DTOlghJXlKTAe3pbHyCV9pNQ=
X-Received: by 2002:a17:902:d504:b0:2df:4dc5:e12e with SMTP id d9443c01a7336-2f1ba173275mr32966085ad.27.1796434610555;
        Fri, 04 Dec 2026 17:36:50 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791ccd3sm20347595ad.36.2026.12.04.17.36.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:36:50 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	platform-driver-x86@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/3] usb: typec: ucsi: gaokun: Validate and defer port updates
Date: Sat,  5 Dec 2026 09:29:20 +0900
Message-ID: <20261205002923.1370-1-getfeus@gmail.com>
X-Mailer: git-send-email 2.49.1.windows.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGksCgpPbiB0aGUgSHVhd2VpIE1hdGVCb29rIEUgR28sIHRoZSBFQyBkZWxpdmVycyBjb25uZWN0
b3IgY2hhbmdlcyAoMHgyMSkKYW5kIFVTQiBwb3J0IHVwZGF0ZXMgKDB4MjIpIG9uIHRoZSBzYW1l
IHRocmVhZGVkIElSUS4gV2FpdGluZyBmb3IgdGhlClVTQiBldmVudCBpbnNpZGUgdGhlIGNvbm5l
Y3RvciBjYWxsYmFjayBob2xkcyB1cCBpdHMgZGVsaXZlcnkuIEEgZmFpbGVkCnJlYWQgb2YgdGhl
IEVDIHBvcnQgc3RhdHVzIChVQ1NJX1JFR19SRUFELCAweGQzKSBjYW4gYWxzbyB0cmlnZ2VyIGEg
UEFOCmFja25vd2xlZGdtZW50IGZvciBhbiB1cGRhdGUgdGhlIGRyaXZlciBuZXZlciByZWFkLgoK
VGhlIGZpcnN0IHBhdGNoIGdpdmVzIGdhb2t1bl91Y3NpX3JlZnJlc2goKSBkaXN0aW5jdCByZXN1
bHRzIGZvciBhbgp1cGRhdGVkIGNvbm5lY3RvciwgYW4gZW1wdHkgbWFzayBhbmQgYSByZWFkIGVy
cm9yLiBUaGUgc2Vjb25kIGNoZWNrcwp0aGUgcG9ydCBhZ2FpbnN0IHRoZSBhbGxvY2F0ZWQgYXJy
YXkgYW5kIHBhc3NlcyBhbiBleHBsaWNpdCBtYXNrIHRvCnRoZSBFQyBmb3IgYWNrbm93bGVkZ21l
bnQuIFRoZSB0aGlyZCBtb3ZlcyB0aGUgdHdvLXNlY29uZCBmYWxsYmFjayB0bwpwZXItY29ubmVj
dG9yIGRlbGF5ZWQgd29yayBzbyB0aGUgSVJRIHRocmVhZCBjYW4gaGFuZGxlIHRoZSBVU0IgZXZl
bnQuCgpDaGFuZ2VzIHNpbmNlIHY0IFsxXToKLSBTcGxpdCB0aGUgcmVmcmVzaCByZXR1cm4tdmFs
dWUgY29udmVyc2lvbiBhbmQgaXRzIGNhbGxlciBpbnRvIHBhdGNoIDEuCi0gSW5jbHVkZSA8bGlu
dXgvY29tcGlsZXIuaD4gZGlyZWN0bHkgZm9yIFJFQURfT05DRSgpIGluIHBhdGNoIDMuCi0gUmVn
ZW5lcmF0ZSB0aGUgc2VyaWVzIHdpdGggZ2l0IGZvcm1hdC1wYXRjaCBhbmQgcHJlcGFyZSB0aGUg
bWVzc2FnZXMKICB3aXRoIGdpdCBzZW5kLWVtYWlsLiBUaGUgdjQgbWVzc2FnZXMgb24gbGludXgt
dXNiIGhhZCBsaW5lIGJyZWFrcyBpbgogIHRoZWlyIGRpZmYgaGVhZGVycy4KClBhdGNoIDIgc3Vw
ZXJzZWRlcyB0aGUgUEFOIEFDSyBwYXRjaCAoMi8yKSBpbiB0aGUgZWFybGllciBwbGF0Zm9ybQpz
ZXJpZXMgWzJdLiBUaGUgc2hvcnQgSTJDIHRyYW5zZmVyIGZpeCAoMS8yKSBhcHBsaWVzIGluZGVw
ZW5kZW50bHkuCgpFYWNoIGNvbW1pdCBjcm9zcy1idWlsdCBhcyBhbiBhcm02NCBJbWFnZSBhbmQg
bW9kdWxlcy4gSG9zdCB0ZXN0cyB3aXRoCm1vY2sgSTJDIGV4ZXJjaXNlZCBFQyByZWFkIGVycm9y
cywgZW1wdHkgYW5kIG1hdGNoaW5nIHVwZGF0ZXMsIFBBTiBBQ0sKYnl0ZXMgYW5kIHBlci1jb25u
ZWN0b3IgZmFsbGJhY2tzLiBUaGUgZmluYWwgc2VyaWVzIGFsc28gcGFzc2VkIHdpdGgKdGhlIHNo
b3J0IEkyQyB0cmFuc2ZlciBmaXggYXBwbGllZC4gSGFyZHdhcmUgdGVzdGluZyBpcyBwZW5kaW5n
IGZvciB2NS4KCk9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBjaGFuZ2VzLCB0ZXN0aW5n
IGFuZCBkcmFmdGluZy4KClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL0NBK200S3JEPT1G
aHJtdFp0dStVOWJqUlgyeVN4Q1Z1M0M0M2VSYkhRMmE9NVJDMHZUZ0BtYWlsLmdtYWlsLmNvbS8K
WzJdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0ErbTRLckM0LW9Fa2cyXytfQj1rbjVPYnFB
ZDFaQitmK2hwZTUzQ21xeDQ3TEhuR0RRQG1haWwuZ21haWwuY29tLwoKVGhhbmtzLApMZWUgWW91
bmdqb29uCgpMZWUgWW91bmdqb29uICgzKToKICB1c2I6IHR5cGVjOiB1Y3NpOiBnYW9rdW46IFJl
dHVybiBjb25uZWN0b3IgbnVtYmVycyBmcm9tIHJlZnJlc2gKICB1c2I6IHR5cGVjOiB1Y3NpOiBn
YW9rdW46IFZhbGlkYXRlIHBvcnQgdXBkYXRlcyBiZWZvcmUgYWNrbm93bGVkZ2luZwogICAgdGhl
bQogIHVzYjogdHlwZWM6IHVjc2k6IGdhb2t1bjogRGVmZXIgbWlzc2luZyBVU0IgZXZlbnRzIHBl
ciBjb25uZWN0b3IKCiBkcml2ZXJzL3BsYXRmb3JtL2FybTY0L2h1YXdlaS1nYW9rdW4tZWMuYyAg
ICAgfCAgMTYgKy0tCiBkcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5j
ICAgfCAxMzYgKysrKysrKysrKystLS0tLS0tCiAuLi4vbGludXgvcGxhdGZvcm1fZGF0YS9odWF3
ZWktZ2Fva3VuLWVjLmggICAgfCAgIDQgKy0KIDMgZmlsZXMgY2hhbmdlZCwgOTAgaW5zZXJ0aW9u
cygrKSwgNjYgZGVsZXRpb25zKC0pCgoKYmFzZS1jb21taXQ6IDkzNTc4MjlhYzYwNGMyODUxMGI3
MWIxNTRjYjY2MzBhZjgxMjI2ZmYKLS0gCjIuNTMuMAoK
