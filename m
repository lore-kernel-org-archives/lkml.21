Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486342;
	b=bC6Yodeqq++JTgvCog8pfx9F3hFZeHdrtH1okDZlJjBFtw3KSr4p1yjjfkTZu9GLasGR
	 Q9E2onNcmT7XaPk/oJa9z+nkbQAmgV+RXPyHz/pyg8bt3pesHFFGP2YM9g9QDESv4vhDU
	 dZ3NlbzZQ5mQbDT7dupGu0CHnzJLdSkbUL5KzFFKfLArYaDvQcgFkhSQHwrPE101EyPmX
	 vooL5Oh0RaKK0Tfq8vlTRHVGiV6sx/tX1bs7uultXkUg8PAnObfVLnR0496VKGTcdXFsz
	 BtNnRomb3i0mz5nRI9zgC7frnM34R3gzff1xB9PbMK2DNXv9gkJOivPzJg3I8LnSwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486342;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=7eiq8hgJpQgShiicvJNGopAP8fnWf29xYGrj02v0idM=;
	b=JY6oJTUyOFCXjmkSlaERcCvjT0JYHGaqqP7pviG9O5frJxv8HLP6qq6axQbzfH+s+12N
	 HY9vanYpyq3IWI2hJxhgb84wLRnYJVTtRmckuAoSnHiGRB2cG/lKo+G6SD0gCPvHe6YQG
	 G9O0OEb07TDZ17yd/yoLPkklfVLzNzEqvvQma3HTWdNRSLc/sqsaJO2HgqjfsGHxkpZM6
	 OxdQScLG2JbdRS6Ye8XtsECkzkEHgqFgJ1xn1g7YSm61MmXeMA9xpjUpOu+Zt9quULZOU
	 Mw8ZeGGyE7OiXJsR4QBj1mHA/hu1KVSXcd3KiKR58YOupNwHZlHUErSqFokOrnWOEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N2WpPiSr;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BD7606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BD7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N2WpPiSr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796486331; bh=7eiq8hgJpQgShiicvJNGopAP8fnWf29xYGrj02v0idM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2WpPiSr0Dg9OtAQJRoB6q/AN0jI6pxNMxUWszxtQQnT8EIw8wAbTjYwcv2m3Vdpp
	 /u2jTZORCLEJ9EuckvVfZRYwiCAQ1uOdIieJbA3PXje4GmDjBwZptM+0pw91hvrwvs
	 mlDHQ6p7eFD3CMv1vAyEXnrZ3/3PVBVOPxZrbDVM=
Received: from [192.168.123.32] ([122.191.232.216])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id EB0A2669; Sat, 05 Dec 2026 23:58:48 +0800
X-QQ-mid: xmsmtpt1796486328to5bo0daa
Message-ID: <tencent_A0D4280080C241A2C281A1152D5190C0AC07@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoedy7TXjfGMo4ru/PaorTMxM/BIcgUe6Bp3BXu/OJw9oCKc3Rxfp
	 Wa7IJtbXpd/s0/9xUC4wanjI1S6BtIZSvUbnltHe0v67GxhZRX4tvsUtQV3OzWemeXibWf152qKA
	 3Ev8dEY/uNT3Xiwne9KweHcxtDh68jkSly/q7viCOIELoqEk2adgInfgfDBFYe2rx2TxQsA87KM5
	 ptiC2Ehp28wp0rV4QiAizBdTqJJ2miKz+1/g7cUHjbN0aNAhMPTyCNifoUAA/ClcHdPva5PY8jhy
	 reKQlfI1PHIjo6PWaO5F+BwbRRJmZ4WZ9NE9M0nw6BRBHdtcUjDicA2FxLky3nbMtv+HGQf1DATW
	 o1hvyw4vsUzQ84FUQHW+MVpc0f3znmBuZ0mWbqBwv2Cg5t6XUKkvher3bt3dm9sTYtuGkOVzW+DR
	 OwvcxXlU34do5X/r2OJEHUuDlyMyEIT4m6DUTd0i1egl0qWx1z0t8iKrxXceRei5V+wv27urdivo
	 1GHcRTI0HTQpEuJ5ezKrhrsP0OGomao0revokk2nePU2DbKIt5TIWk6C7wnHgnK1DbJxTANGbBSn
	 dzq+C87BuamWEopOfq1xuV+BPxj6voZPIjVDn5lOfD/jVUydJVItLA/ClrgefCnZOiJMCRsXe1Pt
	 e+fIOwRkL2OzZhL/VCQr8a2z4L88uKvXdaE2mh0hwTASTD5ryv4p7GzQRgyp4qpG8Ny39+hnC4nQ
	 LvoLFAL7RrrhKJBaXyC6v2lGq+qYzQ0Cd5nEWxBU+K4Q4vGIgMjzQEuSTzeV7D0I18UaJMmxFIj5
	 ck/OGB6ujorH+hKs+JLJy6/Ht5hEA0syUyXZuv9zqxLMBlJfD9KBT0F7uKu/MY/lu0Onu+r4cbAk
	 0rAc4O8nbiE3oc2CmuPGsqy1w+Nt3WyANxPds95B00i31/9EiVpJ23nJHqEo4Ingeraa0s4jISmi
	 50ePj1vc4BFGAWdFF2I6PblmcqvPjIxgNMVc3qw/w0NYWXaFjk1dgrwTUC1xGLVTau7r7SnSbssD
	 TsuJYtoDFPaQl1lsAo3HlAnReq1x7IRdrsu1enUIVYQFIA5H7e
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: NanamiKite <nanami@yosoro.hk>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 1/2] dt-bindings: iio: imu: Add QST QMI8658C
Date: Sat, 05 Dec 2026 23:57:59 +0800
X-OQ-MSGID: <179648627933.547697.5623920453565024882@yosoro.hk>
In-Reply-To: <4ba2e87b-87f1-4cbb-9bd1-daded02c579c@kernel.org>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_022CC05CE10211C280F48ABCE864A0552A06@qq.com>
 <4ba2e87b-87f1-4cbb-9bd1-daded02c579c@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Krzysztof,

On Sat, 05 Dec 2026 16:32:39 +0100, Krzysztof Kozlowski wrote:
> > +  interrupts:
> > +    minItems: 1
> > +    maxItems: 2
> > +
> > +  interrupt-names:
> > +    minItems: 1
> > +    maxItems: 2
> > +    items:
> > +      enum:
> > +        - INT1
> > +        - INT2
>
> lowercase int1 and int2

Will change to lowercase int1/int2 (and update the example) in v2.

> I assume these are really optional?

Yes, both INT1 and INT2 are optional: sensor data, status registers, and
even CTRL9 command handshaking (via STATUSINT.bit7 when CTRL8.bit7 is set)
can all be polled over I2C without wiring either interrupt line, and many
breakout boards leave them unconnected.

Thanks,
NanamiKite

