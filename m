Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298898;
	b=zj2V/F1kLxeyngVi8rYElIaXpP/PApyQQgSrPlxxXc2CaC1VxxvAFVdIaWHSj0IUmb5E
	 Y4f3p4WQrAhlgU4uwMM+Va8oQYu9BDDpK3EM9tqNHgfXLHyaOqUZykCd2/vh+Dnv29Ps/
	 E6jMDwHe5+errVzJzrG7et/Mx8tMiZMa0JsUBYtcWBHpdsIAXLtOcS9W5GQZkrWOIPOgV
	 GRtJP6qy50VDhwJH0DSCNjAEcbB/tnjMytfbbSkf8VwXLiOMa9vy8YPEutMmxT1TGg2Uc
	 FpYaQtj5pPcy4LVCXlyrD1j1o3CbK88QviVfFD3NxyUcQ1+nIJ32d3XyDWeTNKi82ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298898;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:From:To:Cc:Reply-To:
	 Message-ID:Subject:X-Mailer:MIME-Version:x-aliyun-im-through:
	 References:x-aliyun-mail-creator:In-Reply-To:x-aliyun-mailtrack:
	 Content-Type:Content-Transfer-Encoding;
	bh=OzuDCSgRhBUxzSNE/BStEgiyMvMAG1VMKMrqx43nlz0=;
	b=UI1t8Fyz5U4XGcESiwE+rQRcv1OOFULvPuMNnpq1DPCmUT46YKs9pIpozx7P5R9il3qx
	 lK+lFQAXfJzoo1mz14X6WUiFH+uqUJlo+FMJSdDvVsO/33MLVHsEtjHm8XNWkk5HwhLLi
	 UjaybRtomX+k3g+RC0o4TnNEn3WW/u3ec9L65+iN8OTCsqKgvAE6cByiE65EP5hUvJTRr
	 yank4o6YXLS1AJ8ppuU4T4A3MZOrgM49WtaaUjwLA8gUnmCCDLWUdM+SWIIK2bwX/nkw5
	 hdSw9E8bOzW2Ukr94ASKJdM4n9yfiYqLgoWkaoaPnjfPSToQtXkMyyBupTUBzQs7OQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nebula-matrix.com;
	spf=pass smtp.mailfrom=nebula-matrix.com;
	arc=none smtp.remote-ip=115.124.28.171
Received: from out28-171.mail.aliyun.com (out28-171.mail.aliyun.com [115.124.28.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E87606A32D;
	Thu,  3 Dec 2026 11:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nebula-matrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebula-matrix.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2012022|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00950221-0.00782736-0.98267;FP=3302153328544445121|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=illusion.wang@nebula-matrix.com;NM=1;PH=DW;RN=10;RT=10;SR=0;TI=W4_0.2.3_21280973_1796298680948_o7001c227k;
Received: from WS-web (Illusion.Wang@nebula-matrix.com[W4_0.2.3_21280973_1796298680948_o7001c227k] cluster:ay29) at Thu, 03 Dec 2026 19:54:42 +0800
Date: Thu, 03 Dec 2026 19:54:42 +0800
From: "Illusion Wang" <Illusion.Wang@nebula-matrix.com>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Dimon" <dimon.zhao@nebula-matrix.com>,
  "Alvin" <alvin.wang@nebula-matrix.com>,
  "Sam" <sam.chen@nebula-matrix.com>,
  "netdev" <netdev@vger.kernel.org>,
  "andrew+netdev" <andrew+netdev@lunn.ch>,
  "pabeni" <pabeni@redhat.com>,
  "edumazet" <edumazet@google.com>,
  "horms" <horms@kernel.org>,
  "open list" <linux-kernel@vger.kernel.org>
Reply-To: "Illusion Wang" <Illusion.Wang@nebula-matrix.com>
Message-ID: <b01d2162-003e-4498-9809-8c320db292e5.Illusion.Wang@nebula-matrix.com>
Subject: =?UTF-8?B?5Zue5aSN77yaW1BBVENIIHYzNCBuZXQtbmV4dCAwLzhdIG5ibCBkcml2ZXIgZm9yIE5lYnVs?=
  =?UTF-8?B?YW1hdHJpeCBOSUNz?=
X-Mailer: [Alimail-Mailagent revision 64][W4_0.2.3][null][Chrome]
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
x-aliyun-im-through: {"version":"v1.0"}
References: <20261112094925.6098-1-illusion.wang@nebula-matrix.com>,<20261119164212.1e0903e7@kernel.org>
x-aliyun-mail-creator: W4_0.2.3_null_EuMTW96aWxsYS81LjAgKFdpbmRvd3MgTlQgMTAuMDsgV2luNjQ7IHg2NCkgQXBwbGVXZWJLaXQvNTM3LjM2IChLSFRNTCwgbGlrZSBHZWNrbykgQ2hyb21lLzEzMy4wLjY5NDMuMTQyIFNhZmFyaS81MzcuMzYgZGluZ3RhbGstd2luLzEuMC4wIG53KDAuMTQuNykgRGluZ1RhbGsoOS4wLjItUmVsZWFzZS4yNjEwMDgwMDIpIE1vam8vMS4wLjAgTmF0aXZlIEFwcFR5cGUocmVsZWFzZSkgQ2hhbm5lbC8yMDEyMDAgQXJjaGl0ZWN0dXJlL3g4Nl82NCB3ZWJEdC9QQw==uL
In-Reply-To: <20261119164212.1e0903e7@kernel.org>
x-aliyun-mailtrack: {"foreign-track":"0"}
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64

Cj5PbiBUaHUsIDEyIE5vdiAyMDI2IDE3OjQ5OjEyICswODAwIGlsbHVzaW9uLndhbmcgd3JvdGU6
Cj4+IFRoaXMgc2VyaWVzIGNvbnRpbnVlcyBhbmQgcmVmaW5lcyB0aGUgcHJldmlvdXMgdjI4IE5C
TCBOSUMgZHJpdmVyIHBhdGNoCj4+IHNldCBmb3IgTmVidWxhLW1hdHJpeCBtMTgxMTAvbTE4MDAw
IChTTklDIHMxMDAwKSBFdGhlcm5ldCBhZGFwdGVycy4KCj5QbGVhc2Ugd2FpdCBmb3IgaHVtYW4g
cmV2aWV3IG9uIHYzNS4KPklmIHlvdSByZWFjaCB2NDAgd2Ugd2lsbCBhc2sgeW91IHRvIGdvIGF3
YXkgd2l0aCB0aGlzIGRyaXZlci4uCgpUaGFua3MgZm9yIHRoZSByZXBseSwgYW5kIG5vdGVkIG9u
IHRoZSB2NDAgcmVtYXJrIC0tIGZ1cnRoZXIgdmVyc2lvbnMgd2lsbApzdGF5IHNjb3BlZCB0byB0
aGUgcmV2aWV3IGNvbW1lbnRzLgoKV2Ugd291bGQgdmVyeSBtdWNoIGxpa2UgdG8gZ2V0IHRoaXMg
ZHJpdmVyIGludG8gbWFpbmxpbmUgYW5kIGFyZSBoYXBweSB0bwpkbyB3aGF0ZXZlciB3b3JrIHRo
YXQgcmVxdWlyZXMsIHNvIHBsZWFzZSBkbyBwb2ludCBvdXQgZWFybHkgaWYgYW55dGhpbmcKaW4g
dGhlIHNlcmllcyBzaG91bGQgYmUgcmV3b3JrZWQgb3IgZHJvcHBlZC4KCkxvb2tpbmcgZm9yd2Fy
ZCB0byB5b3VyIGNvbW1lbnRzIC0tIHRoYW5rcyBmb3IgeW91ciB0aW1lLgoKQmVzdCByZWdhcmRz
LApJbGx1c2lvbiBXYW5nCgoKCgo=
