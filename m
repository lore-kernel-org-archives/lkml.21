Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608853;
	b=IFbu0Ezj+FB1TlJRG897dagjoKRToC6iLAapLmlfAH5r+fH8NcmkXIoDUA13tcMNc6Ql
	 QYmLW8pNAmQlAsWEagmAC6j/+SR7xVVDFkpCJZ0ZYSHn4oOVBTGyaUuXE8GZyzWD2Ys7B
	 LhBzIdrjMoGF9//SyoQ4ZYMNfpOPKjApBwIx53qdVJ4dFBa0cv0w4VHywBxsMM6Aokqci
	 T9bmdzcVHuX/5NAFys+NKiUgrGHYUKoLX5btdBQokQ7NhQRsbi77uDx9wCHvT1LM5fi+h
	 oojnLlwxR93L//v4YSTtaUJXFAy1tZ0breu0dlVn6Zx0ruZDiMueL2dvIPPQXuPI4xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608853;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lAttwS3G4b+r7kyt8zz8Nr5G/8OQ/UK1o2LiMgqDxsE=;
	b=SMLY2H6G4dCxcpSMKQoAZMk3O0P20dzJo06GIgJafeZSOWB/h+TrjcjvtKIWt8gJKz61
	 ntjR66DeuUtVDTG7iYPijeyE20fE0qq4ZjrJYQ6VcXrHKlwEdHsujZOIVNX3TqwtD4AWA
	 4AAiOUKo+1oYvSn+EKGvsE7GpoXKpYwXRBe2waCKQmIN9lk3o2sLVclUEWeCcmsAnw8T+
	 8G0+S+4OUB6qIl+Bg5imOMnC9CJi/GK7ebomlN1LGEXY8TcqOPMorch0WMOkH/ykkQlor
	 gNu02C9pRcd/ci31I3+y2wwH52L+u+fSxU00IkcZfuW2AClukrZPva/MVHKneXLLbCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=enznIVqm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.16
Received: from sender-op-o16.zoho.eu (sender-op-o16.zoho.eu [136.143.169.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF223606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF223606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=enznIVqm
ARC-Seal: i=1; a=rsa-sha256; t=1796608826; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=QW4OdYyqSyMdXCj4butYwTzeXJqIKHfQvN0LD9U7UAO6uwa9WUp4l8K0Wrgp3z/L2cR9tujL1BehU2DWb8l9F9b7+eYGf/sFDOpU+jaaPjhXZ12IzIoM9WsMdQhIAypaCbYJHAnij0iyruJK0qzbgS5qsIU40xyrh1w87OWBvqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796608826; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lAttwS3G4b+r7kyt8zz8Nr5G/8OQ/UK1o2LiMgqDxsE=; 
	b=AFdfJtp/E1jqNxT7uZT2bVm4oUVsOMQWmqAj35Tc+f30IllDePunQNimsf0CTNdc+AXKB9dLEC+NjjVuXXReK533eBjKpKueCnbyQZZrW3glpDeGPgejIyEMLBSTgueumHMrt0N2EuBv9x2ZZzuoJmaxasaXl1EKX3M9urdhOTo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=enznIVqmZc4wuGTQm0bcjNWGt6VTASX1MdLBXrQRstHSWpM5U6w1Ok8Do9aihgEIasaNL34+i2Y0QmdKqCTc02YfFthENdvEaTZMZyYXw2ZetjluG56vdFj0ZIq2BF3CGhDuivKH7tPDJy3lRW1D0X6I5GOFDQUL62O8S2XKyes=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=lAttwS3G4b+r7kyt8zz8Nr5G/8OQ/UK1o2LiMgqDxsE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796608823348904.7278749027852;
	Mon, 7 Dec 2026 03:00:23 +0100 (CET)
Date: Mon, 07 Dec 2026 04:00:21 +0200
From: Igor Velkov <iav@iav.lv>
To: Thomas Gleixner <tglx@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, Samuel Wu <wusamuel@google.com>, Igor Velkov <iav@iav.lv>
Subject: Re: alarmtimer: Do not build PM code if CONFIG_SUSPEND=n
In-Reply-To: <878q22kmqz.ffs@fw13>
References: <878q22kmqz.ffs@fw13>
Message-ID: <20261207-re-tglx-alarmtimer-suspend-n-tested-1@iav.lv>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07 2026 at 00:33, Thomas Gleixner wrote:
> The alarmtimer platform driver/device is only required when CONFIG_SUSPEND
> is enabled. Otherwise it's just useless ballast for no value.

On ODROID-HC4 (pcf8563 is the alarmtimer RTC), tip timers/core
fc9bb1facaa4 with this patch: an alarm wakes the board from s2idle, so
does a frozen CLOCK_BOOTTIME_ALARM clock_nanosleep(), and an alarm due
in 1.5 s makes the suspend fail with -EBUSY. W=1 builds are clean for
all four RTC_CLASS/SUSPEND combinations.

Tested-by: Igor Velkov <iav@iav.lv>
