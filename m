Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141323;
	b=y89iNQPgXx91f2S8Wn8H4rAMNuw5PrE3dGftaHQrifDnNVjcH3NxBKP2L6kzwwNomQiM
	 V/w6Ts45unFlY50Ojy0kcL5RQJF5yn/o/Ls8SmPTaGDY7EI8RcpYUa3YdCsDTFs5jpkzu
	 9OsMqlGHRChvT8o4XCyEC9P9g4lCViA0pr2osWmqKX1Y/ob3U7pHSpbt/WaEfGmEGPUYM
	 6U7IyFojC99DsX8622Likhq44KvIvqYZFB/pJdG6KBC0CAs1k2JZTTjnrCG6DhLnrGy6V
	 qIehEKDxlTMQkyjHqHhF4/jbrl+mfG0f8pn0Po2qpgidk2YtU2C8eGJRRMX77YH53HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
	b=UE2yItEiyD+p3p2p2sf5ioVfBaJ8NJHR4zio0Gmk+B2bfIFYT+UUH/3pRHX6U9fJp8EF
	 cpLQFCDYX/9xF4pLOIyMrqCJ42nUq7TQEy2fSKsjBMxKpoZKqO06Sz9re9TlDu0eS9drG
	 DElNaZDpzFv1rh7l4s+peXzEo8LMxyC+X2SCvyI8RGLNEMe9zDAqKA6hdMJcPwVYyK6au
	 tz2JQ/yU2UpjXROC62LKZYoPfq8RRaID2kYCtJ/jClC2+J7A9g7Fi6XnaXz8OgRs5NuiJ
	 YDIhH7nEVbYwCn+QQpuBKnrkP3M/tRhG/eCO4XtXNzMcW9CWZgYWy8F2iCexs6cEL7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6694606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6694606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmNnkogj
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386cf1041cdso12039337eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141322; x=1796746122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=BmNnkogjYggqXw53c4MT6ugyv/M/8X4m8RVDUoeraZw6YNFWCPW4OZtSeIX6ggD2vs
         BHU2V4kT5ISj/5XaytiH5XfTsf+CKPcvmXngZJuuSAlz8oozvj01BP/rC19XWkOR+Hnz
         2UIPrFSbOY1ZpEB8gC3vU+DT/BWObQaub5DurIdMK3QN1fCRZ0peyk2pqcll4guD3Io4
         DoG4lzQekoxdNNNRz7tKu/lLukPr2tbGylmIfYbCrkPMZZFnvNX/Bmbpscf0rLzxjzAp
         pKzleEIsgOW1VrETlzJnl2NA3FDdK3YK+86Lrj44rLV1iQKG5bMZ1As1fO5rvcgCY0el
         WzBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141322; x=1796746122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8yt7Ipzh1tnpuY1lqQn9n+QdqYu49s+xPUz94BqMuo=;
        b=ixZX5AWFCuIlWXw6ADBHFTGC+YDYu4RIqyha5R3FgLxgWRsaTLs+PGBl9Z3qM0VXxF
         oUbL4hfqYjeoEyPG/M6vqFWFoOvwQKGU0luTRstIlUMZhomgQFsm8hybtjEgjRtceDrj
         CljaKrEY9U+tw91JggoxhYNqMOk/vMrNmhnzpwCMGtGFFdgfFL6hlx1/JZAKY5Ok8MlP
         dfkJfDWYgSZV3mlzejJjOOuOqOKk3gcZTT+l7ycNm3DHkZCOSXN0u+77jH0s4QVGNKNS
         ewc/Vkingr8Qr4hefJi94RNrSBHIO3TU+FZW7avvCGh3xX7poVHfZWPuxKTC2tyA6UJz
         uVVw==
X-Forwarded-Encrypted: i=1; AL+hErHJ6i/PhCqnl6RSNgrJBtWrKkPa+m23/hGh91ty5R65qrEys9aZ/6QGnN+z8A9TgxJbIBWrRYAC74Qanxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V9iHy3AlDcWOaoOJ7dABt0Icxil+6DcZNcnCU8UD9YnDnhTjf
	atMba7DD6/5RdPXV85fp4z1PgTCNIFDZo2cHtTacTzz9YKzcIlEOhPd2
X-Gm-Gg: AZFdTZdZypanVMNtAs3I85JtiIeJP49CkFX6CCUQNBf7CNjrDBFwsTuamezKfRFF5O+
	PIg9WuIFkqkYRQ+sG3EwhKta4spnG3fpWY+iL9SvMKB2zykPYOFIfSh2jtOxwHrG/l6rucTZlzu
	YjQzBJbtgU3FGyi35/s82G0Ja29iLA+NSAFZcckSjaH+pApQU2tPe5SNSk8vlDG4C9jn7Pbtd6a
	VUfWO1y1NfKVgmMy4xsWDbnFQYkSgtSMcRbEBUyd6F/CVnor5Cv5pf7gDS4hW4NGjY/pdaHih2D
	UZNg/r11h0urjnuMB+kpUxdCmKksdVTMyNKbxtpHt+tjrpn7JHbonV8txhEqKgJTqLXwKxWG52v
	8THvpwT81gB0yLwHPrKT49Dvaxkxh7HnSbUiA6nwL2L98d7sUc8MK1onX5udEBRpAfN+m27wFiF
	+4OkPrKnXXSXo9kM9GPmvXI/GY30Jz5el7d6Dp+U1jnVTyC9ZT5L+YHmt38GEcWIfh5iXQRAlSX
	0swhkjhVAUQQDGn337HR/E8kukLtQKqUdSmnfhcWjV0V2uqIHtfBtvmlS6ZeiJLempm4kQsI9ku
	wydZtIl0jkB2UTWVYVOU4FNQMIM=
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr54531365eec.2.1796141321670;
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
Received: from debian.corp.tfbnw.net ([2620:10d:c090:500::4:aaae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45280743eec.4.2026.12.01.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:41 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue,  1 Dec 2026 16:07:13 +0000
Message-ID: <20261201160713.20869-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 1, 2026 at 9:39 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> The vendor firmware is not redistributable, and it speaks a dialect of
> WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

cw1200 only uses non-zero link IDs in AP mode. In station mode these
bits are 0, which is interface 0 for the vendor firmware.

[...]
> It is licensed MIT OR Apache-2.0 and builds the three files the driver
> requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> xr819/sdd_xr819.bin (this one is pure calibration data).

These are the names the vendor firmware already has in Armbian and
other distributions, so on those systems the driver loads the vendor
firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
Could the open firmware use different names?

My series "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819
support" from Nov 2 handles that, and runs the vendor firmware in
station mode.

Thanks,
Pablo
