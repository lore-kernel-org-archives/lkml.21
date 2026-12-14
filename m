Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211270;
	b=Qk9EIsW44szdUqukkWedv9x07Bzcm3x2t/cHPhMNHFVBezHAd/5Dk0Qv8YWdz77+XEtK
	 RL8UDpuo/xyCbZLftzIzqWZObjNlZ/IkyEooyzMZPOWMaILlOlDDXx6RRDeCxk89QYGUo
	 tXPdvHFWn853T8p5tWGjc77VFQSMXCSCbipO/xmaUb/U7zLhzcVzWEerjIl+EPC8QHIgt
	 XlSPdrL0MTzqze3rtcH/ca+JHyLtzn7Zj29ZWwEeViZLt16uOE6iAS9EU0Me9Uv7/IBgA
	 oy5IDJiO053hwaTvdHsgEO8NKhpgif8anRozKdar+xSK/BsvDLQ+umkQ3qj22NY3xQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+uKKN/yh2TcJAgunWOjVSKmW9ByiCUx7lkaIykEztY8=;
	b=B08lMtxIurFUNWVdd3aarSb3hqsS7dV/xtRhZsxxB9AF/qga6NIuRCnVGiQMql9K518j
	 vYXFoiCWaHvwOtuYFV0EWQpKU5pBLElZOSYQ3ahNzq1bnrMXO/jquUfJ6e4EV3zdwAv6o
	 qDoFDEqzwrYqsE36AotSb6RwOaHAW5sizySUaiekmOsrdzUxpsZ66m8VrAJA87CjsHGRY
	 gDdfHvNy8FdWmMbYjLBfCrd5yjZSBUfu6dn6bLwb5/LIqtFv7vRvs+GXSWfpZFoY+JgPe
	 8wGWd+C+SXq+OxeAZBNBV1euwCHDq/1e//8wtLFF4U8IQiBuzy2ZZp4KlZdvRVpj2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPSumNHt;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC40606A6A6
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC40606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPSumNHt
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b586179dso368205a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211269; x=1797816069; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uKKN/yh2TcJAgunWOjVSKmW9ByiCUx7lkaIykEztY8=;
        b=JPSumNHtO65S2foayu/oUL2mXLTZQ3kLnawavYvdLgtd0P6icPNFGoLfVNl+ND4ywc
         Y4E/++gyY4kqkI98D9YUaUqYCM+QLScTViBi4nXm2ZLAZwYAwaBA+DUtaQ7VVngsafU/
         9jEnP1bV9sopfXOeJEtpGJrnjNwnoneKok+dD3cGfgexBYPZtVVSLz7qB3Xk9iD6QFg0
         NZC/1JsTSxGO/ITr4257ilWO+dhMKeBuyApUeUr8tVZ9l0sC5D2S0507TSLAg7YPOujI
         6iUt/shSayhV/tzv6jM5x5/LRGUGTFvsdiY1WuKM/UytzXy5FuiLmwk7jOIn+mwTSB4s
         J3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211269; x=1797816069;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uKKN/yh2TcJAgunWOjVSKmW9ByiCUx7lkaIykEztY8=;
        b=tpRb9zJyULCsvtARBP4c36LpmprfObpiSjJVE7pIG3f+AeTF3x4Ccjk5qqtLTOXg7i
         QWPnybAIUlTDsD2FFFPbaZQXGMj2q+gNJ23x9bARy7apKhtqStl5t+duGtPkT66eMCt1
         Qe9CYANrqcbEPORXCPWllW92qIwN2MRPYL4VqxQsDaLyhWLnfE+lpnJ6OkszBhZPhKK6
         7etWgz5RYzKeiiF+Rf960yyNakhebOcqNLSCc/FOapDdlHxVg1vnLKtMKUmU8K8A7p2b
         8gWB7vsT42LyTZhDm9JPbMlpP43BNKPmQgjAes04ybYE2wAzMwN5YiLZfxgf+BbX2RGc
         M6Qw==
X-Forwarded-Encrypted: i=1; AL+hErGt+e3qcuMtRgl9RU5E+hcZeN8O83C5q7vjpWmjBzihVKHb507FMIhkL7fYLvIw0UyNQcjQsgHtE5sVILo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKNbFvXKWIKrnoOozMbugLFOP93RkqJa4H1+nf2AQ5hDOdQdyi
	JmKhkUrjeWSdXNBNrtQP53XcF0CgPQWgaU1Pd9m0KuXFgp5GRq8fRbq9
X-Gm-Gg: AZFdTZdwzP28foUdesGAUtvVERKw98NEtQPpbUQRjncnSVLM/ABUYm1r2V0zrCvF6oe
	T9U/C1QOO/YZL41t8Y1PXhpd9ir3MIbzMEWibR3CWTsfoG0YhbXsNB4VR5LOT+WFxlltTBCBG1j
	Q17LmuV8KrH/MmLPPclf79u6wx+7bQE5UajO94kyjU2if3KcSa1+L080pclDw8YU1Z14iuAdBX3
	fjGfKf9mozrRM/5yR+2twkehZvU3c/C1eDKpNM+v1FveIKHms7H3jnLehxjG5LYh4XKVnAVKCVV
	F8CR83sXWP9mpvuWCw5n9kZ1fem3YsbuZ84RhIFTxVcAavWZkv8m9qtSnO8RM5HiGivGq3NYEk2
	5FUVz+h5wpv9iND9MEqXmyTvxvqRn7PVjm1PAL0SOoOO3IWD+sZWWJvWzsxrf3ucIa+y2gRmP94
	s5UcJLM2lKtobT4pYjGi6LUC48Kg73G8uofrH0qHg0UeuSg4XbQzvOUdZZOLwVoPw/dF2nY/ExP
	HIvfoFXkf1Fdd9GWldx/h6mciN9WNTgoh4TGDeBLuLUs8nIxObuzZOTXHHJ1R93CKPcHWTcz8IO
	DPJJzY6+lFo2cxcffCchYyVCXNMziwaNrit9qE3myi2ZwZhb0NvEUvtvynEwMwL/hgF62uiquqj
	JQejwiyTdsKmfEUKK+j/kp/inb/jVmHH0VSM=
X-Received: by 2002:a17:90b:4d02:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b8dcda58a6mr3328541a91.7.1797211268971;
        Sun, 13 Dec 2026 17:21:08 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm2060593b3a.37.2026.12.13.17.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:08 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH v3 1/2] usb: typec: ucsi: gaokun: Forward HPD low on physical detach
Date: Mon, 14 Dec 2026 09:59:49 +0900
Message-ID: <179720998845.513.5825495359366609789.gaokun-hpd-v3-1@gmail.com>
In-Reply-To: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
References: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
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
ZWQtb2ZmLWJ5OiBMZWUgWW91bmdqb29uIDxnZXRmZXVzQGdtYWlsLmNvbT4KLS0tCk5vIGNvZGUg
Y2hhbmdlIHNpbmNlIHYyLiBUaGlzIGlzIHRoZSBpbmRlcGVuZGVudGx5IGFwcGxpY2FibGUgZml4
LgoKT24gdGhlIE1hdGVCb29rIEUgR28sIHVucGx1Z2dpbmcgdGhlIFVTQi1DIGVuZCBnYXZlIDAy
IDAwIGluIHRoZQpyaWdodCBwb3J0J3MgMHhkMyBkYXRhLiBXaXRob3V0IHRoZSBmaXgsIERSTSBz
dGlsbCByZXBvcnRlZCBhCmNvbm5lY3RlZCBkaXNwbGF5IHdpdGggYSAyNTYtYnl0ZSBFRElEIGFi
b3V0IDQyIHNlY29uZHMgbGF0ZXIuCldpdGggdGhlIGZpeCwgdGhlIGJyaWRnZSBzYXcgb25lIGxv
dywgdGhlIEVESUQgY2xlYXJlZCBhbmQgdGhlCmxpbmsgY2xvY2sgc3RvcHBlZCBpbiBib3RoIHBs
dWcgb3JpZW50YXRpb25zLiBUaGUgZml4ZWQga2VybmVsCmFsc28gaW5jbHVkZWQgYSBzZXBhcmF0
ZSBvcmllbnRhdGlvbiBjaGFuZ2UuCgpPcGVuQUkgQ29kZXggYXNzaXN0ZWQgd2l0aCBjb2RlLCB0
ZXN0aW5nLCBsb2cgYW5hbHlzaXMgYW5kIHdyaXRpbmcuCgogZHJpdmVycy91c2IvdHlwZWMvdWNz
aS91Y3NpX2h1YXdlaV9nYW9rdW4uYyB8IDEwICsrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA4
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2Iv
dHlwZWMvdWNzaS91Y3NpX2h1YXdlaV9nYW9rdW4uYyBiL2RyaXZlcnMvdXNiL3R5cGVjL3Vjc2kv
dWNzaV9odWF3ZWlfZ2Fva3VuLmMKaW5kZXggNmE5ZDUwYzFjMTFmYmIxNmQxZTM2ZjA2M2QyZTU4
NTdmMDQzMTQwZi4uMWZlM2ExOGE1MzExZWFkNzExODUzNTMxYzdkMGEzOGQ1ZWY0YjA3MCAxMDA2
NDQKLS0tIGEvZHJpdmVycy91c2IvdHlwZWMvdWNzaS91Y3NpX2h1YXdlaV9nYW9rdW4uYworKysg
Yi9kcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5jCkBAIC0xMDMsNiAr
MTAzLDcgQEAgc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgewogCXUxNiBzdmlkOwogCXU4IGhwZF9z
dGF0ZTsKIAl1OCBocGRfaXJxOworCWJvb2wgaHBkX2Nvbm5lY3RlZDsKIH07CiAKIHN0cnVjdCBn
YW9rdW5fdWNzaSB7CkBAIC0zMjYsMTIgKzMyNywxNyBAQCBzdGF0aWMgdm9pZCBnYW9rdW5fdWNz
aV9oYW5kbGVfdXNiX21vZGUoc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgKnBvcnQpCiAJaWYgKHJl
dCkKIAkJZGV2X2Vycih1ZWMtPmRldiwgImZhaWxlZCB0byBzZXQgbXV4ICVkXG4iLCByZXQpOwog
Ci0JLyogVUNTSSBjYWxsYmFjayAuY29ubmVjdG9yX3N0YXR1cygpIGhhdmUgc2V0IG9yaWVudGF0
aW9uICovCi0JaWYgKHBvcnQtPmJyaWRnZSAmJiBwb3J0LT5zdmlkID09IFVTQl9UWVBFQ19EUF9T
SUQpCisJLyogQSBwaHlzaWNhbCBkZXRhY2ggY2FuIGNsZWFyIHRoZSBEUCBTVklEIHRvZ2V0aGVy
IHdpdGggSFBELiAqLworCWlmIChwb3J0LT5icmlkZ2UgJiYKKwkgICAgKHBvcnQtPnN2aWQgPT0g
VVNCX1RZUEVDX0RQX1NJRCB8fAorCSAgICAgKHBvcnQtPmhwZF9jb25uZWN0ZWQgJiYgcG9ydC0+
Y2N4ID09IFVTQkNfQ0NYX05PTkUgJiYKKwkgICAgICBwb3J0LT5tdXggPT0gVVNCQ19NVVhfTk9O
RSAmJiAhcG9ydC0+aHBkX3N0YXRlKSkpIHsKKwkJcG9ydC0+aHBkX2Nvbm5lY3RlZCA9IHBvcnQt
PmhwZF9zdGF0ZTsKIAkJZHJtX2F1eF9ocGRfYnJpZGdlX25vdGlmeSgmcG9ydC0+YnJpZGdlLT5k
ZXYsCiAJCQkJCSAgcG9ydC0+aHBkX3N0YXRlID8KIAkJCQkJICBjb25uZWN0b3Jfc3RhdHVzX2Nv
bm5lY3RlZCA6CiAJCQkJCSAgY29ubmVjdG9yX3N0YXR1c19kaXNjb25uZWN0ZWQpOworCX0KIAog
CWdhb2t1bl9lY191Y3NpX3dyaXRlX3Bhbl9hY2sodWVjLT5lYywgQklUKGlkeCkpOwogfQo=
