Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551478;
	b=ImjDcyj/HWCxWYjschPF0Wo7FWd1lyW2C1CEZmIiAzVDnf9PVx3dMPfUYdywmI1yzF75
	 e0Snc3lSlnvrtBG9HsDjJAiHEGVOPpluAmImBPO4Yv7aFuwuuWjxqy76OMjeVJpus0+TM
	 A8pvfdmh0EJweM45qkI7Qz45Nw+gJI0niH+l27Bv51XFE8K20RHuskZ3hLZyz8TWBVOoo
	 jdtVe8C4ye514gN60TKlAQS6jSOqh08ABTgdnGqGnvxODvhD7+TDI3urmWDCVf6H0CJdV
	 0nPA08KcbJfUlw9OdL8XMgsvMddU3ZGhCBpFnR9Ndyhtg2oIbwBi6Wy4OT0LIva0F2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551478;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iWD/iwU2SHYPygj7AvIN7dWPzHsLJl/JeFMg2M4ULHY=;
	b=JZbGjqdxT+fABV6eSZdKxnbNtfvqd8wArZb5Vftxv3ihwYqcs9FI53SPiH+yYGqI3OmR
	 y0As9pldHd6Ve/Oe7KxRQWVYxmP1krmP2fE8QCKHmDhQ11qQvG2E3Ify6eJP+wrGzQum1
	 mEYDAUHqYiT5aZv7sRrE9MpSez6traHSw7+GmDToisZqZM+K+8zPXKFdFMi0zLhhY1Obb
	 tZfOkW+7a2Wlb3hiFXGRSZy+sWogVEvYUxrsLQdzyZml3UCUkdYfECX/8jkcORYEpBsXF
	 silZUMWTyeBaGg2mDRDe7gXpiymR3R45qjMT7Y2KnYVMAuV4EGYkk9apuXB20tw/qyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oy6wYrVp;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40D0606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40D0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Oy6wYrVp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3XEnHauaeVC/HSpdKQ++wZP90tqFkASQmp9nHvDvncU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796551475; v=1; x=1797156275;
 b=Oy6wYrVpTwgeAwgSVVcHF7hyo3LzlqSP2Fsp3t7TvhKnYjPPQSF82FbftQ9/s4DUUWZFp32U
 aHIZiGrDRJdnHWC59C/gfegf/t0VaM0pYTzX9l2vK6Zsdd8LFitSOBhBBqEZQN1Mq5DGU42IgqU
 +W1W6LtQKx0w1CSRFv3vF1t8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e4871e3c03d42ea6;
	Sun, 06 Dec 2026 10:04:35 +0000
X-Mizu-Trace-ID: e4871e3c03d42ea6
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>,
	Augusto Carneiro <gutoohk@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Date: Sun,  6 Dec 2026 11:04:30 +0100
Message-ID: <179655146360.146859.3058429763273768275@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2d97d45420c745268ecf7cfa9e5134f0@realtek.com>
References: <20261204233611.3062683-1-gutoohk@gmail.com> <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev> <2d97d45420c745268ecf7cfa9e5134f0@realtek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Ping-Ke,

On December 6, 2026 2:36:34 AM GMT+00:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:

> I don't lean to list SKU or not, but the same product with different SKU
> might be existing the same problem. For normal users, I guess they don't
> have data to know about this.

I agree a SKU match could miss other affected machines. The product
name appears on 881C [1] as well as on 881B, where Fedora has a report
of a deep LPS exit timeout [2].

Augusto, could you check the board name on your laptop?

	cat /sys/class/dmi/id/board_name

If yours is also 881B, I think we can add DMI_BOARD_NAME to the product
match and cover other SKUs using that board.

[1] https://browser.geekbench.com/v6/cpu/2934971
[2] https://retrace.fedoraproject.org/faf/reports/1296215/

Best regards,
Luka Gejak
