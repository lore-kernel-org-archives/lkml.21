Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186413;
	b=iA2QGawixihebSaJzuN1Baji9+n+G3AQ2U+MI9JbkEnwhCxoIbokBuL3CRgXS6JZgT7Y
	 K2RLRYqICTbHxBCHOsqEP4zgv3xn+++G/MMNdIz6ydDj5OZ84P2ZWmMN6eMclWXUHDGUC
	 IEw/yMs0wZzR6VJ5+2xUHxdtqLxfIcwnzKdYhPK1JwYCVTFykmAEm1hWevsUTAeTy7hkm
	 nzS72FRK/88mUbQyx2wB035rrmUaVAKi9MxBgdG2WWfH8jRZIv7I6smflJfHKVbOOFjZi
	 kdfX6w+cUm1KyPxSmpM6NFcjdPrmadkTjNsGUOWYIJpoVnYd2zq2XFcT47sjZfBadFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186413;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=Zb/2C+XD6dqsJhbVZGphEjFF9HGhjdpOm+RHWhGD8VA=;
	b=DB+41/QDFlRS65mKVa+sYjgumFMtNgwEhOHwCqLDyykl+9wbzAq6+aVdB4BtqfOuvkKZ
	 66Qjv0/lUxFMMtdrOrZcFcfjwpXnohV9S8V8dVUFqH1uQLsF9CKovdm+FKkBPtGs6+8JH
	 dPEqEC+9ZVHyqTfL6VU7BMK5CElVHL8jEti+jek4hOA26zq5RA7vUcRV64QIgwc0q23oy
	 iinWtW639NNkyaVBB5uHaorbauQRnWij5s9w9iXl1nx4BuTbqMzxNXEvd9KJY8a7aj096
	 yF/iituCdHR6ZHbTc0dRK4NMVgV1zWFGfq5p4O2s2kivx+85FzTSzAasmJ9RelgVGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.161
Received: from sxb1nlsmtp02-02.prod.sxb1.secureserver.net (sxb1nlsmtp02-02.prod.sxb1.secureserver.net [92.204.71.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140E3606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id coGbxWXN6KRRWcoGcxeF2s; Sun, 13 Dec 2026 18:25:50 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=I8rw19gg c=1 sm=1 tr=0 ts=6b1ee32e
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=VwQbUJbxAAAA:8 a=-38Avk4fAAAA:8 a=EWZpLmXOoLH3w87rD7IA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id EBAF9DED;
	Sun, 13 Dec 2026 18:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797186349;
	bh=Zb/2C+XD6dqsJhbVZGphEjFF9HGhjdpOm+RHWhGD8VA=; h=From:To:Subject;
	b=ZyKIp1xx+IWzFuSucapw/OQl7CM0fUWe0Kd2eL9IxXRAhPCQ1z58rLc11kHDRIYmd
	 bxll1QxpkONzWFj7oExEMgQGw+o7DGFERSufgDOWiJtqe79v8ktXZje+BCe/+TIg+V
	 IcNDEfMFH026bIyK48xcR/OR58TRom6s6RCUEWzmIAIgqPqdoJ5Gyu+OXxVeqDQbke
	 qgsZ0Evza62xa3IwOffEeHMBkjoNComxZ9Z8INzawCR0J4RwcZC1iMOscRbHCOdADh
	 Yq6SU50CcRuf6Nl8s/DzyH2DkRAB33EUrHcjmIgH2c5CHHaGa6pTovAh5G8RvNrpAK
	 HQaA7JB7w3clw==
Authentication-Results: 64.189.205.92.host.secureserver.net;
	spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=mo-e15-eos.fritz.box
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
From: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
To: Michael McAllister <me@michaelmcallister.org>
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	brgl@kernel.org,
	enderaoelyther@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	markus.probst@posteo.de,
	mka@chromium.org,
	phone-devel@vger.kernel.org,
	quic_bgodavar@quicinc.com,
	shuai.zhang@oss.qualcomm.com,
	zhaojinming@uniontech.com
Subject: Re: [PATCH v4 0/4] Bluetooth: qca: Power off WCN3950 safely
Date: Sun, 13 Dec 2026 19:24:52 +0100
Message-ID: <20261213182514.1145238-1-mo@mowerk.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179571958163.81221.3368253997777320112.wcn3950-poweroff-v4-0@michaelmcallister.org>
References: <179484638195.54009.1916641645532262287.wcn3950-poweroff-v3-0@michaelmcallister.org> <hvwqozj3r7n7igxw5qogu7xxya4fkhqanb334sroj37ufzdizu@qarvtlkkulmj> <179571958163.81221.3368253997777320112.wcn3950-poweroff-v4-0@michaelmcallister.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfHJkcBdvR3DPmYDFqR/R6nrTryWTIwaSM82M0DjVl3P+LgSBA2TXosHIIE1qnNCUIM1ydeaJeqkdXs7R6FVXzpA5NqKdTRgmeLeqQEGb/Nz4W2ZFqqje
 19e+B3ravmxEK34ptgSGjvzXvTp0cJBxIhAdt8ZyuXSPUG9SjSmWJbxXj/lfZ6pRuWBjlxAVq8qhE+keXOpuVQBDzXmSok0YGQDlg3FPujDo4Y8idN9mRxYy
 QAih8Q6pnnU8cwoX4rBpBckvRnzTXmbn2CKV5SoHSBJI5gEeTCGLTzrULEHEnvXjqMhATjDK0DuDVqQwcTFkWLiHwPHSUxPBXujWyvVfBq6mU3/aPjzSRSBI
 tC74H5qFmeWuL6GXN5L2uS/pxhWHZmjJppYLA9tDDskwmMEQKhuY7Z26DeOjGwQoq0seolO1ldSDFor26eFRMKv9yTgLCDdXIHFlUQW3SynvA9+aw73lipqO
 9EFhBN1f2ymPlez+Bdhr85k8eGZ5fGeso+xR7ohSJmgfnWCOKJbSFXhXq9he9bLwIzxK//kH5uUiKCy8B/P4wEU5MH/8TGFqGvzJa93ezC/yWEWfbSS3cQGF
 E4Ig6pycDzD9U+dOtFXaEaGCLcsHG0Qe5elVr3GxN/cimw/F2ow49U+6gI3RtwNE8P2WuJ1zjhZG0CzPOogge019YgTZED8++sFPUQbX1RCZZ+xww/6Tgbx+
 11J8V3nV1zM=

On Thu, 26 Nov 2026 18:59:41 +0000, Michael McAllister wrote:
> Bluetooth: qca: Power off WCN3950 safely

Tested on a F(x)tec Pro1-X (WCN3950), backported to v7.4-rc5: vddio
drops on every power-off, 20 of 20 Bluetooth off/on cycles OK.

The retried firmware download is probably the late baudrate vendor
event, fixed for the WCN3950 by
https://lore.kernel.org/all/20261212220803.571116-1-mo@mowerk.net/

Tested-by: Timo Könnecke <mo@mowerk.net> # F(x)tec Pro1-X (SM6115/WCN3950)
