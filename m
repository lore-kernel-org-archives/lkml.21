Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159659;
	b=y0pbxF+JQ6w53gsjArwENiJWBAcZVQzvlHkNg7WlA3mP208Ulwy3bG0Qv/OTLAUjTHz+
	 Gj0JYVyrtyHGV5eA8Xb2km1s9NSF2niAeHplQl/jayjrdhCKFfTISSa9yChSe6QKbhhgX
	 r3tXpSte4no4y9xF7vY376yqsvAghLxbLdDww+pf1S+QcxkwE/0JUouWF7NH9U7+Bbp9X
	 BC6cHhZQBu9Yux8xUpLdcNCqBpiJ5ez2/PVeCOdZPjgyjAbgHnGxMcGan4xpqxVhqHEvv
	 CZ3yTt+1uORVunfsduWUmG+YXeN4Kl94gtI/sYPZoX5e73Xz8v9IpFF58f7vwzAdAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EQSG2fp4QjLAgsTk1lEkJJ4bw+iqsrzy9HTcYnLQU0Y=;
	b=EF1QRA26dCGmybXnjp/vKZmWHjxmKy7ha/Trnj/CjjWIKYuO9aN6Pg5jIZgMyiDOULT/
	 sld88aMeVl6Nkvh1YDHlvTZHJdr0L4W0ejvU+dXJLOsoOu9YRDiCdhJDFTWSRwfdoXSHa
	 o4zusk2/hEsigEAqU7Mf75mknsmXm4nVQxbv4dzUKvZr/Xx33ArLHskgPU0mn/MDo7CPt
	 vA5N6x6hzpTQNvnkjnzJi+q8osQAoU2p/FsasFS1lxpCK92k1rA3K27O1oelAf2ksJmyU
	 sgTrlmd7f3X48wXRHa19H2prcJW0igj0sRRENAX+V66h6h4rJLw9Qo1UFbfSh/s5H2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SU1kHCJG;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117CE606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SU1kHCJG
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49818eafcso8145305ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159658; x=1797764458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EQSG2fp4QjLAgsTk1lEkJJ4bw+iqsrzy9HTcYnLQU0Y=;
        b=SU1kHCJGHILZa/aFOCWfTLfTpY9r44Jngk97QkavAmWdgndOkUmzHM+flztgfDaf8G
         k353zdRCXX1LNXb2Mbzt6HUpPCC7bxjxMsPNkoD/st1VTdb7cGvMRKLVs4/onFrPiOiG
         QnwA1uIZUsPD3bGo3CmyLULvnDILt3GHsK8zURE7yWGh5mRxWVwFO2T+41jtNzYRC+Bo
         jyof57I8WqQL8lcUlWTlKqpFgHfwek1FfmsuuONpJMEntDgabQV+ub9+DwQm2WP/tkkG
         8/9SgWnxBb28vwmMEkap2S2XRvIxK9GTzVAf4lOAQd378hjOe/3QqGJ8tMWZwKuT0KQq
         Hp+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159658; x=1797764458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQSG2fp4QjLAgsTk1lEkJJ4bw+iqsrzy9HTcYnLQU0Y=;
        b=KmdegXZ7KTvIyH8oM0FBGql8Zm4fOcWBXz+EHfwvtTSZtISmZLbGIdJPK6Pcx6c+bl
         XS1eNLq1MS/iMbSiIxSBaPJVpLasx6sSvopMzsjgF/Ddcv1g+jcrjo+4Yqrotp9AIreC
         CdxBzuU/LWj5vp7y3w+uTAXRfV6ZRu06iy0lFazAS8ZonCFNSFyyQnfq8kkVlxmepm18
         5sw7k7WynnknSdpFc0qLTzg582eCur1QkFow6dCeG81wdr0fBlkKydIWsQ0QjOaQq0kU
         UlkWWWZWQ4yrkjb0VrzGILV9CeAyIKwe+5LsjrTBJ1J70R1VReMF3s3GOuHfoIqhjYjK
         5iZQ==
X-Forwarded-Encrypted: i=1; AL+hErFM6kjSQJ7sORTVHKij5Mww/F1GXLdZrzpJLb5kyLaHwhuDR1n88bT/qVWkIBq/H1eR6YySJ5Yo7F+WzU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz3E2Rm6pL+bUCbAqJkI+xkj49bFWA4qxmaiiiUAvpWAboXpYk
	6jeSFmeOjxvE9Y8L6jmnZSBhz6mRTKCKe85oxaUxIXXCRYdgYJpmTFzLXO3+qMuWZx0=
X-Gm-Gg: AZFdTZf3jiq9GVl0LNCcb9Fa/qlX/Nv/n5lZe16TNK2FKWE2MwbwG2IBzM1D171N8UQ
	H4gRspfz/TvdXEbXKAnygJaWMADII/xkQPL3Mdn42YMnjbv1b6z0oaO5wjdflTQRKC1H26hDKsg
	xbvZMFa/nAWWHkhzMZQX9kYKSlA3W2wxoU+aUsw+Ym+lQr94jpg7lpGfwt+jXCrdaTx/jST3i3q
	RfdFu9QSB9Dy1afh8hrly5i7RGnFNPBqKn5EByMk02v++1o2d5323mSk+drg1jE3+yKJrBfaB9X
	cr2yVWbeEt1IhKILIV6GichCINGqbsX/QXTfr5tfsfA4M/YuTKDPbAHnLtdQlqh7ySbuAFH41tA
	RV62t8JznpYS2SbogRKGNG1mLXoaEKs/wN84z56yag/N4yZKzg6iSoxH+mTi0fDMyYpqyxn8a/I
	dMgdWsQL6ma/nmGFMo8Ath+fYp3wGVYxjGtO/rkgCQdUIRBMlT4Jk+mB4skxR6Uy7UckaraCQuA
	U9CSFpH0OQBf1Ee5id4e2TrmAkryPvAhEbiz2JC01ROqAMGn0zV725aXT9HLbUN10QoPGQm5b91
	f45ZlNj6GQNwz3rtAgHPMuqcKuSrADPlDmrL19GA1chxEagbrk9uPNe5NUbid57aTWfBYzovRVG
	8qPD9mKxUYjunn9sEiIRqgRfpUg3fEH/17oo=
X-Received: by 2002:a17:902:ce81:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f4a92b714amr24122615ad.25.1797159658249;
        Sun, 13 Dec 2026 03:00:58 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d56sm17005285ad.13.2026.12.13.03.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:00:57 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: typec: ucsi: gaokun: Forward HPD low on physical detach
Date: Sun, 13 Dec 2026 17:53:21 +0900
Message-ID: <20261213085321.1636-1-getfeus@gmail.com>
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

VW5wbHVnZ2luZyBhIFVTQi1DIHRvIERpc3BsYXlQb3J0IGNhYmxlIG9uIHRoZSBIdWF3ZWkgTWF0
ZUJvb2sgRSBHbwpjYW4gbGVhdmUgRFJNIHJlcG9ydGluZyBhIGNvbm5lY3RlZCBkaXNwbGF5IHdp
dGggaXRzIG9sZCBFRElEIGV2ZW4KYWZ0ZXIgdGhlIFR5cGUtQyBwYXJ0bmVyIGhhcyBnb25lIGF3
YXkuCgpUaGUgZW1iZWRkZWQgY29udHJvbGxlciBjYW4gcmVwb3J0IG5vIENDIG9yaWVudGF0aW9u
LCBubyBtdXggYW5kIEhQRApsb3cgaW4gYSBzaW5nbGUgdXBkYXRlLiBnYW9rdW5fdWNzaV9wb3J0
X3VwZGF0ZSgpIHRoZW4gY2xlYXJzIHRoZSBTVklECmJlZm9yZSBnYW9rdW5fdWNzaV9oYW5kbGVf
dXNiX21vZGUoKSBjaGVja3MgaXQuIFRoZSBEUC1vbmx5IGNoZWNrCnRoZXJlZm9yZSBkcm9wcyB0
aGUgZGlzY29ubmVjdCBub3RpZmljYXRpb24uCgpSZW1lbWJlciB0aGUgbGFzdCBIUEQgbGV2ZWwg
cmVwb3J0ZWQgdG8gZWFjaCBicmlkZ2UuIElmIGl0IHdhcyBoaWdoLAphbHNvIHJlcG9ydCBsb3cg
d2hlbiB0aGUgc2FtZSBwb3J0IHJlcG9ydHMgYSBwaHlzaWNhbCBkZXRhY2ggd2l0aCBubwpDQyBv
cmllbnRhdGlvbiBhbmQgbm8gbXV4LiBUaGlzIGF2b2lkcyBhIHNlY29uZCBkaXNjb25uZWN0IGlm
IHRoZQpicmlkZ2UgYWxyZWFkeSByZWNlaXZlZCBIUEQgbG93IHdoaWxlIERQIHdhcyBzdGlsbCBz
ZWxlY3RlZC4KCkZpeGVzOiAxYzJiNjZhN2Q3MjUgKCJ1c2I6IHVjc2k6IGh1YXdlaV9nYW9rdW46
IHN1cHBvcnQgbW9kZSBzd2l0Y2hpbmciKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWdu
ZWQtb2ZmLWJ5OiBMZWUgWW91bmdqb29uIDxnZXRmZXVzQGdtYWlsLmNvbT4KLS0tCkNoYW5nZXMg
c2luY2UgdjEgWzFdCi0gUmVzZW5kIHBhdGNoIDEvMiBvbiBpdHMgb3duIGFnYWluc3QgdXNiLXRl
c3RpbmcuIFRoZSBmaXggaXMgdW5jaGFuZ2VkLgogIFRoZSBvcmllbnRhdGlvbiBjaGFuZ2UgaW4g
djEgMi8yIG5lZWRzIHNlcGFyYXRlIHRlc3RpbmcuCi0gQWRkIHRoZSBoYXJkd2FyZSByZXN1bHRz
IGFuZCBjb3B5IHN0YWJsZS4KCk9uIHVucGx1ZywgdGhlIHR3byBzdGF0dXMgYnl0ZXMgZm9yIHRo
ZSByaWdodCBwb3J0IGluIHRoZSBFQydzIDB4ZDMKcmVzcG9uc2Ugd2VyZSAwMiAwMC4gV2l0aG91
dCB0aGUgZml4LCB0aGUgYnJpZGdlIHNhdyBubyBIUEQgbG93IGFuZApEUk0gc3RpbGwgcmVwb3J0
ZWQgdGhlIGRpc3BsYXkgYXMgY29ubmVjdGVkIHdpdGggYSAyNTYtYnl0ZSBFRElECmFib3V0IDQy
IHNlY29uZHMgbGF0ZXIuCgpXaXRoIHRoZSBmaXgsIGVhY2ggdW5wbHVnIHByb2R1Y2VkIG9uZSBI
UEQgbG93LiBUaGUgRURJRCBjbGVhcmVkLAp0aGUgb3V0cHV0IHdhcyBkaXNhYmxlZCBhbmQgdGhl
IERQIGxpbmsgY2xvY2sgc3RvcHBlZCBpbiBib3RoIHBsdWcKb3JpZW50YXRpb25zLiBUaGUgbW9u
aXRvciBhbHNvIHdvcmtlZCBhZnRlciByZXZlcnNpbmcgdGhlIHBsdWcuCgpCb3RoIHJ1bnMgdXNl
ZCBpbnN0cnVtZW50ZWQgNy4zLjQga2VybmVscyB3aXRoIHRoZSBHYW9rdW4gcG9ydC11cGRhdGUK
Y2hhbmdlcyBmcm9tIHVzYi10ZXN0aW5nLiBUaGUgZml4ZWQgYnVpbGQgYWxzbyBpbmNsdWRlZCB0
aGUgc2VwYXJhdGUKb3JpZW50YXRpb24gY2hhbmdlLiBJdHMgc3dpdGNoIHJlcXVlc3RzIG1hdGNo
ZWQgdGhlIG9yaWVudGF0aW9uCmFscmVhZHkgc2V0IGJ5IHRoZSBjb25uZWN0b3IgY2FsbGJhY2su
IEkgdGVzdGVkIHRoZSBkZXRhY2ggZml4IGFsb25lCmJ5IHJlcGxheWluZyBwb3J0IHVwZGF0ZXMg
d2l0aCBtb2NrZWQgaGFyZHdhcmUgYW5kIGNyb3NzLWJ1aWx0IHRoZQphcm02NCBJbWFnZSBhbmQg
bW9kdWxlcyBvbiB1c2ItdGVzdGluZy4KCk9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBj
b2RlLCBsb2cgYW5hbHlzaXMsIHRlc3RzIGFuZCB3cml0ZS11cC4KClsxXSBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9yL0NBK200S3JDdHZOZHo4bzBhYmpLT05iMFlzNzhWUGs1NGVnekNEeWRwdmd5
WnMwcFd1UUBtYWlsLmdtYWlsLmNvbS8KCiBkcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVh
d2VpX2dhb2t1bi5jIHwgMTAgKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi90eXBlYy91Y3Np
L3Vjc2lfaHVhd2VpX2dhb2t1bi5jIGIvZHJpdmVycy91c2IvdHlwZWMvdWNzaS91Y3NpX2h1YXdl
aV9nYW9rdW4uYwppbmRleCA2YTlkNTBjMWMxLi4xZmUzYTE4YTUzIDEwMDY0NAotLS0gYS9kcml2
ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5jCisrKyBiL2RyaXZlcnMvdXNi
L3R5cGVjL3Vjc2kvdWNzaV9odWF3ZWlfZ2Fva3VuLmMKQEAgLTEwNSwyICsxMDUsMyBAQCBzdHJ1
Y3QgZ2Fva3VuX3Vjc2lfcG9ydCB7CiAJdTggaHBkX2lycTsKKwlib29sIGhwZF9jb25uZWN0ZWQ7
CiB9OwpAQCAtMzI4LDggKzMyOSwxMyBAQCBzdGF0aWMgdm9pZCBnYW9rdW5fdWNzaV9oYW5kbGVf
dXNiX21vZGUoc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgKnBvcnQpCiAKLQkvKiBVQ1NJIGNhbGxi
YWNrIC5jb25uZWN0b3Jfc3RhdHVzKCkgaGF2ZSBzZXQgb3JpZW50YXRpb24gKi8KLQlpZiAocG9y
dC0+YnJpZGdlICYmIHBvcnQtPnN2aWQgPT0gVVNCX1RZUEVDX0RQX1NJRCkKKwkvKiBBIHBoeXNp
Y2FsIGRldGFjaCBjYW4gY2xlYXIgdGhlIERQIFNWSUQgdG9nZXRoZXIgd2l0aCBIUEQuICovCisJ
aWYgKHBvcnQtPmJyaWRnZSAmJgorCSAgICAocG9ydC0+c3ZpZCA9PSBVU0JfVFlQRUNfRFBfU0lE
IHx8CisJICAgICAocG9ydC0+aHBkX2Nvbm5lY3RlZCAmJiBwb3J0LT5jY3ggPT0gVVNCQ19DQ1hf
Tk9ORSAmJgorCSAgICAgIHBvcnQtPm11eCA9PSBVU0JDX01VWF9OT05FICYmICFwb3J0LT5ocGRf
c3RhdGUpKSkgeworCQlwb3J0LT5ocGRfY29ubmVjdGVkID0gcG9ydC0+aHBkX3N0YXRlOwogCQlk
cm1fYXV4X2hwZF9icmlkZ2Vfbm90aWZ5KCZwb3J0LT5icmlkZ2UtPmRldiwKIAkJCQkJICBwb3J0
LT5ocGRfc3RhdGUgPwogCQkJCQkgIGNvbm5lY3Rvcl9zdGF0dXNfY29ubmVjdGVkIDoKIAkJCQkJ
ICBjb25uZWN0b3Jfc3RhdHVzX2Rpc2Nvbm5lY3RlZCk7CisJfQogCgpiYXNlLWNvbW1pdDogMDdj
MjUwNDNiMjMzODM0ZWUwYzQwN2Y0MTg3NTE2MWY0ZmVhMWJiNgo=
