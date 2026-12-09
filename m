Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801089;
	b=2240PlW0Y3QmuxNjuOYfhPS+/0ZA6YWErEuh1RCbiLmnHZmdJxC4v63Xsw4ymWGOAiwT
	 e/sbhXIhkEyY/P7lgJb769pM0qWPg1SWd0Ryv7KBPyfDPu9EGpMS8rMieRkb5i38nYWpW
	 hwxFpFJ/sGkmz0ge7hVcZtwtPjngz/sDkAZia4D2gIxLoJE0w+3nbOV1CYtoQ3i5R70Rf
	 t+HiNAJYnTs748J+tkJa0fM/aKwQIqgoEO7C8XBZjMqwJNa+OAGtSFbxSX0pdd6dJOTYD
	 7qULxR4oDmfCk5tDWvMQlyZaMaID/pZ/EDsKbRfOlE+izP2DgdUUzcvzK8NaHBQxuFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801089;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=WkEtdzR4iLrHOT+3N/CJ5iEOP4ERVT9ifbIg9eWf9gE=;
	b=QUbuoMgkFFMQ9JW4UDTFaVVeUUuJxGdGL01DxiylTDGWO/Gr1FvCoCPKjo5kLfA8didW
	 IKBK7yXm222tUIGwu/DQ6+7siUVbDIV0J2LMt8x7v+oe5/VpHeT/LxCrQkFUoTjQ3vgdw
	 d5JajF9md9CJqHdNItKbwte+Yb0EdCnD15lDbtbeYAsEAuE44odffM778fFTAvLnrM8QQ
	 jY3mzQxr+2Php4G7kvGgq3V5wUkMCP64CTkvHeGOhTbNwtv7/38251rfTJGTEpYzFEtHZ
	 OrvQKuTfgDSel4+Q3Y+mkbYaFg5VnYNxhs2TbjlsZnbh53npLoCTwgE6kuQ+kCBYJuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=g2ivW2es;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C354606A31D;
	Wed,  9 Dec 2026 07:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C354606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=g2ivW2es
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B97OetzE2561244, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796801080; bh=WkEtdzR4iLrHOT+3N/CJ5iEOP4ERVT9ifbIg9eWf9gE=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=g2ivW2esjtBXvL2VErtoXipHHksKEMOme3nndlrsRc8hgH9uilhOU61T0VzqFGAwf
	 TSCMHaR++kL3i+Yuyfc2VEL1RdM/LPCcnlxWsm9jZT1xzOvFUDUwGXWdSC7FykhHnd
	 hhWiD9EmUWisa+XbcBYVXYpbY0xz8WFacrziU5OcJsDTCX5sCB8o11F44l7D9fYtPE
	 5nZjzVFgaEaas+PyuJWZevgUDZ/9XMEgKfVyecG3tlPQa9f5PZTuOJlx+vq4kfdnYu
	 G2snmwED9KYl91S/+CqRIa8vj3nQNvyOFFALNw96U0fticAl8gbEQaKfiSSjvxlP+y
	 6x32453vzJtPw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B97OetzE2561244
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:24:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:24:40 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:24:39 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:24:34 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Augusto Carneiro <gutoohk@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>
CC: Luka Gejak <luka.gejak@linux.dev>, <linux-wireless@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Augusto Carneiro <gutoohk@gmail.com>
Subject: Re: [PATCH v2] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
In-Reply-To: <20261207224755.76296-1-gutoohk@gmail.com>
References: <20261207224755.76296-1-gutoohk@gmail.com>
Message-ID: <104d26d8-3dce-41ab-b3f7-4f77eca47345@RTKEXHMBS06.realtek.com.tw>
Date: Wed, 9 Dec 2026 15:24:34 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Augusto Carneiro <gutoohk@gmail.com> wrote:

> On the HP Laptop 17-by4xxx (board 881B) with an RTL8821CE, the firmware
> repeatedly fails to leave deep LPS, logging the following every 2-4
> seconds:
> 
>   rtw88_8821ce 0000:01:00.0: firmware failed to leave lps state
> 
> Each failure can briefly stall traffic, which hurts real-time traffic
> such as video calls. On the affected machine about 19,000 of these
> messages were logged in 24 hours, with good signal (-37 dBm on 5 GHz).
> 
> Setting rtw88_core.disable_lps_deep=y alone makes the errors stop;
> disabling ASPM is not needed. Add a DMI quirk that disables deep LPS on
> this model, matching on the board name as well so that other SKUs on
> the same board are covered.
> 
> Tested on an HP Laptop 17-by4xxx (SKU 568B7UA#ABA, board 881B,
> RTL8821CE, firmware 24.11.0) running 7.2.11:
>  - default settings: about 288 messages per hour
>  - stock driver with rtw88_core.disable_lps_deep=y: no messages in
>    60 minutes of active use
>  - this patch with no module options: disable_lps_deep reads Y and
>    disable_aspm reads N after probe, and no messages in 20 minutes
> 
> The problem was diagnosed and this patch prepared with the help of an
> AI coding assistant (Claude Code with Claude Opus 5.5); the submitter
> reviewed and tested it.
> 
> Signed-off-by: Augusto Carneiro <gutoohk@gmail.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

d366bccd01cd wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx

---
https://github.com/pkshih/rtw.git

